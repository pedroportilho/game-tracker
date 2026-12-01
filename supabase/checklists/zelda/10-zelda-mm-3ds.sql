-- Checklist: Majora's Mask 3D (zelda-mm-3ds)
-- Gerado por scripts/export-checklists.mjs (npm run checklists:export).
-- Pode rodar de novo no SQL Editor do Supabase: atualiza tudo e remove o que
-- saiu do arquivo. Depois, "Recarregar checklists" em Configurações.

begin;

insert into checklist_games (id, franchise_id, name, logo, sort, variant_of, variant_label) values
  ('zelda-mm-3ds', 'zelda', 'Majora''s Mask 3D', '/checklists/zelda-mm-3ds/logo.png', 10, 'zelda-mm', '3DS')
on conflict (id) do update set franchise_id = excluded.franchise_id, name = excluded.name, logo = excluded.logo, sort = excluded.sort, variant_of = excluded.variant_of, variant_label = excluded.variant_label;

insert into checklist_sections (id, game_id, name, layout, weight, sort) values
  ('zelda-mm-3ds.inventory', 'zelda-mm-3ds', 'Inventory', 'grid', 1, 1),
  ('zelda-mm-3ds.quest-status', 'zelda-mm-3ds', 'Quest Status', 'grid', 1, 2),
  ('zelda-mm-3ds.equipment', 'zelda-mm-3ds', 'Equipment', 'grid', 1, 3),
  ('zelda-mm-3ds.masks', 'zelda-mm-3ds', 'Masks', 'grid', 1, 4),
  ('zelda-mm-3ds.fishing-collection', 'zelda-mm-3ds', 'Fishing & Collection', 'grid', 1, 5),
  ('zelda-mm-3ds.dungeon-items', 'zelda-mm-3ds', 'Dungeon Items', 'matrix', 1, 6),
  ('zelda-mm-3ds.other', 'zelda-mm-3ds', 'Other', 'grid', 1, 7)
on conflict (id) do update set game_id = excluded.game_id, name = excluded.name, layout = excluded.layout, weight = excluded.weight, sort = excluded.sort;

