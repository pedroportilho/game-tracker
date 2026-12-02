import { cache } from "react";
import { PageContent } from "@/components/layout/Page";
import Link from "next/link";
import { notFound } from "next/navigation";
import { ArrowLeft } from "lucide-react";
import { requireUser } from "@/lib/auth";
import {
  getChecklistCatalog,
  getChecklistGame,
  getChecklistProgress,
} from "@/lib/checklistsData";
import {
  gameCompletion,
  variantGroups,
  versionLabel,
} from "@/lib/checklists";
import styles from "../checklists.module.css";
import { ChecklistView, type Version } from "./ChecklistView";

export const dynamic = "force-dynamic";

// Usado pelo título da aba e pela página: cache() faz uma busca só
const loadGame = cache(getChecklistGame);

export async function generateMetadata({
  params,
}: {
  params: Promise<{ gameId: string }>;
}) {
  const { gameId } = await params;
  const game = await loadGame(gameId);
  return { title: game ? `Checklist: ${game.name}` : "Checklist" };
}

export default async function ChecklistGamePage({
  params,
  searchParams,
}: {
  params: Promise<{ gameId: string }>;
  searchParams: Promise<{ f?: string }>;
}) {
  const { gameId } = await params;
  // Veio da lista filtrada: o "voltar" mantém o filtro
  const { f } = await searchParams;

  const user = await requireUser();
  // Hora em que esta página foi gerada, ANTES de ler o progresso do banco:
  // gravações feitas depois disso não estão nela (ver withNewerSaves)
  const renderedAt = Date.now();

  // O jogo completo (com itens) e o catálogo enxuto (para achar as versões)
  // vêm do cache e não dependem um do outro: busca junto
  const [game, catalog] = await Promise.all([
    loadGame(gameId),
    getChecklistCatalog(),
  ]);
  if (!game) notFound();

  // Outras versões do mesmo jogo (remakes) viram abas no topo
  const group = variantGroups(
    catalog.find((fr) => fr.id === game.franchise_id)?.games ?? [],
  ).find((gr) => gr.versions.some((v) => v.id === game.id));
  const others = (group?.versions ?? []).filter((v) => v.id !== game.id);

  // Progresso deste jogo e das outras versões numa consulta só
  const progress = await getChecklistProgress(user.id, [
    game.id,
    ...others.map((v) => v.id),
  ]);
  const query = f ? `?f=${encodeURIComponent(f)}` : "";
  const versions: Version[] =
    others.length === 0
      ? []
      : group!.versions.map((v) => {
          const open = v.id === game.id;
          return {
            id: v.id,
            label: versionLabel(v),
            href: `/checklists/${v.id}${query}`,
            // a versão aberta usa o progresso ao vivo, no ChecklistView
            completion: open ? null : gameCompletion(v, progress),
          };
        });

  return (
    <PageContent>
      <Link
        href={f ? `/checklists?f=${encodeURIComponent(f)}` : "/checklists"}
        className={styles.back}
      >
        <ArrowLeft className={styles.iconSm} />
        Checklists
      </Link>

      <ChecklistView
        game={game}
        initialProgress={progress}
        renderedAt={renderedAt}
        versions={versions}
      />
    </PageContent>
  );
}
