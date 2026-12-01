-- Checklist: Oracle of Seasons (zelda-oos)
-- Gerado por scripts/export-checklists.mjs (npm run checklists:export).
-- Pode rodar de novo no SQL Editor do Supabase: atualiza tudo e remove o que
-- saiu do arquivo. Depois, "Recarregar checklists" em Configurações.

begin;

insert into checklist_games (id, franchise_id, name, logo, sort, variant_of, variant_label) values
  ('zelda-oos', 'zelda', 'Oracle of Seasons', '/checklists/zelda-oos/logo.png', 11, null, null)
on conflict (id) do update set franchise_id = excluded.franchise_id, name = excluded.name, logo = excluded.logo, sort = excluded.sort, variant_of = excluded.variant_of, variant_label = excluded.variant_label;

insert into checklist_sections (id, game_id, name, layout, weight, sort) values
  ('zelda-oos.inventory', 'zelda-oos', 'Inventory', 'grid', 1, 1),
  ('zelda-oos.essences', 'zelda-oos', 'Essences', 'grid', 1, 2),
  ('zelda-oos.equipment', 'zelda-oos', 'Equipment', 'grid', 1, 3),
  ('zelda-oos.collection', 'zelda-oos', 'Collection', 'grid', 1, 4),
  ('zelda-oos.dungeon-items', 'zelda-oos', 'Dungeon Items', 'matrix', 1, 5),
  ('zelda-oos.other', 'zelda-oos', 'Other', 'grid', 1, 6)
on conflict (id) do update set game_id = excluded.game_id, name = excluded.name, layout = excluded.layout, weight = excluded.weight, sort = excluded.sort;

