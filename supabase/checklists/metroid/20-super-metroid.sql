-- Checklist: Super Metroid (super-metroid)
-- Gerado por scripts/export-checklists.mjs (npm run checklists:export).
-- Pode rodar de novo no SQL Editor do Supabase: atualiza tudo e remove o que
-- saiu do arquivo. Depois, "Recarregar checklists" em Configurações.

begin;

insert into checklist_games (id, franchise_id, name, logo, sort, variant_of, variant_label) values
  ('super-metroid', 'metroid', 'Super Metroid', '/checklists/super-metroid/logo.png', 20, null, null)
on conflict (id) do update set franchise_id = excluded.franchise_id, name = excluded.name, logo = excluded.logo, sort = excluded.sort, variant_of = excluded.variant_of, variant_label = excluded.variant_label;

insert into checklist_sections (id, game_id, name, layout, weight, sort) values
  ('super-metroid.beams', 'super-metroid', 'Beams', 'grid', 5, 1),
  ('super-metroid.equipment', 'super-metroid', 'Equipment', 'grid', 11, 2),
  ('super-metroid.missile-tanks', 'super-metroid', 'Missile Tanks', 'grid', 46, 3),
  ('super-metroid.super-missile-tanks', 'super-metroid', 'Super Missile Tanks', 'grid', 10, 4),
  ('super-metroid.power-bomb-tanks', 'super-metroid', 'Power Bomb Tanks', 'grid', 10, 5),
  ('super-metroid.energy-tanks', 'super-metroid', 'Energy Tanks', 'grid', 14, 6),
  ('super-metroid.reserve-tanks', 'super-metroid', 'Reserve Tanks', 'grid', 4, 7)
on conflict (id) do update set game_id = excluded.game_id, name = excluded.name, layout = excluded.layout, weight = excluded.weight, sort = excluded.sort;

