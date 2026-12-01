import { NextResponse } from "next/server";
import { getUserFromRequest } from "@/lib/auth";
import { HttpError, errorStatus, errorText, readJson } from "@/lib/errors";
import {
  addSeriesEntry,
  requireId,
  requireText,
  toggleSeriesEntry,
} from "@/lib/seriesData";

type Body = { id?: unknown; completed?: unknown; seriesId?: unknown; title?: unknown } | null;

export async function PATCH(req: Request) {
  const user = await getUserFromRequest(req);
  if (!user)
    return NextResponse.json({ error: "Unauthorized" }, { status: 401 });

  try {
    const body = (await readJson(req)) as Body;
    const id = requireId(body?.id, "Entrada");
    if (typeof body?.completed !== "boolean") {
      throw new HttpError(400, "Concluída deve ser sim ou não.");
    }
    await toggleSeriesEntry(id, body.completed, user.id);
    return new NextResponse(null, { status: 204 });
  } catch (e) {
    return NextResponse.json({ error: errorText(e) }, { status: errorStatus(e) });
  }
}

export async function POST(req: Request) {
  const user = await getUserFromRequest(req);
  if (!user)
    return NextResponse.json({ error: "Unauthorized" }, { status: 401 });

  try {
    const body = (await readJson(req)) as Body;
    const seriesId = requireId(body?.seriesId, "Série");
    const title = requireText(body?.title, "Título", 200);
    const entry = await addSeriesEntry(seriesId, title, user.id);
    return NextResponse.json(entry, { status: 201 });
  } catch (e) {
    return NextResponse.json({ error: errorText(e) }, { status: errorStatus(e) });
  }
}
