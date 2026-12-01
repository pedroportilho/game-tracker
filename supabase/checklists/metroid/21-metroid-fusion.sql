-- Checklist: Metroid Fusion (metroid-fusion)
-- Gerado por scripts/export-checklists.mjs (npm run checklists:export).
-- Pode rodar de novo no SQL Editor do Supabase: atualiza tudo e remove o que
-- saiu do arquivo. Depois, "Recarregar checklists" em Configurações.

begin;

insert into checklist_games (id, franchise_id, name, logo, sort, variant_of, variant_label) values
  ('metroid-fusion', 'metroid', 'Metroid Fusion', '/checklists/metroid-fusion/logo.png', 21, null, null)
on conflict (id) do update set franchise_id = excluded.franchise_id, name = excluded.name, logo = excluded.logo, sort = excluded.sort, variant_of = excluded.variant_of, variant_label = excluded.variant_label;

insert into checklist_sections (id, game_id, name, layout, weight, sort) values
  ('metroid-fusion.abilities', 'metroid-fusion', 'Abilities', 'grid', 19, 1),
  ('metroid-fusion.energy-tanks', 'metroid-fusion', 'Energy Tanks', 'grid', 20, 2),
  ('metroid-fusion.missile-tanks', 'metroid-fusion', 'Missile Tanks', 'grid', 48, 3),
  ('metroid-fusion.power-bomb-tanks', 'metroid-fusion', 'Power Bomb Tanks', 'grid', 32, 4)
on conflict (id) do update set game_id = excluded.game_id, name = excluded.name, layout = excluded.layout, weight = excluded.weight, sort = excluded.sort;