insert into checklist_items (id, section_id, label, group_label, kind, max_value, tiers, image, sort) values
  ('super-metroid.beams.charge-beam', 'super-metroid.beams', 'Charge Beam', null, 'check', 1, null, '/checklists/super-metroid/charge-beam.png', 1),
  ('super-metroid.beams.spazer-beam', 'super-metroid.beams', 'Spazer Beam', null, 'check', 1, null, '/checklists/super-metroid/spazer-beam.png', 2),
  ('super-metroid.beams.ice-beam', 'super-metroid.beams', 'Ice Beam', null, 'check', 1, null, '/checklists/super-metroid/ice-beam.png', 3),
  ('super-metroid.beams.wave-beam', 'super-metroid.beams', 'Wave Beam', null, 'check', 1, null, '/checklists/super-metroid/wave-beam.png', 4),
  ('super-metroid.beams.plasma-beam', 'super-metroid.beams', 'Plasma Beam', null, 'check', 1, null, '/checklists/super-metroid/plasma-beam.png', 5),
  ('super-metroid.equipment.morph-ball', 'super-metroid.equipment', 'Morph Ball', null, 'check', 1, null, '/checklists/super-metroid/maru-mari.png', 1),
  ('super-metroid.equipment.bombs', 'super-metroid.equipment', 'Bombs', null, 'check', 1, null, '/checklists/super-metroid/bombs.png', 2),
  ('super-metroid.equipment.spring-ball', 'super-metroid.equipment', 'Spring Ball', null, 'check', 1, null, '/checklists/super-metroid/spring-ball.png', 3),
  ('super-metroid.equipment.high-jump-boots', 'super-metroid.equipment', 'High Jump Boots', null, 'check', 1, null, '/checklists/super-metroid/high-jump-boots.png', 4),
  ('super-metroid.equipment.space-jump', 'super-metroid.equipment', 'Space Jump', null, 'check', 1, null, '/checklists/super-metroid/space-jump.png', 5),
  ('super-metroid.equipment.speed-booster', 'super-metroid.equipment', 'Speed Booster', null, 'check', 1, null, '/checklists/super-metroid/speed-booster.png', 6),
  ('super-metroid.equipment.screw-attack', 'super-metroid.equipment', 'Screw Attack', null, 'check', 1, null, '/checklists/super-metroid/screw-attack.png', 7),
  ('super-metroid.equipment.varia-suit', 'super-metroid.equipment', 'Varia Suit', null, 'check', 1, null, '/checklists/super-metroid/varia.png', 8),
  ('super-metroid.equipment.gravity-suit', 'super-metroid.equipment', 'Gravity Suit', null, 'check', 1, null, '/checklists/super-metroid/gravity-suit.png', 9),
  ('super-metroid.equipment.grapple-beam', 'super-metroid.equipment', 'Grapple Beam', null, 'check', 1, null, '/checklists/super-metroid/grapple-beam.png', 10),
  ('super-metroid.equipment.x-ray-scope', 'super-metroid.equipment', 'X-Ray Scope', null, 'check', 1, null, '/checklists/super-metroid/x-ray-scope.png', 11),
  ('super-metroid.missile-tanks.crateria', 'super-metroid.missile-tanks', 'Crateria', null, 'count', 8, null, '/checklists/super-metroid/missile-expansion.png', 1),
  ('super-metroid.missile-tanks.wrecked-ship', 'super-metroid.missile-tanks', 'Wrecked Ship', null, 'count', 3, null, '/checklists/super-metroid/missile-expansion.png', 2),
  ('super-metroid.missile-tanks.brinstar', 'super-metroid.missile-tanks', 'Brinstar', null, 'count', 12, null, '/checklists/super-metroid/missile-expansion.png', 3),
  ('super-metroid.missile-tanks.norfair', 'super-metroid.missile-tanks', 'Norfair', null, 'count', 15, null, '/checklists/super-metroid/missile-expansion.png', 4),
  ('super-metroid.missile-tanks.maridia', 'super-metroid.missile-tanks', 'Maridia', null, 'count', 8, null, '/checklists/super-metroid/missile-expansion.png', 5),
  ('super-metroid.super-missile-tanks.crateria', 'super-metroid.super-missile-tanks', 'Crateria', null, 'count', 1, null, '/checklists/super-metroid/super-missile.png', 1),
  ('super-metroid.super-missile-tanks.wrecked-ship', 'super-metroid.super-missile-tanks', 'Wrecked Ship', null, 'count', 2, null, '/checklists/super-metroid/super-missile.png', 2),
  ('super-metroid.super-missile-tanks.brinstar', 'super-metroid.super-missile-tanks', 'Brinstar', null, 'count', 3, null, '/checklists/super-metroid/super-missile.png', 3),
  ('super-metroid.super-missile-tanks.norfair', 'super-metroid.super-missile-tanks', 'Norfair', null, 'count', 1, null, '/checklists/super-metroid/super-missile.png', 4),
  ('super-metroid.super-missile-tanks.maridia', 'super-metroid.super-missile-tanks', 'Maridia', null, 'count', 3, null, '/checklists/super-metroid/super-missile.png', 5),
  ('super-metroid.power-bomb-tanks.crateria', 'super-metroid.power-bomb-tanks', 'Crateria', null, 'count', 1, null, '/checklists/super-metroid/power-bomb.png', 1),
  ('super-metroid.power-bomb-tanks.brinstar', 'super-metroid.power-bomb-tanks', 'Brinstar', null, 'count', 5, null, '/checklists/super-metroid/power-bomb.png', 2),
  ('super-metroid.power-bomb-tanks.norfair', 'super-metroid.power-bomb-tanks', 'Norfair', null, 'count', 3, null, '/checklists/super-metroid/power-bomb.png', 3),
  ('super-metroid.power-bomb-tanks.maridia', 'super-metroid.power-bomb-tanks', 'Maridia', null, 'count', 1, null, '/checklists/super-metroid/power-bomb.png', 4),
  ('super-metroid.energy-tanks.crateria', 'super-metroid.energy-tanks', 'Crateria', null, 'count', 2, null, '/checklists/super-metroid/energy-tank.png', 1),
  ('super-metroid.energy-tanks.wrecked-ship', 'super-metroid.energy-tanks', 'Wrecked Ship', null, 'count', 1, null, '/checklists/super-metroid/energy-tank.png', 2),
  ('super-metroid.energy-tanks.brinstar', 'super-metroid.energy-tanks', 'Brinstar', null, 'count', 5, null, '/checklists/super-metroid/energy-tank.png', 3),
  ('super-metroid.energy-tanks.norfair', 'super-metroid.energy-tanks', 'Norfair', null, 'count', 4, null, '/checklists/super-metroid/energy-tank.png', 4),
  ('super-metroid.energy-tanks.maridia', 'super-metroid.energy-tanks', 'Maridia', null, 'count', 2, null, '/checklists/super-metroid/energy-tank.png', 5),
  ('super-metroid.reserve-tanks.wrecked-ship', 'super-metroid.reserve-tanks', 'Wrecked Ship', null, 'count', 1, null, '/checklists/super-metroid/reserve-tank.png', 1),
  ('super-metroid.reserve-tanks.brinstar', 'super-metroid.reserve-tanks', 'Brinstar', null, 'count', 1, null, '/checklists/super-metroid/reserve-tank.png', 2),
  ('super-metroid.reserve-tanks.norfair', 'super-metroid.reserve-tanks', 'Norfair', null, 'count', 1, null, '/checklists/super-metroid/reserve-tank.png', 3),
  ('super-metroid.reserve-tanks.maridia', 'super-metroid.reserve-tanks', 'Maridia', null, 'count', 1, null, '/checklists/super-metroid/reserve-tank.png', 4)
