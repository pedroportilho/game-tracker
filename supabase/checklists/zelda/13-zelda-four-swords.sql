-- Checklist: Four Swords (zelda-four-swords)
-- Gerado por scripts/export-checklists.mjs (npm run checklists:export).
-- Pode rodar de novo no SQL Editor do Supabase: atualiza tudo e remove o que
-- saiu do arquivo. Depois, "Recarregar checklists" em Configurações.

begin;

insert into checklist_games (id, franchise_id, name, logo, sort, variant_of, variant_label) values
  ('zelda-four-swords', 'zelda', 'Four Swords', '/checklists/zelda-four-swords/logo.png', 13, null, null)
on conflict (id) do update set franchise_id = excluded.franchise_id, name = excluded.name, logo = excluded.logo, sort = excluded.sort, variant_of = excluded.variant_of, variant_label = excluded.variant_label;

insert into checklist_sections (id, game_id, name, layout, weight, sort) values
  ('zelda-four-swords.quest-status', 'zelda-four-swords', 'Quest Status', 'grid', 1, 1),
  ('zelda-four-swords.other', 'zelda-four-swords', 'Other', 'grid', 1, 2)
on conflict (id) do update set game_id = excluded.game_id, name = excluded.name, layout = excluded.layout, weight = excluded.weight, sort = excluded.sort;

insert into checklist_items (id, section_id, label, group_label, kind, max_value, tiers, image, sort) values
  ('zelda-four-swords.quest-status.sea-of-trees-silver-key', 'zelda-four-swords.quest-status', 'Sea of Trees Silver Key', null, 'check', 1, null, '/checklists/zelda-four-swords/sea-of-trees-silver-key.png', 1),
  ('zelda-four-swords.quest-status.talus-cave-silver-key', 'zelda-four-swords.quest-status', 'Talus Cave Silver Key', null, 'check', 1, null, '/checklists/zelda-four-swords/talus-cave-silver-key.png', 2),
  ('zelda-four-swords.quest-status.death-mountain-silver-key', 'zelda-four-swords.quest-status', 'Death Mountain Silver Key', null, 'check', 1, null, '/checklists/zelda-four-swords/death-mountain-silver-key.png', 3),
  ('zelda-four-swords.quest-status.sea-of-trees-golden-key', 'zelda-four-swords.quest-status', 'Sea of Trees Golden Key', null, 'check', 1, null, '/checklists/zelda-four-swords/sea-of-trees-golden-key.png', 4),
  ('zelda-four-swords.quest-status.talus-cave-golden-key', 'zelda-four-swords.quest-status', 'Talus Cave Golden Key', null, 'check', 1, null, '/checklists/zelda-four-swords/talus-cave-golden-key.png', 5),
  ('zelda-four-swords.quest-status.death-mountain-golden-key', 'zelda-four-swords.quest-status', 'Death Mountain Golden Key', null, 'check', 1, null, '/checklists/zelda-four-swords/death-mountain-golden-key.png', 6),
  ('zelda-four-swords.quest-status.sea-of-trees-heros-key', 'zelda-four-swords.quest-status', 'Sea of Trees Hero''s Key', null, 'check', 1, null, '/checklists/zelda-four-swords/sea-of-trees-heros-key.png', 7),
  ('zelda-four-swords.quest-status.talus-cave-heros-key', 'zelda-four-swords.quest-status', 'Talus Cave Hero''s Key', null, 'check', 1, null, '/checklists/zelda-four-swords/talus-cave-heros-key.png', 8),
  ('zelda-four-swords.quest-status.death-mountain-heros-key', 'zelda-four-swords.quest-status', 'Death Mountain Hero''s Key', null, 'check', 1, null, '/checklists/zelda-four-swords/death-mountain-heros-key.png', 9),
  ('zelda-four-swords.other.learn-the-sword-beam', 'zelda-four-swords.other', 'Learn the Sword Beam', null, 'check', 1, null, '/checklists/zelda-four-swords/learn-the-sword-beam.png', 1),
  ('zelda-four-swords.other.learn-the-hurricane-spin-attack', 'zelda-four-swords.other', 'Learn the Hurricane Spin Attack', null, 'check', 1, null, '/checklists/zelda-four-swords/learn-the-hurricane-spin-attack.png', 2)
on conflict (id) do update set section_id = excluded.section_id, label = excluded.label, group_label = excluded.group_label, kind = excluded.kind, max_value = excluded.max_value, tiers = excluded.tiers, image = excluded.image, sort = excluded.sort;

-- Remove do banco o que não está mais neste arquivo
delete from checklist_items i using checklist_sections s
  where i.section_id = s.id and s.game_id = 'zelda-four-swords'
    and i.id not in ('zelda-four-swords.quest-status.sea-of-trees-silver-key', 'zelda-four-swords.quest-status.talus-cave-silver-key', 'zelda-four-swords.quest-status.death-mountain-silver-key', 'zelda-four-swords.quest-status.sea-of-trees-golden-key', 'zelda-four-swords.quest-status.talus-cave-golden-key', 'zelda-four-swords.quest-status.death-mountain-golden-key', 'zelda-four-swords.quest-status.sea-of-trees-heros-key', 'zelda-four-swords.quest-status.talus-cave-heros-key', 'zelda-four-swords.quest-status.death-mountain-heros-key', 'zelda-four-swords.other.learn-the-sword-beam', 'zelda-four-swords.other.learn-the-hurricane-spin-attack');
delete from checklist_sections
  where game_id = 'zelda-four-swords' and id not in ('zelda-four-swords.quest-status', 'zelda-four-swords.other');

commit;
