-- Franquias dos checklists — rode antes dos jogos
-- Gerado por scripts/export-checklists.mjs (npm run checklists:export).
-- Pode rodar de novo no SQL Editor do Supabase: atualiza tudo e remove o que
-- saiu do arquivo. Depois, "Recarregar checklists" em Configurações.

insert into checklist_franchises (id, name, sort) values
  ('zelda', 'The Legend of Zelda', 1),
  ('metroid', 'Metroid', 2)
on conflict (id) do update set name = excluded.name, sort = excluded.sort;