insert into checklist_items (id, section_id, label, group_label, kind, max_value, tiers, image, sort) values
  ('metroid-fusion.abilities.missile-data', 'metroid-fusion.abilities', 'Missile Data', null, 'check', 1, null, '/checklists/metroid-fusion/missile-data.png', 1),
  ('metroid-fusion.abilities.super-missile', 'metroid-fusion.abilities', 'Super Missile', null, 'check', 1, null, '/checklists/metroid-fusion/super-missile.png', 2),
  ('metroid-fusion.abilities.ice-missile', 'metroid-fusion.abilities', 'Ice Missile', null, 'check', 1, null, '/checklists/metroid-fusion/ice-missile.png', 3),
  ('metroid-fusion.abilities.diffusion-missile', 'metroid-fusion.abilities', 'Diffusion Missile', null, 'check', 1, null, '/checklists/metroid-fusion/diffusion-missile.png', 4),
  ('metroid-fusion.abilities.charge-beam', 'metroid-fusion.abilities', 'Charge Beam', null, 'check', 1, null, '/checklists/metroid-fusion/charge-beam.png', 5),
  ('metroid-fusion.abilities.wide-beam', 'metroid-fusion.abilities', 'Wide Beam', null, 'check', 1, null, '/checklists/metroid-fusion/wide-beam.png', 6),
  ('metroid-fusion.abilities.plasma-beam', 'metroid-fusion.abilities', 'Plasma Beam', null, 'check', 1, null, '/checklists/metroid-fusion/plasma-beam.png', 7),
  ('metroid-fusion.abilities.wave-beam', 'metroid-fusion.abilities', 'Wave Beam', null, 'check', 1, null, '/checklists/metroid-fusion/wave-beam.png', 8),
  ('metroid-fusion.abilities.ice-beam', 'metroid-fusion.abilities', 'Ice Beam', null, 'check', 1, null, '/checklists/metroid-fusion/ice-beam.png', 9),
  ('metroid-fusion.abilities.varia-suit', 'metroid-fusion.abilities', 'Varia Suit', null, 'check', 1, null, '/checklists/metroid-fusion/varia-suit.png', 10),
  ('metroid-fusion.abilities.gravity-suit', 'metroid-fusion.abilities', 'Gravity Suit', null, 'check', 1, null, '/checklists/metroid-fusion/gravity-suit.png', 11),
  ('metroid-fusion.abilities.morph-ball', 'metroid-fusion.abilities', 'Morph Ball', null, 'check', 1, null, '/checklists/metroid-fusion/morph-ball.png', 12),
  ('metroid-fusion.abilities.bombs', 'metroid-fusion.abilities', 'Bombs', null, 'check', 1, null, '/checklists/metroid-fusion/bombs.png', 13),
  ('metroid-fusion.abilities.power-bombs', 'metroid-fusion.abilities', 'Power Bombs', null, 'check', 1, null, '/checklists/metroid-fusion/power-bombs.png', 14),
  ('metroid-fusion.abilities.hi-jump', 'metroid-fusion.abilities', 'Hi-Jump', null, 'check', 1, null, '/checklists/metroid-fusion/hi-jump.png', 15),
  ('metroid-fusion.abilities.jump-ball', 'metroid-fusion.abilities', 'Jump Ball', null, 'check', 1, null, '/checklists/metroid-fusion/jump-ball.png', 16),
  ('metroid-fusion.abilities.speed-booster', 'metroid-fusion.abilities', 'Speed Booster', null, 'check', 1, null, '/checklists/metroid-fusion/speed-booster.png', 17),
  ('metroid-fusion.abilities.space-jump', 'metroid-fusion.abilities', 'Space Jump', null, 'check', 1, null, '/checklists/metroid-fusion/space-jump.png', 18),
  ('metroid-fusion.abilities.screw-attack', 'metroid-fusion.abilities', 'Screw Attack', null, 'check', 1, null, '/checklists/metroid-fusion/screw-attack.png', 19),
  ('metroid-fusion.energy-tanks.main-deck', 'metroid-fusion.energy-tanks', 'Main Deck', null, 'count', 3, null, '/checklists/metroid-fusion/energy-tank.png', 1),
  ('metroid-fusion.energy-tanks.sector-1-srx', 'metroid-fusion.energy-tanks', 'Sector 1 (SRX)', null, 'count', 3, null, '/checklists/metroid-fusion/energy-tank.png', 2),
  ('metroid-fusion.energy-tanks.sector-2-tro', 'metroid-fusion.energy-tanks', 'Sector 2 (TRO)', null, 'count', 3, null, '/checklists/metroid-fusion/energy-tank.png', 3),
  ('metroid-fusion.energy-tanks.sector-3-pyr', 'metroid-fusion.energy-tanks', 'Sector 3 (PYR)', null, 'count', 3, null, '/checklists/metroid-fusion/energy-tank.png', 4),
  ('metroid-fusion.energy-tanks.sector-4-aqa', 'metroid-fusion.energy-tanks', 'Sector 4 (AQA)', null, 'count', 2, null, '/checklists/metroid-fusion/energy-tank.png', 5),
  ('metroid-fusion.energy-tanks.sector-5-arc', 'metroid-fusion.energy-tanks', 'Sector 5 (ARC)', null, 'count', 3, null, '/checklists/metroid-fusion/energy-tank.png', 6),
  ('metroid-fusion.energy-tanks.sector-6-noc', 'metroid-fusion.energy-tanks', 'Sector 6 (NOC)', null, 'count', 3, null, '/checklists/metroid-fusion/energy-tank.png', 7),
  ('metroid-fusion.missile-tanks.main-deck', 'metroid-fusion.missile-tanks', 'Main Deck', null, 'count', 7, null, '/checklists/metroid-fusion/missile-tank.png', 1),
  ('metroid-fusion.missile-tanks.sector-1-srx', 'metroid-fusion.missile-tanks', 'Sector 1 (SRX)', null, 'count', 6, null, '/checklists/metroid-fusion/missile-tank.png', 2),
  ('metroid-fusion.missile-tanks.sector-2-tro', 'metroid-fusion.missile-tanks', 'Sector 2 (TRO)', null, 'count', 9, null, '/checklists/metroid-fusion/missile-tank.png', 3),
  ('metroid-fusion.missile-tanks.sector-3-pyr', 'metroid-fusion.missile-tanks', 'Sector 3 (PYR)', null, 'count', 7, null, '/checklists/metroid-fusion/missile-tank.png', 4),
  ('metroid-fusion.missile-tanks.sector-4-aqa', 'metroid-fusion.missile-tanks', 'Sector 4 (AQA)', null, 'count', 9, null, '/checklists/metroid-fusion/missile-tank.png', 5),
  ('metroid-fusion.missile-tanks.sector-5-arc', 'metroid-fusion.missile-tanks', 'Sector 5 (ARC)', null, 'count', 4, null, '/checklists/metroid-fusion/missile-tank.png', 6),
  ('metroid-fusion.missile-tanks.sector-6-noc', 'metroid-fusion.missile-tanks', 'Sector 6 (NOC)', null, 'count', 6, null, '/checklists/metroid-fusion/missile-tank.png', 7),
  ('metroid-fusion.power-bomb-tanks.main-deck', 'metroid-fusion.power-bomb-tanks', 'Main Deck', null, 'count', 3, null, '/checklists/metroid-fusion/power-bomb-tank.png', 1),
  ('metroid-fusion.power-bomb-tanks.sector-1-srx', 'metroid-fusion.power-bomb-tanks', 'Sector 1 (SRX)', null, 'count', 3, null, '/checklists/metroid-fusion/power-bomb-tank.png', 2),
  ('metroid-fusion.power-bomb-tanks.sector-2-tro', 'metroid-fusion.power-bomb-tanks', 'Sector 2 (TRO)', null, 'count', 5, null, '/checklists/metroid-fusion/power-bomb-tank.png', 3),
  ('metroid-fusion.power-bomb-tanks.sector-3-pyr', 'metroid-fusion.power-bomb-tanks', 'Sector 3 (PYR)', null, 'count', 6, null, '/checklists/metroid-fusion/power-bomb-tank.png', 4),
  ('metroid-fusion.power-bomb-tanks.sector-4-aqa', 'metroid-fusion.power-bomb-tanks', 'Sector 4 (AQA)', null, 'count', 4, null, '/checklists/metroid-fusion/power-bomb-tank.png', 5),
  ('metroid-fusion.power-bomb-tanks.sector-5-arc', 'metroid-fusion.power-bomb-tanks', 'Sector 5 (ARC)', null, 'count', 8, null, '/checklists/metroid-fusion/power-bomb-tank.png', 6),
  ('metroid-fusion.power-bomb-tanks.sector-6-noc', 'metroid-fusion.power-bomb-tanks', 'Sector 6 (NOC)', null, 'count', 3, null, '/checklists/metroid-fusion/power-bomb-tank.png', 7)
