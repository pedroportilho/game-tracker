import Link from "next/link";
import { PageContent, PageHeader } from "@/components/layout/Page";
import { requireUser } from "@/lib/auth";
import {
  getChecklistCatalog,
  getChecklistProgress,
} from "@/lib/checklistsData";
import {
  franchiseCompletion,
  leadVersion,
  variantGroups,
  versionLabel,
} from "@/lib/checklists";
import { ProgressBar } from "@/components/ui";
import { formatPercent } from "@/lib/constants";
import styles from "./checklists.module.css";
import { FranchiseFilter } from "./FranchiseFilter";

export const dynamic = "force-dynamic";
export const metadata = { title: "Checklists" };

export default async function ChecklistsPage({
  searchParams,
}: {
  searchParams: Promise<{ f?: string }>;
}) {
  const user = await requireUser();
  const { f } = await searchParams;

  const [catalog, progress] = await Promise.all([
    getChecklistCatalog(),
    getChecklistProgress(user.id),
  ]);

  // Versões (remakes) do mesmo jogo viram um card só
  const totalGames = catalog.reduce(
    (acc, fr) => acc + variantGroups(fr.games).length,
    0,
  );

  // ?f=<id> mostra só uma franquia; id desconhecido = mostra todas
  const active = catalog.some((fr) => fr.id === f) ? f! : null;
  const visible = active ? catalog.filter((fr) => fr.id === active) : catalog;
  const pctOf = (fr: (typeof catalog)[number]) =>
    formatPercent(franchiseCompletion(fr.games, progress));

  return (
    <PageContent>
      <PageHeader
        title="Checklists"
        subtitle={`${totalGames} ${totalGames === 1 ? "jogo" : "jogos"} em ${catalog.length} ${catalog.length === 1 ? "franquia" : "franquias"}`}
      />

      {catalog.length === 0 ? (
        <p className={styles.empty}>
          Nenhum checklist carregado ainda. Rode o schema e o seed no Supabase.
        </p>
      ) : (
        <>
          {catalog.length > 1 && (
            <FranchiseFilter
              active={active}
              options={catalog.map((fr) => ({
                id: fr.id,
                name: fr.name,
                pct: pctOf(fr),
              }))}
            />
          )}
          <div className={styles.groups}>
            {visible.map((franchise) => (
              <section key={franchise.id} className={styles.group}>
                <div className={styles.groupHead}>
                  <h2 className={styles.groupName}>{franchise.name}</h2>
                  <p className={styles.groupMeta}>
                    <span className={styles.groupPct}>{pctOf(franchise)}%</span>{" "}
                    no total
                  </p>
                </div>

                <ul className={styles.gameList}>
                  {variantGroups(franchise.games).map((group) => {
                    // O card mostra a versão mais completa e abre nela
                    const { game, completion } = leadVersion(group, progress);
                    return (
                      <li key={group.main.id}>
                        <Link
                          href={
                            active
                              ? `/checklists/${game.id}?f=${active}`
                              : `/checklists/${game.id}`
                          }
                          className={styles.gameCard}
                          title={game.name}
                        >
                          {game.logo ? (
                            <img
                              src={game.logo}
                              alt={game.name}
                              loading="lazy"
                              className={styles.gameLogo}
                            />
                          ) : (
                            <span className={styles.gameLogoEmpty}>
                              {game.name}
                            </span>
                          )}
                          <ProgressBar value={completion} />
                          {group.versions.length > 1 && (
                            <span className={styles.versions}>
                              {group.versions.map((v) => (
                                <span
                                  key={v.id}
                                  className={
                                    v.id === game.id
                                      ? styles.versionOn
                                      : undefined
                                  }
                                >
                                  {versionLabel(v)}
                                </span>
                              ))}
                            </span>
                          )}
                        </Link>
                      </li>
                    );
                  })}
                </ul>
              </section>
            ))}
          </div>
        </>
      )}
    </PageContent>
  );
}
