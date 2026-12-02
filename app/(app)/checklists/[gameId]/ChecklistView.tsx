"use client";

import { Fragment, useEffect, useRef, useState, type CSSProperties } from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import {
  blockCompletion,
  countedSections,
  gameCompletion,
  isExtraSection,
  groupSections,
  sectionCompletion,
  sectionTotals,
  splitLabelTag,
  stateLabel,
  toMatrix,
  toOverlayMatrix,
  valueOf,
  withNewerSaves,
  type ChecklistGame,
  type ChecklistItem,
  type ChecklistSection,
  type LocalSave,
  type Progress,
  type SectionBlock,
} from "@/lib/checklists";
import { api, errorText } from "@/lib/api";
import { ProgressBar } from "@/components/ui";
import { formatPercent } from "@/lib/constants";
import { showError } from "@/components/ui/Toaster";
import styles from "../checklists.module.css";

/** Uma versão do jogo (remake/remaster) nas abas do topo. */
export type Version = {
  id: string;
  label: string;
  href: string;
  /** null = a versão aberta (o % vem do progresso ao vivo) */
  completion: number | null;
};

type Props = {
  game: ChecklistGame;
  initialProgress: Progress;
  /** Hora (do servidor, ms) em que a página foi gerada — ver withNewerSaves */
  renderedAt: number;
  versions?: Version[];
};

// ─── Gravações desta aba do navegador ────────────────────────────────────────
// Ficam fora do componente para sobreviver à troca de página. Ao voltar com o
// botão Voltar, o Next mostra a página guardada (com o progresso velho); estas
// gravações, mais novas que ela, são aplicadas por cima.
const localSaves = new Map<string, LocalSave>();

// Depois de gravar, pede ao servidor a página atual de novo (uma vez, alguns
// segundos após o último clique). Isso também descarta as cópias guardadas das
// outras páginas, como a lista de checklists com as porcentagens velhas.
const REFRESH_DELAY_MS = 2500;
let refreshTimer: ReturnType<typeof setTimeout> | undefined;
function scheduleRefresh(refresh: () => void) {
  clearTimeout(refreshTimer);
  refreshTimer = setTimeout(refresh, REFRESH_DELAY_MS);
}

/** Próximo valor ao clicar no item: check alterna, tier cicla, count soma 1. */
function nextValue(item: ChecklistItem, value: number): number {
  if (item.kind === "check") return value ? 0 : 1;
  if (item.kind === "tier") return value >= item.max_value ? 0 : value + 1;
  return Math.min(value + 1, item.max_value);
}

