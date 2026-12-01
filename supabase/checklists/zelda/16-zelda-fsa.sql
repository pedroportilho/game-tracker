-- Checklist: Four Swords Adventures (zelda-fsa)
-- Gerado por scripts/export-checklists.mjs (npm run checklists:export).
-- Pode rodar de novo no SQL Editor do Supabase: atualiza tudo e remove o que
-- saiu do arquivo. Depois, "Recarregar checklists" em Configurações.

begin;

insert into checklist_games (id, franchise_id, name, logo, sort, variant_of, variant_label) values
  ('zelda-fsa', 'zelda', 'Four Swords Adventures', '/checklists/zelda-fsa/logo.png', 16, null, null)
on conflict (id) do update set franchise_id = excluded.franchise_id, name = excluded.name, logo = excluded.logo, sort = excluded.sort, variant_of = excluded.variant_of, variant_label = excluded.variant_label;

insert into checklist_sections (id, game_id, name, layout, weight, sort) values
  ('zelda-fsa.quest-status', 'zelda-fsa', 'Quest Status', 'grid', 1, 1),
  ('zelda-fsa.minigames', 'zelda-fsa', 'Minigames', 'grid', 1, 2),
  ('zelda-fsa.shadow-battle', 'zelda-fsa', 'Shadow Battle', 'grid', 1, 3)
on conflict (id) do update set game_id = excluded.game_id, name = excluded.name, layout = excluded.layout, weight = excluded.weight, sort = excluded.sort;

insert into checklist_items (id, section_id, label, group_label, kind, max_value, tiers, image, sort) values
  ('zelda-fsa.quest-status.whereabouts-of-the-wind', 'zelda-fsa.quest-status', 'Whereabouts of the Wind', null, 'check', 1, null, '/checklists/zelda-fsa/whereabouts-of-the-wind.png', 1),
  ('zelda-fsa.quest-status.eastern-hyrule', 'zelda-fsa.quest-status', 'Eastern Hyrule', null, 'check', 1, null, '/checklists/zelda-fsa/eastern-hyrule.png', 2),
  ('zelda-fsa.quest-status.death-mountain', 'zelda-fsa.quest-status', 'Death Mountain', null, 'check', 1, null, '/checklists/zelda-fsa/death-mountain.png', 3),
  ('zelda-fsa.quest-status.near-the-fields', 'zelda-fsa.quest-status', 'Near the Fields', null, 'check', 1, null, '/checklists/zelda-fsa/near-the-fields.png', 4),
  ('zelda-fsa.quest-status.the-dark-world', 'zelda-fsa.quest-status', 'The Dark World', null, 'check', 1, null, '/checklists/zelda-fsa/the-dark-world.png', 5),
  ('zelda-fsa.quest-status.desert-of-doubt', 'zelda-fsa.quest-status', 'Desert of Doubt', null, 'check', 1, null, '/checklists/zelda-fsa/desert-of-doubt.png', 6),
  ('zelda-fsa.quest-status.frozen-hyrule', 'zelda-fsa.quest-status', 'Frozen Hyrule', null, 'check', 1, null, '/checklists/zelda-fsa/frozen-hyrule.png', 7),
  ('zelda-fsa.quest-status.realm-of-the-heavens', 'zelda-fsa.quest-status', 'Realm of the Heavens', null, 'check', 1, null, '/checklists/zelda-fsa/realm-of-the-heavens.png', 8),
  ('zelda-fsa.minigames.bucking-broncos', 'zelda-fsa.minigames', 'Bucking Broncos', null, 'check', 1, null, '/checklists/zelda-fsa/bucking-broncos.png', 1),
  ('zelda-fsa.minigames.cucco-wranglers', 'zelda-fsa.minigames', 'Cucco Wranglers', null, 'check', 1, null, '/checklists/zelda-fsa/cucco-wranglers.png', 2),
  ('zelda-fsa.minigames.monster-hunting', 'zelda-fsa.minigames', 'Monster Hunting', null, 'check', 1, null, '/checklists/zelda-fsa/monster-hunting.png', 3),
  ('zelda-fsa.minigames.hammer-tag', 'zelda-fsa.minigames', 'Hammer Tag', null, 'check', 1, null, '/checklists/zelda-fsa/hammer-tag.png', 4),
  ('zelda-fsa.minigames.volley-by-golley', 'zelda-fsa.minigames', 'Volley by Golley', null, 'check', 1, null, '/checklists/zelda-fsa/volley-by-golley.png', 5),
  ('zelda-fsa.minigames.mole-melee', 'zelda-fsa.minigames', 'Mole Melee', null, 'check', 1, null, '/checklists/zelda-fsa/mole-melee.png', 6),
  ('zelda-fsa.minigames.monster-hunting-returns', 'zelda-fsa.minigames', 'Monster Hunting Returns', null, 'check', 1, null, '/checklists/zelda-fsa/monster-hunting-returns.png', 7),
  ('zelda-fsa.minigames.bonus-course', 'zelda-fsa.minigames', 'Bonus Course', null, 'check', 1, null, '/checklists/zelda-fsa/bonus-course.png', 8),
  ('zelda-fsa.shadow-battle.the-field', 'zelda-fsa.shadow-battle', 'The Field', null, 'check', 1, null, '/checklists/zelda-fsa/the-field.png', 1),
  ('zelda-fsa.shadow-battle.tower-of-flames', 'zelda-fsa.shadow-battle', 'Tower of Flames', null, 'check', 1, null, '/checklists/zelda-fsa/tower-of-flames.png', 2),
  ('zelda-fsa.shadow-battle.tower-of-winds', 'zelda-fsa.shadow-battle', 'Tower of Winds', null, 'check', 1, null, '/checklists/zelda-fsa/tower-of-winds.png', 3),
  ('zelda-fsa.shadow-battle.hyrule-castle', 'zelda-fsa.shadow-battle', 'Hyrule Castle', null, 'check', 1, null, '/checklists/zelda-fsa/hyrule-castle.png', 4),
  ('zelda-fsa.shadow-battle.above-the-clouds', 'zelda-fsa.shadow-battle', 'Above the Clouds', null, 'check', 1, null, '/checklists/zelda-fsa/above-the-clouds.png', 5),
  ('zelda-fsa.shadow-battle.the-field-dark', 'zelda-fsa.shadow-battle', 'The Field (Dark)', null, 'check', 1, null, '/checklists/zelda-fsa/the-field.png', 6),
  ('zelda-fsa.shadow-battle.tower-of-flames-dark', 'zelda-fsa.shadow-battle', 'Tower of Flames (Dark)', null, 'check', 1, null, '/checklists/zelda-fsa/tower-of-flames.png', 7),
  ('zelda-fsa.shadow-battle.tower-of-winds-dark', 'zelda-fsa.shadow-battle', 'Tower of Winds (Dark)', null, 'check', 1, null, '/checklists/zelda-fsa/tower-of-winds.png', 8),
  ('zelda-fsa.shadow-battle.hyrule-castle-dark', 'zelda-fsa.shadow-battle', 'Hyrule Castle (Dark)', null, 'check', 1, null, '/checklists/zelda-fsa/hyrule-castle.png', 9),
  ('zelda-fsa.shadow-battle.above-the-clouds-dark', 'zelda-fsa.shadow-battle', 'Above the Clouds (Dark)', null, 'check', 1, null, '/checklists/zelda-fsa/above-the-clouds.png', 10)