on conflict (id) do update set section_id = excluded.section_id, label = excluded.label, group_label = excluded.group_label, kind = excluded.kind, max_value = excluded.max_value, tiers = excluded.tiers, image = excluded.image, sort = excluded.sort;

-- Remove do banco o que não está mais neste arquivo
delete from checklist_items i using checklist_sections s
  where i.section_id = s.id and s.game_id = 'metroid-fusion'
    and i.id not in ('metroid-fusion.abilities.missile-data', 'metroid-fusion.abilities.super-missile', 'metroid-fusion.abilities.ice-missile', 'metroid-fusion.abilities.diffusion-missile', 'metroid-fusion.abilities.charge-beam', 'metroid-fusion.abilities.wide-beam', 'metroid-fusion.abilities.plasma-beam', 'metroid-fusion.abilities.wave-beam', 'metroid-fusion.abilities.ice-beam', 'metroid-fusion.abilities.varia-suit', 'metroid-fusion.abilities.gravity-suit', 'metroid-fusion.abilities.morph-ball', 'metroid-fusion.abilities.bombs', 'metroid-fusion.abilities.power-bombs', 'metroid-fusion.abilities.hi-jump', 'metroid-fusion.abilities.jump-ball', 'metroid-fusion.abilities.speed-booster', 'metroid-fusion.abilities.space-jump', 'metroid-fusion.abilities.screw-attack', 'metroid-fusion.energy-tanks.main-deck', 'metroid-fusion.energy-tanks.sector-1-srx', 'metroid-fusion.energy-tanks.sector-2-tro', 'metroid-fusion.energy-tanks.sector-3-pyr', 'metroid-fusion.energy-tanks.sector-4-aqa', 'metroid-fusion.energy-tanks.sector-5-arc', 'metroid-fusion.energy-tanks.sector-6-noc', 'metroid-fusion.missile-tanks.main-deck', 'metroid-fusion.missile-tanks.sector-1-srx', 'metroid-fusion.missile-tanks.sector-2-tro', 'metroid-fusion.missile-tanks.sector-3-pyr', 'metroid-fusion.missile-tanks.sector-4-aqa', 'metroid-fusion.missile-tanks.sector-5-arc', 'metroid-fusion.missile-tanks.sector-6-noc', 'metroid-fusion.power-bomb-tanks.main-deck', 'metroid-fusion.power-bomb-tanks.sector-1-srx', 'metroid-fusion.power-bomb-tanks.sector-2-tro', 'metroid-fusion.power-bomb-tanks.sector-3-pyr', 'metroid-fusion.power-bomb-tanks.sector-4-aqa', 'metroid-fusion.power-bomb-tanks.sector-5-arc', 'metroid-fusion.power-bomb-tanks.sector-6-noc');
delete from checklist_sections
  where game_id = 'metroid-fusion' and id not in ('metroid-fusion.abilities', 'metroid-fusion.energy-tanks', 'metroid-fusion.missile-tanks', 'metroid-fusion.power-bomb-tanks');

commit;
