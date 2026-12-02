import { NextResponse } from "next/server";
import { getUserFromRequest } from "@/lib/auth";
import { errorStatus, errorText, readJson } from "@/lib/errors";
import { setChecklistProgress } from "@/lib/checklistsData";

// PATCH { itemId: string, value: number } → { value }
export async function PATCH(req: Request) {
  const user = await getUserFromRequest(req);
  if (!user)
    return NextResponse.json({ error: "Unauthorized" }, { status: 401 });

  try {
    const { itemId, value } = ((await readJson(req)) ?? {}) as { itemId?: unknown; value?: unknown };
    if (typeof itemId !== "string" || typeof value !== "number") {
      return NextResponse.json({ error: "Invalid body" }, { status: 400 });
    }
    const saved = await setChecklistProgress(user.id, itemId, value);
    // savedAt (horário do servidor): a página compara com a hora em que foi
    // gerada para saber se a cópia guardada pelo navegador já está velha
    return NextResponse.json({ value: saved, savedAt: Date.now() });
  } catch (e) {
    const status =
      errorStatus(e) !== 500
        ? errorStatus(e)
        : /Invalid|exceeds|not found/i.test(errorText(e))
          ? 400
          : 500;
    return NextResponse.json({ error: errorText(e) }, { status });
  }
}
