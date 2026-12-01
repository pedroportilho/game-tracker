-- Checklist: Metroid II: Return of Samus (metroid-ii)
-- Gerado por scripts/export-checklists.mjs (npm run checklists:export).
-- Pode rodar de novo no SQL Editor do Supabase: atualiza tudo e remove o que
-- saiu do arquivo. Depois, "Recarregar checklists" em Configurações.

begin;

insert into checklist_games (id, franchise_id, name, logo, sort, variant_of, variant_label) values
  ('metroid-ii', 'metroid', 'Metroid II: Return of Samus', '/checklists/metroid-ii/logo.png', 19, null, null)
on conflict (id) do update set franchise_id = excluded.franchise_id, name = excluded.name, logo = excluded.logo, sort = excluded.sort, variant_of = excluded.variant_of, variant_label = excluded.variant_label;

insert into checklist_sections (id, game_id, name, layout, weight, sort) values
  ('metroid-ii.upgrades', 'metroid-ii', 'Upgrades', 'grid', 7, 1),
  ('metroid-ii.beams', 'metroid-ii', 'Beams', 'grid', 4, 2),
  ('metroid-ii.energy-tanks', 'metroid-ii', 'Energy Tanks', 'grid', 6, 3),
  ('metroid-ii.missile-tanks', 'metroid-ii', 'Missile Tanks', 'grid', 22, 4)
on conflict (id) do update set game_id = excluded.game_id, name = excluded.name, layout = excluded.layout, weight = excluded.weight, sort = excluded.sort;

insert into checklist_items (id, section_id, label, group_label, kind, max_value, tiers, image, sort) values
  ('metroid-ii.upgrades.bombs', 'metroid-ii.upgrades', 'Bombs', null, 'check', 1, null, '/checklists/metroid-ii/bombs.png', 1),
  ('metroid-ii.upgrades.spider-ball', 'metroid-ii.upgrades', 'Spider Ball', null, 'check', 1, null, '/checklists/metroid-ii/spider-ball.png', 2),
  ('metroid-ii.upgrades.spring-ball', 'metroid-ii.upgrades', 'Spring Ball', null, 'check', 1, null, '/checklists/metroid-ii/spring-ball.png', 3),
  ('metroid-ii.upgrades.high-jump-boots', 'metroid-ii.upgrades', 'High Jump Boots', null, 'check', 1, null, '/checklists/metroid-ii/high-jump-boots.png', 4),
  ('metroid-ii.upgrades.space-jump', 'metroid-ii.upgrades', 'Space Jump', null, 'check', 1, null, '/checklists/metroid-ii/space-jump.png', 5),
  ('metroid-ii.upgrades.screw-attack', 'metroid-ii.upgrades', 'Screw Attack', null, 'check', 1, null, '/checklists/metroid-ii/screw-attack.png', 6),
  ('metroid-ii.upgrades.varia-suit', 'metroid-ii.upgrades', 'Varia Suit', null, 'check', 1, null, '/checklists/metroid-ii/varia.png', 7),
  ('metroid-ii.beams.spazer-beam', 'metroid-ii.beams', 'Spazer Beam', null, 'check', 1, null, '/checklists/metroid-ii/spazer-beam.png', 1),
  ('metroid-ii.beams.ice-beam', 'metroid-ii.beams', 'Ice Beam', null, 'check', 1, null, '/checklists/metroid-ii/ice-beam.png', 2),
  ('metroid-ii.beams.wave-beam', 'metroid-ii.beams', 'Wave Beam', null, 'check', 1, null, '/checklists/metroid-ii/wave-beam.png', 3),
  ('metroid-ii.beams.plasma-beam', 'metroid-ii.beams', 'Plasma Beam', null, 'check', 1, null, '/checklists/metroid-ii/plasma-beam.png', 4),
  ('metroid-ii.energy-tanks.energy-tanks', 'metroid-ii.energy-tanks', 'Energy Tanks', null, 'count', 6, null, '/checklists/metroid-ii/energy-tank.png', 1),
  ('metroid-ii.missile-tanks.missile-tanks', 'metroid-ii.missile-tanks', 'Missile Tanks', null, 'count', 22, null, '/checklists/metroid-ii/missile-expansion.png', 1)
on conflict (id) do update set section_id = excluded.section_id, label = excluded.label, group_label = excluded.group_label, kind = excluded.kind, max_value = excluded.max_value, tiers = excluded.tiers, image = excluded.image, sort = excluded.sort;

-- Remove do banco o que não está mais neste arquivo
delete from checklist_items i using checklist_sections s
  where i.section_id = s.id and s.game_id = 'metroid-ii'
    and i.id not in ('metroid-ii.upgrades.bombs', 'metroid-ii.upgrades.spider-ball', 'metroid-ii.upgrades.spring-ball', 'metroid-ii.upgrades.high-jump-boots', 'metroid-ii.upgrades.space-jump', 'metroid-ii.upgrades.screw-attack', 'metroid-ii.upgrades.varia-suit', 'metroid-ii.beams.spazer-beam', 'metroid-ii.beams.ice-beam', 'metroid-ii.beams.wave-beam', 'metroid-ii.beams.plasma-beam', 'metroid-ii.energy-tanks.energy-tanks', 'metroid-ii.missile-tanks.missile-tanks');
delete from checklist_sections
  where game_id = 'metroid-ii' and id not in ('metroid-ii.upgrades', 'metroid-ii.beams', 'metroid-ii.energy-tanks', 'metroid-ii.missile-tanks');

commit;
