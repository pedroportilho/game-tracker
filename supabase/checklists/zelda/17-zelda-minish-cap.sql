-- Checklist: The Minish Cap (zelda-minish-cap)
-- Gerado por scripts/export-checklists.mjs (npm run checklists:export).
-- Pode rodar de novo no SQL Editor do Supabase: atualiza tudo e remove o que
-- saiu do arquivo. Depois, "Recarregar checklists" em Configurações.

begin;

insert into checklist_games (id, franchise_id, name, logo, sort, variant_of, variant_label) values
  ('zelda-minish-cap', 'zelda', 'The Minish Cap', '/checklists/zelda-minish-cap/logo.png', 17, null, null)
on conflict (id) do update set franchise_id = excluded.franchise_id, name = excluded.name, logo = excluded.logo, sort = excluded.sort, variant_of = excluded.variant_of, variant_label = excluded.variant_label;

insert into checklist_sections (id, game_id, name, layout, weight, sort) values
  ('zelda-minish-cap.inventory', 'zelda-minish-cap', 'Inventory', 'grid', 1, 1),
  ('zelda-minish-cap.quest-status', 'zelda-minish-cap', 'Quest Status', 'grid', 1, 2),
  ('zelda-minish-cap.collection', 'zelda-minish-cap', 'Collection', 'grid', 1, 3),
  ('zelda-minish-cap.dungeon-items', 'zelda-minish-cap', 'Dungeon Items', 'matrix', 1, 4),
  ('zelda-minish-cap.other', 'zelda-minish-cap', 'Other', 'grid', 1, 5)
on conflict (id) do update set game_id = excluded.game_id, name = excluded.name, layout = excluded.layout, weight = excluded.weight, sort = excluded.sort;

