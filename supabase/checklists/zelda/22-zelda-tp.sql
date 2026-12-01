-- Checklist: The Legend of Zelda: Twilight Princess (zelda-tp)
-- Gerado por scripts/export-checklists.mjs (npm run checklists:export).
-- Pode rodar de novo no SQL Editor do Supabase: atualiza tudo e remove o que
-- saiu do arquivo. Depois, "Recarregar checklists" em Configurações.

begin;

insert into checklist_games (id, franchise_id, name, logo, sort, variant_of, variant_label) values
  ('zelda-tp', 'zelda', 'The Legend of Zelda: Twilight Princess', '/checklists/zelda-tp/logo.png', 22, null, 'GameCube')
on conflict (id) do update set franchise_id = excluded.franchise_id, name = excluded.name, logo = excluded.logo, sort = excluded.sort, variant_of = excluded.variant_of, variant_label = excluded.variant_label;

insert into checklist_sections (id, game_id, name, layout, weight, sort) values
  ('zelda-tp.inventory', 'zelda-tp', 'Inventory', 'grid', 1, 1),
  ('zelda-tp.quest-status', 'zelda-tp', 'Quest Status', 'grid', 1, 2),
  ('zelda-tp.equipment', 'zelda-tp', 'Equipment', 'grid', 1, 3),
  ('zelda-tp.collection', 'zelda-tp', 'Collection', 'grid', 1, 4),
  ('zelda-tp.dungeon-items', 'zelda-tp', 'Dungeon Items', 'matrix', 1, 5),
  ('zelda-tp.other', 'zelda-tp', 'Other', 'grid', 1, 6)
on conflict (id) do update set game_id = excluded.game_id, name = excluded.name, layout = excluded.layout, weight = excluded.weight, sort = excluded.sort;

