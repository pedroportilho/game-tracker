// lib/checklistsData.ts
// Acesso ao banco dos checklists (servidor). A estrutura é pública e igual para
// todos; o progresso é filtrado SEMPRE pelo user_id, como no resto do projeto.

import { unstable_cache } from "next/cache";
import { supabaseAdmin } from "./supabaseAdmin";
import type {
  ChecklistGame,
  ChecklistItem,
  ChecklistSection,
  ItemCore,
  Progress,
} from "./checklists";

/** Jogo do catálogo: dados do jogo + só o necessário para calcular o %. */
export type CatalogGame = Omit<ChecklistGame, "sections"> & {
  sections: (Pick<ChecklistSection, "id" | "name" | "layout" | "weight"> & {
    items: ItemCore[];
  })[];
};

export type ChecklistFranchise = {
  id: string;
  name: string;
  sort: number;
  games: CatalogGame[];
};

// O PostgREST devolve no máximo ~1000 linhas por requisição; progresso pode
// passar disso quando houver muitas franquias, então lemos em páginas.
// Os ids dos itens começam com o id do jogo ('zelda-alttp.inventory.bow'):
// gameIds filtra por um ou mais jogos numa consulta só.
async function fetchAllProgress(userId: string, gameIds?: string[]) {
  const rows: { item_id: string; value: number }[] = [];
  const pageSize = 1000;
  for (let from = 0; ; from += pageSize) {
    let q = supabaseAdmin
      .from("checklist_progress")
      .select("item_id, value")
      .eq("user_id", userId)
      .order("item_id")
      .range(from, from + pageSize - 1);
    if (gameIds?.length === 1) q = q.like("item_id", `${gameIds[0]}.%`);
    else if (gameIds?.length) {
      q = q.or(gameIds.map((id) => `item_id.like.${id}.%`).join(","));
    }
    const { data, error } = await q;
    if (error) throw new Error(error.message);
    rows.push(...(data ?? []));
    if (!data || data.length < pageSize) break;
  }
  return rows;
}

// Linhas como o Supabase devolve no select aninhado. weight é numeric no
// Postgres e pode chegar como string.
type SectionRow = Omit<ChecklistSection, "items" | "weight"> & {
  weight: number | string;
  checklist_items: ChecklistItem[] | null;
};
// variant_of/variant_label são opcionais: o código funciona antes de as
// colunas existirem no banco (cada jogo fica sozinho).
type GameRow = Omit<ChecklistGame, "sections" | "variant_of" | "variant_label"> & {
  variant_of?: string | null;
  variant_label?: string | null;
  checklist_sections: SectionRow[] | null;
};
// Catálogo: o jogo inteiro, mas de seções e itens só o que o % usa
type CatalogGameRow = Omit<GameRow, "checklist_sections"> & {
  checklist_sections:
    | (Pick<ChecklistSection, "id" | "name" | "layout" | "sort"> & {
        weight: number | string;
        checklist_items: ItemCore[] | null;
      })[]
    | null;
};
type FranchiseRow = Omit<ChecklistFranchise, "games"> & {
  checklist_games: CatalogGameRow[] | null;
};

const bySort = (a: { sort: number }, b: { sort: number }) => a.sort - b.sort;

function gameFields(game: Omit<GameRow, "checklist_sections">) {
  return {
    id: game.id,
    franchise_id: game.franchise_id,
    name: game.name,
    logo: game.logo,
    sort: game.sort,
    variant_of: game.variant_of ?? null,
    variant_label: game.variant_label ?? null,
  };
}

function sortGame(game: GameRow): ChecklistGame {
  const sections: ChecklistSection[] = (game.checklist_sections ?? [])
    .map((s) => ({
      id: s.id,
      game_id: s.game_id,
      name: s.name,
      layout: s.layout,
      weight: Number(s.weight),
      sort: s.sort,
      items: (s.checklist_items ?? []).sort(bySort),
    }))
    .sort(bySort);

  return { ...gameFields(game), sections };
}

function catalogGame(game: CatalogGameRow): CatalogGame {
  return {
    ...gameFields(game),
    sections: [...(game.checklist_sections ?? [])].sort(bySort).map((s) => ({
      id: s.id,
      name: s.name,
      layout: s.layout,
      weight: Number(s.weight),
      items: s.checklist_items ?? [],
    })),
  };
}

