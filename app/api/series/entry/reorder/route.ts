import { NextResponse } from "next/server";
import { getUserFromRequest } from "@/lib/auth";
import { errorStatus, errorText, readJson } from "@/lib/errors";
import { updateEntriesOrder } from "@/lib/seriesData";

export async function PATCH(req: Request) {
  const user = await getUserFromRequest(req);

  if (!user) {
    return NextResponse.json({ error: "Unauthorized" }, { status: 401 });
  }

  try {
    const { entries } = ((await readJson(req)) ?? {}) as { entries?: unknown };

    if (
      !Array.isArray(entries) ||
      entries.length > 500 ||
      !entries.every((entry) => Number.isInteger(entry?.id))
    ) {
      return NextResponse.json({ error: "Entradas inválidas." }, { status: 400 });
    }

    await updateEntriesOrder(entries, user.id);

    return NextResponse.json({ success: true });
  } catch (e) {
    return NextResponse.json({ error: errorText(e) }, { status: errorStatus(e) });
  }
}
