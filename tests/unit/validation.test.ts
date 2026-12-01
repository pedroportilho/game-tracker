import { describe, expect, it, vi } from "vitest";

// Os módulos de dados importam o cliente do Supabase; aqui nada vai ao banco.
vi.mock("@/lib/supabaseAdmin", () => ({ supabaseAdmin: {} }));

import { HttpError, errorStatus, readJson } from "@/lib/errors";
import { parseGameInput } from "@/lib/gamesData";
import { requireId, requireText } from "@/lib/seriesData";

const valid = {
  title: "Celeste",
  platform: "Switch",
  date: "2024-03-01",
  platinum: true,
  completion: 0.5,
  account_status: "Preserved",
  game_status: "Completed",
  genres: ["Platform"],
  notes: null as string | null,
  igdb_id: 26226,
  themes: ["Action"],
  cover: "https://images.igdb.com/igdb/image/upload/t_cover_big/co3wk8.jpg",
};

/** Mensagem e status do erro lançado por fn (ou null se não lançar). */
function failure(fn: () => unknown) {
  try {
    fn();
    return null;
  } catch (e) {
    return { status: errorStatus(e), message: (e as Error).message };
  }
}

describe("parseGameInput", () => {
  it("aceita um jogo completo como o formulário envia", () => {
    expect(parseGameInput(valid, "create")).toEqual(valid);
  });

  it("descarta campos desconhecidos (id, user_id…)", () => {
    const out = parseGameInput({ ...valid, id: "x", user_id: "outra-conta" }, "create");
    expect(out).not.toHaveProperty("id");
    expect(out).not.toHaveProperty("user_id");
  });

  it("tira os espaços das pontas do título", () => {
    expect(parseGameInput({ title: "  Celeste  " }, "update").title).toBe("Celeste");
  });

  it("ao criar, título e plataforma são obrigatórios", () => {
    expect(failure(() => parseGameInput({ platform: "Switch" }, "create"))?.status).toBe(400);
    expect(failure(() => parseGameInput({ title: "Celeste" }, "create"))?.status).toBe(400);
  });

  it("ao editar, qualquer campo pode faltar", () => {
    expect(parseGameInput({ game_status: "Playing" }, "update")).toEqual({ game_status: "Playing" });
    expect(parseGameInput({}, "update")).toEqual({});
  });

  it.each([
    ["completion 50 (deveria ser 0.5)", { completion: 50 }],
    ["completion negativo", { completion: -0.1 }],
    ["completion texto", { completion: "0.5" }],
    ["completion NaN", { completion: Number.NaN }],
    ["título vazio", { title: "   " }],
    ["título longo", { title: "x".repeat(201) }],
    ["plataforma fora da lista", { platform: "Atari" }],
    ["status da conta inválido", { account_status: "Gone" }],
    ["status do jogo inválido", { game_status: "Done" }],
    ["data em outro formato", { date: "01/03/2024" }],
    ["data inexistente", { date: "2024-02-30" }],
    ["platina como texto", { platinum: "true" }],
    ["gêneros não-lista", { genres: "Platform" }],
    ["gênero não-texto", { genres: [1] }],
    ["notas longas", { notes: "x".repeat(2001) }],
    ["igdb_id fracionário", { igdb_id: 1.5 }],
    ["igdb_id zero", { igdb_id: 0 }],
    ["capa sem https", { cover: "http://exemplo.com/a.jpg" }],
    ["capa com javascript:", { cover: "javascript:alert(1)" }],
  ])("recusa %s com 400", (_name, patch) => {
    const err = failure(() => parseGameInput(patch, "update"));
    expect(err?.status).toBe(400);
    expect(err?.message).toBeTruthy();
  });

  it("aceita os valores-limite e vazios", () => {
    expect(() =>
      parseGameInput(
        { completion: 0, date: null, notes: null, igdb_id: null, cover: null, themes: null, genres: [] },
        "update",
      ),
    ).not.toThrow();
    expect(() => parseGameInput({ completion: 1 }, "update")).not.toThrow();
  });

  it("corpo que não é objeto vira vazio (e falha os obrigatórios)", () => {
    expect(failure(() => parseGameInput(null, "create"))?.status).toBe(400);
    expect(failure(() => parseGameInput("texto", "create"))?.status).toBe(400);
  });
});

describe("requireText / requireId (séries)", () => {
  it("texto: tira espaços, recusa vazio e longo", () => {
    expect(requireText("  Zelda ", "Nome", 100)).toBe("Zelda");
    expect(failure(() => requireText("   ", "Nome", 100))?.status).toBe(400);
    expect(failure(() => requireText("x".repeat(101), "Nome", 100))?.status).toBe(400);
    expect(failure(() => requireText(42, "Nome", 100))?.status).toBe(400);
  });

  it("id: inteiro positivo (número ou texto numérico)", () => {
    expect(requireId(7)).toBe(7);
    expect(requireId("7")).toBe(7);
    for (const bad of [0, -1, 1.5, "7a", "", null, undefined, {}]) {
      expect(failure(() => requireId(bad))?.status).toBe(400);
    }
  });
});

describe("errors", () => {
  it("HttpError leva o status; outros erros são 500", () => {
    expect(errorStatus(new HttpError(404, "x"))).toBe(404);
    expect(errorStatus(new Error("x"))).toBe(500);
    expect(errorStatus("x")).toBe(500);
  });

  it("readJson: JSON malformado vira 400", async () => {
    const bad = new Request("http://localhost/x", { method: "POST", body: "{nope" });
    await expect(readJson(bad)).rejects.toMatchObject({ status: 400 });
    const good = new Request("http://localhost/x", { method: "POST", body: '{"a":1}' });
    expect(await readJson(good)).toEqual({ a: 1 });
  });
});