insert into checklist_items (id, section_id, label, group_label, kind, max_value, tiers, image, sort) values
  ('zelda-oos.inventory.sword', 'zelda-oos.inventory', 'Sword', null, 'tier', 3, array['Wooden Sword', 'Noble Sword', 'Master Sword'], '/checklists/zelda-oos/sword.png', 1),
  ('zelda-oos.inventory.shield', 'zelda-oos.inventory', 'Shield', null, 'tier', 3, array['Wooden Shield', 'Iron Shield', 'Mirror Shield'], '/checklists/zelda-oos/shield.png', 2),
  ('zelda-oos.inventory.seeds', 'zelda-oos.inventory', 'Seeds', null, 'tier', 3, array['Seeds x20', 'Seeds x50', 'Seeds x99'], '/checklists/zelda-oos/seeds.png', 3),
  ('zelda-oos.inventory.bombs', 'zelda-oos.inventory', 'Bombs', null, 'tier', 3, array['Bombs x20', 'Bombs x30', 'Bombs x50'], '/checklists/zelda-oos/bombs.png', 4),
  ('zelda-oos.inventory.boomerang', 'zelda-oos.inventory', 'Boomerang', null, 'tier', 2, array['Boomerang', 'Magical Boomerang'], '/checklists/zelda-oos/boomerang.png', 5),
  ('zelda-oos.inventory.rod-of-seasons', 'zelda-oos.inventory', 'Rod of Seasons', null, 'tier', 5, array['Empty', '1/4 Restored', 'Half Restored', '3/4 Restored', 'Fully Restored'], '/checklists/zelda-oos/rod-of-seasons.png', 6),
  ('zelda-oos.inventory.shovel', 'zelda-oos.inventory', 'Shovel', null, 'check', 1, null, '/checklists/zelda-oos/shovel.png', 7),
  ('zelda-oos.inventory.power-bracelet', 'zelda-oos.inventory', 'Power Bracelet', null, 'check', 1, null, '/checklists/zelda-oos/power-bracelet.png', 8),
  ('zelda-oos.inventory.rocs-feather-cape', 'zelda-oos.inventory', 'Roc''s Feather / Cape', null, 'tier', 2, array['Roc''s Feather', 'Roc''s Cape'], '/checklists/zelda-oos/rocs-feather-cape.png', 9),
  ('zelda-oos.inventory.flute', 'zelda-oos.inventory', 'Flute', null, 'check', 1, null, '/checklists/zelda-oos/flute.png', 10),
  ('zelda-oos.inventory.slingshot', 'zelda-oos.inventory', 'Slingshot', null, 'tier', 2, array['Slingshot', 'Hyper Slingshot'], '/checklists/zelda-oos/slingshot.png', 11),
  ('zelda-oos.inventory.magnetic-gloves', 'zelda-oos.inventory', 'Magnetic Gloves', null, 'check', 1, null, '/checklists/zelda-oos/magnetic-gloves.png', 12),
  ('zelda-oos.inventory.bombchu', 'zelda-oos.inventory', 'Bombchu', null, 'check', 1, null, '/checklists/zelda-oos/bombchu.png', 13),
  ('zelda-oos.inventory.biggorons-sword', 'zelda-oos.inventory', 'Biggoron''s Sword', null, 'check', 1, null, '/checklists/zelda-oos/biggorons-sword.png', 14),
  ('zelda-oos.essences.fertile-soil', 'zelda-oos.essences', 'Fertile Soil', null, 'check', 1, null, '/checklists/zelda-oos/fertile-soil.png', 1),
  ('zelda-oos.essences.gift-of-time', 'zelda-oos.essences', 'Gift of Time', null, 'check', 1, null, '/checklists/zelda-oos/gift-of-time.png', 2),
  ('zelda-oos.essences.bright-sun', 'zelda-oos.essences', 'Bright Sun', null, 'check', 1, null, '/checklists/zelda-oos/bright-sun.png', 3),
  ('zelda-oos.essences.soothing-rain', 'zelda-oos.essences', 'Soothing Rain', null, 'check', 1, null, '/checklists/zelda-oos/soothing-rain.png', 4),
  ('zelda-oos.essences.huge-maku-seed', 'zelda-oos.essences', 'Huge Maku Seed', null, 'check', 1, null, '/checklists/zelda-oos/huge-maku-seed.png', 5),
  ('zelda-oos.essences.nurturing-warmth', 'zelda-oos.essences', 'Nurturing Warmth', null, 'check', 1, null, '/checklists/zelda-oos/nurturing-warmth.png', 6),
  ('zelda-oos.essences.blowing-wind', 'zelda-oos.essences', 'Blowing Wind', null, 'check', 1, null, '/checklists/zelda-oos/blowing-wind.png', 7),
  ('zelda-oos.essences.seed-of-life', 'zelda-oos.essences', 'Seed of Life', null, 'check', 1, null, '/checklists/zelda-oos/seed-of-life.png', 8),
  ('zelda-oos.essences.changing-seasons', 'zelda-oos.essences', 'Changing Seasons', null, 'check', 1, null, '/checklists/zelda-oos/changing-seasons.png', 9),
  ('zelda-oos.equipment.trading-sequence', 'zelda-oos.equipment', 'Trading Sequence', null, 'tier', 12, array['Cuccodex', 'Lon Lon Egg', 'Ghastly Doll', 'Iron Pot', 'Lava Soup', 'Goron Vase', 'Fish', 'Megaphone', 'Mushroom', 'Wooden Bird', 'Engine Grease', 'Phonograph'], '/checklists/zelda-oos/trading-sequence.png', 1),
  ('zelda-oos.equipment.iron', 'zelda-oos.equipment', 'Iron', null, 'tier', 3, array['One Ore', 'Two Ore', 'Hard Ore'], '/checklists/zelda-oos/iron.png', 2),
  ('zelda-oos.equipment.members-card', 'zelda-oos.equipment', 'Member''s Card', null, 'check', 1, null, '/checklists/zelda-oos/members-card.png', 3),
  ('zelda-oos.equipment.pirates-bell', 'zelda-oos.equipment', 'Pirate''s Bell', null, 'check', 1, null, '/checklists/zelda-oos/pirates-bell.png', 4),
  ('zelda-oos.equipment.gnarled-key', 'zelda-oos.equipment', 'Gnarled Key', null, 'check', 1, null, '/checklists/zelda-oos/gnarled-key.png', 5),
  ('zelda-oos.equipment.floodgate-key', 'zelda-oos.equipment', 'Floodgate Key', null, 'check', 1, null, '/checklists/zelda-oos/floodgate-key.png', 6),
  ('zelda-oos.equipment.dragon-key', 'zelda-oos.equipment', 'Dragon Key', null, 'check', 1, null, '/checklists/zelda-oos/dragon-key.png', 7),
  ('zelda-oos.equipment.treasure-map', 'zelda-oos.equipment', 'Treasure Map', null, 'check', 1, null, '/checklists/zelda-oos/treasure-map.png', 8),
  ('zelda-oos.equipment.zoras-flippers', 'zelda-oos.equipment', 'Zora''s Flippers', null, 'check', 1, null, '/checklists/zelda-oos/zoras-flippers.png', 9),
  ('zelda-oos.collection.ring-box', 'zelda-oos.collection', 'Ring Box', null, 'tier', 3, array['L-1', 'L-2', 'L-3'], '/checklists/zelda-oos/ring-box.png', 1),
  ('zelda-oos.collection.rings', 'zelda-oos.collection', 'Rings', null, 'count', 64, null, '/checklists/zelda-oos/rings.png', 2),
  ('zelda-oos.collection.heart-pieces', 'zelda-oos.collection', 'Heart Pieces', null, 'count', 12, null, '/checklists/zelda-oos/heart-pieces.png', 3),
  ('zelda-oos.dungeon-items.gnarled-root-dungeon.dungeon-map', 'zelda-oos.dungeon-items', 'Dungeon Map', 'Gnarled Root Dungeon', 'check', 1, null, '/checklists/zelda-oos/dungeon-map.png', 1),
  ('zelda-oos.dungeon-items.gnarled-root-dungeon.compass', 'zelda-oos.dungeon-items', 'Compass', 'Gnarled Root Dungeon', 'check', 1, null, '/checklists/zelda-oos/compass.png', 2),
  ('zelda-oos.dungeon-items.gnarled-root-dungeon.boss-key', 'zelda-oos.dungeon-items', 'Boss Key', 'Gnarled Root Dungeon', 'check', 1, null, '/checklists/zelda-oos/boss-key.png', 3),
  ('zelda-oos.dungeon-items.gnarled-root-dungeon.heart-container', 'zelda-oos.dungeon-items', 'Heart Container', 'Gnarled Root Dungeon', 'check', 1, null, '/checklists/zelda-oos/heart-container.png', 4),
  ('zelda-oos.dungeon-items.snakes-remains.dungeon-map', 'zelda-oos.dungeon-items', 'Dungeon Map', 'Snake''s Remains', 'check', 1, null, '/checklists/zelda-oos/dungeon-map.png', 5),
  ('zelda-oos.dungeon-items.snakes-remains.compass', 'zelda-oos.dungeon-items', 'Compass', 'Snake''s Remains', 'check', 1, null, '/checklists/zelda-oos/compass.png', 6),
  ('zelda-oos.dungeon-items.snakes-remains.boss-key', 'zelda-oos.dungeon-items', 'Boss Key', 'Snake''s Remains', 'check', 1, null, '/checklists/zelda-oos/boss-key.png', 7),
  ('zelda-oos.dungeon-items.snakes-remains.heart-container', 'zelda-oos.dungeon-items', 'Heart Container', 'Snake''s Remains', 'check', 1, null, '/checklists/zelda-oos/heart-container.png', 8),
  ('zelda-oos.dungeon-items.poison-moths-lair.dungeon-map', 'zelda-oos.dungeon-items', 'Dungeon Map', 'Poison Moth''s Lair', 'check', 1, null, '/checklists/zelda-oos/dungeon-map.png', 9),
  ('zelda-oos.dungeon-items.poison-moths-lair.compass', 'zelda-oos.dungeon-items', 'Compass', 'Poison Moth''s Lair', 'check', 1, null, '/checklists/zelda-oos/compass.png', 10),
  ('zelda-oos.dungeon-items.poison-moths-lair.boss-key', 'zelda-oos.dungeon-items', 'Boss Key', 'Poison Moth''s Lair', 'check', 1, null, '/checklists/zelda-oos/boss-key.png', 11),
  ('zelda-oos.dungeon-items.poison-moths-lair.heart-container', 'zelda-oos.dungeon-items', 'Heart Container', 'Poison Moth''s Lair', 'check', 1, null, '/checklists/zelda-oos/heart-container.png', 12),
  ('zelda-oos.dungeon-items.dancing-dragon-dungeon.dungeon-map', 'zelda-oos.dungeon-items', 'Dungeon Map', 'Dancing Dragon Dungeon', 'check', 1, null, '/checklists/zelda-oos/dungeon-map.png', 13),
  ('zelda-oos.dungeon-items.dancing-dragon-dungeon.compass', 'zelda-oos.dungeon-items', 'Compass', 'Dancing Dragon Dungeon', 'check', 1, null, '/checklists/zelda-oos/compass.png', 14),
  ('zelda-oos.dungeon-items.dancing-dragon-dungeon.boss-key', 'zelda-oos.dungeon-items', 'Boss Key', 'Dancing Dragon Dungeon', 'check', 1, null, '/checklists/zelda-oos/boss-key.png', 15),
  ('zelda-oos.dungeon-items.dancing-dragon-dungeon.heart-container', 'zelda-oos.dungeon-items', 'Heart Container', 'Dancing Dragon Dungeon', 'check', 1, null, '/checklists/zelda-oos/heart-container.png', 16),
  ('zelda-oos.dungeon-items.unicorns-cave.dungeon-map', 'zelda-oos.dungeon-items', 'Dungeon Map', 'Unicorn''s Cave', 'check', 1, null, '/checklists/zelda-oos/dungeon-map.png', 17),
  ('zelda-oos.dungeon-items.unicorns-cave.compass', 'zelda-oos.dungeon-items', 'Compass', 'Unicorn''s Cave', 'check', 1, null, '/checklists/zelda-oos/compass.png', 18),
  ('zelda-oos.dungeon-items.unicorns-cave.boss-key', 'zelda-oos.dungeon-items', 'Boss Key', 'Unicorn''s Cave', 'check', 1, null, '/checklists/zelda-oos/boss-key.png', 19),
  ('zelda-oos.dungeon-items.unicorns-cave.heart-container', 'zelda-oos.dungeon-items', 'Heart Container', 'Unicorn''s Cave', 'check', 1, null, '/checklists/zelda-oos/heart-container.png', 20),
  ('zelda-oos.dungeon-items.ancient-ruins.dungeon-map', 'zelda-oos.dungeon-items', 'Dungeon Map', 'Ancient Ruins', 'check', 1, null, '/checklists/zelda-oos/dungeon-map.png', 21),
  ('zelda-oos.dungeon-items.ancient-ruins.compass', 'zelda-oos.dungeon-items', 'Compass', 'Ancient Ruins', 'check', 1, null, '/checklists/zelda-oos/compass.png', 22),
  ('zelda-oos.dungeon-items.ancient-ruins.boss-key', 'zelda-oos.dungeon-items', 'Boss Key', 'Ancient Ruins', 'check', 1, null, '/checklists/zelda-oos/boss-key.png', 23),
  ('zelda-oos.dungeon-items.ancient-ruins.heart-container', 'zelda-oos.dungeon-items', 'Heart Container', 'Ancient Ruins', 'check', 1, null, '/checklists/zelda-oos/heart-container.png', 24),
  ('zelda-oos.dungeon-items.explorers-crypt.dungeon-map', 'zelda-oos.dungeon-items', 'Dungeon Map', 'Explorer''s Crypt', 'check', 1, null, '/checklists/zelda-oos/dungeon-map.png', 25),
  ('zelda-oos.dungeon-items.explorers-crypt.compass', 'zelda-oos.dungeon-items', 'Compass', 'Explorer''s Crypt', 'check', 1, null, '/checklists/zelda-oos/compass.png', 26),
  ('zelda-oos.dungeon-items.explorers-crypt.boss-key', 'zelda-oos.dungeon-items', 'Boss Key', 'Explorer''s Crypt', 'check', 1, null, '/checklists/zelda-oos/boss-key.png', 27),
  ('zelda-oos.dungeon-items.explorers-crypt.heart-container', 'zelda-oos.dungeon-items', 'Heart Container', 'Explorer''s Crypt', 'check', 1, null, '/checklists/zelda-oos/heart-container.png', 28),
  ('zelda-oos.dungeon-items.sword-shield-maze.dungeon-map', 'zelda-oos.dungeon-items', 'Dungeon Map', 'Sword & Shield Maze', 'check', 1, null, '/checklists/zelda-oos/dungeon-map.png', 29),
  ('zelda-oos.dungeon-items.sword-shield-maze.compass', 'zelda-oos.dungeon-items', 'Compass', 'Sword & Shield Maze', 'check', 1, null, '/checklists/zelda-oos/compass.png', 30),
  ('zelda-oos.dungeon-items.sword-shield-maze.boss-key', 'zelda-oos.dungeon-items', 'Boss Key', 'Sword & Shield Maze', 'check', 1, null, '/checklists/zelda-oos/boss-key.png', 31),
  ('zelda-oos.dungeon-items.sword-shield-maze.heart-container', 'zelda-oos.dungeon-items', 'Heart Container', 'Sword & Shield Maze', 'check', 1, null, '/checklists/zelda-oos/heart-container.png', 32),
  ('zelda-oos.other.find-all-16-patches-of-soft-soil', 'zelda-oos.other', 'Find all 16 patches of Soft Soil', null, 'check', 1, null, '/checklists/zelda-oos/find-all-16-patches-of-soft-soil.png', 1),
  ('zelda-oos.other.see-bipsom-to-adulthood', 'zelda-oos.other', 'See Bipsom to adulthood', null, 'check', 1, null, '/checklists/zelda-oos/see-bipsom-to-adulthood.png', 2),
  ('zelda-oos.other.complete-a-linked-game', 'zelda-oos.other', 'Complete a Linked Game', null, 'check', 1, null, '/checklists/zelda-oos/complete-a-linked-game.png', 3)
