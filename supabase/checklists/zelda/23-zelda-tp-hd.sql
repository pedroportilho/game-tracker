-- Checklist: The Legend of Zelda: Twilight Princess HD (zelda-tp-hd)
-- Gerado por scripts/export-checklists.mjs (npm run checklists:export).
-- Pode rodar de novo no SQL Editor do Supabase: atualiza tudo e remove o que
-- saiu do arquivo. Depois, "Recarregar checklists" em Configurações.

begin;

insert into checklist_games (id, franchise_id, name, logo, sort, variant_of, variant_label) values
  ('zelda-tp-hd', 'zelda', 'The Legend of Zelda: Twilight Princess HD', '/checklists/zelda-tp-hd/logo.png', 23, 'zelda-tp', 'Wii U')
on conflict (id) do update set franchise_id = excluded.franchise_id, name = excluded.name, logo = excluded.logo, sort = excluded.sort, variant_of = excluded.variant_of, variant_label = excluded.variant_label;

insert into checklist_sections (id, game_id, name, layout, weight, sort) values
  ('zelda-tp-hd.inventory', 'zelda-tp-hd', 'Inventory', 'grid', 1, 1),
  ('zelda-tp-hd.quest-status', 'zelda-tp-hd', 'Quest Status', 'grid', 1, 2),
  ('zelda-tp-hd.equipment', 'zelda-tp-hd', 'Equipment', 'grid', 1, 3),
  ('zelda-tp-hd.collection', 'zelda-tp-hd', 'Collection', 'grid', 1, 4),
  ('zelda-tp-hd.dungeon-items', 'zelda-tp-hd', 'Dungeon Items', 'matrix', 1, 5),
  ('zelda-tp-hd.other', 'zelda-tp-hd', 'Other', 'grid', 1, 6),
  ('zelda-tp-hd.amiibo', 'zelda-tp-hd', 'Amiibo', 'grid', 0, 7)
on conflict (id) do update set game_id = excluded.game_id, name = excluded.name, layout = excluded.layout, weight = excluded.weight, sort = excluded.sort;

