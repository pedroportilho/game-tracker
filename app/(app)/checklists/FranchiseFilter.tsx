"use client";

import Link from "next/link";
import { useRouter } from "next/navigation";
import styles from "./checklists.module.css";

type Option = { id: string; name: string; pct: string };

/** Filtro de franquia da lista de checklists. O estado fica na URL (?f=id). */
export function FranchiseFilter({
  options,
  active,
}: {
  options: Option[];
  active: string | null;
}) {
  const router = useRouter();
  const href = (id: string | null) => (id ? `/checklists?f=${id}` : "/checklists");

  return (
    <div className={styles.filter}>
      {/* Celular: lista suspensa (uma linha só); desktop: pílulas */}
      <select
        className={styles.tabSelect}
        value={active ?? ""}
        onChange={(e) => router.push(href(e.target.value || null))}
        aria-label="Filtrar por franquia"
      >
        <option value="">Todas as franquias</option>
        {options.map((o) => (
          <option key={o.id} value={o.id}>
            {o.name} · {o.pct}%
          </option>
        ))}
      </select>

      <nav className={styles.tabs} aria-label="Filtrar por franquia">
        <Link
          href={href(null)}
          className={`${styles.tab} ${active === null ? styles.tabActive : ""}`}
          aria-current={active === null ? "page" : undefined}
        >
          Todas
        </Link>
        {options.map((o) => (
          <Link
            key={o.id}
            href={href(o.id)}
            className={`${styles.tab} ${active === o.id ? styles.tabActive : ""}`}
            aria-current={active === o.id ? "page" : undefined}
          >
            {o.name}
            <span className={styles.tabPct}>{o.pct}%</span>
          </Link>
        ))}
      </nav>
    </div>
  );
}