on conflict (id) do update set section_id = excluded.section_id, label = excluded.label, group_label = excluded.group_label, kind = excluded.kind, max_value = excluded.max_value, tiers = excluded.tiers, image = excluded.image, sort = excluded.sort;

-- Remove do banco o que não está mais neste arquivo
delete from checklist_items i using checklist_sections s
  where i.section_id = s.id and s.game_id = 'zelda-oos'
    and i.id not in ('zelda-oos.inventory.sword', 'zelda-oos.inventory.shield', 'zelda-oos.inventory.seeds', 'zelda-oos.inventory.bombs', 'zelda-oos.inventory.boomerang', 'zelda-oos.inventory.rod-of-seasons', 'zelda-oos.inventory.shovel', 'zelda-oos.inventory.power-bracelet', 'zelda-oos.inventory.rocs-feather-cape', 'zelda-oos.inventory.flute', 'zelda-oos.inventory.slingshot', 'zelda-oos.inventory.magnetic-gloves', 'zelda-oos.inventory.bombchu', 'zelda-oos.inventory.biggorons-sword', 'zelda-oos.essences.fertile-soil', 'zelda-oos.essences.gift-of-time', 'zelda-oos.essences.bright-sun', 'zelda-oos.essences.soothing-rain', 'zelda-oos.essences.huge-maku-seed', 'zelda-oos.essences.nurturing-warmth', 'zelda-oos.essences.blowing-wind', 'zelda-oos.essences.seed-of-life', 'zelda-oos.essences.changing-seasons', 'zelda-oos.equipment.trading-sequence', 'zelda-oos.equipment.iron', 'zelda-oos.equipment.members-card', 'zelda-oos.equipment.pirates-bell', 'zelda-oos.equipment.gnarled-key', 'zelda-oos.equipment.floodgate-key', 'zelda-oos.equipment.dragon-key', 'zelda-oos.equipment.treasure-map', 'zelda-oos.equipment.zoras-flippers', 'zelda-oos.collection.ring-box', 'zelda-oos.collection.rings', 'zelda-oos.collection.heart-pieces', 'zelda-oos.dungeon-items.gnarled-root-dungeon.dungeon-map', 'zelda-oos.dungeon-items.gnarled-root-dungeon.compass', 'zelda-oos.dungeon-items.gnarled-root-dungeon.boss-key', 'zelda-oos.dungeon-items.gnarled-root-dungeon.heart-container', 'zelda-oos.dungeon-items.snakes-remains.dungeon-map', 'zelda-oos.dungeon-items.snakes-remains.compass', 'zelda-oos.dungeon-items.snakes-remains.boss-key', 'zelda-oos.dungeon-items.snakes-remains.heart-container', 'zelda-oos.dungeon-items.poison-moths-lair.dungeon-map', 'zelda-oos.dungeon-items.poison-moths-lair.compass', 'zelda-oos.dungeon-items.poison-moths-lair.boss-key', 'zelda-oos.dungeon-items.poison-moths-lair.heart-container', 'zelda-oos.dungeon-items.dancing-dragon-dungeon.dungeon-map', 'zelda-oos.dungeon-items.dancing-dragon-dungeon.compass', 'zelda-oos.dungeon-items.dancing-dragon-dungeon.boss-key', 'zelda-oos.dungeon-items.dancing-dragon-dungeon.heart-container', 'zelda-oos.dungeon-items.unicorns-cave.dungeon-map', 'zelda-oos.dungeon-items.unicorns-cave.compass', 'zelda-oos.dungeon-items.unicorns-cave.boss-key', 'zelda-oos.dungeon-items.unicorns-cave.heart-container', 'zelda-oos.dungeon-items.ancient-ruins.dungeon-map', 'zelda-oos.dungeon-items.ancient-ruins.compass', 'zelda-oos.dungeon-items.ancient-ruins.boss-key', 'zelda-oos.dungeon-items.ancient-ruins.heart-container', 'zelda-oos.dungeon-items.explorers-crypt.dungeon-map', 'zelda-oos.dungeon-items.explorers-crypt.compass', 'zelda-oos.dungeon-items.explorers-crypt.boss-key', 'zelda-oos.dungeon-items.explorers-crypt.heart-container', 'zelda-oos.dungeon-items.sword-shield-maze.dungeon-map', 'zelda-oos.dungeon-items.sword-shield-maze.compass', 'zelda-oos.dungeon-items.sword-shield-maze.boss-key', 'zelda-oos.dungeon-items.sword-shield-maze.heart-container', 'zelda-oos.other.find-all-16-patches-of-soft-soil', 'zelda-oos.other.see-bipsom-to-adulthood', 'zelda-oos.other.complete-a-linked-game');
delete from checklist_sections
  where game_id = 'zelda-oos' and id not in ('zelda-oos.inventory', 'zelda-oos.essences', 'zelda-oos.equipment', 'zelda-oos.collection', 'zelda-oos.dungeon-items', 'zelda-oos.other');

commit;
