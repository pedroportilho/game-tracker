// lib/checklists.ts
// Tipos e cálculos puros dos checklists (sem acesso a banco, sem React).
// A estrutura vem de checklist_* (igual para todos); o progresso é um mapa
// item_id → valor, montado a partir das linhas de checklist_progress.

export type ItemKind = "check" | "tier" | "count";
export type SectionLayout = "grid" | "matrix" | "list";

export interface ChecklistItem {
  id: string;
  section_id: string;
  label: string;
  /**
   * Em 'matrix': nome da linha. Em 'grid': marca uma parte separada — quando
   * muda de um item para o seguinte, a grade mostra um "·" entre os dois.
   */
  group_label: string | null;
  kind: ItemKind;
  max_value: number;
  tiers: string[] | null; // só kind = 'tier'
  image: string | null;
  sort: number;
}

export interface ChecklistSection {
  id: string;
  game_id: string;
  name: string;
  layout: SectionLayout;
  weight: number;
  sort: number;
  items: ChecklistItem[];
}

export interface ChecklistGame {
  id: string;
  franchise_id: string;
  name: string;
  logo: string | null;
  sort: number;
  /** Outra versão do mesmo jogo (remake/remaster): id do jogo principal. */
  variant_of: string | null;
  /** Nome curto da versão nas abas ("N64", "3DS"…); sem ele, usa o nome. */
  variant_label: string | null;
  sections: ChecklistSection[];
}

/** item_id → valor atual. Item sem linha no banco = 0 (não precisa estar no mapa). */
export type Progress = Record<string, number>;

// ─── Formas mínimas para calcular o % ────────────────────────────────────────
// Os cálculos só precisam de ids, máximos e pesos. A lista de checklists usa um
// catálogo enxuto com só esses campos (sem nomes, imagens…); a página de um
// jogo usa o jogo completo — os dois servem aqui.
export type ItemCore = Pick<ChecklistItem, "id" | "max_value">;
export type SectionCore = Pick<ChecklistSection, "name" | "layout" | "weight"> & {
  items: ItemCore[];
};
export type GameCore = Pick<ChecklistGame, "id" | "sort" | "variant_of"> & {
  sections: SectionCore[];
};

/** Uma gravação confirmada pelo servidor, com o horário dele (ms). */
export type LocalSave = { value: number; at: number };

/**
 * Progresso vindo do servidor + gravações deste navegador feitas DEPOIS que a
 * página foi gerada no servidor (renderedAt). Ao voltar com o botão Voltar, o
 * Next reaproveita a página guardada, com o progresso de quando ela foi aberta;
 * sem isto, o que foi marcado depois aparecia desmarcado (e um "+" num contador
 * partia do valor velho e gravava por cima do certo).
 */
export function withNewerSaves(
  server: Progress,
  saves: ReadonlyMap<string, LocalSave>,
  renderedAt: number,
  gameId: string,
): Progress {
  const out = { ...server };
  for (const [itemId, save] of saves) {
    if (save.at > renderedAt && itemId.startsWith(`${gameId}.`)) out[itemId] = save.value;
  }
  return out;
}

/** Valor do item, sempre entre 0 e max_value. */
export function valueOf(progress: Progress, item: ItemCore): number {
  return Math.max(0, Math.min(progress[item.id] ?? 0, item.max_value));
}

/**
 * Separa um parêntese no fim do nome como etiqueta:
 * "Korok Mask (The Champions' Ballad)" → texto "Korok Mask", tag "The Champions' Ballad".
 * Só se o parêntese tiver letras: "Bottle (2)" continua como está.
 */
export function splitLabelTag(label: string): { text: string; tag: string | null } {
  const m = label.match(/^(.*\S)\s+\(([^()]*[A-Za-z][^()]*)\)$/);
  return m ? { text: m[1], tag: m[2].trim() } : { text: label, tag: null };
}

/** Texto do estado atual: o nível de um 'tier', "n/max" de um 'count'. */
export function stateLabel(item: ChecklistItem, value: number): string | null {
  if (item.kind === "tier") return value > 0 ? (item.tiers?.[value - 1] ?? null) : null;
  if (item.kind === "count") return `${value}/${item.max_value}`;
  return null;
}

export function sectionTotals(section: Pick<SectionCore, "items">, progress: Progress) {
  let got = 0;
  let total = 0;
  for (const item of section.items) {
    got += valueOf(progress, item);
    total += item.max_value;
  }
  return { got, total };
}

/** 0..1 */
export function sectionCompletion(section: Pick<SectionCore, "items">, progress: Progress): number {
  const { got, total } = sectionTotals(section, progress);
  return total === 0 ? 0 : got / total;
}

/**
 * % do jogo. Regra dos pesos:
 *  - cada BLOCO da página vale o `weight` da seção (normalmente 1): uma seção
 *    solta, ou um grupo inteiro de abas/sobreposição — 8 abas de Figurines
 *    valem o mesmo que Inventory, não 8 vezes mais;
 *  - dentro do grupo, cada aba pesa pelo número de itens (blockCompletion);
 *  - seção extra (peso 0: DLC, Amiibo…) não conta.
 * Jogos com % oficial por item (Metroid) usam weight = nº de itens da seção.
 * 0..1
 */