export function ChecklistView({ game, initialProgress, renderedAt, versions = [] }: Props) {
  const router = useRouter();
  // Progresso do servidor + o que esta aba gravou depois que a página foi gerada
  const [start] = useState(() =>
    withNewerSaves(initialProgress, localSaves, renderedAt, game.id),
  );
  const [progress, setProgress] = useState<Progress>(start);

  // Fila de gravação por item. Antes cada clique disparava um PATCH em
  // paralelo; com cliques rápidos (ex.: "+" várias vezes) as requisições
  // chegavam ao banco fora de ordem e um valor antigo sobrescrevia o novo.
  // Agora há no máximo uma requisição por item em voo; cliques durante ela só
  // atualizam o valor desejado, que é enviado assim que a anterior termina.
  const confirmed = useRef<Progress>({ ...start }); // último valor salvo
  const pending = useRef(new Map<string, number>()); // valor ainda não enviado
  const sending = useRef(new Set<string>()); // itens com requisição em voo

  // Dados novos do servidor (depois do refresh): passam a valer, menos os
  // itens com clique ainda não salvo, que mantêm o valor da tela.
  const lastServer = useRef(initialProgress);
  useEffect(() => {
    if (lastServer.current === initialProgress) return; // montagem inicial
    lastServer.current = initialProgress;
    const fresh = withNewerSaves(initialProgress, localSaves, renderedAt, game.id);
    confirmed.current = { ...fresh };
    setProgress((shown) => {
      const next = { ...fresh };
      for (const id of [...pending.current.keys(), ...sending.current]) next[id] = shown[id] ?? 0;
      return next;
    });
  }, [initialProgress, renderedAt, game.id]);

  async function flush(itemId: string) {
    if (sending.current.has(itemId)) return; // o laço em andamento envia
    sending.current.add(itemId);

    try {
      while (pending.current.has(itemId)) {
        const value = pending.current.get(itemId)!;
        pending.current.delete(itemId);

        const res = await api<{ value: number; savedAt?: number }>("/api/checklists/progress", {
          method: "PATCH",
          body: { itemId, value },
          keepalive: true, // não perde o último clique se a aba fechar
          errorMessage: "Não foi possível salvar — a alteração foi desfeita.",
        });
        confirmed.current[itemId] = value;
        localSaves.set(itemId, { value, at: res?.savedAt ?? Date.now() });
      }
      scheduleRefresh(() => router.refresh());
    } catch (e) {
      // Volta ao último valor que o servidor realmente gravou.
      pending.current.delete(itemId);
      setProgress((p) => ({ ...p, [itemId]: confirmed.current[itemId] ?? 0 }));
      showError(errorText(e));
    } finally {
      sending.current.delete(itemId);
    }
  }

  // Atualiza na hora e agenda a gravação no servidor.
  function setValue(item: ChecklistItem, value: number) {
    const next = Math.max(0, Math.min(value, item.max_value));
    if (next === valueOf(progress, item)) return;

    setProgress((p) => ({ ...p, [item.id]: next }));
    pending.current.set(item.id, next);
    void flush(item.id);
  }

  const overall = gameCompletion(game, progress);

  return (
    <>
      <header className={styles.hero}>
        <div>
          <p className={styles.eyebrow}>Checklist</p>
          {/* A lista de checklists já destaca os logos; aqui o nome completo */}
          <h1 className={styles.title}>{game.name}</h1>
        </div>

        <div className={styles.heroStat}>
          <span
            className={`${styles.heroPct} ${overall >= 1 ? styles.heroPctDone : ""}`}
          >
            {formatPercent(overall)}%
          </span>
          <ProgressBar value={overall} showLabel={false} />
        </div>
      </header>

      {versions.length > 1 && (
        <nav className={styles.versionTabs} aria-label="Versões do jogo">
          {versions.map((v) => {
            const on = v.id === game.id;
            return (
              <Link
                key={v.id}
                href={v.href}
                replace
                className={`${styles.tab} ${on ? styles.tabActive : ""}`}
                aria-current={on ? "page" : undefined}
              >
                {v.label}
                <span className={styles.tabPct}>
                  {formatPercent(on ? overall : (v.completion ?? 0))}%
                </span>
              </Link>
            );
          })}
        </nav>
      )}

      <div className={styles.sections}>
        {groupSections(game.sections).map((block) =>
          block.kind === "tabs" ? (
            <TabbedSection
              key={block.id}
              block={block}
              progress={progress}
              onSet={setValue}
            />
          ) : block.kind === "overlay" ? (
            <OverlaySection
              key={block.id}
              block={block}
              progress={progress}
              onSet={setValue}
            />
          ) : (
            <Section
              key={block.section.id}
              section={block.section}
              progress={progress}
              onSet={setValue}
            />
          ),
        )}
      </div>
    </>
  );
}

type OnSet = (item: ChecklistItem, value: number) => void;

// ─── Seção ───────────────────────────────────────────────────────────────────
function Section({
  section,
  progress,
  onSet,
}: {
  section: ChecklistSection;
  progress: Progress;
  onSet: OnSet;
}) {
  const { got, total } = sectionTotals(section, progress);

  return (
    <section className={styles.section}>
      <SectionHead
        name={section.name}
        got={got}
        total={total}
        completion={sectionCompletion(section, progress)}
        extra={isExtraSection(section)}
      />
      <SectionBody section={section} progress={progress} onSet={onSet} />
    </section>
  );
}

function SectionHead({
  name,
  got,
  total,
  completion,
  extra = false,
}: {
  name: string;
  got: number;
  total: number;
  completion: number;
  extra?: boolean;
}) {
  return (
    <div className={styles.sectionHead}>
      <h2 className={styles.sectionName}>{name}</h2>
      {extra && <ExtraBadge />}
      <span className={styles.sectionCount}>
        {got}/{total}
      </span>
      <span
        className={`${styles.sectionPct} ${completion >= 1 ? styles.sectionPctDone : ""}`}
      >
        {formatPercent(completion)}%
      </span>
    </div>
  );
}

/** Marca de seção que não conta para o 100% (DLC, Amiibo…). */
function ExtraBadge() {
  return (
    <span className={styles.extraBadge} title="Não conta para o 100% do jogo">
      Extra
    </span>
  );
}