insert into checklist_items (id, section_id, label, group_label, kind, max_value, tiers, image, sort) values
  ('zelda-mm-3ds.inventory.bomb', 'zelda-mm-3ds.inventory', 'Bomb', null, 'tier', 3, array['Bomb Bag', 'Big Bomb Bag', 'Biggest Bomb Bag'], '/checklists/zelda-mm-3ds/bomb.png', 1),
  ('zelda-mm-3ds.inventory.bombchu', 'zelda-mm-3ds.inventory', 'Bombchu', null, 'check', 1, null, '/checklists/zelda-mm-3ds/bombchu.png', 2),
  ('zelda-mm-3ds.inventory.powder-keg', 'zelda-mm-3ds.inventory', 'Powder Keg', null, 'check', 1, null, '/checklists/zelda-mm-3ds/powder-keg.png', 3),
  ('zelda-mm-3ds.inventory.deku-nut', 'zelda-mm-3ds.inventory', 'Deku Nut', null, 'check', 1, null, '/checklists/zelda-mm-3ds/deku-nut.png', 4),
  ('zelda-mm-3ds.inventory.deku-stick', 'zelda-mm-3ds.inventory', 'Deku Stick', null, 'check', 1, null, '/checklists/zelda-mm-3ds/deku-stick.png', 5),
  ('zelda-mm-3ds.inventory.heros-bow', 'zelda-mm-3ds.inventory', 'Hero''s Bow', null, 'tier', 3, array['Quiver', 'Big Quiver', 'Biggest Quiver'], '/checklists/zelda-mm-3ds/heros-bow.png', 6),
  ('zelda-mm-3ds.inventory.fire-arrow', 'zelda-mm-3ds.inventory', 'Fire Arrow', null, 'check', 1, null, '/checklists/zelda-mm-3ds/fire-arrow.png', 7),
  ('zelda-mm-3ds.inventory.ice-arrow', 'zelda-mm-3ds.inventory', 'Ice Arrow', null, 'check', 1, null, '/checklists/zelda-mm-3ds/ice-arrow.png', 8),
  ('zelda-mm-3ds.inventory.light-arrow', 'zelda-mm-3ds.inventory', 'Light Arrow', null, 'check', 1, null, '/checklists/zelda-mm-3ds/light-arrow.png', 9),
  ('zelda-mm-3ds.inventory.hookshot', 'zelda-mm-3ds.inventory', 'Hookshot', null, 'check', 1, null, '/checklists/zelda-mm-3ds/hookshot.png', 10),
  ('zelda-mm-3ds.inventory.bottle-1', 'zelda-mm-3ds.inventory', 'Bottle #1', null, 'check', 1, null, '/checklists/zelda-mm-3ds/bottle.png', 11),
  ('zelda-mm-3ds.inventory.magic-beans', 'zelda-mm-3ds.inventory', 'Magic Beans', null, 'check', 1, null, '/checklists/zelda-mm-3ds/magic-beans.png', 12),
  ('zelda-mm-3ds.inventory.great-fairys-sword', 'zelda-mm-3ds.inventory', 'Great Fairy''s Sword', null, 'check', 1, null, '/checklists/zelda-mm-3ds/great-fairys-sword.png', 13),
  ('zelda-mm-3ds.inventory.lens-of-truth', 'zelda-mm-3ds.inventory', 'Lens of Truth', null, 'check', 1, null, '/checklists/zelda-mm-3ds/lens-of-truth.png', 14),
  ('zelda-mm-3ds.inventory.bottle-2', 'zelda-mm-3ds.inventory', 'Bottle #2', null, 'check', 1, null, '/checklists/zelda-mm-3ds/bottle.png', 15),
  ('zelda-mm-3ds.inventory.bottle-3', 'zelda-mm-3ds.inventory', 'Bottle #3', null, 'check', 1, null, '/checklists/zelda-mm-3ds/bottle.png', 16),
  ('zelda-mm-3ds.inventory.bottle-4', 'zelda-mm-3ds.inventory', 'Bottle #4', null, 'check', 1, null, '/checklists/zelda-mm-3ds/bottle.png', 17),
  ('zelda-mm-3ds.inventory.bottle-5', 'zelda-mm-3ds.inventory', 'Bottle #5', null, 'check', 1, null, '/checklists/zelda-mm-3ds/bottle.png', 18),
  ('zelda-mm-3ds.inventory.bottle-6', 'zelda-mm-3ds.inventory', 'Bottle #6', null, 'check', 1, null, '/checklists/zelda-mm-3ds/bottle.png', 19),
  ('zelda-mm-3ds.inventory.bottle-7', 'zelda-mm-3ds.inventory', 'Bottle #7', null, 'check', 1, null, '/checklists/zelda-mm-3ds/bottle.png', 20),
  ('zelda-mm-3ds.quest-status.odolwas-remains', 'zelda-mm-3ds.quest-status', 'Odolwa''s Remains', null, 'check', 1, null, '/checklists/zelda-mm-3ds/odolwas-remains.png', 1),
  ('zelda-mm-3ds.quest-status.gohts-remains', 'zelda-mm-3ds.quest-status', 'Goht''s Remains', null, 'check', 1, null, '/checklists/zelda-mm-3ds/gohts-remains.png', 2),
  ('zelda-mm-3ds.quest-status.gyorgs-remains', 'zelda-mm-3ds.quest-status', 'Gyorg''s Remains', null, 'check', 1, null, '/checklists/zelda-mm-3ds/gyorgs-remains.png', 3),
  ('zelda-mm-3ds.quest-status.twinmolds-remains', 'zelda-mm-3ds.quest-status', 'Twinmold''s Remains', null, 'check', 1, null, '/checklists/zelda-mm-3ds/twinmolds-remains.png', 4),
  ('zelda-mm-3ds.quest-status.ocarina-of-time', 'zelda-mm-3ds.quest-status', 'Ocarina of Time', null, 'check', 1, null, '/checklists/zelda-mm-3ds/ocarina-of-time.png', 5),
  ('zelda-mm-3ds.quest-status.deku-pipes', 'zelda-mm-3ds.quest-status', 'Deku Pipes', null, 'check', 1, null, '/checklists/zelda-mm-3ds/deku-pipes.png', 6),
  ('zelda-mm-3ds.quest-status.goron-drums', 'zelda-mm-3ds.quest-status', 'Goron Drums', null, 'check', 1, null, '/checklists/zelda-mm-3ds/goron-drums.png', 7),
  ('zelda-mm-3ds.quest-status.zora-guitar', 'zelda-mm-3ds.quest-status', 'Zora Guitar', null, 'check', 1, null, '/checklists/zelda-mm-3ds/zora-guitar.png', 8),
  ('zelda-mm-3ds.equipment.sword', 'zelda-mm-3ds.equipment', 'Sword', null, 'tier', 2, array['Razor Sword', 'Gilded Sword'], '/checklists/zelda-mm-3ds/sword.png', 1),
  ('zelda-mm-3ds.equipment.mirror-shield', 'zelda-mm-3ds.equipment', 'Mirror Shield', null, 'check', 1, null, '/checklists/zelda-mm-3ds/mirror-shield.png', 2),
  ('zelda-mm-3ds.equipment.pictograph-box', 'zelda-mm-3ds.equipment', 'Pictograph Box', null, 'check', 1, null, '/checklists/zelda-mm-3ds/pictograph-box.png', 3),
  ('zelda-mm-3ds.equipment.wallet', 'zelda-mm-3ds.equipment', 'Wallet', null, 'tier', 2, array['Adult Wallet', 'Giant Wallet'], '/checklists/zelda-mm-3ds/wallet.png', 4),
  ('zelda-mm-3ds.masks.deku-mask', 'zelda-mm-3ds.masks', 'Deku Mask', null, 'check', 1, null, '/checklists/zelda-mm-3ds/deku-mask.png', 1),
  ('zelda-mm-3ds.masks.great-fairys-mask', 'zelda-mm-3ds.masks', 'Great Fairy''s Mask', null, 'check', 1, null, '/checklists/zelda-mm-3ds/great-fairys-mask.png', 2),
  ('zelda-mm-3ds.masks.kafeis-mask', 'zelda-mm-3ds.masks', 'Kafei''s Mask', null, 'check', 1, null, '/checklists/zelda-mm-3ds/kafeis-mask.png', 3),
  ('zelda-mm-3ds.masks.bremen-mask', 'zelda-mm-3ds.masks', 'Bremen Mask', null, 'check', 1, null, '/checklists/zelda-mm-3ds/bremen-mask.png', 4),
  ('zelda-mm-3ds.masks.kamaros-mask', 'zelda-mm-3ds.masks', 'Kamaro''s Mask', null, 'check', 1, null, '/checklists/zelda-mm-3ds/kamaros-mask.png', 5),
  ('zelda-mm-3ds.masks.blast-mask', 'zelda-mm-3ds.masks', 'Blast Mask', null, 'check', 1, null, '/checklists/zelda-mm-3ds/blast-mask.png', 6),
  ('zelda-mm-3ds.masks.goron-mask', 'zelda-mm-3ds.masks', 'Goron Mask', null, 'check', 1, null, '/checklists/zelda-mm-3ds/goron-mask.png', 7),
  ('zelda-mm-3ds.masks.bunny-hood', 'zelda-mm-3ds.masks', 'Bunny Hood', null, 'check', 1, null, '/checklists/zelda-mm-3ds/bunny-hood.png', 8),
  ('zelda-mm-3ds.masks.keaton-mask', 'zelda-mm-3ds.masks', 'Keaton Mask', null, 'check', 1, null, '/checklists/zelda-mm-3ds/keaton-mask.png', 9),
  ('zelda-mm-3ds.masks.postmans-hat', 'zelda-mm-3ds.masks', 'Postman''s Hat', null, 'check', 1, null, '/checklists/zelda-mm-3ds/postmans-hat.png', 10),
  ('zelda-mm-3ds.masks.mask-of-truth', 'zelda-mm-3ds.masks', 'Mask of Truth', null, 'check', 1, null, '/checklists/zelda-mm-3ds/mask-of-truth.png', 11),
  ('zelda-mm-3ds.masks.mask-of-scents', 'zelda-mm-3ds.masks', 'Mask of Scents', null, 'check', 1, null, '/checklists/zelda-mm-3ds/mask-of-scents.png', 12),
  ('zelda-mm-3ds.masks.zora-mask', 'zelda-mm-3ds.masks', 'Zora Mask', null, 'check', 1, null, '/checklists/zelda-mm-3ds/zora-mask.png', 13),
  ('zelda-mm-3ds.masks.don-geros-mask', 'zelda-mm-3ds.masks', 'Don Gero''s Mask', null, 'check', 1, null, '/checklists/zelda-mm-3ds/don-geros-mask.png', 14),
  ('zelda-mm-3ds.masks.romanis-mask', 'zelda-mm-3ds.masks', 'Romani''s Mask', null, 'check', 1, null, '/checklists/zelda-mm-3ds/romanis-mask.png', 15),
  ('zelda-mm-3ds.masks.garos-mask', 'zelda-mm-3ds.masks', 'Garo''s Mask', null, 'check', 1, null, '/checklists/zelda-mm-3ds/garos-mask.png', 16),
  ('zelda-mm-3ds.masks.captains-hat', 'zelda-mm-3ds.masks', 'Captain''s Hat', null, 'check', 1, null, '/checklists/zelda-mm-3ds/captains-hat.png', 17),
  ('zelda-mm-3ds.masks.stone-mask', 'zelda-mm-3ds.masks', 'Stone Mask', null, 'check', 1, null, '/checklists/zelda-mm-3ds/stone-mask.png', 18),
  ('zelda-mm-3ds.masks.fierce-deitys-mask', 'zelda-mm-3ds.masks', 'Fierce Deity''s Mask', null, 'check', 1, null, '/checklists/zelda-mm-3ds/fierce-deitys-mask.png', 19),
  ('zelda-mm-3ds.masks.troupe-leaders-mask', 'zelda-mm-3ds.masks', 'Troupe Leader''s Mask', null, 'check', 1, null, '/checklists/zelda-mm-3ds/troupe-leaders-mask.png', 20),
  ('zelda-mm-3ds.masks.all-night-mask', 'zelda-mm-3ds.masks', 'All-Night Mask', null, 'check', 1, null, '/checklists/zelda-mm-3ds/all-night-mask.png', 21),
  ('zelda-mm-3ds.masks.gibdo-mask', 'zelda-mm-3ds.masks', 'Gibdo Mask', null, 'check', 1, null, '/checklists/zelda-mm-3ds/gibdo-mask.png', 22),
  ('zelda-mm-3ds.masks.couples-mask', 'zelda-mm-3ds.masks', 'Couple''s Mask', null, 'check', 1, null, '/checklists/zelda-mm-3ds/couples-mask.png', 23),
  ('zelda-mm-3ds.masks.giants-mask', 'zelda-mm-3ds.masks', 'Giant''s Mask', null, 'check', 1, null, '/checklists/zelda-mm-3ds/giants-mask.png', 24),
  ('zelda-mm-3ds.fishing-collection.ancient-fish', 'zelda-mm-3ds.fishing-collection', 'Ancient Fish', null, 'check', 1, null, '/checklists/zelda-mm-3ds/ancient-fish.png', 1),
  ('zelda-mm-3ds.fishing-collection.colossal-catfish', 'zelda-mm-3ds.fishing-collection', 'Colossal Catfish', null, 'check', 1, null, '/checklists/zelda-mm-3ds/colossal-catfish.png', 2),
  ('zelda-mm-3ds.fishing-collection.cuccofish', 'zelda-mm-3ds.fishing-collection', 'Cuccofish', null, 'check', 1, null, '/checklists/zelda-mm-3ds/cuccofish.png', 3),
  ('zelda-mm-3ds.fishing-collection.ferocious-pirarucu', 'zelda-mm-3ds.fishing-collection', 'Ferocious Pirarucu', null, 'check', 1, null, '/checklists/zelda-mm-3ds/ferocious-pirarucu.png', 4),
  ('zelda-mm-3ds.fishing-collection.fragrant-reekfish', 'zelda-mm-3ds.fishing-collection', 'Fragrant Reekfish', null, 'check', 1, null, '/checklists/zelda-mm-3ds/fragrant-reekfish.png', 5),
  ('zelda-mm-3ds.fishing-collection.groovy-carp', 'zelda-mm-3ds.fishing-collection', 'Groovy Carp', null, 'check', 1, null, '/checklists/zelda-mm-3ds/groovy-carp.png', 6),
  ('zelda-mm-3ds.fishing-collection.lord-chapu-chapu', 'zelda-mm-3ds.fishing-collection', 'Lord Chapu Chapu', null, 'check', 1, null, '/checklists/zelda-mm-3ds/lord-chapu-chapu.png', 7),
  ('zelda-mm-3ds.fishing-collection.mooranha', 'zelda-mm-3ds.fishing-collection', 'Mooranha', null, 'check', 1, null, '/checklists/zelda-mm-3ds/mooranha.png', 8),
  ('zelda-mm-3ds.fishing-collection.postal-salmon', 'zelda-mm-3ds.fishing-collection', 'Postal Salmon', null, 'check', 1, null, '/checklists/zelda-mm-3ds/postal-salmon.png', 9),
  ('zelda-mm-3ds.fishing-collection.sweet-ranchfish', 'zelda-mm-3ds.fishing-collection', 'Sweet Ranchfish', null, 'check', 1, null, '/checklists/zelda-mm-3ds/sweet-ranchfish.png', 10),
  ('zelda-mm-3ds.fishing-collection.termina-bass', 'zelda-mm-3ds.fishing-collection', 'Termina Bass', null, 'check', 1, null, '/checklists/zelda-mm-3ds/termina-bass.png', 11),
  ('zelda-mm-3ds.fishing-collection.termina-loach', 'zelda-mm-3ds.fishing-collection', 'Termina Loach', null, 'check', 1, null, '/checklists/zelda-mm-3ds/termina-loach.png', 12),
  ('zelda-mm-3ds.fishing-collection.ambrosial-amberjack', 'zelda-mm-3ds.fishing-collection', 'Ambrosial Amberjack', null, 'check', 1, null, '/checklists/zelda-mm-3ds/ambrosial-amberjack.png', 13),
  ('zelda-mm-3ds.fishing-collection.bashful-angler', 'zelda-mm-3ds.fishing-collection', 'Bashful Angler', null, 'check', 1, null, '/checklists/zelda-mm-3ds/bashful-angler.png', 14),
  ('zelda-mm-3ds.fishing-collection.dancing-sea-bream', 'zelda-mm-3ds.fishing-collection', 'Dancing Sea Bream', null, 'check', 1, null, '/checklists/zelda-mm-3ds/dancing-sea-bream.png', 15),
  ('zelda-mm-3ds.fishing-collection.fairy-fish', 'zelda-mm-3ds.fishing-collection', 'Fairy Fish', null, 'check', 1, null, '/checklists/zelda-mm-3ds/fairy-fish.png', 16),
  ('zelda-mm-3ds.fishing-collection.goodta-goby', 'zelda-mm-3ds.fishing-collection', 'Goodta Goby', null, 'check', 1, null, '/checklists/zelda-mm-3ds/goodta-goby.png', 17),
  ('zelda-mm-3ds.fishing-collection.grand-swordfish', 'zelda-mm-3ds.fishing-collection', 'Grand Swordfish', null, 'check', 1, null, '/checklists/zelda-mm-3ds/grand-swordfish.png', 18),
  ('zelda-mm-3ds.fishing-collection.great-fairy-fish', 'zelda-mm-3ds.fishing-collection', 'Great Fairy Fish', null, 'check', 1, null, '/checklists/zelda-mm-3ds/great-fairy-fish.png', 19),
  ('zelda-mm-3ds.fishing-collection.ninja-flounder', 'zelda-mm-3ds.fishing-collection', 'Ninja Flounder', null, 'check', 1, null, '/checklists/zelda-mm-3ds/ninja-flounder.png', 20),
  ('zelda-mm-3ds.fishing-collection.nuptuna', 'zelda-mm-3ds.fishing-collection', 'Nuptuna', null, 'check', 1, null, '/checklists/zelda-mm-3ds/nuptuna.png', 21),
  ('zelda-mm-3ds.fishing-collection.savage-shark', 'zelda-mm-3ds.fishing-collection', 'Savage Shark', null, 'check', 1, null, '/checklists/zelda-mm-3ds/savage-shark.png', 22),
  ('zelda-mm-3ds.fishing-collection.skullfish', 'zelda-mm-3ds.fishing-collection', 'Skullfish', null, 'check', 1, null, '/checklists/zelda-mm-3ds/skullfish.png', 23),
  ('zelda-mm-3ds.fishing-collection.termina-seabass', 'zelda-mm-3ds.fishing-collection', 'Termina Seabass', null, 'check', 1, null, '/checklists/zelda-mm-3ds/termina-seabass.png', 24),
  ('zelda-mm-3ds.fishing-collection.heart-pieces', 'zelda-mm-3ds.fishing-collection', 'Heart Pieces', null, 'count', 52, null, '/checklists/zelda-mm-3ds/heart-pieces.png', 25),
  ('zelda-mm-3ds.dungeon-items.woodfall-temple.dungeon-map', 'zelda-mm-3ds.dungeon-items', 'Dungeon Map', 'Woodfall Temple', 'check', 1, null, '/checklists/zelda-mm-3ds/dungeon-map.png', 1),
  ('zelda-mm-3ds.dungeon-items.woodfall-temple.compass', 'zelda-mm-3ds.dungeon-items', 'Compass', 'Woodfall Temple', 'check', 1, null, '/checklists/zelda-mm-3ds/compass.png', 2),
  ('zelda-mm-3ds.dungeon-items.woodfall-temple.boss-key', 'zelda-mm-3ds.dungeon-items', 'Boss Key', 'Woodfall Temple', 'check', 1, null, '/checklists/zelda-mm-3ds/boss-key.png', 3),
  ('zelda-mm-3ds.dungeon-items.woodfall-temple.heart-container', 'zelda-mm-3ds.dungeon-items', 'Heart Container', 'Woodfall Temple', 'check', 1, null, '/checklists/zelda-mm-3ds/heart-container.png', 4),
  ('zelda-mm-3ds.dungeon-items.snowhead-temple.dungeon-map', 'zelda-mm-3ds.dungeon-items', 'Dungeon Map', 'Snowhead Temple', 'check', 1, null, '/checklists/zelda-mm-3ds/dungeon-map.png', 5),
  ('zelda-mm-3ds.dungeon-items.snowhead-temple.compass', 'zelda-mm-3ds.dungeon-items', 'Compass', 'Snowhead Temple', 'check', 1, null, '/checklists/zelda-mm-3ds/compass.png', 6),
  ('zelda-mm-3ds.dungeon-items.snowhead-temple.boss-key', 'zelda-mm-3ds.dungeon-items', 'Boss Key', 'Snowhead Temple', 'check', 1, null, '/checklists/zelda-mm-3ds/boss-key.png', 7),
  ('zelda-mm-3ds.dungeon-items.snowhead-temple.heart-container', 'zelda-mm-3ds.dungeon-items', 'Heart Container', 'Snowhead Temple', 'check', 1, null, '/checklists/zelda-mm-3ds/heart-container.png', 8),
  ('zelda-mm-3ds.dungeon-items.great-bay-temple.dungeon-map', 'zelda-mm-3ds.dungeon-items', 'Dungeon Map', 'Great Bay Temple', 'check', 1, null, '/checklists/zelda-mm-3ds/dungeon-map.png', 9),
  ('zelda-mm-3ds.dungeon-items.great-bay-temple.compass', 'zelda-mm-3ds.dungeon-items', 'Compass', 'Great Bay Temple', 'check', 1, null, '/checklists/zelda-mm-3ds/compass.png', 10),
  ('zelda-mm-3ds.dungeon-items.great-bay-temple.boss-key', 'zelda-mm-3ds.dungeon-items', 'Boss Key', 'Great Bay Temple', 'check', 1, null, '/checklists/zelda-mm-3ds/boss-key.png', 11),
  ('zelda-mm-3ds.dungeon-items.great-bay-temple.heart-container', 'zelda-mm-3ds.dungeon-items', 'Heart Container', 'Great Bay Temple', 'check', 1, null, '/checklists/zelda-mm-3ds/heart-container.png', 12),
  ('zelda-mm-3ds.dungeon-items.stone-tower-temple.dungeon-map', 'zelda-mm-3ds.dungeon-items', 'Dungeon Map', 'Stone Tower Temple', 'check', 1, null, '/checklists/zelda-mm-3ds/dungeon-map.png', 13),
  ('zelda-mm-3ds.dungeon-items.stone-tower-temple.compass', 'zelda-mm-3ds.dungeon-items', 'Compass', 'Stone Tower Temple', 'check', 1, null, '/checklists/zelda-mm-3ds/compass.png', 14),
  ('zelda-mm-3ds.dungeon-items.stone-tower-temple.boss-key', 'zelda-mm-3ds.dungeon-items', 'Boss Key', 'Stone Tower Temple', 'check', 1, null, '/checklists/zelda-mm-3ds/boss-key.png', 15),
  ('zelda-mm-3ds.dungeon-items.stone-tower-temple.heart-container', 'zelda-mm-3ds.dungeon-items', 'Heart Container', 'Stone Tower Temple', 'check', 1, null, '/checklists/zelda-mm-3ds/heart-container.png', 16),
  ('zelda-mm-3ds.other.learn-all-13-songs', 'zelda-mm-3ds.other', 'Learn all 13 songs', null, 'check', 1, null, '/checklists/zelda-mm-3ds/learn-all-13-songs.png', 1),
  ('zelda-mm-3ds.other.complete-the-bombers-notebook', 'zelda-mm-3ds.other', 'Complete the Bombers'' Notebook', null, 'check', 1, null, '/checklists/zelda-mm-3ds/complete-the-bombers-notebook.png', 2),
  ('zelda-mm-3ds.other.buy-all-maps-from-tingle', 'zelda-mm-3ds.other', 'Buy all maps from Tingle', null, 'check', 1, null, '/checklists/zelda-mm-3ds/buy-all-maps-from-tingle.png', 3),
  ('zelda-mm-3ds.other.activate-all-10-owl-statues', 'zelda-mm-3ds.other', 'Activate all 10 Owl Statues', null, 'check', 1, null, '/checklists/zelda-mm-3ds/activate-all-10-owl-statues.png', 4),
  ('zelda-mm-3ds.other.magic-power', 'zelda-mm-3ds.other', 'Magic Power', null, 'check', 1, null, '/checklists/zelda-mm-3ds/magic-power.png', 5),
  ('zelda-mm-3ds.other.super-spin-attack', 'zelda-mm-3ds.other', 'Super Spin Attack', null, 'check', 1, null, '/checklists/zelda-mm-3ds/super-spin-attack.png', 6),
  ('zelda-mm-3ds.other.doubled-magic-meter', 'zelda-mm-3ds.other', 'Doubled Magic Meter', null, 'check', 1, null, '/checklists/zelda-mm-3ds/magic-power.png', 7),
  ('zelda-mm-3ds.other.enhanced-defense', 'zelda-mm-3ds.other', 'Enhanced Defense', null, 'check', 1, null, '/checklists/zelda-mm-3ds/enhanced-defense.png', 8)