insert into checklist_items (id, section_id, label, group_label, kind, max_value, tiers, image, sort) values
  ('zelda-tp.inventory.fishing-rod', 'zelda-tp.inventory', 'Fishing Rod', null, 'check', 1, null, '/checklists/zelda-tp/fishing-rod.png', 1),
  ('zelda-tp.inventory.slingshot', 'zelda-tp.inventory', 'Slingshot', null, 'check', 1, null, '/checklists/zelda-tp/slingshot.png', 2),
  ('zelda-tp.inventory.lantern', 'zelda-tp.inventory', 'Lantern', null, 'check', 1, null, '/checklists/zelda-tp/lantern.png', 3),
  ('zelda-tp.inventory.gale-boomerang', 'zelda-tp.inventory', 'Gale Boomerang', null, 'check', 1, null, '/checklists/zelda-tp/gale-boomerang.png', 4),
  ('zelda-tp.inventory.bomb-bag-1', 'zelda-tp.inventory', 'Bomb Bag #1', null, 'check', 1, null, '/checklists/zelda-tp/bomb-bag.png', 5),
  ('zelda-tp.inventory.iron-boots', 'zelda-tp.inventory', 'Iron Boots', null, 'check', 1, null, '/checklists/zelda-tp/iron-boots.png', 6),
  ('zelda-tp.inventory.heros-bow', 'zelda-tp.inventory', 'Hero''s Bow', null, 'tier', 3, array['Quiver', 'Big Quiver', 'Giant Quiver'], '/checklists/zelda-tp/heros-bow.png', 7),
  ('zelda-tp.inventory.clawshot', 'zelda-tp.inventory', 'Clawshot', null, 'tier', 2, array['Clawshot', 'Double Clawshot'], '/checklists/zelda-tp/clawshot.png', 8),
  ('zelda-tp.inventory.spinner', 'zelda-tp.inventory', 'Spinner', null, 'check', 1, null, '/checklists/zelda-tp/spinner.png', 9),
  ('zelda-tp.inventory.bomb-bag-2', 'zelda-tp.inventory', 'Bomb Bag #2', null, 'check', 1, null, '/checklists/zelda-tp/bomb-bag.png', 10),
  ('zelda-tp.inventory.ball-chain', 'zelda-tp.inventory', 'Ball & Chain', null, 'check', 1, null, '/checklists/zelda-tp/ball-chain.png', 11),
  ('zelda-tp.inventory.dominion-rod', 'zelda-tp.inventory', 'Dominion Rod', null, 'check', 1, null, '/checklists/zelda-tp/dominion-rod.png', 12),
  ('zelda-tp.inventory.hawkeye', 'zelda-tp.inventory', 'Hawkeye', null, 'check', 1, null, '/checklists/zelda-tp/hawkeye.png', 13),
  ('zelda-tp.inventory.bomb-bag-3', 'zelda-tp.inventory', 'Bomb Bag #3', null, 'check', 1, null, '/checklists/zelda-tp/bomb-bag.png', 14),
  ('zelda-tp.inventory.bottle-1', 'zelda-tp.inventory', 'Bottle #1', null, 'check', 1, null, '/checklists/zelda-tp/bottle.png', 15),
  ('zelda-tp.inventory.bottle-2', 'zelda-tp.inventory', 'Bottle #2', null, 'check', 1, null, '/checklists/zelda-tp/bottle.png', 16),
  ('zelda-tp.inventory.bottle-3', 'zelda-tp.inventory', 'Bottle #3', null, 'check', 1, null, '/checklists/zelda-tp/bottle.png', 17),
  ('zelda-tp.inventory.bottle-4', 'zelda-tp.inventory', 'Bottle #4', null, 'check', 1, null, '/checklists/zelda-tp/bottle.png', 18),
  ('zelda-tp.inventory.horse-call', 'zelda-tp.inventory', 'Horse Call', null, 'check', 1, null, '/checklists/zelda-tp/horse-call.png', 19),
  ('zelda-tp.quest-status.fused-shadow-1', 'zelda-tp.quest-status', 'Fused Shadow #1', null, 'check', 1, null, '/checklists/zelda-tp/fused-shadow.png', 1),
  ('zelda-tp.quest-status.fused-shadow-2', 'zelda-tp.quest-status', 'Fused Shadow #2', null, 'check', 1, null, '/checklists/zelda-tp/fused-shadow-2.png', 2),
  ('zelda-tp.quest-status.fused-shadow-3', 'zelda-tp.quest-status', 'Fused Shadow #3', null, 'check', 1, null, '/checklists/zelda-tp/fused-shadow-3.png', 3),
  ('zelda-tp.quest-status.mirror-shard-1', 'zelda-tp.quest-status', 'Mirror Shard #1', null, 'check', 1, null, '/checklists/zelda-tp/mirror-shard.png', 4),
  ('zelda-tp.quest-status.mirror-shard-2', 'zelda-tp.quest-status', 'Mirror Shard #2', null, 'check', 1, null, '/checklists/zelda-tp/mirror-shard.png', 5),
  ('zelda-tp.quest-status.mirror-shard-3', 'zelda-tp.quest-status', 'Mirror Shard #3', null, 'check', 1, null, '/checklists/zelda-tp/mirror-shard.png', 6),
  ('zelda-tp.quest-status.mirror-shard-4', 'zelda-tp.quest-status', 'Mirror Shard #4', null, 'check', 1, null, '/checklists/zelda-tp/mirror-shard.png', 7),
  ('zelda-tp.quest-status.wallet', 'zelda-tp.quest-status', 'Wallet', null, 'tier', 2, array['Big Wallet', 'Giant Wallet'], '/checklists/zelda-tp/wallet.png', 8),
  ('zelda-tp.quest-status.giant-bomb-bag', 'zelda-tp.quest-status', 'Giant Bomb Bag', null, 'check', 1, null, '/checklists/zelda-tp/giant-bomb-bag.png', 9),
  ('zelda-tp.quest-status.frog-lure', 'zelda-tp.quest-status', 'Frog Lure', null, 'check', 1, null, '/checklists/zelda-tp/frog-lure.png', 10),
  ('zelda-tp.quest-status.sinking-lure', 'zelda-tp.quest-status', 'Sinking Lure', null, 'check', 1, null, '/checklists/zelda-tp/sinking-lure.png', 11),
  ('zelda-tp.quest-status.coral-earring', 'zelda-tp.quest-status', 'Coral Earring', null, 'check', 1, null, '/checklists/zelda-tp/coral-earring.png', 12),
  ('zelda-tp.equipment.wooden-ordon-shield', 'zelda-tp.equipment', 'Wooden / Ordon Shield', null, 'check', 1, null, '/checklists/zelda-tp/wooden-ordon-shield.png', 1),
  ('zelda-tp.equipment.hylian-shield', 'zelda-tp.equipment', 'Hylian Shield', null, 'check', 1, null, '/checklists/zelda-tp/hylian-shield.png', 2),
  ('zelda-tp.equipment.sword', 'zelda-tp.equipment', 'Sword', null, 'tier', 2, array['Wooden Sword', 'Ordon Sword'], '/checklists/zelda-tp/sword.png', 3),
  ('zelda-tp.equipment.master-sword', 'zelda-tp.equipment', 'Master Sword', null, 'check', 1, null, '/checklists/zelda-tp/master-sword.png', 4),
  ('zelda-tp.equipment.heros-clothes', 'zelda-tp.equipment', 'Hero''s Clothes', null, 'check', 1, null, '/checklists/zelda-tp/heros-clothes.png', 5),
  ('zelda-tp.equipment.zora-armor', 'zelda-tp.equipment', 'Zora Armor', null, 'check', 1, null, '/checklists/zelda-tp/zora-armor.png', 6),
  ('zelda-tp.equipment.magic-armor', 'zelda-tp.equipment', 'Magic Armor', null, 'check', 1, null, '/checklists/zelda-tp/magic-armor.png', 7),
  ('zelda-tp.collection.poe-souls', 'zelda-tp.collection', 'Poe Souls', null, 'count', 60, null, '/checklists/zelda-tp/poe-souls.png', 1),
  ('zelda-tp.collection.golden-bugs', 'zelda-tp.collection', 'Golden Bugs', null, 'count', 24, null, '/checklists/zelda-tp/golden-bugs.png', 2),
  ('zelda-tp.collection.fishing-journal', 'zelda-tp.collection', 'Fishing Journal', null, 'count', 6, null, '/checklists/zelda-tp/fishing-journal.png', 3),
  ('zelda-tp.collection.hidden-skills', 'zelda-tp.collection', 'Hidden Skills', null, 'count', 7, null, '/checklists/zelda-tp/hidden-skills.png', 4),
  ('zelda-tp.collection.heart-pieces', 'zelda-tp.collection', 'Heart Pieces', null, 'count', 45, null, '/checklists/zelda-tp/heart-pieces.png', 5),
  ('zelda-tp.dungeon-items.forest-temple.dungeon-map', 'zelda-tp.dungeon-items', 'Dungeon Map', 'Forest Temple', 'check', 1, null, '/checklists/zelda-tp/dungeon-map.png', 1),
  ('zelda-tp.dungeon-items.forest-temple.compass', 'zelda-tp.dungeon-items', 'Compass', 'Forest Temple', 'check', 1, null, '/checklists/zelda-tp/compass.png', 2),
  ('zelda-tp.dungeon-items.forest-temple.boss-key', 'zelda-tp.dungeon-items', 'Boss Key', 'Forest Temple', 'check', 1, null, '/checklists/zelda-tp/boss-key.png', 3),
  ('zelda-tp.dungeon-items.forest-temple.heart-container', 'zelda-tp.dungeon-items', 'Heart Container', 'Forest Temple', 'check', 1, null, '/checklists/zelda-tp/heart-container.png', 4),
  ('zelda-tp.dungeon-items.forest-temple.ooccoo', 'zelda-tp.dungeon-items', 'Ooccoo', 'Forest Temple', 'check', 1, null, '/checklists/zelda-tp/ooccoo.png', 5),
  ('zelda-tp.dungeon-items.goron-mines.dungeon-map', 'zelda-tp.dungeon-items', 'Dungeon Map', 'Goron Mines', 'check', 1, null, '/checklists/zelda-tp/dungeon-map.png', 6),
  ('zelda-tp.dungeon-items.goron-mines.compass', 'zelda-tp.dungeon-items', 'Compass', 'Goron Mines', 'check', 1, null, '/checklists/zelda-tp/compass.png', 7),
  ('zelda-tp.dungeon-items.goron-mines.boss-key', 'zelda-tp.dungeon-items', 'Boss Key', 'Goron Mines', 'check', 1, null, '/checklists/zelda-tp/boss-key.png', 8),
  ('zelda-tp.dungeon-items.goron-mines.heart-container', 'zelda-tp.dungeon-items', 'Heart Container', 'Goron Mines', 'check', 1, null, '/checklists/zelda-tp/heart-container.png', 9),
  ('zelda-tp.dungeon-items.goron-mines.ooccoo', 'zelda-tp.dungeon-items', 'Ooccoo', 'Goron Mines', 'check', 1, null, '/checklists/zelda-tp/ooccoo.png', 10),
  ('zelda-tp.dungeon-items.lakebed-temple.dungeon-map', 'zelda-tp.dungeon-items', 'Dungeon Map', 'Lakebed Temple', 'check', 1, null, '/checklists/zelda-tp/dungeon-map.png', 11),
  ('zelda-tp.dungeon-items.lakebed-temple.compass', 'zelda-tp.dungeon-items', 'Compass', 'Lakebed Temple', 'check', 1, null, '/checklists/zelda-tp/compass.png', 12),
  ('zelda-tp.dungeon-items.lakebed-temple.boss-key', 'zelda-tp.dungeon-items', 'Boss Key', 'Lakebed Temple', 'check', 1, null, '/checklists/zelda-tp/boss-key.png', 13),
  ('zelda-tp.dungeon-items.lakebed-temple.heart-container', 'zelda-tp.dungeon-items', 'Heart Container', 'Lakebed Temple', 'check', 1, null, '/checklists/zelda-tp/heart-container.png', 14),
  ('zelda-tp.dungeon-items.lakebed-temple.ooccoo', 'zelda-tp.dungeon-items', 'Ooccoo', 'Lakebed Temple', 'check', 1, null, '/checklists/zelda-tp/ooccoo.png', 15),
  ('zelda-tp.dungeon-items.arbiters-grounds.dungeon-map', 'zelda-tp.dungeon-items', 'Dungeon Map', 'Arbiter''s Grounds', 'check', 1, null, '/checklists/zelda-tp/dungeon-map.png', 16),
  ('zelda-tp.dungeon-items.arbiters-grounds.compass', 'zelda-tp.dungeon-items', 'Compass', 'Arbiter''s Grounds', 'check', 1, null, '/checklists/zelda-tp/compass.png', 17),
  ('zelda-tp.dungeon-items.arbiters-grounds.boss-key', 'zelda-tp.dungeon-items', 'Boss Key', 'Arbiter''s Grounds', 'check', 1, null, '/checklists/zelda-tp/boss-key.png', 18),
  ('zelda-tp.dungeon-items.arbiters-grounds.heart-container', 'zelda-tp.dungeon-items', 'Heart Container', 'Arbiter''s Grounds', 'check', 1, null, '/checklists/zelda-tp/heart-container.png', 19),
  ('zelda-tp.dungeon-items.arbiters-grounds.ooccoo', 'zelda-tp.dungeon-items', 'Ooccoo', 'Arbiter''s Grounds', 'check', 1, null, '/checklists/zelda-tp/ooccoo.png', 20),
  ('zelda-tp.dungeon-items.snowpeak-ruins.dungeon-map', 'zelda-tp.dungeon-items', 'Dungeon Map', 'Snowpeak Ruins', 'check', 1, null, '/checklists/zelda-tp/dungeon-map.png', 21),
  ('zelda-tp.dungeon-items.snowpeak-ruins.compass', 'zelda-tp.dungeon-items', 'Compass', 'Snowpeak Ruins', 'check', 1, null, '/checklists/zelda-tp/compass.png', 22),
  ('zelda-tp.dungeon-items.snowpeak-ruins.boss-key', 'zelda-tp.dungeon-items', 'Boss Key', 'Snowpeak Ruins', 'check', 1, null, '/checklists/zelda-tp/boss-key.png', 23),
  ('zelda-tp.dungeon-items.snowpeak-ruins.heart-container', 'zelda-tp.dungeon-items', 'Heart Container', 'Snowpeak Ruins', 'check', 1, null, '/checklists/zelda-tp/heart-container.png', 24),
  ('zelda-tp.dungeon-items.snowpeak-ruins.ooccoo', 'zelda-tp.dungeon-items', 'Ooccoo', 'Snowpeak Ruins', 'check', 1, null, '/checklists/zelda-tp/ooccoo.png', 25),
  ('zelda-tp.dungeon-items.temple-of-time.dungeon-map', 'zelda-tp.dungeon-items', 'Dungeon Map', 'Temple of Time', 'check', 1, null, '/checklists/zelda-tp/dungeon-map.png', 26),
  ('zelda-tp.dungeon-items.temple-of-time.compass', 'zelda-tp.dungeon-items', 'Compass', 'Temple of Time', 'check', 1, null, '/checklists/zelda-tp/compass.png', 27),
  ('zelda-tp.dungeon-items.temple-of-time.boss-key', 'zelda-tp.dungeon-items', 'Boss Key', 'Temple of Time', 'check', 1, null, '/checklists/zelda-tp/boss-key.png', 28),
  ('zelda-tp.dungeon-items.temple-of-time.heart-container', 'zelda-tp.dungeon-items', 'Heart Container', 'Temple of Time', 'check', 1, null, '/checklists/zelda-tp/heart-container.png', 29),
  ('zelda-tp.dungeon-items.temple-of-time.ooccoo', 'zelda-tp.dungeon-items', 'Ooccoo', 'Temple of Time', 'check', 1, null, '/checklists/zelda-tp/ooccoo.png', 30),
  ('zelda-tp.dungeon-items.city-in-the-sky.dungeon-map', 'zelda-tp.dungeon-items', 'Dungeon Map', 'City in the Sky', 'check', 1, null, '/checklists/zelda-tp/dungeon-map.png', 31),
  ('zelda-tp.dungeon-items.city-in-the-sky.compass', 'zelda-tp.dungeon-items', 'Compass', 'City in the Sky', 'check', 1, null, '/checklists/zelda-tp/compass.png', 32),
  ('zelda-tp.dungeon-items.city-in-the-sky.boss-key', 'zelda-tp.dungeon-items', 'Boss Key', 'City in the Sky', 'check', 1, null, '/checklists/zelda-tp/boss-key.png', 33),
  ('zelda-tp.dungeon-items.city-in-the-sky.heart-container', 'zelda-tp.dungeon-items', 'Heart Container', 'City in the Sky', 'check', 1, null, '/checklists/zelda-tp/heart-container.png', 34),
  ('zelda-tp.dungeon-items.city-in-the-sky.ooccoo', 'zelda-tp.dungeon-items', 'Ooccoo', 'City in the Sky', 'check', 1, null, '/checklists/zelda-tp/ooccoo.png', 35),
  ('zelda-tp.dungeon-items.palace-of-twilight.dungeon-map', 'zelda-tp.dungeon-items', 'Dungeon Map', 'Palace of Twilight', 'check', 1, null, '/checklists/zelda-tp/dungeon-map.png', 36),
  ('zelda-tp.dungeon-items.palace-of-twilight.compass', 'zelda-tp.dungeon-items', 'Compass', 'Palace of Twilight', 'check', 1, null, '/checklists/zelda-tp/compass.png', 37),
  ('zelda-tp.dungeon-items.palace-of-twilight.boss-key', 'zelda-tp.dungeon-items', 'Boss Key', 'Palace of Twilight', 'check', 1, null, '/checklists/zelda-tp/boss-key.png', 38),
  ('zelda-tp.dungeon-items.palace-of-twilight.heart-container', 'zelda-tp.dungeon-items', 'Heart Container', 'Palace of Twilight', 'check', 1, null, '/checklists/zelda-tp/heart-container.png', 39),
  ('zelda-tp.dungeon-items.hyrule-castle.dungeon-map', 'zelda-tp.dungeon-items', 'Dungeon Map', 'Hyrule Castle', 'check', 1, null, '/checklists/zelda-tp/dungeon-map.png', 40),
  ('zelda-tp.dungeon-items.hyrule-castle.compass', 'zelda-tp.dungeon-items', 'Compass', 'Hyrule Castle', 'check', 1, null, '/checklists/zelda-tp/compass.png', 41),
  ('zelda-tp.dungeon-items.hyrule-castle.boss-key', 'zelda-tp.dungeon-items', 'Boss Key', 'Hyrule Castle', 'check', 1, null, '/checklists/zelda-tp/boss-key.png', 42),
  ('zelda-tp.other.complete-all-64-levels-of-rollgoal', 'zelda-tp.other', 'Complete all 64 levels of Rollgoal', null, 'check', 1, null, '/checklists/zelda-tp/complete-all-64-levels-of-rollgoal.png', 1),
  ('zelda-tp.other.collect-all-5-scents', 'zelda-tp.other', 'Collect all 5 Scents', null, 'check', 1, null, '/checklists/zelda-tp/collect-all-5-scents.png', 2),
  ('zelda-tp.other.complete-the-cave-of-ordeals', 'zelda-tp.other', 'Complete the Cave of Ordeals', null, 'check', 1, null, '/checklists/zelda-tp/complete-the-cave-of-ordeals.png', 3),
  ('zelda-tp.other.get-all-16-letters', 'zelda-tp.other', 'Get all 16 Letters', null, 'check', 1, null, '/checklists/zelda-tp/get-all-16-letters.png', 4)