async function fetchChecklistCatalog(): Promise<ChecklistFranchise[]> {
  const { data, error } = await supabaseAdmin
    .from("checklist_franchises")
    // Só o que a lista usa: bem menor que trazer nomes, imagens etc. dos itens
    .select(
      "*, checklist_games(*, checklist_sections(id, name, layout, weight, sort, checklist_items(id, max_value)))",
    )
    .order("sort");

  if (error) throw new Error(error.message);

  return (data as FranchiseRow[]).map((f) => ({
    id: f.id,
    name: f.name,
    sort: f.sort,
    games: (f.checklist_games ?? []).map(catalogGame).sort(bySort),
  }));
}

async function fetchChecklistGame(
  gameId: string,
): Promise<ChecklistGame | null> {
  const { data, error } = await supabaseAdmin
    .from("checklist_games")
    .select("*, checklist_sections(*, checklist_items(*))")
    .eq("id", gameId)
    .maybeSingle();

  if (error) throw new Error(error.message);
  return data ? sortGame(data as GameRow) : null;
}

// ─── Cache da estrutura ──────────────────────────────────────────────────────
// Franquias, jogos, seções e itens são iguais para todos e só mudam quando o
// seed roda de novo. Ficam em cache por 1 hora (o progresso, que é do usuário,
// nunca entra em cache). Depois de rodar o seed, para ver na hora:
//   botão "Recarregar checklists" em Configurações (admin), que chama
//   revalidateTag(CHECKLIST_CACHE_TAG) — ou esperar a hora passar.
export const CHECKLIST_CACHE_TAG = "checklist-structure";
const STRUCTURE_TTL_SECONDS = 60 * 60;

/** Todas as franquias com seus jogos e o necessário para o % (estrutura pública). */
export const getChecklistCatalog = unstable_cache(
  fetchChecklistCatalog,
  ["checklist-catalog-core"],
  { revalidate: STRUCTURE_TTL_SECONDS, tags: [CHECKLIST_CACHE_TAG] },
);

/** Um jogo com todas as suas seções e itens, ou null se não existir. */
export const getChecklistGame = unstable_cache(
  fetchChecklistGame,
  ["checklist-game"],
  { revalidate: STRUCTURE_TTL_SECONDS, tags: [CHECKLIST_CACHE_TAG] },
);

/**
 * Progresso do usuário como mapa item_id → valor. Sem linha = 0.
 * Sem gameIds: todos os jogos; com um ou mais: só deles (uma consulta só).
 */
export async function getChecklistProgress(
  userId: string,
  gameIds?: string | string[],
): Promise<Progress> {
  const ids = typeof gameIds === "string" ? [gameIds] : gameIds;
  const rows = await fetchAllProgress(userId, ids);
  const progress: Progress = {};
  for (const r of rows) progress[r.item_id] = r.value;
  return progress;
}

/**
 * Grava o valor de um item. 0 apaga a linha (progresso é esparso).
 * Retorna o valor realmente gravado.
 */
export async function setChecklistProgress(
  userId: string,
  itemId: string,
  value: number,
): Promise<number> {
  if (!Number.isInteger(value) || value < 0) {
    throw new Error("Invalid value");
  }

  const { data: item, error: itemError } = await supabaseAdmin
    .from("checklist_items")
    .select("max_value")
    .eq("id", itemId)
    .maybeSingle();

  if (itemError) throw new Error(itemError.message);
  if (!item) throw new Error("Item not found");
  if (value > item.max_value) throw new Error("Value exceeds max");

  if (value === 0) {
    const { error } = await supabaseAdmin
      .from("checklist_progress")
      .delete()
      .eq("user_id", userId)
      .eq("item_id", itemId);
    if (error) throw new Error(error.message);
    return 0;
  }

  const { error } = await supabaseAdmin.from("checklist_progress").upsert(
    {
      user_id: userId,
      item_id: itemId,
      value,
      updated_at: new Date().toISOString(),
    },
    { onConflict: "user_id,item_id" },
  );
  if (error) throw new Error(error.message);
  return value;
}