on conflict (id) do update set section_id = excluded.section_id, label = excluded.label, group_label = excluded.group_label, kind = excluded.kind, max_value = excluded.max_value, tiers = excluded.tiers, image = excluded.image, sort = excluded.sort;

-- Remove do banco o que não está mais neste arquivo
delete from checklist_items i using checklist_sections s
  where i.section_id = s.id and s.game_id = 'super-metroid'
    and i.id not in ('super-metroid.beams.charge-beam', 'super-metroid.beams.spazer-beam', 'super-metroid.beams.ice-beam', 'super-metroid.beams.wave-beam', 'super-metroid.beams.plasma-beam', 'super-metroid.equipment.morph-ball', 'super-metroid.equipment.bombs', 'super-metroid.equipment.spring-ball', 'super-metroid.equipment.high-jump-boots', 'super-metroid.equipment.space-jump', 'super-metroid.equipment.speed-booster', 'super-metroid.equipment.screw-attack', 'super-metroid.equipment.varia-suit', 'super-metroid.equipment.gravity-suit', 'super-metroid.equipment.grapple-beam', 'super-metroid.equipment.x-ray-scope', 'super-metroid.missile-tanks.crateria', 'super-metroid.missile-tanks.wrecked-ship', 'super-metroid.missile-tanks.brinstar', 'super-metroid.missile-tanks.norfair', 'super-metroid.missile-tanks.maridia', 'super-metroid.super-missile-tanks.crateria', 'super-metroid.super-missile-tanks.wrecked-ship', 'super-metroid.super-missile-tanks.brinstar', 'super-metroid.super-missile-tanks.norfair', 'super-metroid.super-missile-tanks.maridia', 'super-metroid.power-bomb-tanks.crateria', 'super-metroid.power-bomb-tanks.brinstar', 'super-metroid.power-bomb-tanks.norfair', 'super-metroid.power-bomb-tanks.maridia', 'super-metroid.energy-tanks.crateria', 'super-metroid.energy-tanks.wrecked-ship', 'super-metroid.energy-tanks.brinstar', 'super-metroid.energy-tanks.norfair', 'super-metroid.energy-tanks.maridia', 'super-metroid.reserve-tanks.wrecked-ship', 'super-metroid.reserve-tanks.brinstar', 'super-metroid.reserve-tanks.norfair', 'super-metroid.reserve-tanks.maridia');
delete from checklist_sections
  where game_id = 'super-metroid' and id not in ('super-metroid.beams', 'super-metroid.equipment', 'super-metroid.missile-tanks', 'super-metroid.super-missile-tanks', 'super-metroid.power-bomb-tanks', 'super-metroid.energy-tanks', 'super-metroid.reserve-tanks');

commit;