on conflict (id) do update set section_id = excluded.section_id, label = excluded.label, group_label = excluded.group_label, kind = excluded.kind, max_value = excluded.max_value, tiers = excluded.tiers, image = excluded.image, sort = excluded.sort;

-- Remove do banco o que não está mais neste arquivo
delete from checklist_items i using checklist_sections s
  where i.section_id = s.id and s.game_id = 'zelda-tp'
    and i.id not in ('zelda-tp.inventory.fishing-rod', 'zelda-tp.inventory.slingshot', 'zelda-tp.inventory.lantern', 'zelda-tp.inventory.gale-boomerang', 'zelda-tp.inventory.bomb-bag-1', 'zelda-tp.inventory.iron-boots', 'zelda-tp.inventory.heros-bow', 'zelda-tp.inventory.clawshot', 'zelda-tp.inventory.spinner', 'zelda-tp.inventory.bomb-bag-2', 'zelda-tp.inventory.ball-chain', 'zelda-tp.inventory.dominion-rod', 'zelda-tp.inventory.hawkeye', 'zelda-tp.inventory.bomb-bag-3', 'zelda-tp.inventory.bottle-1', 'zelda-tp.inventory.bottle-2', 'zelda-tp.inventory.bottle-3', 'zelda-tp.inventory.bottle-4', 'zelda-tp.inventory.horse-call', 'zelda-tp.quest-status.fused-shadow-1', 'zelda-tp.quest-status.fused-shadow-2', 'zelda-tp.quest-status.fused-shadow-3', 'zelda-tp.quest-status.mirror-shard-1', 'zelda-tp.quest-status.mirror-shard-2', 'zelda-tp.quest-status.mirror-shard-3', 'zelda-tp.quest-status.mirror-shard-4', 'zelda-tp.quest-status.wallet', 'zelda-tp.quest-status.giant-bomb-bag', 'zelda-tp.quest-status.frog-lure', 'zelda-tp.quest-status.sinking-lure', 'zelda-tp.quest-status.coral-earring', 'zelda-tp.equipment.wooden-ordon-shield', 'zelda-tp.equipment.hylian-shield', 'zelda-tp.equipment.sword', 'zelda-tp.equipment.master-sword', 'zelda-tp.equipment.heros-clothes', 'zelda-tp.equipment.zora-armor', 'zelda-tp.equipment.magic-armor', 'zelda-tp.collection.poe-souls', 'zelda-tp.collection.golden-bugs', 'zelda-tp.collection.fishing-journal', 'zelda-tp.collection.hidden-skills', 'zelda-tp.collection.heart-pieces', 'zelda-tp.dungeon-items.forest-temple.dungeon-map', 'zelda-tp.dungeon-items.forest-temple.compass', 'zelda-tp.dungeon-items.forest-temple.boss-key', 'zelda-tp.dungeon-items.forest-temple.heart-container', 'zelda-tp.dungeon-items.forest-temple.ooccoo', 'zelda-tp.dungeon-items.goron-mines.dungeon-map', 'zelda-tp.dungeon-items.goron-mines.compass', 'zelda-tp.dungeon-items.goron-mines.boss-key', 'zelda-tp.dungeon-items.goron-mines.heart-container', 'zelda-tp.dungeon-items.goron-mines.ooccoo', 'zelda-tp.dungeon-items.lakebed-temple.dungeon-map', 'zelda-tp.dungeon-items.lakebed-temple.compass', 'zelda-tp.dungeon-items.lakebed-temple.boss-key', 'zelda-tp.dungeon-items.lakebed-temple.heart-container', 'zelda-tp.dungeon-items.lakebed-temple.ooccoo', 'zelda-tp.dungeon-items.arbiters-grounds.dungeon-map', 'zelda-tp.dungeon-items.arbiters-grounds.compass', 'zelda-tp.dungeon-items.arbiters-grounds.boss-key', 'zelda-tp.dungeon-items.arbiters-grounds.heart-container', 'zelda-tp.dungeon-items.arbiters-grounds.ooccoo', 'zelda-tp.dungeon-items.snowpeak-ruins.dungeon-map', 'zelda-tp.dungeon-items.snowpeak-ruins.compass', 'zelda-tp.dungeon-items.snowpeak-ruins.boss-key', 'zelda-tp.dungeon-items.snowpeak-ruins.heart-container', 'zelda-tp.dungeon-items.snowpeak-ruins.ooccoo', 'zelda-tp.dungeon-items.temple-of-time.dungeon-map', 'zelda-tp.dungeon-items.temple-of-time.compass', 'zelda-tp.dungeon-items.temple-of-time.boss-key', 'zelda-tp.dungeon-items.temple-of-time.heart-container', 'zelda-tp.dungeon-items.temple-of-time.ooccoo', 'zelda-tp.dungeon-items.city-in-the-sky.dungeon-map', 'zelda-tp.dungeon-items.city-in-the-sky.compass', 'zelda-tp.dungeon-items.city-in-the-sky.boss-key', 'zelda-tp.dungeon-items.city-in-the-sky.heart-container', 'zelda-tp.dungeon-items.city-in-the-sky.ooccoo', 'zelda-tp.dungeon-items.palace-of-twilight.dungeon-map', 'zelda-tp.dungeon-items.palace-of-twilight.compass', 'zelda-tp.dungeon-items.palace-of-twilight.boss-key', 'zelda-tp.dungeon-items.palace-of-twilight.heart-container', 'zelda-tp.dungeon-items.hyrule-castle.dungeon-map', 'zelda-tp.dungeon-items.hyrule-castle.compass', 'zelda-tp.dungeon-items.hyrule-castle.boss-key', 'zelda-tp.other.complete-all-64-levels-of-rollgoal', 'zelda-tp.other.collect-all-5-scents', 'zelda-tp.other.complete-the-cave-of-ordeals', 'zelda-tp.other.get-all-16-letters');
delete from checklist_sections
  where game_id = 'zelda-tp' and id not in ('zelda-tp.inventory', 'zelda-tp.quest-status', 'zelda-tp.equipment', 'zelda-tp.collection', 'zelda-tp.dungeon-items', 'zelda-tp.other');

commit;