// ─── Seção com abas ("Figurines › Hall A", "Figurines › Hall B"…) ────────────
// Um cabeçalho com o total do grupo e uma aba por subseção; só a aba aberta
// aparece, para os itens das outras não ocuparem a página.
function TabbedSection({
  block,
  progress,
  onSet,
}: {
  block: Extract<SectionBlock, { kind: "tabs" }>;
  progress: Progress;
  onSet: OnSet;
}) {
  const [active, setActive] = useState(0);
  const sections = block.parts.map((t) => t.section);
  // O cabeçalho do grupo soma só o que conta para o 100% (sem as abas extras)
  const counted = countedSections(sections);
  const totals = counted.map((s) => sectionTotals(s, progress));
  const current = block.parts[Math.min(active, block.parts.length - 1)];
  const currentExtra =
    isExtraSection(current.section) && counted.length < sections.length;

  return (
    <section className={styles.section}>
      <SectionHead
        name={block.title}
        got={totals.reduce((n, t) => n + t.got, 0)}
        total={totals.reduce((n, t) => n + t.total, 0)}
        completion={blockCompletion(sections, progress)}
        extra={counted.length === sections.length && sections.every(isExtraSection)}
      />

      {/* Celular: lista suspensa (uma linha só); desktop: pílulas */}
      <select
        className={styles.tabSelect}
        value={block.parts.indexOf(current)}
        onChange={(e) => setActive(Number(e.target.value))}
        aria-label={`${block.title}: escolher parte`}
      >
        {block.parts.map((tab, i) => (
          <option key={tab.section.id} value={i}>
            {tab.label}
            {isExtraSection(tab.section) ? " (extra)" : ""} ·{" "}
            {formatPercent(sectionCompletion(tab.section, progress))}%
          </option>
        ))}
      </select>

      <div className={styles.tabs} role="tablist" aria-label={block.title}>
        {block.parts.map((tab, i) => {
          const c = sectionCompletion(tab.section, progress);
          const selected = tab === current;
          return (
            <button
              key={tab.section.id}
              type="button"
              role="tab"
              id={`tab-${tab.section.id}`}
              aria-selected={selected}
              aria-controls={`panel-${tab.section.id}`}
              className={`${styles.tab} ${selected ? styles.tabActive : ""} ${isExtraSection(tab.section) ? styles.tabExtra : ""}`}
              onClick={() => setActive(i)}
              title={isExtraSection(tab.section) ? "Extra: não conta para o 100% do jogo" : undefined}
            >
              {tab.label}
              <span className={`${styles.tabPct} ${c >= 1 ? styles.sectionPctDone : ""}`}>
                {formatPercent(c)}%
              </span>
            </button>
          );
        })}
      </div>

      <div
        role="tabpanel"
        id={`panel-${current.section.id}`}
        aria-labelledby={`tab-${current.section.id}`}
      >
        {currentExtra && (
          <p className={styles.extraNote}>
            <ExtraBadge /> Esta aba não conta para o 100% do jogo.
          </p>
        )}
        <SectionBody section={current.section} progress={progress} onSet={onSet} />
      </div>
    </section>
  );
}

// ─── Grades sobrepostas ("Mapping + Charted Map", "Mapping + Salvaged …") ──
// Uma grade só; cada célula tem um check por camada. Cada camada tem cor e
// formato próprios (não só cor), explicados na legenda.
const LAYER_STYLES = [
  { color: "var(--accent)", shape: "square" },
  { color: "var(--yellow)", shape: "circle" },
  { color: "var(--sky)", shape: "diamond" },
  { color: "var(--pink)", shape: "square" },
] as const;

function layerStyle(i: number) {
  return LAYER_STYLES[i % LAYER_STYLES.length];
}

