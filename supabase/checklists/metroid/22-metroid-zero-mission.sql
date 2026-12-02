-- Checklist: Metroid: Zero Mission (metroid-zero-mission)
-- Gerado por scripts/export-checklists.mjs (npm run checklists:export).
-- Pode rodar de novo no SQL Editor do Supabase: atualiza tudo e remove o que
-- saiu do arquivo. Depois, "Recarregar checklists" em Configurações.

begin;

insert into checklist_games (id, franchise_id, name, logo, sort, variant_of, variant_label) values
  ('metroid-zero-mission', 'metroid', 'Metroid: Zero Mission', '/checklists/metroid-zero-mission/logo.png', 22, null, null)
on conflict (id) do update set franchise_id = excluded.franchise_id, name = excluded.name, logo = excluded.logo, sort = excluded.sort, variant_of = excluded.variant_of, variant_label = excluded.variant_label;

insert into checklist_sections (id, game_id, name, layout, weight, sort) values
  ('metroid-zero-mission.upgrades', 'metroid-zero-mission', 'Upgrades', 'grid', 12, 1),
  ('metroid-zero-mission.energy-tanks', 'metroid-zero-mission', 'Energy Tanks', 'grid', 12, 2),
  ('metroid-zero-mission.missile-tanks', 'metroid-zero-mission', 'Missile Tanks', 'grid', 50, 3),
  ('metroid-zero-mission.super-missile-tanks', 'metroid-zero-mission', 'Super Missile Tanks', 'grid', 15, 4),
  ('metroid-zero-mission.power-bomb-tanks', 'metroid-zero-mission', 'Power Bomb Tanks', 'grid', 9, 5)
on conflict (id) do update set game_id = excluded.game_id, name = excluded.name, layout = excluded.layout, weight = excluded.weight, sort = excluded.sort;