insert into checklist_items (id, section_id, label, group_label, kind, max_value, tiers, image, sort) values
  ('zelda-minish-cap.inventory.sword', 'zelda-minish-cap.inventory', 'Sword', null, 'tier', 5, array['Smith''s Sword', 'White Sword (One Element)', 'White Sword (Two Elements)', 'White Sword (Three Elements)', 'Four Sword'], '/checklists/zelda-minish-cap/sword.png', 1),
  ('zelda-minish-cap.inventory.gust-jar', 'zelda-minish-cap.inventory', 'Gust Jar', null, 'check', 1, null, '/checklists/zelda-minish-cap/gust-jar.png', 2),
  ('zelda-minish-cap.inventory.cane-of-pacci', 'zelda-minish-cap.inventory', 'Cane of Pacci', null, 'check', 1, null, '/checklists/zelda-minish-cap/cane-of-pacci.png', 3),
  ('zelda-minish-cap.inventory.boomerang', 'zelda-minish-cap.inventory', 'Boomerang', null, 'tier', 2, array['Boomerang', 'Magical Boomerang'], '/checklists/zelda-minish-cap/boomerang.png', 4),
  ('zelda-minish-cap.inventory.shield', 'zelda-minish-cap.inventory', 'Shield', null, 'tier', 2, array['Small Shield', 'Mirror Shield'], '/checklists/zelda-minish-cap/shield.png', 5),
  ('zelda-minish-cap.inventory.mole-mitts', 'zelda-minish-cap.inventory', 'Mole Mitts', null, 'check', 1, null, '/checklists/zelda-minish-cap/mole-mitts.png', 6),
  ('zelda-minish-cap.inventory.flame-lantern', 'zelda-minish-cap.inventory', 'Flame Lantern', null, 'check', 1, null, '/checklists/zelda-minish-cap/flame-lantern.png', 7),
  ('zelda-minish-cap.inventory.bombs', 'zelda-minish-cap.inventory', 'Bombs', null, 'check', 1, null, '/checklists/zelda-minish-cap/bombs.png', 8),
  ('zelda-minish-cap.inventory.pegasus-boots', 'zelda-minish-cap.inventory', 'Pegasus Boots', null, 'check', 1, null, '/checklists/zelda-minish-cap/pegasus-boots.png', 9),
  ('zelda-minish-cap.inventory.rocs-cape', 'zelda-minish-cap.inventory', 'Roc''s Cape', null, 'check', 1, null, '/checklists/zelda-minish-cap/rocs-cape.png', 10),
  ('zelda-minish-cap.inventory.ocarina-of-wind', 'zelda-minish-cap.inventory', 'Ocarina of Wind', null, 'check', 1, null, '/checklists/zelda-minish-cap/ocarina-of-wind.png', 11),
  ('zelda-minish-cap.inventory.bow', 'zelda-minish-cap.inventory', 'Bow', null, 'tier', 2, array['Bow', 'Bow w/ Light Arrows'], '/checklists/zelda-minish-cap/bow.png', 12),
  ('zelda-minish-cap.inventory.bottle-1', 'zelda-minish-cap.inventory', 'Bottle #1', null, 'check', 1, null, '/checklists/zelda-minish-cap/bottle.png', 13),
  ('zelda-minish-cap.inventory.bottle-2', 'zelda-minish-cap.inventory', 'Bottle #2', null, 'check', 1, null, '/checklists/zelda-minish-cap/bottle.png', 14),
  ('zelda-minish-cap.inventory.bottle-3', 'zelda-minish-cap.inventory', 'Bottle #3', null, 'check', 1, null, '/checklists/zelda-minish-cap/bottle.png', 15),
  ('zelda-minish-cap.inventory.bottle-4', 'zelda-minish-cap.inventory', 'Bottle #4', null, 'check', 1, null, '/checklists/zelda-minish-cap/bottle.png', 16),
  ('zelda-minish-cap.quest-status.tingle-trophy', 'zelda-minish-cap.quest-status', 'Tingle Trophy', null, 'check', 1, null, '/checklists/zelda-minish-cap/tingle-trophy.png', 1),
  ('zelda-minish-cap.quest-status.earth-element', 'zelda-minish-cap.quest-status', 'Earth Element', null, 'check', 1, null, '/checklists/zelda-minish-cap/earth-element.png', 2),
  ('zelda-minish-cap.quest-status.fire-element', 'zelda-minish-cap.quest-status', 'Fire Element', null, 'check', 1, null, '/checklists/zelda-minish-cap/fire-element.png', 3),
  ('zelda-minish-cap.quest-status.carlov-medal', 'zelda-minish-cap.quest-status', 'Carlov Medal', null, 'check', 1, null, '/checklists/zelda-minish-cap/carlov-medal.png', 4),
  ('zelda-minish-cap.quest-status.water-element', 'zelda-minish-cap.quest-status', 'Water Element', null, 'check', 1, null, '/checklists/zelda-minish-cap/water-element.png', 5),
  ('zelda-minish-cap.quest-status.wind-element', 'zelda-minish-cap.quest-status', 'Wind Element', null, 'check', 1, null, '/checklists/zelda-minish-cap/wind-element.png', 6),
  ('zelda-minish-cap.quest-status.grip-ring', 'zelda-minish-cap.quest-status', 'Grip Ring', null, 'check', 1, null, '/checklists/zelda-minish-cap/grip-ring.png', 7),
  ('zelda-minish-cap.quest-status.power-bracelets', 'zelda-minish-cap.quest-status', 'Power Bracelets', null, 'check', 1, null, '/checklists/zelda-minish-cap/power-bracelets.png', 8),
  ('zelda-minish-cap.quest-status.flippers', 'zelda-minish-cap.quest-status', 'Flippers', null, 'check', 1, null, '/checklists/zelda-minish-cap/flippers.png', 9),
  ('zelda-minish-cap.quest-status.bomb-bag-upgrades', 'zelda-minish-cap.quest-status', 'Bomb Bag Upgrades', null, 'tier', 3, array['x1', 'x2', 'x3'], '/checklists/zelda-minish-cap/bomb-bag-upgrades.png', 10),
  ('zelda-minish-cap.quest-status.wallet-upgrades', 'zelda-minish-cap.quest-status', 'Wallet Upgrades', null, 'tier', 3, array['x1', 'x2', 'x3'], '/checklists/zelda-minish-cap/wallet-upgrades.png', 11),
  ('zelda-minish-cap.quest-status.quiver-upgrades', 'zelda-minish-cap.quest-status', 'Quiver Upgrades', null, 'tier', 3, array['x1', 'x2', 'x3'], '/checklists/zelda-minish-cap/quiver-upgrades.png', 12),
  ('zelda-minish-cap.collection.heart-pieces', 'zelda-minish-cap.collection', 'Heart Pieces', null, 'count', 44, null, '/checklists/zelda-minish-cap/heart-pieces.png', 1),
  ('zelda-minish-cap.collection.tiger-scrolls', 'zelda-minish-cap.collection', 'Tiger Scrolls', null, 'count', 8, null, '/checklists/zelda-minish-cap/tiger-scrolls.png', 2),
  ('zelda-minish-cap.collection.joy-butterflies', 'zelda-minish-cap.collection', 'Joy Butterflies', null, 'count', 3, null, '/checklists/zelda-minish-cap/joy-butterflies.png', 3),
  ('zelda-minish-cap.collection.swordsman-newsletters', 'zelda-minish-cap.collection', 'Swordsman Newsletters', null, 'count', 8, null, '/checklists/zelda-minish-cap/swordsman-newsletters.png', 4),
  ('zelda-minish-cap.collection.wind-crests', 'zelda-minish-cap.collection', 'Wind Crests', null, 'count', 8, null, '/checklists/zelda-minish-cap/wind-crests.png', 5),
  ('zelda-minish-cap.collection.golden-monsters', 'zelda-minish-cap.collection', 'Golden Monsters', null, 'count', 8, null, '/checklists/zelda-minish-cap/golden-monsters.png', 6),
  ('zelda-minish-cap.collection.keystone-fusions', 'zelda-minish-cap.collection', 'Keystone Fusions', null, 'count', 100, null, '/checklists/zelda-minish-cap/keystone-fusions.png', 7),
  ('zelda-minish-cap.dungeon-items.deepwood-shrine.dungeon-map', 'zelda-minish-cap.dungeon-items', 'Dungeon Map', 'Deepwood Shrine', 'check', 1, null, '/checklists/zelda-minish-cap/dungeon-map.png', 1),
  ('zelda-minish-cap.dungeon-items.deepwood-shrine.compass', 'zelda-minish-cap.dungeon-items', 'Compass', 'Deepwood Shrine', 'check', 1, null, '/checklists/zelda-minish-cap/compass.png', 2),
  ('zelda-minish-cap.dungeon-items.deepwood-shrine.big-key', 'zelda-minish-cap.dungeon-items', 'Big Key', 'Deepwood Shrine', 'check', 1, null, '/checklists/zelda-minish-cap/big-key.png', 3),
  ('zelda-minish-cap.dungeon-items.deepwood-shrine.heart-container', 'zelda-minish-cap.dungeon-items', 'Heart Container', 'Deepwood Shrine', 'check', 1, null, '/checklists/zelda-minish-cap/heart-container.png', 4),
  ('zelda-minish-cap.dungeon-items.cave-of-flames.dungeon-map', 'zelda-minish-cap.dungeon-items', 'Dungeon Map', 'Cave of Flames', 'check', 1, null, '/checklists/zelda-minish-cap/dungeon-map.png', 5),
  ('zelda-minish-cap.dungeon-items.cave-of-flames.compass', 'zelda-minish-cap.dungeon-items', 'Compass', 'Cave of Flames', 'check', 1, null, '/checklists/zelda-minish-cap/compass.png', 6),
  ('zelda-minish-cap.dungeon-items.cave-of-flames.big-key', 'zelda-minish-cap.dungeon-items', 'Big Key', 'Cave of Flames', 'check', 1, null, '/checklists/zelda-minish-cap/big-key.png', 7),
  ('zelda-minish-cap.dungeon-items.cave-of-flames.heart-container', 'zelda-minish-cap.dungeon-items', 'Heart Container', 'Cave of Flames', 'check', 1, null, '/checklists/zelda-minish-cap/heart-container.png', 8),
  ('zelda-minish-cap.dungeon-items.fortress-of-winds.dungeon-map', 'zelda-minish-cap.dungeon-items', 'Dungeon Map', 'Fortress of Winds', 'check', 1, null, '/checklists/zelda-minish-cap/dungeon-map.png', 9),
  ('zelda-minish-cap.dungeon-items.fortress-of-winds.compass', 'zelda-minish-cap.dungeon-items', 'Compass', 'Fortress of Winds', 'check', 1, null, '/checklists/zelda-minish-cap/compass.png', 10),
  ('zelda-minish-cap.dungeon-items.fortress-of-winds.big-key', 'zelda-minish-cap.dungeon-items', 'Big Key', 'Fortress of Winds', 'check', 1, null, '/checklists/zelda-minish-cap/big-key.png', 11),
  ('zelda-minish-cap.dungeon-items.fortress-of-winds.heart-container', 'zelda-minish-cap.dungeon-items', 'Heart Container', 'Fortress of Winds', 'check', 1, null, '/checklists/zelda-minish-cap/heart-container.png', 12),
  ('zelda-minish-cap.dungeon-items.temple-of-droplets.dungeon-map', 'zelda-minish-cap.dungeon-items', 'Dungeon Map', 'Temple of Droplets', 'check', 1, null, '/checklists/zelda-minish-cap/dungeon-map.png', 13),
  ('zelda-minish-cap.dungeon-items.temple-of-droplets.compass', 'zelda-minish-cap.dungeon-items', 'Compass', 'Temple of Droplets', 'check', 1, null, '/checklists/zelda-minish-cap/compass.png', 14),
  ('zelda-minish-cap.dungeon-items.temple-of-droplets.big-key', 'zelda-minish-cap.dungeon-items', 'Big Key', 'Temple of Droplets', 'check', 1, null, '/checklists/zelda-minish-cap/big-key.png', 15),
  ('zelda-minish-cap.dungeon-items.temple-of-droplets.heart-container', 'zelda-minish-cap.dungeon-items', 'Heart Container', 'Temple of Droplets', 'check', 1, null, '/checklists/zelda-minish-cap/heart-container.png', 16),
  ('zelda-minish-cap.dungeon-items.palace-of-winds.dungeon-map', 'zelda-minish-cap.dungeon-items', 'Dungeon Map', 'Palace of Winds', 'check', 1, null, '/checklists/zelda-minish-cap/dungeon-map.png', 17),
  ('zelda-minish-cap.dungeon-items.palace-of-winds.compass', 'zelda-minish-cap.dungeon-items', 'Compass', 'Palace of Winds', 'check', 1, null, '/checklists/zelda-minish-cap/compass.png', 18),
  ('zelda-minish-cap.dungeon-items.palace-of-winds.big-key', 'zelda-minish-cap.dungeon-items', 'Big Key', 'Palace of Winds', 'check', 1, null, '/checklists/zelda-minish-cap/big-key.png', 19),
  ('zelda-minish-cap.dungeon-items.palace-of-winds.heart-container', 'zelda-minish-cap.dungeon-items', 'Heart Container', 'Palace of Winds', 'check', 1, null, '/checklists/zelda-minish-cap/heart-container.png', 20),
  ('zelda-minish-cap.dungeon-items.dark-hyrule-castle.dungeon-map', 'zelda-minish-cap.dungeon-items', 'Dungeon Map', 'Dark Hyrule Castle', 'check', 1, null, '/checklists/zelda-minish-cap/dungeon-map.png', 21),
  ('zelda-minish-cap.dungeon-items.dark-hyrule-castle.compass', 'zelda-minish-cap.dungeon-items', 'Compass', 'Dark Hyrule Castle', 'check', 1, null, '/checklists/zelda-minish-cap/compass.png', 22),
  ('zelda-minish-cap.dungeon-items.dark-hyrule-castle.big-key', 'zelda-minish-cap.dungeon-items', 'Big Key', 'Dark Hyrule Castle', 'check', 1, null, '/checklists/zelda-minish-cap/big-key.png', 23),
  ('zelda-minish-cap.dungeon-items.dark-hyrule-castle.heart-container', 'zelda-minish-cap.dungeon-items', 'Heart Container', 'Dark Hyrule Castle', 'check', 1, null, '/checklists/zelda-minish-cap/heart-container.png', 24),
  ('zelda-minish-cap.other.unlock-all-6-picolyte-types', 'zelda-minish-cap.other', 'Unlock all 6 Picolyte Types', null, 'check', 1, null, '/checklists/zelda-minish-cap/unlock-all-6-picolyte-types.png', 1),
  ('zelda-minish-cap.other.find-a-home-for-two-of-din-nayru-or-farore', 'zelda-minish-cap.other', 'Find a home for two of Din, Nayru or Farore', null, 'check', 1, null, '/checklists/zelda-minish-cap/find-a-home-for-two-of-din-nayru-or-farore.png', 2),
  ('zelda-minish-cap.other.unlock-remote-bombs', 'zelda-minish-cap.other', 'Unlock Remote Bombs', null, 'check', 1, null, null, 3)
