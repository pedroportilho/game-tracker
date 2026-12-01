// scripts/export-checklists.mjs — npm run checklists:export
//
// Exporta a estrutura dos checklists (franquias, jogos, seções e itens) do
// Supabase para supabase/checklists/, um arquivo SQL por jogo. Esses arquivos
// são o seed versionado: o histórico do git mostra o que mudou em cada jogo.
//
// Cada arquivo pode ser rodado de novo no SQL Editor do Supabase quando quiser:
// insere ou atualiza tudo (on conflict) e apaga as seções/itens do jogo que não
// estão mais no arquivo — tudo numa transação. O progresso dos usuários não é
// exportado nem tocado (item apagado leva junto o progresso dele, se a chave
// estrangeira apagar em cascata; senão o arquivo falha e nada muda).
//
// Fluxo: mudou o banco direto (SQL Editor, API)? Rode este script e faça
// commit. Mudou um arquivo à mão? Rode-o no SQL Editor e depois clique em
// "Recarregar checklists" em Configurações (a estrutura fica 1 h em cache).
//
// Lê NEXT_PUBLIC_SUPABASE_URL e SUPABASE_SERVICE_ROLE_KEY do .env.local.

import fs from "node:fs";
import path from "node:path";

const OUT = path.join("supabase", "checklists");

function readEnv(file) {
  if (!fs.existsSync(file)) return {};
  return Object.fromEntries(
    fs
      .readFileSync(file, "utf8")
      .split(/\r?\n/)
      .filter((l) => /^\s*[A-Z0-9_]+\s*=/.test(l))
      .map((l) => {
        const i = l.indexOf("=");
        return [l.slice(0, i).trim(), l.slice(i + 1).trim().replace(/^"|"$/g, "")];
      }),
  );
}

const env = { ...readEnv(".env.local"), ...process.env };
const url = env.NEXT_PUBLIC_SUPABASE_URL;
const key = env.SUPABASE_SERVICE_ROLE_KEY;
if (!url || !key) {
  console.error("Faltam NEXT_PUBLIC_SUPABASE_URL / SUPABASE_SERVICE_ROLE_KEY no .env.local");
  process.exit(1);
}

async function get(query) {
  const res = await fetch(`${url}/rest/v1/${query}`, {
    headers: { apikey: key, Authorization: `Bearer ${key}` },
  });
  if (!res.ok) throw new Error(`${query}: ${res.status} ${await res.text()}`);
  return res.json();
}

// ─── SQL ──────────────────────────────────────────────────────────────────────
function lit(v) {
  if (v === null || v === undefined) return "null";
  if (typeof v === "number") return String(v);
  if (Array.isArray(v)) {
    return v.length ? `array[${v.map(lit).join(", ")}]` : "'{}'::text[]";
  }
  return `'${String(v).replace(/'/g, "''")}'`;
}

function upsert(table, columns, rows) {
  if (rows.length === 0) return "";
  const values = rows
    .map((r) => `  (${columns.map((c) => lit(r[c])).join(", ")})`)
    .join(",\n");
  const updates = columns
    .filter((c) => c !== "id")
    .map((c) => `${c} = excluded.${c}`)
    .join(", ");
  return (
    `insert into ${table} (${columns.join(", ")}) values\n${values}\n` +
    `on conflict (id) do update set ${updates};\n`
  );
}

const idList = (rows) => rows.map((r) => lit(r.id)).join(", ") || "''";

const GAME_COLS = ["id", "franchise_id", "name", "logo", "sort", "variant_of", "variant_label"];
const SECTION_COLS = ["id", "game_id", "name", "layout", "weight", "sort"];
const ITEM_COLS = ["id", "section_id", "label", "group_label", "kind", "max_value", "tiers", "image", "sort"];

const HEADER = (what) =>
  `-- ${what}\n` +
  `-- Gerado por scripts/export-checklists.mjs (npm run checklists:export).\n` +
  `-- Pode rodar de novo no SQL Editor do Supabase: atualiza tudo e remove o que\n` +
  `-- saiu do arquivo. Depois, "Recarregar checklists" em Configurações.\n\n`;

function gameSql(game) {
  const sections = [...(game.checklist_sections ?? [])].sort((a, b) => a.sort - b.sort);
  const items = sections.flatMap((s) =>
    [...(s.checklist_items ?? [])].sort((a, b) => a.sort - b.sort),
  );
  const id = lit(game.id);
  return (
    HEADER(`Checklist: ${game.name} (${game.id})`) +
    "begin;\n\n" +
    upsert("checklist_games", GAME_COLS, [game]) +
    "\n" +
    upsert("checklist_sections", SECTION_COLS, sections) +
    "\n" +
    upsert("checklist_items", ITEM_COLS, items) +
    "\n-- Remove do banco o que não está mais neste arquivo\n" +
    `delete from checklist_items i using checklist_sections s\n` +
    `  where i.section_id = s.id and s.game_id = ${id}\n` +
    `    and i.id not in (${idList(items)});\n` +
    `delete from checklist_sections\n` +
    `  where game_id = ${id} and id not in (${idList(sections)});\n\n` +
    "commit;\n"
  );
}

// ─── Exporta ──────────────────────────────────────────────────────────────────
const franchises = await get("checklist_franchises?select=*&order=sort");
const games = await get(
  "checklist_games?select=*,checklist_sections(*,checklist_items(*))&order=franchise_id,sort",
);

fs.rmSync(OUT, { recursive: true, force: true });
fs.mkdirSync(OUT, { recursive: true });

fs.writeFileSync(
  path.join(OUT, "00-franchises.sql"),
  HEADER("Franquias dos checklists — rode antes dos jogos") +
    upsert("checklist_franchises", ["id", "name", "sort"], franchises),
);

const byId = new Map(games.map((g) => [g.id, g]));
let itemCount = 0;
for (const game of games) {
  // Versão (variant_of) precisa do jogo principal já no banco: a numeração
  // pelo sort faz o principal vir antes; avisa se não for o caso.
  const main = game.variant_of && byId.get(game.variant_of);
  if (main && main.sort > game.sort) {
    console.warn(`Aviso: ${game.id} vem antes do principal ${main.id} (sort)`);
  }
  const dir = path.join(OUT, game.franchise_id);
  fs.mkdirSync(dir, { recursive: true });
  const file = `${String(game.sort).padStart(2, "0")}-${game.id}.sql`;
  fs.writeFileSync(path.join(dir, file), gameSql(game));
  itemCount += (game.checklist_sections ?? []).reduce(
    (n, s) => n + (s.checklist_items?.length ?? 0),
    0,
  );
}

console.log(
  `${franchises.length} franquias, ${games.length} jogos, ${itemCount} itens → ${OUT}/`,
);
