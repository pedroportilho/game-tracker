import { NextResponse } from "next/server";
import { getUserFromRequest } from "@/lib/auth";
import { errorStatus, errorText, readJson } from "@/lib/errors";
import { createSeries, requireText } from "@/lib/seriesData";

export async function POST(req: Request) {
  const user = await getUserFromRequest(req);
  if (!user)
    return NextResponse.json({ error: "Unauthorized" }, { status: 401 });

  try {
    const body = (await readJson(req)) as { name?: unknown } | null;
    const name = requireText(body?.name, "Nome da série", 100);
    const s = await createSeries(name, user.id);
    return NextResponse.json(s, { status: 201 });
  } catch (e) {
    return NextResponse.json({ error: errorText(e) }, { status: errorStatus(e) });
  }
}