function OverlaySection({
  block,
  progress,
  onSet,
}: {
  block: Extract<SectionBlock, { kind: "overlay" }>;
  progress: Progress;
  onSet: OnSet;
}) {
  const sections = block.parts.map((p) => p.section);
  const totals = sections.map((s) => sectionTotals(s, progress));
  const { columns, rows } = toOverlayMatrix(block.parts);

  return (
    <section className={styles.section}>
      <SectionHead
        name={block.title}
        got={totals.reduce((n, t) => n + t.got, 0)}
        total={totals.reduce((n, t) => n + t.total, 0)}
        completion={blockCompletion(sections, progress)}
      />

      <ul className={styles.legend}>
        {block.parts.map((part, i) => {
          const c = sectionCompletion(part.section, progress);
          return (
            <li key={part.section.id} className={styles.legendItem}>
              <LayerMark index={i} on />
              {part.label}
              <span className={`${styles.tabPct} ${c >= 1 ? styles.sectionPctDone : ""}`}>
                {totals[i].got}/{totals[i].total}
              </span>
            </li>
          );
        })}
      </ul>

      <div className={styles.matrixWrap}>
        <table className={styles.matrix}>
          <thead>
            <tr>
              <th />
              {columns.map((col) => (
                <th key={col.label} className={styles.matrixCol}>
                  {col.label}
                </th>
              ))}
            </tr>
          </thead>
          <tbody>
            {rows.map((row) => (
              <tr key={row.group}>
                <th scope="row" className={styles.matrixRow}>
                  {row.group}
                </th>
                {row.cells.map((layers, ci) => (
                  <td key={columns[ci].label}>
                    <span className={styles.layerCell}>
                      {layers.map((item, li) => {
                        if (!item) {
                          return <span key={li} className={styles.layerNa} aria-hidden />;
                        }
                        const on = valueOf(progress, item) > 0;
                        const label = `${columns[ci].label}${row.group} — ${block.parts[li].label}`;
                        return (
                          <button
                            key={item.id}
                            type="button"
                            className={styles.layerBtn}
                            onClick={() => onSet(item, on ? 0 : 1)}
                            aria-pressed={on}
                            aria-label={label}
                            title={label}
                          >
                            <LayerMark index={li} on={on} />
                          </button>
                        );
                      })}
                    </span>
                  </td>
                ))}
              </tr>
            ))}
          </tbody>
        </table>
      </div>
    </section>
  );
}

/** Marcador de uma camada: cheio quando marcado, só o contorno quando não. */
function LayerMark({ index, on }: { index: number; on: boolean }) {
  const { color, shape } = layerStyle(index);
  return (
    <span
      className={`${styles.layerMark} ${styles[shape]} ${on ? styles.layerOn : ""}`}
      style={{ "--layer": color } as CSSProperties}
    />
  );
}

// ─── Itens de uma seção, no layout dela ──────────────────────────────────────
function SectionBody({
  section,
  progress,
  onSet,
}: {
  section: ChecklistSection;
  progress: Progress;
  onSet: OnSet;
}) {
  if (section.layout === "matrix") {
    return <Matrix section={section} progress={progress} onSet={onSet} />;
  }
  if (section.layout === "list") {
    return (
      // Lista longa vira colunas no desktop (curta fica numa coluna só)
      <ul
        className={`${styles.list} ${section.items.length >= LIST_COLUMNS_MIN ? styles.listCols : ""}`}
      >
        {section.items.map((item) => (
          <li key={item.id}>
            <ListRow item={item} progress={progress} onSet={onSet} />
          </li>
        ))}
      </ul>
    );
  }
  return (
    <ul className={styles.grid}>
      {section.items.map((item, i) => (
        <Fragment key={item.id}>
          {/* group_label muda de um item para o seguinte → "·" entre eles
              (ex.: o item especial de fim de jogo depois dos upgrades) */}
          {i > 0 && (item.group_label ?? null) !== (section.items[i - 1].group_label ?? null) && (
            <li className={styles.gridSep} aria-hidden>
              ·
            </li>
          )}
          <li>
            <Tile item={item} progress={progress} onSet={onSet} />
          </li>
        </Fragment>
      ))}
    </ul>
  );
}

type ItemProps = {
  item: ChecklistItem;
  progress: Progress;
  onSet: OnSet;
};