insert into checklist_items (id, section_id, label, group_label, kind, max_value, tiers, image, sort) values
  ('metroid-zero-mission.upgrades.morph-ball', 'metroid-zero-mission.upgrades', 'Morph Ball', null, 'check', 1, null, '/checklists/metroid-zero-mission/morph-ball.png', 1),
  ('metroid-zero-mission.upgrades.bombs', 'metroid-zero-mission.upgrades', 'Bombs', null, 'check', 1, null, '/checklists/metroid-zero-mission/bombs.png', 2),
  ('metroid-zero-mission.upgrades.long-beam', 'metroid-zero-mission.upgrades', 'Long Beam', null, 'check', 1, null, '/checklists/metroid-zero-mission/long-beam.png', 3),
  ('metroid-zero-mission.upgrades.charge-beam', 'metroid-zero-mission.upgrades', 'Charge Beam', null, 'check', 1, null, '/checklists/metroid-zero-mission/charge-beam.png', 4),
  ('metroid-zero-mission.upgrades.ice-beam', 'metroid-zero-mission.upgrades', 'Ice Beam', null, 'check', 1, null, '/checklists/metroid-zero-mission/ice-beam.png', 5),
  ('metroid-zero-mission.upgrades.wave-beam', 'metroid-zero-mission.upgrades', 'Wave Beam', null, 'check', 1, null, '/checklists/metroid-zero-mission/wave-beam.png', 6),
  ('metroid-zero-mission.upgrades.varia-suit', 'metroid-zero-mission.upgrades', 'Varia Suit', null, 'check', 1, null, '/checklists/metroid-zero-mission/varia-suit.png', 7),
  ('metroid-zero-mission.upgrades.hi-jump-boots', 'metroid-zero-mission.upgrades', 'Hi-Jump Boots', null, 'check', 1, null, '/checklists/metroid-zero-mission/hi-jump-boots.png', 8),
  ('metroid-zero-mission.upgrades.speed-booster', 'metroid-zero-mission.upgrades', 'Speed Booster', null, 'check', 1, null, '/checklists/metroid-zero-mission/speed-booster.png', 9),
  ('metroid-zero-mission.upgrades.screw-attack', 'metroid-zero-mission.upgrades', 'Screw Attack', null, 'check', 1, null, '/checklists/metroid-zero-mission/screw-attack.png', 10),
  ('metroid-zero-mission.upgrades.power-grip', 'metroid-zero-mission.upgrades', 'Power Grip', null, 'check', 1, null, '/checklists/metroid-zero-mission/power-grip.png', 11),
  ('metroid-zero-mission.upgrades.childhood-memories', 'metroid-zero-mission.upgrades', 'Childhood Memories', 'Endgame', 'check', 1, null, '/checklists/metroid-zero-mission/gravity-suit.png', 12),
  ('metroid-zero-mission.energy-tanks.brinstar', 'metroid-zero-mission.energy-tanks', 'Brinstar', null, 'count', 3, null, '/checklists/metroid-zero-mission/energy-tank.png', 1),
  ('metroid-zero-mission.energy-tanks.norfair', 'metroid-zero-mission.energy-tanks', 'Norfair', null, 'count', 1, null, '/checklists/metroid-zero-mission/energy-tank.png', 2),
  ('metroid-zero-mission.energy-tanks.kraids-hideout', 'metroid-zero-mission.energy-tanks', 'Kraid''s Hideout', null, 'count', 2, null, '/checklists/metroid-zero-mission/energy-tank.png', 3),
  ('metroid-zero-mission.energy-tanks.ridleys-hideout', 'metroid-zero-mission.energy-tanks', 'Ridley''s Hideout', null, 'count', 3, null, '/checklists/metroid-zero-mission/energy-tank.png', 4),
  ('metroid-zero-mission.energy-tanks.chozodia', 'metroid-zero-mission.energy-tanks', 'Chozodia', null, 'count', 3, null, '/checklists/metroid-zero-mission/energy-tank.png', 5),
  ('metroid-zero-mission.missile-tanks.brinstar', 'metroid-zero-mission.missile-tanks', 'Brinstar', null, 'count', 10, null, '/checklists/metroid-zero-mission/missile-tank.png', 1),
  ('metroid-zero-mission.missile-tanks.crateria', 'metroid-zero-mission.missile-tanks', 'Crateria', null, 'count', 3, null, '/checklists/metroid-zero-mission/missile-tank.png', 2),
  ('metroid-zero-mission.missile-tanks.norfair', 'metroid-zero-mission.missile-tanks', 'Norfair', null, 'count', 13, null, '/checklists/metroid-zero-mission/missile-tank.png', 3),
  ('metroid-zero-mission.missile-tanks.kraids-hideout', 'metroid-zero-mission.missile-tanks', 'Kraid''s Hideout', null, 'count', 9, null, '/checklists/metroid-zero-mission/missile-tank.png', 4),
  ('metroid-zero-mission.missile-tanks.ridleys-hideout', 'metroid-zero-mission.missile-tanks', 'Ridley''s Hideout', null, 'count', 13, null, '/checklists/metroid-zero-mission/missile-tank.png', 5),
  ('metroid-zero-mission.missile-tanks.tourian', 'metroid-zero-mission.missile-tanks', 'Tourian', null, 'count', 1, null, '/checklists/metroid-zero-mission/missile-tank.png', 6),
  ('metroid-zero-mission.missile-tanks.chozodia', 'metroid-zero-mission.missile-tanks', 'Chozodia', null, 'count', 1, null, '/checklists/metroid-zero-mission/missile-tank.png', 7),
  ('metroid-zero-mission.super-missile-tanks.brinstar', 'metroid-zero-mission.super-missile-tanks', 'Brinstar', null, 'count', 1, null, '/checklists/metroid-zero-mission/super-missile-tank.png', 1),
  ('metroid-zero-mission.super-missile-tanks.crateria', 'metroid-zero-mission.super-missile-tanks', 'Crateria', null, 'count', 1, null, '/checklists/metroid-zero-mission/super-missile-tank.png', 2),
  ('metroid-zero-mission.super-missile-tanks.norfair', 'metroid-zero-mission.super-missile-tanks', 'Norfair', null, 'count', 2, null, '/checklists/metroid-zero-mission/super-missile-tank.png', 3),
  ('metroid-zero-mission.super-missile-tanks.ridleys-hideout', 'metroid-zero-mission.super-missile-tanks', 'Ridley''s Hideout', null, 'count', 3, null, '/checklists/metroid-zero-mission/super-missile-tank.png', 4),
  ('metroid-zero-mission.super-missile-tanks.chozodia', 'metroid-zero-mission.super-missile-tanks', 'Chozodia', null, 'count', 8, null, '/checklists/metroid-zero-mission/super-missile-tank.png', 5),
  ('metroid-zero-mission.power-bomb-tanks.crateria', 'metroid-zero-mission.power-bomb-tanks', 'Crateria', null, 'count', 1, null, '/checklists/metroid-zero-mission/power-bomb-tank.png', 1),
  ('metroid-zero-mission.power-bomb-tanks.norfair', 'metroid-zero-mission.power-bomb-tanks', 'Norfair', null, 'count', 1, null, '/checklists/metroid-zero-mission/power-bomb-tank.png', 2),
  ('metroid-zero-mission.power-bomb-tanks.tourian', 'metroid-zero-mission.power-bomb-tanks', 'Tourian', null, 'count', 1, null, '/checklists/metroid-zero-mission/power-bomb-tank.png', 3),
  ('metroid-zero-mission.power-bomb-tanks.chozodia', 'metroid-zero-mission.power-bomb-tanks', 'Chozodia', null, 'count', 6, null, '/checklists/metroid-zero-mission/power-bomb-tank.png', 4)