insert into checklist_items (id, section_id, label, group_label, kind, max_value, tiers, image, sort) values
  ('zelda-tp-hd.inventory.fishing-rod', 'zelda-tp-hd.inventory', 'Fishing Rod', null, 'check', 1, null, '/checklists/zelda-tp-hd/fishing-rod.png', 1),
  ('zelda-tp-hd.inventory.slingshot', 'zelda-tp-hd.inventory', 'Slingshot', null, 'check', 1, null, '/checklists/zelda-tp-hd/slingshot.png', 2),
  ('zelda-tp-hd.inventory.lantern', 'zelda-tp-hd.inventory', 'Lantern', null, 'check', 1, null, '/checklists/zelda-tp-hd/lantern.png', 3),
  ('zelda-tp-hd.inventory.gale-boomerang', 'zelda-tp-hd.inventory', 'Gale Boomerang', null, 'check', 1, null, '/checklists/zelda-tp-hd/gale-boomerang.png', 4),
  ('zelda-tp-hd.inventory.bomb-bag-1', 'zelda-tp-hd.inventory', 'Bomb Bag #1', null, 'check', 1, null, '/checklists/zelda-tp-hd/bomb-bag.png', 5),
  ('zelda-tp-hd.inventory.iron-boots', 'zelda-tp-hd.inventory', 'Iron Boots', null, 'check', 1, null, '/checklists/zelda-tp-hd/iron-boots.png', 6),
  ('zelda-tp-hd.inventory.heros-bow', 'zelda-tp-hd.inventory', 'Hero''s Bow', null, 'tier', 3, array['Quiver', 'Big Quiver', 'Giant Quiver'], '/checklists/zelda-tp-hd/heros-bow.png', 7),
  ('zelda-tp-hd.inventory.clawshot', 'zelda-tp-hd.inventory', 'Clawshot', null, 'tier', 2, array['Clawshot', 'Double Clawshot'], '/checklists/zelda-tp-hd/clawshot.png', 8),
  ('zelda-tp-hd.inventory.spinner', 'zelda-tp-hd.inventory', 'Spinner', null, 'check', 1, null, '/checklists/zelda-tp-hd/spinner.png', 9),
  ('zelda-tp-hd.inventory.bomb-bag-2', 'zelda-tp-hd.inventory', 'Bomb Bag #2', null, 'check', 1, null, '/checklists/zelda-tp-hd/bomb-bag.png', 10),
  ('zelda-tp-hd.inventory.ball-chain', 'zelda-tp-hd.inventory', 'Ball & Chain', null, 'check', 1, null, '/checklists/zelda-tp-hd/ball-chain.png', 11),
  ('zelda-tp-hd.inventory.dominion-rod', 'zelda-tp-hd.inventory', 'Dominion Rod', null, 'check', 1, null, '/checklists/zelda-tp-hd/dominion-rod.png', 12),
  ('zelda-tp-hd.inventory.ghost-lantern', 'zelda-tp-hd.inventory', 'Ghost Lantern', null, 'check', 1, null, '/checklists/zelda-tp-hd/ghost-lantern.png', 13),
  ('zelda-tp-hd.inventory.hawkeye', 'zelda-tp-hd.inventory', 'Hawkeye', null, 'check', 1, null, '/checklists/zelda-tp-hd/hawkeye.png', 14),
  ('zelda-tp-hd.inventory.bomb-bag-3', 'zelda-tp-hd.inventory', 'Bomb Bag #3', null, 'check', 1, null, '/checklists/zelda-tp-hd/bomb-bag.png', 15),
  ('zelda-tp-hd.inventory.bottle-1', 'zelda-tp-hd.inventory', 'Bottle #1', null, 'check', 1, null, '/checklists/zelda-tp-hd/bottle.png', 16),
  ('zelda-tp-hd.inventory.bottle-2', 'zelda-tp-hd.inventory', 'Bottle #2', null, 'check', 1, null, '/checklists/zelda-tp-hd/bottle.png', 17),
  ('zelda-tp-hd.inventory.bottle-3', 'zelda-tp-hd.inventory', 'Bottle #3', null, 'check', 1, null, '/checklists/zelda-tp-hd/bottle.png', 18),
  ('zelda-tp-hd.inventory.bottle-4', 'zelda-tp-hd.inventory', 'Bottle #4', null, 'check', 1, null, '/checklists/zelda-tp-hd/bottle.png', 19),
  ('zelda-tp-hd.inventory.horse-call', 'zelda-tp-hd.inventory', 'Horse Call', null, 'check', 1, null, '/checklists/zelda-tp-hd/horse-call.png', 20),
  ('zelda-tp-hd.quest-status.fused-shadow-1', 'zelda-tp-hd.quest-status', 'Fused Shadow #1', null, 'check', 1, null, '/checklists/zelda-tp-hd/fused-shadow.png', 1),
  ('zelda-tp-hd.quest-status.fused-shadow-2', 'zelda-tp-hd.quest-status', 'Fused Shadow #2', null, 'check', 1, null, '/checklists/zelda-tp-hd/fused-shadow-2.png', 2),
  ('zelda-tp-hd.quest-status.fused-shadow-3', 'zelda-tp-hd.quest-status', 'Fused Shadow #3', null, 'check', 1, null, '/checklists/zelda-tp-hd/fused-shadow-3.png', 3),
  ('zelda-tp-hd.quest-status.mirror-shard-1', 'zelda-tp-hd.quest-status', 'Mirror Shard #1', null, 'check', 1, null, '/checklists/zelda-tp-hd/mirror-shard.png', 4),
  ('zelda-tp-hd.quest-status.mirror-shard-2', 'zelda-tp-hd.quest-status', 'Mirror Shard #2', null, 'check', 1, null, '/checklists/zelda-tp-hd/mirror-shard.png', 5),
  ('zelda-tp-hd.quest-status.mirror-shard-3', 'zelda-tp-hd.quest-status', 'Mirror Shard #3', null, 'check', 1, null, '/checklists/zelda-tp-hd/mirror-shard.png', 6),
  ('zelda-tp-hd.quest-status.mirror-shard-4', 'zelda-tp-hd.quest-status', 'Mirror Shard #4', null, 'check', 1, null, '/checklists/zelda-tp-hd/mirror-shard.png', 7),
  ('zelda-tp-hd.quest-status.wallet', 'zelda-tp-hd.quest-status', 'Wallet', null, 'tier', 3, array['Big Wallet', 'Giant Wallet', 'Colossal Wallet'], '/checklists/zelda-tp-hd/wallet.png', 8),
  ('zelda-tp-hd.quest-status.giant-bomb-bag', 'zelda-tp-hd.quest-status', 'Giant Bomb Bag', null, 'check', 1, null, '/checklists/zelda-tp-hd/giant-bomb-bag.png', 9),
  ('zelda-tp-hd.quest-status.frog-lure', 'zelda-tp-hd.quest-status', 'Frog Lure', null, 'check', 1, null, '/checklists/zelda-tp-hd/frog-lure.png', 10),
  ('zelda-tp-hd.quest-status.sinking-lure', 'zelda-tp-hd.quest-status', 'Sinking Lure', null, 'check', 1, null, '/checklists/zelda-tp-hd/sinking-lure.png', 11),
  ('zelda-tp-hd.quest-status.coral-earring', 'zelda-tp-hd.quest-status', 'Coral Earring', null, 'check', 1, null, '/checklists/zelda-tp-hd/coral-earring.png', 12),
  ('zelda-tp-hd.equipment.wooden-ordon-shield', 'zelda-tp-hd.equipment', 'Wooden / Ordon Shield', null, 'check', 1, null, '/checklists/zelda-tp-hd/wooden-ordon-shield.png', 1),
  ('zelda-tp-hd.equipment.hylian-shield', 'zelda-tp-hd.equipment', 'Hylian Shield', null, 'check', 1, null, '/checklists/zelda-tp-hd/hylian-shield.png', 2),
  ('zelda-tp-hd.equipment.sword', 'zelda-tp-hd.equipment', 'Sword', null, 'tier', 2, array['Wooden Sword', 'Ordon Sword'], '/checklists/zelda-tp-hd/sword.png', 3),
  ('zelda-tp-hd.equipment.master-sword', 'zelda-tp-hd.equipment', 'Master Sword', null, 'check', 1, null, '/checklists/zelda-tp-hd/master-sword.png', 4),
  ('zelda-tp-hd.equipment.heros-clothes', 'zelda-tp-hd.equipment', 'Hero''s Clothes', null, 'check', 1, null, '/checklists/zelda-tp-hd/heros-clothes.png', 5),
  ('zelda-tp-hd.equipment.zora-armor', 'zelda-tp-hd.equipment', 'Zora Armor', null, 'check', 1, null, '/checklists/zelda-tp-hd/zora-armor.png', 6),
  ('zelda-tp-hd.equipment.magic-armor', 'zelda-tp-hd.equipment', 'Magic Armor', null, 'check', 1, null, '/checklists/zelda-tp-hd/magic-armor.png', 7),
  ('zelda-tp-hd.collection.poe-souls', 'zelda-tp-hd.collection', 'Poe Souls', null, 'count', 60, null, '/checklists/zelda-tp-hd/poe-souls.png', 1),
  ('zelda-tp-hd.collection.golden-bugs', 'zelda-tp-hd.collection', 'Golden Bugs', null, 'count', 24, null, '/checklists/zelda-tp-hd/golden-bugs.png', 2),
  ('zelda-tp-hd.collection.fishing-journal', 'zelda-tp-hd.collection', 'Fishing Journal', null, 'count', 6, null, '/checklists/zelda-tp-hd/fishing-journal.png', 3),
  ('zelda-tp-hd.collection.hidden-skills', 'zelda-tp-hd.collection', 'Hidden Skills', null, 'count', 7, null, '/checklists/zelda-tp-hd/hidden-skills.png', 4),
  ('zelda-tp-hd.collection.miiverse-stamps', 'zelda-tp-hd.collection', 'Miiverse Stamps', null, 'count', 50, null, '/checklists/zelda-tp-hd/miiverse-stamps.png', 5),
  ('zelda-tp-hd.collection.heart-pieces', 'zelda-tp-hd.collection', 'Heart Pieces', null, 'count', 45, null, '/checklists/zelda-tp-hd/heart-pieces.png', 6),
  ('zelda-tp-hd.dungeon-items.forest-temple.dungeon-map', 'zelda-tp-hd.dungeon-items', 'Dungeon Map', 'Forest Temple', 'check', 1, null, '/checklists/zelda-tp-hd/dungeon-map.png', 1),
  ('zelda-tp-hd.dungeon-items.forest-temple.compass', 'zelda-tp-hd.dungeon-items', 'Compass', 'Forest Temple', 'check', 1, null, '/checklists/zelda-tp-hd/compass.png', 2),
  ('zelda-tp-hd.dungeon-items.forest-temple.boss-key', 'zelda-tp-hd.dungeon-items', 'Boss Key', 'Forest Temple', 'check', 1, null, '/checklists/zelda-tp-hd/boss-key.png', 3),
  ('zelda-tp-hd.dungeon-items.forest-temple.heart-container', 'zelda-tp-hd.dungeon-items', 'Heart Container', 'Forest Temple', 'check', 1, null, '/checklists/zelda-tp-hd/heart-container.png', 4),
  ('zelda-tp-hd.dungeon-items.forest-temple.ooccoo', 'zelda-tp-hd.dungeon-items', 'Ooccoo', 'Forest Temple', 'check', 1, null, '/checklists/zelda-tp-hd/ooccoo.png', 5),
  ('zelda-tp-hd.dungeon-items.goron-mines.dungeon-map', 'zelda-tp-hd.dungeon-items', 'Dungeon Map', 'Goron Mines', 'check', 1, null, '/checklists/zelda-tp-hd/dungeon-map.png', 6),
  ('zelda-tp-hd.dungeon-items.goron-mines.compass', 'zelda-tp-hd.dungeon-items', 'Compass', 'Goron Mines', 'check', 1, null, '/checklists/zelda-tp-hd/compass.png', 7),
  ('zelda-tp-hd.dungeon-items.goron-mines.boss-key', 'zelda-tp-hd.dungeon-items', 'Boss Key', 'Goron Mines', 'check', 1, null, '/checklists/zelda-tp-hd/boss-key.png', 8),
  ('zelda-tp-hd.dungeon-items.goron-mines.heart-container', 'zelda-tp-hd.dungeon-items', 'Heart Container', 'Goron Mines', 'check', 1, null, '/checklists/zelda-tp-hd/heart-container.png', 9),
  ('zelda-tp-hd.dungeon-items.goron-mines.ooccoo', 'zelda-tp-hd.dungeon-items', 'Ooccoo', 'Goron Mines', 'check', 1, null, '/checklists/zelda-tp-hd/ooccoo.png', 10),
  ('zelda-tp-hd.dungeon-items.lakebed-temple.dungeon-map', 'zelda-tp-hd.dungeon-items', 'Dungeon Map', 'Lakebed Temple', 'check', 1, null, '/checklists/zelda-tp-hd/dungeon-map.png', 11),
  ('zelda-tp-hd.dungeon-items.lakebed-temple.compass', 'zelda-tp-hd.dungeon-items', 'Compass', 'Lakebed Temple', 'check', 1, null, '/checklists/zelda-tp-hd/compass.png', 12),
  ('zelda-tp-hd.dungeon-items.lakebed-temple.boss-key', 'zelda-tp-hd.dungeon-items', 'Boss Key', 'Lakebed Temple', 'check', 1, null, '/checklists/zelda-tp-hd/boss-key.png', 13),
  ('zelda-tp-hd.dungeon-items.lakebed-temple.heart-container', 'zelda-tp-hd.dungeon-items', 'Heart Container', 'Lakebed Temple', 'check', 1, null, '/checklists/zelda-tp-hd/heart-container.png', 14),
  ('zelda-tp-hd.dungeon-items.lakebed-temple.ooccoo', 'zelda-tp-hd.dungeon-items', 'Ooccoo', 'Lakebed Temple', 'check', 1, null, '/checklists/zelda-tp-hd/ooccoo.png', 15),
  ('zelda-tp-hd.dungeon-items.arbiters-grounds.dungeon-map', 'zelda-tp-hd.dungeon-items', 'Dungeon Map', 'Arbiter''s Grounds', 'check', 1, null, '/checklists/zelda-tp-hd/dungeon-map.png', 16),
  ('zelda-tp-hd.dungeon-items.arbiters-grounds.compass', 'zelda-tp-hd.dungeon-items', 'Compass', 'Arbiter''s Grounds', 'check', 1, null, '/checklists/zelda-tp-hd/compass.png', 17),
  ('zelda-tp-hd.dungeon-items.arbiters-grounds.boss-key', 'zelda-tp-hd.dungeon-items', 'Boss Key', 'Arbiter''s Grounds', 'check', 1, null, '/checklists/zelda-tp-hd/boss-key.png', 18),
  ('zelda-tp-hd.dungeon-items.arbiters-grounds.heart-container', 'zelda-tp-hd.dungeon-items', 'Heart Container', 'Arbiter''s Grounds', 'check', 1, null, '/checklists/zelda-tp-hd/heart-container.png', 19),
  ('zelda-tp-hd.dungeon-items.arbiters-grounds.ooccoo', 'zelda-tp-hd.dungeon-items', 'Ooccoo', 'Arbiter''s Grounds', 'check', 1, null, '/checklists/zelda-tp-hd/ooccoo.png', 20),
  ('zelda-tp-hd.dungeon-items.snowpeak-ruins.dungeon-map', 'zelda-tp-hd.dungeon-items', 'Dungeon Map', 'Snowpeak Ruins', 'check', 1, null, '/checklists/zelda-tp-hd/dungeon-map.png', 21),
  ('zelda-tp-hd.dungeon-items.snowpeak-ruins.compass', 'zelda-tp-hd.dungeon-items', 'Compass', 'Snowpeak Ruins', 'check', 1, null, '/checklists/zelda-tp-hd/compass.png', 22),
  ('zelda-tp-hd.dungeon-items.snowpeak-ruins.boss-key', 'zelda-tp-hd.dungeon-items', 'Boss Key', 'Snowpeak Ruins', 'check', 1, null, '/checklists/zelda-tp-hd/boss-key.png', 23),
  ('zelda-tp-hd.dungeon-items.snowpeak-ruins.heart-container', 'zelda-tp-hd.dungeon-items', 'Heart Container', 'Snowpeak Ruins', 'check', 1, null, '/checklists/zelda-tp-hd/heart-container.png', 24),
  ('zelda-tp-hd.dungeon-items.snowpeak-ruins.ooccoo', 'zelda-tp-hd.dungeon-items', 'Ooccoo', 'Snowpeak Ruins', 'check', 1, null, '/checklists/zelda-tp-hd/ooccoo.png', 25),
  ('zelda-tp-hd.dungeon-items.temple-of-time.dungeon-map', 'zelda-tp-hd.dungeon-items', 'Dungeon Map', 'Temple of Time', 'check', 1, null, '/checklists/zelda-tp-hd/dungeon-map.png', 26),
  ('zelda-tp-hd.dungeon-items.temple-of-time.compass', 'zelda-tp-hd.dungeon-items', 'Compass', 'Temple of Time', 'check', 1, null, '/checklists/zelda-tp-hd/compass.png', 27),
  ('zelda-tp-hd.dungeon-items.temple-of-time.boss-key', 'zelda-tp-hd.dungeon-items', 'Boss Key', 'Temple of Time', 'check', 1, null, '/checklists/zelda-tp-hd/boss-key.png', 28),
  ('zelda-tp-hd.dungeon-items.temple-of-time.heart-container', 'zelda-tp-hd.dungeon-items', 'Heart Container', 'Temple of Time', 'check', 1, null, '/checklists/zelda-tp-hd/heart-container.png', 29),
  ('zelda-tp-hd.dungeon-items.temple-of-time.ooccoo', 'zelda-tp-hd.dungeon-items', 'Ooccoo', 'Temple of Time', 'check', 1, null, '/checklists/zelda-tp-hd/ooccoo.png', 30),
  ('zelda-tp-hd.dungeon-items.city-in-the-sky.dungeon-map', 'zelda-tp-hd.dungeon-items', 'Dungeon Map', 'City in the Sky', 'check', 1, null, '/checklists/zelda-tp-hd/dungeon-map.png', 31),
  ('zelda-tp-hd.dungeon-items.city-in-the-sky.compass', 'zelda-tp-hd.dungeon-items', 'Compass', 'City in the Sky', 'check', 1, null, '/checklists/zelda-tp-hd/compass.png', 32),
  ('zelda-tp-hd.dungeon-items.city-in-the-sky.boss-key', 'zelda-tp-hd.dungeon-items', 'Boss Key', 'City in the Sky', 'check', 1, null, '/checklists/zelda-tp-hd/boss-key.png', 33),
  ('zelda-tp-hd.dungeon-items.city-in-the-sky.heart-container', 'zelda-tp-hd.dungeon-items', 'Heart Container', 'City in the Sky', 'check', 1, null, '/checklists/zelda-tp-hd/heart-container.png', 34),
  ('zelda-tp-hd.dungeon-items.city-in-the-sky.ooccoo', 'zelda-tp-hd.dungeon-items', 'Ooccoo', 'City in the Sky', 'check', 1, null, '/checklists/zelda-tp-hd/ooccoo.png', 35),
  ('zelda-tp-hd.dungeon-items.palace-of-twilight.dungeon-map', 'zelda-tp-hd.dungeon-items', 'Dungeon Map', 'Palace of Twilight', 'check', 1, null, '/checklists/zelda-tp-hd/dungeon-map.png', 36),
  ('zelda-tp-hd.dungeon-items.palace-of-twilight.compass', 'zelda-tp-hd.dungeon-items', 'Compass', 'Palace of Twilight', 'check', 1, null, '/checklists/zelda-tp-hd/compass.png', 37),
  ('zelda-tp-hd.dungeon-items.palace-of-twilight.boss-key', 'zelda-tp-hd.dungeon-items', 'Boss Key', 'Palace of Twilight', 'check', 1, null, '/checklists/zelda-tp-hd/boss-key.png', 38),
  ('zelda-tp-hd.dungeon-items.palace-of-twilight.heart-container', 'zelda-tp-hd.dungeon-items', 'Heart Container', 'Palace of Twilight', 'check', 1, null, '/checklists/zelda-tp-hd/heart-container.png', 39),
  ('zelda-tp-hd.dungeon-items.hyrule-castle.dungeon-map', 'zelda-tp-hd.dungeon-items', 'Dungeon Map', 'Hyrule Castle', 'check', 1, null, '/checklists/zelda-tp-hd/dungeon-map.png', 40),
  ('zelda-tp-hd.dungeon-items.hyrule-castle.compass', 'zelda-tp-hd.dungeon-items', 'Compass', 'Hyrule Castle', 'check', 1, null, '/checklists/zelda-tp-hd/compass.png', 41),
  ('zelda-tp-hd.dungeon-items.hyrule-castle.boss-key', 'zelda-tp-hd.dungeon-items', 'Boss Key', 'Hyrule Castle', 'check', 1, null, '/checklists/zelda-tp-hd/boss-key.png', 42),
  ('zelda-tp-hd.other.complete-all-64-levels-of-rollgoal', 'zelda-tp-hd.other', 'Complete all 64 levels of Rollgoal', null, 'check', 1, null, '/checklists/zelda-tp-hd/complete-all-64-levels-of-rollgoal.png', 1),
  ('zelda-tp-hd.other.complete-hero-mode', 'zelda-tp-hd.other', 'Complete Hero Mode', null, 'check', 1, null, '/checklists/zelda-tp-hd/complete-hero-mode.png', 2),
  ('zelda-tp-hd.other.complete-the-cave-of-ordeals', 'zelda-tp-hd.other', 'Complete the Cave of Ordeals', null, 'check', 1, null, '/checklists/zelda-tp-hd/complete-the-cave-of-ordeals.png', 3),
  ('zelda-tp-hd.other.collect-all-5-scents', 'zelda-tp-hd.other', 'Collect all 5 Scents', null, 'check', 1, null, '/checklists/zelda-tp-hd/collect-all-5-scents.png', 5),
  ('zelda-tp-hd.other.get-all-16-letters', 'zelda-tp-hd.other', 'Get all 16 Letters', null, 'check', 1, null, '/checklists/zelda-tp-hd/get-all-16-letters.png', 6),
  ('zelda-tp-hd.other.complete-the-cave-of-shadows', 'zelda-tp-hd.amiibo', 'Complete the Cave of Shadows', null, 'check', 1, null, '/checklists/zelda-tp-hd/complete-the-cave-of-shadows.png', 1)
