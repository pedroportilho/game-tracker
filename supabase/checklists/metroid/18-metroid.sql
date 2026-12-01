-- Checklist: Metroid (metroid)
-- Gerado por scripts/export-checklists.mjs (npm run checklists:export).
-- Pode rodar de novo no SQL Editor do Supabase: atualiza tudo e remove o que
-- saiu do arquivo. Depois, "Recarregar checklists" em Configurações.

begin;

insert into checklist_games (id, franchise_id, name, logo, sort, variant_of, variant_label) values
  ('metroid', 'metroid', 'Metroid', '/checklists/metroid/logo.png', 18, null, null)
on conflict (id) do update set franchise_id = excluded.franchise_id, name = excluded.name, logo = excluded.logo, sort = excluded.sort, variant_of = excluded.variant_of, variant_label = excluded.variant_label;

insert into checklist_sections (id, game_id, name, layout, weight, sort) values
  ('metroid.upgrades', 'metroid', 'Upgrades', 'grid', 8, 1),
  ('metroid.energy-tanks', 'metroid', 'Energy Tanks', 'grid', 8, 2),
  ('metroid.missile-expansions', 'metroid', 'Missile Expansions', 'grid', 21, 3)
on conflict (id) do update set game_id = excluded.game_id, name = excluded.name, layout = excluded.layout, weight = excluded.weight, sort = excluded.sort;

insert into checklist_items (id, section_id, label, group_label, kind, max_value, tiers, image, sort) values
  ('metroid.upgrades.maru-mari-morph-ball', 'metroid.upgrades', 'Maru Mari (Morph Ball)', null, 'check', 1, null, '/checklists/metroid/maru-mari.png', 1),
  ('metroid.upgrades.bombs', 'metroid.upgrades', 'Bombs', null, 'check', 1, null, '/checklists/metroid/bombs.png', 2),
  ('metroid.upgrades.long-beam', 'metroid.upgrades', 'Long Beam', null, 'check', 1, null, '/checklists/metroid/long-beam.png', 3),
  ('metroid.upgrades.ice-beam', 'metroid.upgrades', 'Ice Beam', null, 'check', 1, null, '/checklists/metroid/ice-beam.png', 4),
  ('metroid.upgrades.wave-beam', 'metroid.upgrades', 'Wave Beam', null, 'check', 1, null, '/checklists/metroid/wave-beam.png', 5),
  ('metroid.upgrades.varia-suit', 'metroid.upgrades', 'Varia Suit', null, 'check', 1, null, '/checklists/metroid/varia.png', 6),
  ('metroid.upgrades.high-jump-boots', 'metroid.upgrades', 'High Jump Boots', null, 'check', 1, null, '/checklists/metroid/high-jump-boots.png', 7),
  ('metroid.upgrades.screw-attack', 'metroid.upgrades', 'Screw Attack', null, 'check', 1, null, '/checklists/metroid/screw-attack.png', 8),
  ('metroid.energy-tanks.brinstar', 'metroid.energy-tanks', 'Brinstar', null, 'count', 3, null, '/checklists/metroid/energy-tank.png', 1),
  ('metroid.energy-tanks.norfair', 'metroid.energy-tanks', 'Norfair', null, 'count', 1, null, '/checklists/metroid/energy-tank.png', 2),
  ('metroid.energy-tanks.kraids-lair', 'metroid.energy-tanks', 'Kraid''s Lair', null, 'count', 2, null, '/checklists/metroid/energy-tank.png', 3),
  ('metroid.energy-tanks.ridleys-lair', 'metroid.energy-tanks', 'Ridley''s Lair', null, 'count', 2, null, '/checklists/metroid/energy-tank.png', 4),
  ('metroid.missile-expansions.brinstar', 'metroid.missile-expansions', 'Brinstar', null, 'count', 2, null, '/checklists/metroid/missile-expansion.png', 1),
  ('metroid.missile-expansions.norfair', 'metroid.missile-expansions', 'Norfair', null, 'count', 12, null, '/checklists/metroid/missile-expansion.png', 2),
  ('metroid.missile-expansions.kraids-lair', 'metroid.missile-expansions', 'Kraid''s Lair', null, 'count', 4, null, '/checklists/metroid/missile-expansion.png', 3),
  ('metroid.missile-expansions.ridleys-lair', 'metroid.missile-expansions', 'Ridley''s Lair', null, 'count', 3, null, '/checklists/metroid/missile-expansion.png', 4)
on conflict (id) do update set section_id = excluded.section_id, label = excluded.label, group_label = excluded.group_label, kind = excluded.kind, max_value = excluded.max_value, tiers = excluded.tiers, image = excluded.image, sort = excluded.sort;

-- Remove do banco o que não está mais neste arquivo
delete from checklist_items i using checklist_sections s
  where i.section_id = s.id and s.game_id = 'metroid'
    and i.id not in ('metroid.upgrades.maru-mari-morph-ball', 'metroid.upgrades.bombs', 'metroid.upgrades.long-beam', 'metroid.upgrades.ice-beam', 'metroid.upgrades.wave-beam', 'metroid.upgrades.varia-suit', 'metroid.upgrades.high-jump-boots', 'metroid.upgrades.screw-attack', 'metroid.energy-tanks.brinstar', 'metroid.energy-tanks.norfair', 'metroid.energy-tanks.kraids-lair', 'metroid.energy-tanks.ridleys-lair', 'metroid.missile-expansions.brinstar', 'metroid.missile-expansions.norfair', 'metroid.missile-expansions.kraids-lair', 'metroid.missile-expansions.ridleys-lair');
delete from checklist_sections
  where game_id = 'metroid' and id not in ('metroid.upgrades', 'metroid.energy-tanks', 'metroid.missile-expansions');

commit;