on conflict (id) do update set section_id = excluded.section_id, label = excluded.label, group_label = excluded.group_label, kind = excluded.kind, max_value = excluded.max_value, tiers = excluded.tiers, image = excluded.image, sort = excluded.sort;

-- Remove do banco o que não está mais neste arquivo
delete from checklist_items i using checklist_sections s
  where i.section_id = s.id and s.game_id = 'metroid-zero-mission'
    and i.id not in ('metroid-zero-mission.upgrades.morph-ball', 'metroid-zero-mission.upgrades.bombs', 'metroid-zero-mission.upgrades.long-beam', 'metroid-zero-mission.upgrades.charge-beam', 'metroid-zero-mission.upgrades.ice-beam', 'metroid-zero-mission.upgrades.wave-beam', 'metroid-zero-mission.upgrades.varia-suit', 'metroid-zero-mission.upgrades.hi-jump-boots', 'metroid-zero-mission.upgrades.speed-booster', 'metroid-zero-mission.upgrades.screw-attack', 'metroid-zero-mission.upgrades.power-grip', 'metroid-zero-mission.upgrades.childhood-memories', 'metroid-zero-mission.energy-tanks.brinstar', 'metroid-zero-mission.energy-tanks.norfair', 'metroid-zero-mission.energy-tanks.kraids-hideout', 'metroid-zero-mission.energy-tanks.ridleys-hideout', 'metroid-zero-mission.energy-tanks.chozodia', 'metroid-zero-mission.missile-tanks.brinstar', 'metroid-zero-mission.missile-tanks.crateria', 'metroid-zero-mission.missile-tanks.norfair', 'metroid-zero-mission.missile-tanks.kraids-hideout', 'metroid-zero-mission.missile-tanks.ridleys-hideout', 'metroid-zero-mission.missile-tanks.tourian', 'metroid-zero-mission.missile-tanks.chozodia', 'metroid-zero-mission.super-missile-tanks.brinstar', 'metroid-zero-mission.super-missile-tanks.crateria', 'metroid-zero-mission.super-missile-tanks.norfair', 'metroid-zero-mission.super-missile-tanks.ridleys-hideout', 'metroid-zero-mission.super-missile-tanks.chozodia', 'metroid-zero-mission.power-bomb-tanks.crateria', 'metroid-zero-mission.power-bomb-tanks.norfair', 'metroid-zero-mission.power-bomb-tanks.tourian', 'metroid-zero-mission.power-bomb-tanks.chozodia');
delete from checklist_sections
  where game_id = 'metroid-zero-mission' and id not in ('metroid-zero-mission.upgrades', 'metroid-zero-mission.energy-tanks', 'metroid-zero-mission.missile-tanks', 'metroid-zero-mission.super-missile-tanks', 'metroid-zero-mission.power-bomb-tanks');

commit;