on conflict (id) do update set section_id = excluded.section_id, label = excluded.label, group_label = excluded.group_label, kind = excluded.kind, max_value = excluded.max_value, tiers = excluded.tiers, image = excluded.image, sort = excluded.sort;

-- Remove do banco o que não está mais neste arquivo
delete from checklist_items i using checklist_sections s
  where i.section_id = s.id and s.game_id = 'zelda-tp-hd'
    and i.id not in ('zelda-tp-hd.inventory.fishing-rod', 'zelda-tp-hd.inventory.slingshot', 'zelda-tp-hd.inventory.lantern', 'zelda-tp-hd.inventory.gale-boomerang', 'zelda-tp-hd.inventory.bomb-bag-1', 'zelda-tp-hd.inventory.iron-boots', 'zelda-tp-hd.inventory.heros-bow', 'zelda-tp-hd.inventory.clawshot', 'zelda-tp-hd.inventory.spinner', 'zelda-tp-hd.inventory.bomb-bag-2', 'zelda-tp-hd.inventory.ball-chain', 'zelda-tp-hd.inventory.dominion-rod', 'zelda-tp-hd.inventory.ghost-lantern', 'zelda-tp-hd.inventory.hawkeye', 'zelda-tp-hd.inventory.bomb-bag-3', 'zelda-tp-hd.inventory.bottle-1', 'zelda-tp-hd.inventory.bottle-2', 'zelda-tp-hd.inventory.bottle-3', 'zelda-tp-hd.inventory.bottle-4', 'zelda-tp-hd.inventory.horse-call', 'zelda-tp-hd.quest-status.fused-shadow-1', 'zelda-tp-hd.quest-status.fused-shadow-2', 'zelda-tp-hd.quest-status.fused-shadow-3', 'zelda-tp-hd.quest-status.mirror-shard-1', 'zelda-tp-hd.quest-status.mirror-shard-2', 'zelda-tp-hd.quest-status.mirror-shard-3', 'zelda-tp-hd.quest-status.mirror-shard-4', 'zelda-tp-hd.quest-status.wallet', 'zelda-tp-hd.quest-status.giant-bomb-bag', 'zelda-tp-hd.quest-status.frog-lure', 'zelda-tp-hd.quest-status.sinking-lure', 'zelda-tp-hd.quest-status.coral-earring', 'zelda-tp-hd.equipment.wooden-ordon-shield', 'zelda-tp-hd.equipment.hylian-shield', 'zelda-tp-hd.equipment.sword', 'zelda-tp-hd.equipment.master-sword', 'zelda-tp-hd.equipment.heros-clothes', 'zelda-tp-hd.equipment.zora-armor', 'zelda-tp-hd.equipment.magic-armor', 'zelda-tp-hd.collection.poe-souls', 'zelda-tp-hd.collection.golden-bugs', 'zelda-tp-hd.collection.fishing-journal', 'zelda-tp-hd.collection.hidden-skills', 'zelda-tp-hd.collection.miiverse-stamps', 'zelda-tp-hd.collection.heart-pieces', 'zelda-tp-hd.dungeon-items.forest-temple.dungeon-map', 'zelda-tp-hd.dungeon-items.forest-temple.compass', 'zelda-tp-hd.dungeon-items.forest-temple.boss-key', 'zelda-tp-hd.dungeon-items.forest-temple.heart-container', 'zelda-tp-hd.dungeon-items.forest-temple.ooccoo', 'zelda-tp-hd.dungeon-items.goron-mines.dungeon-map', 'zelda-tp-hd.dungeon-items.goron-mines.compass', 'zelda-tp-hd.dungeon-items.goron-mines.boss-key', 'zelda-tp-hd.dungeon-items.goron-mines.heart-container', 'zelda-tp-hd.dungeon-items.goron-mines.ooccoo', 'zelda-tp-hd.dungeon-items.lakebed-temple.dungeon-map', 'zelda-tp-hd.dungeon-items.lakebed-temple.compass', 'zelda-tp-hd.dungeon-items.lakebed-temple.boss-key', 'zelda-tp-hd.dungeon-items.lakebed-temple.heart-container', 'zelda-tp-hd.dungeon-items.lakebed-temple.ooccoo', 'zelda-tp-hd.dungeon-items.arbiters-grounds.dungeon-map', 'zelda-tp-hd.dungeon-items.arbiters-grounds.compass', 'zelda-tp-hd.dungeon-items.arbiters-grounds.boss-key', 'zelda-tp-hd.dungeon-items.arbiters-grounds.heart-container', 'zelda-tp-hd.dungeon-items.arbiters-grounds.ooccoo', 'zelda-tp-hd.dungeon-items.snowpeak-ruins.dungeon-map', 'zelda-tp-hd.dungeon-items.snowpeak-ruins.compass', 'zelda-tp-hd.dungeon-items.snowpeak-ruins.boss-key', 'zelda-tp-hd.dungeon-items.snowpeak-ruins.heart-container', 'zelda-tp-hd.dungeon-items.snowpeak-ruins.ooccoo', 'zelda-tp-hd.dungeon-items.temple-of-time.dungeon-map', 'zelda-tp-hd.dungeon-items.temple-of-time.compass', 'zelda-tp-hd.dungeon-items.temple-of-time.boss-key', 'zelda-tp-hd.dungeon-items.temple-of-time.heart-container', 'zelda-tp-hd.dungeon-items.temple-of-time.ooccoo', 'zelda-tp-hd.dungeon-items.city-in-the-sky.dungeon-map', 'zelda-tp-hd.dungeon-items.city-in-the-sky.compass', 'zelda-tp-hd.dungeon-items.city-in-the-sky.boss-key', 'zelda-tp-hd.dungeon-items.city-in-the-sky.heart-container', 'zelda-tp-hd.dungeon-items.city-in-the-sky.ooccoo', 'zelda-tp-hd.dungeon-items.palace-of-twilight.dungeon-map', 'zelda-tp-hd.dungeon-items.palace-of-twilight.compass', 'zelda-tp-hd.dungeon-items.palace-of-twilight.boss-key', 'zelda-tp-hd.dungeon-items.palace-of-twilight.heart-container', 'zelda-tp-hd.dungeon-items.hyrule-castle.dungeon-map', 'zelda-tp-hd.dungeon-items.hyrule-castle.compass', 'zelda-tp-hd.dungeon-items.hyrule-castle.boss-key', 'zelda-tp-hd.other.complete-all-64-levels-of-rollgoal', 'zelda-tp-hd.other.complete-hero-mode', 'zelda-tp-hd.other.complete-the-cave-of-ordeals', 'zelda-tp-hd.other.collect-all-5-scents', 'zelda-tp-hd.other.get-all-16-letters', 'zelda-tp-hd.other.complete-the-cave-of-shadows');
delete from checklist_sections
  where game_id = 'zelda-tp-hd' and id not in ('zelda-tp-hd.inventory', 'zelda-tp-hd.quest-status', 'zelda-tp-hd.equipment', 'zelda-tp-hd.collection', 'zelda-tp-hd.dungeon-items', 'zelda-tp-hd.other', 'zelda-tp-hd.amiibo');

commit;
