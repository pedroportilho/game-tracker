// lib/errors.ts
// Usado no servidor (rotas) e no navegador.

/** Mensagem de um erro capturado em catch (que no TS é `unknown`). */
export function errorText(err: unknown, fallback = "Algo deu errado.") {
  return err instanceof Error ? err.message : fallback;
}

/**
 * Erro com status HTTP: a rota responde com esse status (400 dado inválido,
 * 404 não encontrado…) em vez de 500. A mensagem vai para o usuário.
 */
export class HttpError extends Error {
  constructor(
    public readonly status: number,
    message: string,
  ) {
    super(message);
    this.name = "HttpError";
  }
}

/** Corpo JSON de uma requisição (rotas); JSON malformado vira 400, não 500. */
export async function readJson(req: Request): Promise<unknown> {
  try {
    return await req.json();
  } catch {
    throw new HttpError(400, "Corpo da requisição inválido.");
  }
}

/** Status HTTP de um erro capturado: o do HttpError, ou 500. */
export function errorStatus(err: unknown): number {
  return err instanceof HttpError ? err.status : 500;
}