on conflict (id) do update set section_id = excluded.section_id, label = excluded.label, group_label = excluded.group_label, kind = excluded.kind, max_value = excluded.max_value, tiers = excluded.tiers, image = excluded.image, sort = excluded.sort;

-- Remove do banco o que não está mais neste arquivo
delete from checklist_items i using checklist_sections s
  where i.section_id = s.id and s.game_id = 'zelda-fsa'
    and i.id not in ('zelda-fsa.quest-status.whereabouts-of-the-wind', 'zelda-fsa.quest-status.eastern-hyrule', 'zelda-fsa.quest-status.death-mountain', 'zelda-fsa.quest-status.near-the-fields', 'zelda-fsa.quest-status.the-dark-world', 'zelda-fsa.quest-status.desert-of-doubt', 'zelda-fsa.quest-status.frozen-hyrule', 'zelda-fsa.quest-status.realm-of-the-heavens', 'zelda-fsa.minigames.bucking-broncos', 'zelda-fsa.minigames.cucco-wranglers', 'zelda-fsa.minigames.monster-hunting', 'zelda-fsa.minigames.hammer-tag', 'zelda-fsa.minigames.volley-by-golley', 'zelda-fsa.minigames.mole-melee', 'zelda-fsa.minigames.monster-hunting-returns', 'zelda-fsa.minigames.bonus-course', 'zelda-fsa.shadow-battle.the-field', 'zelda-fsa.shadow-battle.tower-of-flames', 'zelda-fsa.shadow-battle.tower-of-winds', 'zelda-fsa.shadow-battle.hyrule-castle', 'zelda-fsa.shadow-battle.above-the-clouds', 'zelda-fsa.shadow-battle.the-field-dark', 'zelda-fsa.shadow-battle.tower-of-flames-dark', 'zelda-fsa.shadow-battle.tower-of-winds-dark', 'zelda-fsa.shadow-battle.hyrule-castle-dark', 'zelda-fsa.shadow-battle.above-the-clouds-dark');
delete from checklist_sections
  where game_id = 'zelda-fsa' and id not in ('zelda-fsa.quest-status', 'zelda-fsa.minigames', 'zelda-fsa.shadow-battle');

commit;