// ─── Grid: ícone que acende ──────────────────────────────────────────────────
function Tile({ item, progress, onSet }: ItemProps) {
  const value = valueOf(progress, item);
  const on = value > 0;
  const done = value >= item.max_value;
  const state = stateLabel(item, value);

  return (
    <div
      className={`${styles.tile} ${on ? styles.tileOn : ""} ${done ? styles.tileDone : ""}`}
    >
      <button
        type="button"
        className={styles.tileBtn}
        onClick={() => onSet(item, nextValue(item, value))}
        aria-pressed={on}
        aria-label={item.label}
        title={item.label}
      >
        {item.image ? (
          <img
            src={item.image}
            alt=""
            loading="lazy"
            className={styles.tileImg}
            draggable={false}
          />
        ) : (
          <span className={styles.tileFallback}>{item.label.slice(0, 2)}</span>
        )}
      </button>

      <span className={styles.tileLabel}>{item.label}</span>

      {item.kind === "tier" && item.max_value <= 4 && (
        <>
          <span className={styles.tileState}>{state}</span>
          <span className={styles.pips}>
            {Array.from({ length: item.max_value }, (_, i) => i + 1).map(
              (level) => (
                <button
                  key={level}
                  type="button"
                  className={`${styles.pip} ${level <= value ? styles.pipOn : ""}`}
                  onClick={() => onSet(item, level === value ? level - 1 : level)}
                  aria-label={`${item.label}: ${item.tiers?.[level - 1] ?? level}`}
                  title={item.tiers?.[level - 1]}
                />
              ),
            )}
          </span>
        </>
      )}

      {(item.kind === "count" || (item.kind === "tier" && item.max_value > 4)) && (
        <span className={styles.stepper}>
          <button
            type="button"
            className={styles.step}
            onClick={() => onSet(item, value - 1)}
            disabled={value === 0}
            aria-label={`Remover um: ${item.label}`}
          >
            −
          </button>
          <span className={styles.tileState}>{state ?? "—"}</span>
          <button
            type="button"
            className={styles.step}
            onClick={() => onSet(item, value + 1)}
            disabled={done}
            aria-label={`Adicionar um: ${item.label}`}
          >
            +
          </button>
        </span>
      )}
    </div>
  );
}

// ─── List: linhas de texto ───────────────────────────────────────────────────
const LIST_COLUMNS_MIN = 10;

function ListRow({ item, progress, onSet }: ItemProps) {
  const value = valueOf(progress, item);
  // "(The Champions' Ballad)", "(Amiibo)"… no fim do nome viram uma etiqueta
  const { text, tag } = splitLabelTag(item.label);
  const on = value > 0;
  const state = item.kind === "check" ? null : stateLabel(item, value);

  return (
    <button
      type="button"
      className={`${styles.listRow} ${on ? styles.listRowOn : ""}`}
      onClick={() => onSet(item, nextValue(item, value))}
      aria-pressed={on}
    >
      {item.image ? (
        <img src={item.image} alt="" loading="lazy" className={styles.listImg} />
      ) : (
        <span className={`${styles.dot} ${on ? styles.dotOn : ""}`} />
      )}
      <span className={styles.listLabel}>
        {text}
        {tag && <span className={styles.listTag}>{tag}</span>}
      </span>
      {state && <span className={styles.listState}>{state}</span>}
    </button>
  );
}

// ─── Matrix: linhas × colunas (dungeons) ─────────────────────────────────────
function Matrix({
  section,
  progress,
  onSet,
}: {
  section: ChecklistSection;
  progress: Progress;
  onSet: (item: ChecklistItem, value: number) => void;
}) {
  const { columns, rows } = toMatrix(section);

  return (
    <div className={styles.matrixWrap}>
      <table className={styles.matrix}>
        <thead>
          <tr>
            <th />
            {columns.map((col) => (
              <th key={col.label} className={styles.matrixCol}>
                {col.image && (
                  <img
                    src={col.image}
                    alt=""
                    loading="lazy"
                    className={styles.matrixColImg}
                  />
                )}
                {col.label}
              </th>
            ))}
          </tr>
        </thead>
        <tbody>
          {rows.map((row) => (
            <tr key={row.group}>
              <th scope="row" className={styles.matrixRow}>
                {row.group}
              </th>
              {row.cells.map((item, i) => {
                if (!item) {
                  return (
                    <td key={columns[i].label} className={styles.cellNa}>
                      —
                    </td>
                  );
                }
                const on = valueOf(progress, item) > 0;
                return (
                  <td key={item.id}>
                    <button
                      type="button"
                      className={`${styles.cellBtn} ${on ? styles.cellOn : ""}`}
                      onClick={() => onSet(item, on ? 0 : 1)}
                      aria-pressed={on}
                      aria-label={`${row.group} — ${item.label}`}
                      title={`${row.group} — ${item.label}`}
                    >
                      {item.image ? (
                        <img src={item.image} alt="" draggable={false} />
                      ) : (
                        <span className={`${styles.dot} ${on ? styles.dotOn : ""}`} />
                      )}
                    </button>
                  </td>
                );
              })}
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
}