export function gameCompletion(game: Pick<GameCore, "sections">, progress: Progress): number {
  let sum = 0;
  let weights = 0;
  for (const parts of completionBlocks(game.sections)) {
    const counted = parts.filter((s) => !isExtraSection(s));
    if (counted.length === 0) continue;
    const w = counted.reduce((n, s) => n + s.weight, 0) / counted.length;
    sum += w * blockCompletion(counted, progress);
    weights += w;
  }
  return weights === 0 ? 0 : sum / weights;
}

/** Um jogo e suas versões (remakes/remasters), o principal primeiro. */
export type VariantGroup<G extends GameCore = ChecklistGame> = { main: G; versions: G[] };

/**
 * Junta cada jogo com as suas versões (`variant_of`). A ordem dos grupos é a
 * dos jogos principais; dentro do grupo, o principal e depois as versões por
 * `sort`. Versão cujo principal não está na lista fica sozinha.
 */
export function variantGroups<G extends GameCore>(games: G[]): VariantGroup<G>[] {
  const ids = new Set(games.map((g) => g.id));
  const isVariant = (g: G) =>
    g.variant_of !== null && g.variant_of !== g.id && ids.has(g.variant_of);

  const groups: VariantGroup<G>[] = games
    .filter((g) => !isVariant(g))
    .map((g) => ({ main: g, versions: [g] }));

  const variants = games.filter(isVariant).sort((a, b) => a.sort - b.sort);
  for (const v of variants) {
    groups.find((gr) => gr.main.id === v.variant_of)?.versions.push(v);
  }
  return groups;
}

/** Rótulo curto de uma versão nas abas. */
export function versionLabel(game: Pick<ChecklistGame, "name" | "variant_label">): string {
  return game.variant_label ?? game.name;
}

/**
 * A versão "da vez" de um grupo: a mais completa (empate fica com a que vem
 * antes, ou seja, o principal). Sem progresso nenhum, é o principal.
 */
export function leadVersion<G extends GameCore>(group: VariantGroup<G>, progress: Progress) {
  let best = group.versions[0];
  let bestPct = gameCompletion(best, progress);
  for (const v of group.versions.slice(1)) {
    const pct = gameCompletion(v, progress);
    if (pct > bestPct) {
      best = v;
      bestPct = pct;
    }
  }
  return { game: best, completion: bestPct };
}

/**
 * Média dos jogos: o "Overall Total" da planilha. Versões de um mesmo jogo
 * contam uma vez só, pela mais completa — quem jogou só o remake não fica
 * com o original "zerado" puxando a média para baixo. 0..1
 */
export function franchiseCompletion(games: GameCore[], progress: Progress): number {
  const groups = variantGroups(games);
  if (groups.length === 0) return 0;
  return (
    groups.reduce((acc, gr) => acc + leadVersion(gr, progress).completion, 0) / groups.length
  );
}

/**
 * Pivota os itens de uma seção 'matrix' em linhas × colunas.
 * Células que não existem (as "N/A" da planilha) vêm como null.
 */
export function toMatrix(section: ChecklistSection) {
  const columns: { label: string; image: string | null }[] = [];
  const rows: { group: string; cells: (ChecklistItem | null)[] }[] = [];
  const items = [...section.items].sort((a, b) => a.sort - b.sort);

  // Ordem das colunas: a da linha mais completa (uma linha com "N/A" não
  // mostra todas as colunas); colunas que só aparecem em outras linhas vão ao fim.
  const byGroup = new Map<string, ChecklistItem[]>();
  for (const item of items) {
    const g = item.group_label ?? "";
    byGroup.set(g, [...(byGroup.get(g) ?? []), item]);
  }
  const fullest = [...byGroup.values()].reduce((a, b) => (b.length > a.length ? b : a), [] as ChecklistItem[]);
  for (const item of [...fullest, ...items]) {
    if (!columns.some((c) => c.label === item.label)) {
      columns.push({ label: item.label, image: item.image });
    }
  }
  for (const item of items) {
    const group = item.group_label ?? "";
    let row = rows.find((r) => r.group === group);
    if (!row) {
      row = { group, cells: columns.map((): ChecklistItem | null => null) };
      rows.push(row);
    }
    row.cells[columns.findIndex((c) => c.label === item.label)] = item;
  }
  return { columns, rows };
}

// ─── Seções agrupadas: abas e mapas sobrepostos ──────────────────────────────
// O nome da seção diz como ela se junta às vizinhas (só visual: cada parte
// continua sendo uma seção, com seu peso no cálculo do jogo):
//
//   "Grupo › Parte"  → ABAS: uma seção com uma aba por parte
//                      ex.: "Figurines › Hall A: Forest Haven"
//   "Grupo + Parte"  → SOBREPOSIÇÃO: seções 'matrix' com as mesmas linhas e
//                      colunas viram uma grade só, com um check por parte em
//                      cada célula — ex.: "Mapping + Charted Map" e
//                      "Mapping + Salvaged Treasure" (mapeado / tesouro)
//
// Só seções seguidas do mesmo grupo se juntam. O "—" não agrupa nada.