on conflict (id) do update set section_id = excluded.section_id, label = excluded.label, group_label = excluded.group_label, kind = excluded.kind, max_value = excluded.max_value, tiers = excluded.tiers, image = excluded.image, sort = excluded.sort;

-- Remove do banco o que não está mais neste arquivo
delete from checklist_items i using checklist_sections s
  where i.section_id = s.id and s.game_id = 'zelda-mm-3ds'
    and i.id not in ('zelda-mm-3ds.inventory.bomb', 'zelda-mm-3ds.inventory.bombchu', 'zelda-mm-3ds.inventory.powder-keg', 'zelda-mm-3ds.inventory.deku-nut', 'zelda-mm-3ds.inventory.deku-stick', 'zelda-mm-3ds.inventory.heros-bow', 'zelda-mm-3ds.inventory.fire-arrow', 'zelda-mm-3ds.inventory.ice-arrow', 'zelda-mm-3ds.inventory.light-arrow', 'zelda-mm-3ds.inventory.hookshot', 'zelda-mm-3ds.inventory.bottle-1', 'zelda-mm-3ds.inventory.magic-beans', 'zelda-mm-3ds.inventory.great-fairys-sword', 'zelda-mm-3ds.inventory.lens-of-truth', 'zelda-mm-3ds.inventory.bottle-2', 'zelda-mm-3ds.inventory.bottle-3', 'zelda-mm-3ds.inventory.bottle-4', 'zelda-mm-3ds.inventory.bottle-5', 'zelda-mm-3ds.inventory.bottle-6', 'zelda-mm-3ds.inventory.bottle-7', 'zelda-mm-3ds.quest-status.odolwas-remains', 'zelda-mm-3ds.quest-status.gohts-remains', 'zelda-mm-3ds.quest-status.gyorgs-remains', 'zelda-mm-3ds.quest-status.twinmolds-remains', 'zelda-mm-3ds.quest-status.ocarina-of-time', 'zelda-mm-3ds.quest-status.deku-pipes', 'zelda-mm-3ds.quest-status.goron-drums', 'zelda-mm-3ds.quest-status.zora-guitar', 'zelda-mm-3ds.equipment.sword', 'zelda-mm-3ds.equipment.mirror-shield', 'zelda-mm-3ds.equipment.pictograph-box', 'zelda-mm-3ds.equipment.wallet', 'zelda-mm-3ds.masks.deku-mask', 'zelda-mm-3ds.masks.great-fairys-mask', 'zelda-mm-3ds.masks.kafeis-mask', 'zelda-mm-3ds.masks.bremen-mask', 'zelda-mm-3ds.masks.kamaros-mask', 'zelda-mm-3ds.masks.blast-mask', 'zelda-mm-3ds.masks.goron-mask', 'zelda-mm-3ds.masks.bunny-hood', 'zelda-mm-3ds.masks.keaton-mask', 'zelda-mm-3ds.masks.postmans-hat', 'zelda-mm-3ds.masks.mask-of-truth', 'zelda-mm-3ds.masks.mask-of-scents', 'zelda-mm-3ds.masks.zora-mask', 'zelda-mm-3ds.masks.don-geros-mask', 'zelda-mm-3ds.masks.romanis-mask', 'zelda-mm-3ds.masks.garos-mask', 'zelda-mm-3ds.masks.captains-hat', 'zelda-mm-3ds.masks.stone-mask', 'zelda-mm-3ds.masks.fierce-deitys-mask', 'zelda-mm-3ds.masks.troupe-leaders-mask', 'zelda-mm-3ds.masks.all-night-mask', 'zelda-mm-3ds.masks.gibdo-mask', 'zelda-mm-3ds.masks.couples-mask', 'zelda-mm-3ds.masks.giants-mask', 'zelda-mm-3ds.fishing-collection.ancient-fish', 'zelda-mm-3ds.fishing-collection.colossal-catfish', 'zelda-mm-3ds.fishing-collection.cuccofish', 'zelda-mm-3ds.fishing-collection.ferocious-pirarucu', 'zelda-mm-3ds.fishing-collection.fragrant-reekfish', 'zelda-mm-3ds.fishing-collection.groovy-carp', 'zelda-mm-3ds.fishing-collection.lord-chapu-chapu', 'zelda-mm-3ds.fishing-collection.mooranha', 'zelda-mm-3ds.fishing-collection.postal-salmon', 'zelda-mm-3ds.fishing-collection.sweet-ranchfish', 'zelda-mm-3ds.fishing-collection.termina-bass', 'zelda-mm-3ds.fishing-collection.termina-loach', 'zelda-mm-3ds.fishing-collection.ambrosial-amberjack', 'zelda-mm-3ds.fishing-collection.bashful-angler', 'zelda-mm-3ds.fishing-collection.dancing-sea-bream', 'zelda-mm-3ds.fishing-collection.fairy-fish', 'zelda-mm-3ds.fishing-collection.goodta-goby', 'zelda-mm-3ds.fishing-collection.grand-swordfish', 'zelda-mm-3ds.fishing-collection.great-fairy-fish', 'zelda-mm-3ds.fishing-collection.ninja-flounder', 'zelda-mm-3ds.fishing-collection.nuptuna', 'zelda-mm-3ds.fishing-collection.savage-shark', 'zelda-mm-3ds.fishing-collection.skullfish', 'zelda-mm-3ds.fishing-collection.termina-seabass', 'zelda-mm-3ds.fishing-collection.heart-pieces', 'zelda-mm-3ds.dungeon-items.woodfall-temple.dungeon-map', 'zelda-mm-3ds.dungeon-items.woodfall-temple.compass', 'zelda-mm-3ds.dungeon-items.woodfall-temple.boss-key', 'zelda-mm-3ds.dungeon-items.woodfall-temple.heart-container', 'zelda-mm-3ds.dungeon-items.snowhead-temple.dungeon-map', 'zelda-mm-3ds.dungeon-items.snowhead-temple.compass', 'zelda-mm-3ds.dungeon-items.snowhead-temple.boss-key', 'zelda-mm-3ds.dungeon-items.snowhead-temple.heart-container', 'zelda-mm-3ds.dungeon-items.great-bay-temple.dungeon-map', 'zelda-mm-3ds.dungeon-items.great-bay-temple.compass', 'zelda-mm-3ds.dungeon-items.great-bay-temple.boss-key', 'zelda-mm-3ds.dungeon-items.great-bay-temple.heart-container', 'zelda-mm-3ds.dungeon-items.stone-tower-temple.dungeon-map', 'zelda-mm-3ds.dungeon-items.stone-tower-temple.compass', 'zelda-mm-3ds.dungeon-items.stone-tower-temple.boss-key', 'zelda-mm-3ds.dungeon-items.stone-tower-temple.heart-container', 'zelda-mm-3ds.other.learn-all-13-songs', 'zelda-mm-3ds.other.complete-the-bombers-notebook', 'zelda-mm-3ds.other.buy-all-maps-from-tingle', 'zelda-mm-3ds.other.activate-all-10-owl-statues', 'zelda-mm-3ds.other.magic-power', 'zelda-mm-3ds.other.super-spin-attack', 'zelda-mm-3ds.other.doubled-magic-meter', 'zelda-mm-3ds.other.enhanced-defense');
delete from checklist_sections
  where game_id = 'zelda-mm-3ds' and id not in ('zelda-mm-3ds.inventory', 'zelda-mm-3ds.quest-status', 'zelda-mm-3ds.equipment', 'zelda-mm-3ds.masks', 'zelda-mm-3ds.fishing-collection', 'zelda-mm-3ds.dungeon-items', 'zelda-mm-3ds.other');

commit;
