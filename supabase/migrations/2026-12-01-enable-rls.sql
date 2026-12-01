-- Fecha o acesso direto às tabelas pela chave "anon" (pública por natureza).
--
-- Antes: games, series e series_entries tinham políticas "Allow anon ..." que
-- liberavam SELECT, INSERT, UPDATE e DELETE para qualquer um — com a chave anon
-- dava para ler, alterar e apagar os dados de todos os usuários. As tabelas de
-- estrutura dos checklists tinham leitura pública ("read ...").
--
-- O site só acessa o banco pelo servidor, com a chave de serviço
-- (lib/supabaseAdmin.ts), que ignora o RLS e filtra por usuário no código.
-- Então nenhuma política é necessária: RLS ligado e sem políticas = as chaves
-- anon/authenticated não leem nem gravam nada nessas tabelas.
--
-- checklist_progress já estava assim (RLS sem políticas) e não muda.
-- Pode rodar de novo sem problema.

alter table public.games                enable row level security;
alter table public.series               enable row level security;
alter table public.series_entries       enable row level security;
alter table public.checklist_franchises enable row level security;
alter table public.checklist_games      enable row level security;
alter table public.checklist_sections   enable row level security;
alter table public.checklist_items      enable row level security;

drop policy if exists "Allow anon select" on public.games;
drop policy if exists "Allow anon insert" on public.games;
drop policy if exists "Allow anon update" on public.games;
drop policy if exists "Allow anon delete" on public.games;

drop policy if exists "Allow anon select" on public.series;
drop policy if exists "Allow anon insert" on public.series;
drop policy if exists "Allow anon update" on public.series;
drop policy if exists "Allow anon delete" on public.series;

drop policy if exists "Allow anon select" on public.series_entries;
drop policy if exists "Allow anon insert" on public.series_entries;
drop policy if exists "Allow anon update" on public.series_entries;
drop policy if exists "Allow anon delete" on public.series_entries;

drop policy if exists "read franchises" on public.checklist_franchises;
drop policy if exists "read games"      on public.checklist_games;
drop policy if exists "read sections"   on public.checklist_sections;
drop policy if exists "read items"      on public.checklist_items;