on conflict (id) do update set section_id = excluded.section_id, label = excluded.label, group_label = excluded.group_label, kind = excluded.kind, max_value = excluded.max_value, tiers = excluded.tiers, image = excluded.image, sort = excluded.sort;

-- Remove do banco o que não está mais neste arquivo
delete from checklist_items i using checklist_sections s
  where i.section_id = s.id and s.game_id = 'zelda-minish-cap'
    and i.id not in ('zelda-minish-cap.inventory.sword', 'zelda-minish-cap.inventory.gust-jar', 'zelda-minish-cap.inventory.cane-of-pacci', 'zelda-minish-cap.inventory.boomerang', 'zelda-minish-cap.inventory.shield', 'zelda-minish-cap.inventory.mole-mitts', 'zelda-minish-cap.inventory.flame-lantern', 'zelda-minish-cap.inventory.bombs', 'zelda-minish-cap.inventory.pegasus-boots', 'zelda-minish-cap.inventory.rocs-cape', 'zelda-minish-cap.inventory.ocarina-of-wind', 'zelda-minish-cap.inventory.bow', 'zelda-minish-cap.inventory.bottle-1', 'zelda-minish-cap.inventory.bottle-2', 'zelda-minish-cap.inventory.bottle-3', 'zelda-minish-cap.inventory.bottle-4', 'zelda-minish-cap.quest-status.tingle-trophy', 'zelda-minish-cap.quest-status.earth-element', 'zelda-minish-cap.quest-status.fire-element', 'zelda-minish-cap.quest-status.carlov-medal', 'zelda-minish-cap.quest-status.water-element', 'zelda-minish-cap.quest-status.wind-element', 'zelda-minish-cap.quest-status.grip-ring', 'zelda-minish-cap.quest-status.power-bracelets', 'zelda-minish-cap.quest-status.flippers', 'zelda-minish-cap.quest-status.bomb-bag-upgrades', 'zelda-minish-cap.quest-status.wallet-upgrades', 'zelda-minish-cap.quest-status.quiver-upgrades', 'zelda-minish-cap.collection.heart-pieces', 'zelda-minish-cap.collection.tiger-scrolls', 'zelda-minish-cap.collection.joy-butterflies', 'zelda-minish-cap.collection.swordsman-newsletters', 'zelda-minish-cap.collection.wind-crests', 'zelda-minish-cap.collection.golden-monsters', 'zelda-minish-cap.collection.keystone-fusions', 'zelda-minish-cap.dungeon-items.deepwood-shrine.dungeon-map', 'zelda-minish-cap.dungeon-items.deepwood-shrine.compass', 'zelda-minish-cap.dungeon-items.deepwood-shrine.big-key', 'zelda-minish-cap.dungeon-items.deepwood-shrine.heart-container', 'zelda-minish-cap.dungeon-items.cave-of-flames.dungeon-map', 'zelda-minish-cap.dungeon-items.cave-of-flames.compass', 'zelda-minish-cap.dungeon-items.cave-of-flames.big-key', 'zelda-minish-cap.dungeon-items.cave-of-flames.heart-container', 'zelda-minish-cap.dungeon-items.fortress-of-winds.dungeon-map', 'zelda-minish-cap.dungeon-items.fortress-of-winds.compass', 'zelda-minish-cap.dungeon-items.fortress-of-winds.big-key', 'zelda-minish-cap.dungeon-items.fortress-of-winds.heart-container', 'zelda-minish-cap.dungeon-items.temple-of-droplets.dungeon-map', 'zelda-minish-cap.dungeon-items.temple-of-droplets.compass', 'zelda-minish-cap.dungeon-items.temple-of-droplets.big-key', 'zelda-minish-cap.dungeon-items.temple-of-droplets.heart-container', 'zelda-minish-cap.dungeon-items.palace-of-winds.dungeon-map', 'zelda-minish-cap.dungeon-items.palace-of-winds.compass', 'zelda-minish-cap.dungeon-items.palace-of-winds.big-key', 'zelda-minish-cap.dungeon-items.palace-of-winds.heart-container', 'zelda-minish-cap.dungeon-items.dark-hyrule-castle.dungeon-map', 'zelda-minish-cap.dungeon-items.dark-hyrule-castle.compass', 'zelda-minish-cap.dungeon-items.dark-hyrule-castle.big-key', 'zelda-minish-cap.dungeon-items.dark-hyrule-castle.heart-container', 'zelda-minish-cap.other.unlock-all-6-picolyte-types', 'zelda-minish-cap.other.find-a-home-for-two-of-din-nayru-or-farore', 'zelda-minish-cap.other.unlock-remote-bombs');
delete from checklist_sections
  where game_id = 'zelda-minish-cap' and id not in ('zelda-minish-cap.inventory', 'zelda-minish-cap.quest-status', 'zelda-minish-cap.collection', 'zelda-minish-cap.dungeon-items', 'zelda-minish-cap.other');

commit;