export const GROUP_SEPARATORS = { tabs: " › ", overlay: " + " } as const;

type GroupKind = keyof typeof GROUP_SEPARATORS;

export type SectionPart = { label: string; section: ChecklistSection };

type GroupBlock<K extends GroupKind> = {
  kind: K;
  /** id estável do grupo (o da primeira parte) */
  id: string;
  title: string;
  parts: SectionPart[];
};

export type SectionBlock =
  | { kind: "single"; section: ChecklistSection }
  | GroupBlock<"tabs">
  | GroupBlock<"overlay">;

function splitGroupName(name: string): { kind: GroupKind; group: string; label: string } | null {
  for (const kind of Object.keys(GROUP_SEPARATORS) as GroupKind[]) {
    const sep = GROUP_SEPARATORS[kind];
    const i = name.indexOf(sep);
    if (i > 0) return { kind, group: name.slice(0, i), label: name.slice(i + sep.length) };
  }
  return null;
}

/** Junta as seções seguidas do mesmo grupo em blocos (abas ou sobreposição). */
export function groupSections(sections: ChecklistSection[]): SectionBlock[] {
  const blocks: SectionBlock[] = [];
  for (const section of sections) {
    const parsed = splitGroupName(section.name);
    // Sobreposição só faz sentido entre grades
    const g = parsed?.kind === "overlay" && section.layout !== "matrix" ? null : parsed;
    const last = blocks[blocks.length - 1];
    if (g && last && last.kind === g.kind && last.title === g.group) {
      last.parts.push({ label: g.label, section });
    } else if (g) {
      blocks.push({ kind: g.kind, id: section.id, title: g.group, parts: [{ label: g.label, section }] } as GroupBlock<GroupKind> as SectionBlock);
    } else {
      blocks.push({ kind: "single", section });
    }
  }
  return blocks;
}

/**
 * Grade única de várias seções 'matrix' sobrepostas: linhas e colunas da
 * primeira; cada célula tem um item (ou null) por parte, na ordem das partes.
 */
export function toOverlayMatrix(parts: SectionPart[]) {
  const { columns, rows } = toMatrix(parts[0].section);
  const layers = parts.map((p) => {
    const m = toMatrix(p.section);
    const byKey = new Map<string, ChecklistItem>();
    m.rows.forEach((row) =>
      row.cells.forEach((item, i) => {
        if (item) byKey.set(`${row.group}\u0000${m.columns[i].label}`, item);
      }),
    );
    return byKey;
  });
  return {
    columns,
    rows: rows.map((row) => ({
      group: row.group,
      cells: columns.map((col) =>
        layers.map((layer) => layer.get(`${row.group}\u0000${col.label}`) ?? null),
      ),
    })),
  };
}

/**
 * Seções na mesma divisão em blocos da página (groupSections), só que para o
 * cálculo: serve também ao catálogo enxuto, que não tem os itens completos.
 */
export function completionBlocks<S extends Pick<SectionCore, "name" | "layout">>(
  sections: S[],
): S[][] {
  const blocks: { key: string | null; parts: S[] }[] = [];
  for (const section of sections) {
    const parsed = splitGroupName(section.name);
    const g = parsed?.kind === "overlay" && section.layout !== "matrix" ? null : parsed;
    const key = g ? `${g.kind}\u0000${g.group}` : null;
    const last = blocks[blocks.length - 1];
    if (key && last && last.key === key) last.parts.push(section);
    else blocks.push({ key, parts: [section] });
  }
  return blocks.map((b) => b.parts);
}

/**
 * Conclusão de um bloco (grupo de abas/sobreposição): cada parte pesa pelo
 * número de itens, sem contar as extras (se todas forem extras, usa todas). 0..1
 */
export function blockCompletion(
  sections: Pick<SectionCore, "weight" | "items">[],
  progress: Progress,
): number {
  let sum = 0;
  let n = 0;
  for (const s of countedSections(sections)) {
    sum += s.items.length * sectionCompletion(s, progress);
    n += s.items.length;
  }
  return n === 0 ? 0 : sum / n;
}

/**
 * Seção "extra" (peso 0): aparece e pode ser marcada, mas não conta para o
 * 100% do jogo — ex.: DLC e Amiibo.
 */
export function isExtraSection(section: Pick<SectionCore, "weight">): boolean {
  return section.weight === 0;
}

/** As seções que contam para o total; se nenhuma contar, todas. */
export function countedSections<S extends Pick<SectionCore, "weight">>(sections: S[]): S[] {
  const counted = sections.filter((s) => !isExtraSection(s));
  return counted.length > 0 ? counted : sections;
}
