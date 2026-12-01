// lib/gamesData.ts
// Acesso ao banco dos jogos (servidor). Toda consulta filtra pelo user_id.

import { supabaseAdmin } from "./supabaseAdmin";
import { HttpError } from "./errors";
import { ACCOUNT_STATUSES, GAME_STATUSES, PLATFORMS } from "./constants";

export type Game = {
  id: string;
  user_id: string;
  title: string;
  platform: string;
  date: string | null;
  platinum: boolean;
  completion: number | null;
  account_status: string;
  game_status: string;
  genres: string[];
  notes: string | null;
  igdb_id: number | null;
  themes: string[];
  cover: string | null;
};

/** O que o formulário envia para criar/editar (o banco gera id e user_id). */
export type GameInput = Omit<Game, "id" | "user_id">;

// Campos que o cliente pode gravar. Qualquer outro (id, user_id, datas de
// controle…) é descartado — sem isso, um PUT com user_id no corpo moveria o
// jogo para outra conta.
const GAME_INPUT_FIELDS = [
  "title", "platform", "date", "platinum", "completion", "account_status",
  "game_status", "genres", "notes", "igdb_id", "themes", "cover",
] as const satisfies readonly (keyof GameInput)[];

/** Só os campos permitidos de um corpo de requisição. */
export function pickGameInput(body: unknown): Partial<GameInput> {
  const src = (body && typeof body === "object" ? body : {}) as Record<string, unknown>;
  const out: Record<string, unknown> = {};
  for (const key of GAME_INPUT_FIELDS) if (key in src) out[key] = src[key];
  return out as Partial<GameInput>;
}

// ─── Validação ───────────────────────────────────────────────────────────────
// O formulário já valida, mas a API não pode confiar nele: um valor fora do
// formato ia direto ao banco (ex.: completion 50 em vez de 0.5 = "5000%").
// Cada regra devolve a mensagem de erro, ou null se o valor vale.

const isStr = (v: unknown, max: number) => typeof v === "string" && v.length <= max;
const strList = (v: unknown) =>
  Array.isArray(v) && v.length <= 50 && v.every((x) => isStr(x, 100));
const isoDate = (v: string) => {
  if (!/^\d{4}-\d{2}-\d{2}$/.test(v)) return false;
  const d = new Date(`${v}T00:00:00Z`);
  return !isNaN(d.getTime()) && d.toISOString().slice(0, 10) === v;
};

const GAME_RULES: Record<(typeof GAME_INPUT_FIELDS)[number], (v: unknown) => string | null> = {
  title: (v) =>
    isStr(v, 200) && (v as string).trim() !== "" ? null : "Título obrigatório (até 200 caracteres).",
  platform: (v) =>
    (PLATFORMS as readonly unknown[]).includes(v) ? null : "Plataforma inválida.",
  account_status: (v) =>
    (ACCOUNT_STATUSES as readonly unknown[]).includes(v) ? null : "Status da conta inválido.",
  game_status: (v) =>
    (GAME_STATUSES as readonly unknown[]).includes(v) ? null : "Status do jogo inválido.",
  date: (v) =>
    v === null || (typeof v === "string" && isoDate(v)) ? null : "Data inválida (use AAAA-MM-DD).",
  platinum: (v) => (typeof v === "boolean" ? null : "Platina deve ser sim ou não."),
  completion: (v) =>
    v === null || (typeof v === "number" && Number.isFinite(v) && v >= 0 && v <= 1)
      ? null
      : "Progresso deve ser uma fração entre 0 e 1.",
  genres: (v) => (strList(v) ? null : "Gêneros inválidos."),
  // null = temas ainda não consultados na IGDB (ver /api/igdb/sync-covers)
  themes: (v) => (v === null || strList(v) ? null : "Temas inválidos."),
  notes: (v) => (v === null || isStr(v, 2000) ? null : "Notas com até 2000 caracteres."),
  igdb_id: (v) =>
    v === null || (Number.isInteger(v) && (v as number) > 0) ? null : "ID da IGDB inválido.",
  cover: (v) =>
    v === null || (isStr(v, 500) && /^https:\/\//.test(v as string)) ? null : "Capa inválida.",
};

/** Obrigatórios ao criar (no PUT, todo campo é opcional). */
const REQUIRED_ON_CREATE = ["title", "platform"] as const;

/**
 * Corpo de requisição → campos válidos do jogo. Descarta campos desconhecidos
 * (id, user_id…) e lança HttpError 400 no primeiro valor inválido.
 */
export function parseGameInput(body: unknown, mode: "create" | "update"): Partial<GameInput> {
  const input = pickGameInput(body);
  if (mode === "create") {
    for (const key of REQUIRED_ON_CREATE) {
      if (!(key in input)) throw new HttpError(400, GAME_RULES[key](undefined)!);
    }
  }
  for (const [key, value] of Object.entries(input)) {
    const problem = GAME_RULES[key as keyof typeof GAME_RULES](value);
    if (problem) throw new HttpError(400, problem);
  }
  if (typeof input.title === "string") input.title = input.title.trim();
  return input;
}

export async function getGames(userId: string): Promise<Game[]> {
  const { data, error } = await supabaseAdmin
    .from("games")
    .select("*")
    .eq("user_id", userId)
    .order("title");

  if (error) throw new Error(error.message);
  return data as Game[];
}

export async function getBacklog(userId: string): Promise<Game[]> {
  const backlog = "Lost";
  const { data, error } = await supabaseAdmin
    .from("games")
    .select("*")
    .eq("user_id", userId)
    .eq("account_status", backlog)
    .order("title");

  if (error) throw new Error(error.message);
  return data as Game[];
}

export async function getGameById(
  id: string,
  userId: string,
): Promise<Game | null> {
  const { data, error } = await supabaseAdmin
    .from("games")
    .select("*")
    .eq("id", id)
    .eq("user_id", userId)
    .single();

  if (error) return null;
  return data as Game;
}

export async function createGame(
  game: GameInput,
  userId: string,
): Promise<Game> {
  const { data, error } = await supabaseAdmin
    .from("games")
    .insert({ ...game, user_id: userId })
    .select()
    .single();

  if (error) throw new Error(error.message);
  return data as Game;
}

export async function updateGame(
  id: string,
  game: Partial<Game>,
  userId: string,
): Promise<Game> {
  const { data, error } = await supabaseAdmin
    .from("games")
    .update(game)
    .eq("id", id)
    .eq("user_id", userId)
    .select()
    .single();

  // PGRST116: nenhuma linha — não existe ou é de outro usuário
  if (error?.code === "PGRST116") throw new HttpError(404, "Jogo não encontrado.");
  if (error) throw new Error(error.message);
  return data as Game;
}

export async function deleteGame(id: string, userId: string): Promise<void> {
  const { error } = await supabaseAdmin
    .from("games")
    .delete()
    .eq("id", id)
    .eq("user_id", userId);

  // Apagar o que não existe (ou é de outro usuário) não é erro: o resultado é
  // o mesmo, e a resposta não revela se o id existe em outra conta.
  if (error) throw new Error(error.message);
}
