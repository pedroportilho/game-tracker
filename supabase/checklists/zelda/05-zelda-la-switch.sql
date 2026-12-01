-- Checklist: Link's Awakening Remake (zelda-la-switch)
-- Gerado por scripts/export-checklists.mjs (npm run checklists:export).
-- Pode rodar de novo no SQL Editor do Supabase: atualiza tudo e remove o que
-- saiu do arquivo. Depois, "Recarregar checklists" em Configurações.

begin;

insert into checklist_games (id, franchise_id, name, logo, sort, variant_of, variant_label) values
  ('zelda-la-switch', 'zelda', 'Link''s Awakening Remake', '/checklists/zelda-la-switch/logo.png', 5, 'zelda-la-dx', 'Switch')
on conflict (id) do update set franchise_id = excluded.franchise_id, name = excluded.name, logo = excluded.logo, sort = excluded.sort, variant_of = excluded.variant_of, variant_label = excluded.variant_label;

insert into checklist_sections (id, game_id, name, layout, weight, sort) values
  ('zelda-la-switch.inventory', 'zelda-la-switch', 'Inventory', 'grid', 1, 1),
  ('zelda-la-switch.quest-status', 'zelda-la-switch', 'Quest Status', 'grid', 1, 2),
  ('zelda-la-switch.instruments', 'zelda-la-switch', 'Instruments', 'grid', 1, 3),
  ('zelda-la-switch.collection', 'zelda-la-switch', 'Collection', 'grid', 1, 4),
  ('zelda-la-switch.dungeon-items', 'zelda-la-switch', 'Dungeon Items', 'matrix', 1, 5),
  ('zelda-la-switch.other', 'zelda-la-switch', 'Other', 'grid', 1, 6),
  ('zelda-la-switch.amiibo', 'zelda-la-switch', 'Amiibo', 'grid', 0, 7)
on conflict (id) do update set game_id = excluded.game_id, name = excluded.name, layout = excluded.layout, weight = excluded.weight, sort = excluded.sort;

insert into checklist_items (id, section_id, label, group_label, kind, max_value, tiers, image, sort) values
  ('zelda-la-switch.inventory.sword', 'zelda-la-switch.inventory', 'Sword', null, 'tier', 2, array['Sword', 'Koholint Sword'], '/checklists/zelda-la-switch/sword.png', 1),
  ('zelda-la-switch.inventory.shield', 'zelda-la-switch.inventory', 'Shield', null, 'tier', 2, array['Shield', 'Mirror Shield'], '/checklists/zelda-la-switch/shield.png', 2),
  ('zelda-la-switch.inventory.toadstool-magic-powder', 'zelda-la-switch.inventory', 'Toadstool / Magic Powder', null, 'tier', 2, array['Toadstool', 'Magic Powder'], '/checklists/zelda-la-switch/toadstool-magic-powder.png', 3),
  ('zelda-la-switch.inventory.magic-powder-upgraded', 'zelda-la-switch.inventory', 'Magic Powder (Upgraded)', null, 'check', 1, null, '/checklists/zelda-la-switch/toadstool-magic-powder.png', 4),
  ('zelda-la-switch.inventory.bombs', 'zelda-la-switch.inventory', 'Bombs', null, 'check', 1, null, '/checklists/zelda-la-switch/bombs.png', 5),
  ('zelda-la-switch.inventory.bombs-upgraded', 'zelda-la-switch.inventory', 'Bombs (Upgraded)', null, 'check', 1, null, '/checklists/zelda-la-switch/bombs.png', 6),
  ('zelda-la-switch.inventory.shovel', 'zelda-la-switch.inventory', 'Shovel', null, 'check', 1, null, '/checklists/zelda-la-switch/shovel.png', 7),
  ('zelda-la-switch.inventory.ocarina', 'zelda-la-switch.inventory', 'Ocarina', null, 'check', 1, null, '/checklists/zelda-la-switch/ocarina.png', 8),
  ('zelda-la-switch.inventory.ocarina-songs', 'zelda-la-switch.inventory', 'Ocarina Songs', null, 'tier', 3, array['One Song', 'Two Songs', 'Three Songs'], '/checklists/zelda-la-switch/ocarina.png', 9),
  ('zelda-la-switch.inventory.bow', 'zelda-la-switch.inventory', 'Bow', null, 'check', 1, null, '/checklists/zelda-la-switch/bow.png', 10),
  ('zelda-la-switch.inventory.bow-upgraded', 'zelda-la-switch.inventory', 'Bow (Upgraded)', null, 'check', 1, null, '/checklists/zelda-la-switch/bow.png', 11),
  ('zelda-la-switch.inventory.rocs-feather', 'zelda-la-switch.inventory', 'Roc''s Feather', null, 'check', 1, null, '/checklists/zelda-la-switch/rocs-feather.png', 12),
  ('zelda-la-switch.inventory.power-bracelet', 'zelda-la-switch.inventory', 'Power Bracelet', null, 'tier', 2, array['Power Bracelet', 'Powerful Bracelet'], '/checklists/zelda-la-switch/power-bracelet.png', 13),
  ('zelda-la-switch.inventory.pegasus-boots', 'zelda-la-switch.inventory', 'Pegasus Boots', null, 'check', 1, null, '/checklists/zelda-la-switch/pegasus-boots.png', 14),
  ('zelda-la-switch.inventory.hookshot', 'zelda-la-switch.inventory', 'Hookshot', null, 'check', 1, null, '/checklists/zelda-la-switch/hookshot.png', 15),
  ('zelda-la-switch.inventory.magical-rod', 'zelda-la-switch.inventory', 'Magical Rod', null, 'check', 1, null, '/checklists/zelda-la-switch/magical-rod.png', 16),
  ('zelda-la-switch.inventory.boomerang', 'zelda-la-switch.inventory', 'Boomerang', null, 'check', 1, null, '/checklists/zelda-la-switch/boomerang.png', 17),
  ('zelda-la-switch.quest-status.tail-key', 'zelda-la-switch.quest-status', 'Tail Key', null, 'check', 1, null, '/checklists/zelda-la-switch/tail-key.png', 1),
  ('zelda-la-switch.quest-status.slime-key', 'zelda-la-switch.quest-status', 'Slime Key', null, 'check', 1, null, '/checklists/zelda-la-switch/slime-key.png', 2),
  ('zelda-la-switch.quest-status.angler-key', 'zelda-la-switch.quest-status', 'Angler Key', null, 'check', 1, null, '/checklists/zelda-la-switch/angler-key.png', 3),
  ('zelda-la-switch.quest-status.face-key', 'zelda-la-switch.quest-status', 'Face Key', null, 'check', 1, null, '/checklists/zelda-la-switch/face-key.png', 4),
  ('zelda-la-switch.quest-status.bird-key', 'zelda-la-switch.quest-status', 'Bird Key', null, 'check', 1, null, '/checklists/zelda-la-switch/bird-key.png', 5),
  ('zelda-la-switch.quest-status.golden-leaves', 'zelda-la-switch.quest-status', 'Golden Leaves', null, 'count', 5, null, '/checklists/zelda-la-switch/golden-leaves.png', 6),
  ('zelda-la-switch.quest-status.flippers', 'zelda-la-switch.quest-status', 'Flippers', null, 'check', 1, null, '/checklists/zelda-la-switch/flippers.png', 7),
  ('zelda-la-switch.quest-status.trading-quest', 'zelda-la-switch.quest-status', 'Trading Quest', null, 'tier', 14, array['Yoshi Doll', 'Ribbon', 'Dog Food', 'Bananas', 'Stick', 'HoneyComb', 'Pineapple', 'Hibiscus', 'Goat''s Letter', 'Broom', 'Fishing Hook', 'Necklace', 'Scale', 'Magnifying Lens'], '/checklists/zelda-la-switch/trading-quest.png', 8),
  ('zelda-la-switch.instruments.full-moon-cello', 'zelda-la-switch.instruments', 'Full Moon Cello', null, 'check', 1, null, '/checklists/zelda-la-switch/full-moon-cello.png', 1),
  ('zelda-la-switch.instruments.conch-horn', 'zelda-la-switch.instruments', 'Conch Horn', null, 'check', 1, null, '/checklists/zelda-la-switch/conch-horn.png', 2),
  ('zelda-la-switch.instruments.sea-lilys-bell', 'zelda-la-switch.instruments', 'Sea Lily''s Bell', null, 'check', 1, null, '/checklists/zelda-la-switch/sea-lilys-bell.png', 3),
  ('zelda-la-switch.instruments.surf-harp', 'zelda-la-switch.instruments', 'Surf Harp', null, 'check', 1, null, '/checklists/zelda-la-switch/surf-harp.png', 4),
  ('zelda-la-switch.instruments.wind-marimba', 'zelda-la-switch.instruments', 'Wind Marimba', null, 'check', 1, null, '/checklists/zelda-la-switch/wind-marimba.png', 5),
  ('zelda-la-switch.instruments.coral-triangle', 'zelda-la-switch.instruments', 'Coral Triangle', null, 'check', 1, null, '/checklists/zelda-la-switch/coral-triangle.png', 6),
  ('zelda-la-switch.instruments.organ-of-evening-calm', 'zelda-la-switch.instruments', 'Organ of Evening Calm', null, 'check', 1, null, '/checklists/zelda-la-switch/organ-of-evening-calm.png', 7),
  ('zelda-la-switch.instruments.thunder-drum', 'zelda-la-switch.instruments', 'Thunder Drum', null, 'check', 1, null, '/checklists/zelda-la-switch/thunder-drum.png', 8),
  ('zelda-la-switch.collection.heart-pieces', 'zelda-la-switch.collection', 'Heart Pieces', null, 'count', 32, null, '/checklists/zelda-la-switch/heart-pieces.png', 1),
  ('zelda-la-switch.collection.secret-shells', 'zelda-la-switch.collection', 'Secret Shells', null, 'count', 50, null, '/checklists/zelda-la-switch/secret-shells.png', 2),
  ('zelda-la-switch.collection.fairy-bottles', 'zelda-la-switch.collection', 'Fairy Bottles', null, 'count', 3, null, '/checklists/zelda-la-switch/fairy-bottles.png', 3),
  ('zelda-la-switch.collection.chamber-stones', 'zelda-la-switch.collection', 'Chamber Stones', null, 'count', 14, null, '/checklists/zelda-la-switch/chamber-stones.png', 4),
  ('zelda-la-switch.dungeon-items.tail-cave.dungeon-map', 'zelda-la-switch.dungeon-items', 'Dungeon Map', 'Tail Cave', 'check', 1, null, '/checklists/zelda-la-switch/dungeon-map.png', 1),
  ('zelda-la-switch.dungeon-items.tail-cave.compass', 'zelda-la-switch.dungeon-items', 'Compass', 'Tail Cave', 'check', 1, null, '/checklists/zelda-la-switch/compass.png', 2),
  ('zelda-la-switch.dungeon-items.tail-cave.nightmare-key', 'zelda-la-switch.dungeon-items', 'Nightmare Key', 'Tail Cave', 'check', 1, null, '/checklists/zelda-la-switch/nightmare-key.png', 3),
  ('zelda-la-switch.dungeon-items.tail-cave.stone-beak', 'zelda-la-switch.dungeon-items', 'Stone Beak', 'Tail Cave', 'check', 1, null, '/checklists/zelda-la-switch/stone-beak.png', 4),
  ('zelda-la-switch.dungeon-items.tail-cave.heart-container', 'zelda-la-switch.dungeon-items', 'Heart Container', 'Tail Cave', 'check', 1, null, '/checklists/zelda-la-switch/heart-container.png', 5),
  ('zelda-la-switch.dungeon-items.bottle-grotto.dungeon-map', 'zelda-la-switch.dungeon-items', 'Dungeon Map', 'Bottle Grotto', 'check', 1, null, '/checklists/zelda-la-switch/dungeon-map.png', 6),
  ('zelda-la-switch.dungeon-items.bottle-grotto.compass', 'zelda-la-switch.dungeon-items', 'Compass', 'Bottle Grotto', 'check', 1, null, '/checklists/zelda-la-switch/compass.png', 7),
  ('zelda-la-switch.dungeon-items.bottle-grotto.nightmare-key', 'zelda-la-switch.dungeon-items', 'Nightmare Key', 'Bottle Grotto', 'check', 1, null, '/checklists/zelda-la-switch/nightmare-key.png', 8),
  ('zelda-la-switch.dungeon-items.bottle-grotto.stone-beak', 'zelda-la-switch.dungeon-items', 'Stone Beak', 'Bottle Grotto', 'check', 1, null, '/checklists/zelda-la-switch/stone-beak.png', 9),
  ('zelda-la-switch.dungeon-items.bottle-grotto.heart-container', 'zelda-la-switch.dungeon-items', 'Heart Container', 'Bottle Grotto', 'check', 1, null, '/checklists/zelda-la-switch/heart-container.png', 10),
  ('zelda-la-switch.dungeon-items.key-cavern.dungeon-map', 'zelda-la-switch.dungeon-items', 'Dungeon Map', 'Key Cavern', 'check', 1, null, '/checklists/zelda-la-switch/dungeon-map.png', 11),
  ('zelda-la-switch.dungeon-items.key-cavern.compass', 'zelda-la-switch.dungeon-items', 'Compass', 'Key Cavern', 'check', 1, null, '/checklists/zelda-la-switch/compass.png', 12),
  ('zelda-la-switch.dungeon-items.key-cavern.nightmare-key', 'zelda-la-switch.dungeon-items', 'Nightmare Key', 'Key Cavern', 'check', 1, null, '/checklists/zelda-la-switch/nightmare-key.png', 13),
  ('zelda-la-switch.dungeon-items.key-cavern.stone-beak', 'zelda-la-switch.dungeon-items', 'Stone Beak', 'Key Cavern', 'check', 1, null, '/checklists/zelda-la-switch/stone-beak.png', 14),
  ('zelda-la-switch.dungeon-items.key-cavern.heart-container', 'zelda-la-switch.dungeon-items', 'Heart Container', 'Key Cavern', 'check', 1, null, '/checklists/zelda-la-switch/heart-container.png', 15),
  ('zelda-la-switch.dungeon-items.anglers-tunnel.dungeon-map', 'zelda-la-switch.dungeon-items', 'Dungeon Map', 'Angler''s Tunnel', 'check', 1, null, '/checklists/zelda-la-switch/dungeon-map.png', 16),
  ('zelda-la-switch.dungeon-items.anglers-tunnel.compass', 'zelda-la-switch.dungeon-items', 'Compass', 'Angler''s Tunnel', 'check', 1, null, '/checklists/zelda-la-switch/compass.png', 17),
  ('zelda-la-switch.dungeon-items.anglers-tunnel.nightmare-key', 'zelda-la-switch.dungeon-items', 'Nightmare Key', 'Angler''s Tunnel', 'check', 1, null, '/checklists/zelda-la-switch/nightmare-key.png', 18),
  ('zelda-la-switch.dungeon-items.anglers-tunnel.stone-beak', 'zelda-la-switch.dungeon-items', 'Stone Beak', 'Angler''s Tunnel', 'check', 1, null, '/checklists/zelda-la-switch/stone-beak.png', 19),
  ('zelda-la-switch.dungeon-items.anglers-tunnel.heart-container', 'zelda-la-switch.dungeon-items', 'Heart Container', 'Angler''s Tunnel', 'check', 1, null, '/checklists/zelda-la-switch/heart-container.png', 20),
  ('zelda-la-switch.dungeon-items.catfishs-maw.dungeon-map', 'zelda-la-switch.dungeon-items', 'Dungeon Map', 'Catfish''s Maw', 'check', 1, null, '/checklists/zelda-la-switch/dungeon-map.png', 21),
  ('zelda-la-switch.dungeon-items.catfishs-maw.compass', 'zelda-la-switch.dungeon-items', 'Compass', 'Catfish''s Maw', 'check', 1, null, '/checklists/zelda-la-switch/compass.png', 22),
  ('zelda-la-switch.dungeon-items.catfishs-maw.nightmare-key', 'zelda-la-switch.dungeon-items', 'Nightmare Key', 'Catfish''s Maw', 'check', 1, null, '/checklists/zelda-la-switch/nightmare-key.png', 23),
  ('zelda-la-switch.dungeon-items.catfishs-maw.stone-beak', 'zelda-la-switch.dungeon-items', 'Stone Beak', 'Catfish''s Maw', 'check', 1, null, '/checklists/zelda-la-switch/stone-beak.png', 24),
  ('zelda-la-switch.dungeon-items.catfishs-maw.heart-container', 'zelda-la-switch.dungeon-items', 'Heart Container', 'Catfish''s Maw', 'check', 1, null, '/checklists/zelda-la-switch/heart-container.png', 25),
  ('zelda-la-switch.dungeon-items.face-shrine.dungeon-map', 'zelda-la-switch.dungeon-items', 'Dungeon Map', 'Face Shrine', 'check', 1, null, '/checklists/zelda-la-switch/dungeon-map.png', 26),
  ('zelda-la-switch.dungeon-items.face-shrine.compass', 'zelda-la-switch.dungeon-items', 'Compass', 'Face Shrine', 'check', 1, null, '/checklists/zelda-la-switch/compass.png', 27),
  ('zelda-la-switch.dungeon-items.face-shrine.nightmare-key', 'zelda-la-switch.dungeon-items', 'Nightmare Key', 'Face Shrine', 'check', 1, null, '/checklists/zelda-la-switch/nightmare-key.png', 28),
  ('zelda-la-switch.dungeon-items.face-shrine.stone-beak', 'zelda-la-switch.dungeon-items', 'Stone Beak', 'Face Shrine', 'check', 1, null, '/checklists/zelda-la-switch/stone-beak.png', 29),
  ('zelda-la-switch.dungeon-items.face-shrine.heart-container', 'zelda-la-switch.dungeon-items', 'Heart Container', 'Face Shrine', 'check', 1, null, '/checklists/zelda-la-switch/heart-container.png', 30),
  ('zelda-la-switch.dungeon-items.eagle-tower.dungeon-map', 'zelda-la-switch.dungeon-items', 'Dungeon Map', 'Eagle Tower', 'check', 1, null, '/checklists/zelda-la-switch/dungeon-map.png', 31),
  ('zelda-la-switch.dungeon-items.eagle-tower.compass', 'zelda-la-switch.dungeon-items', 'Compass', 'Eagle Tower', 'check', 1, null, '/checklists/zelda-la-switch/compass.png', 32),
  ('zelda-la-switch.dungeon-items.eagle-tower.nightmare-key', 'zelda-la-switch.dungeon-items', 'Nightmare Key', 'Eagle Tower', 'check', 1, null, '/checklists/zelda-la-switch/nightmare-key.png', 33),
  ('zelda-la-switch.dungeon-items.eagle-tower.stone-beak', 'zelda-la-switch.dungeon-items', 'Stone Beak', 'Eagle Tower', 'check', 1, null, '/checklists/zelda-la-switch/stone-beak.png', 34),
  ('zelda-la-switch.dungeon-items.eagle-tower.heart-container', 'zelda-la-switch.dungeon-items', 'Heart Container', 'Eagle Tower', 'check', 1, null, '/checklists/zelda-la-switch/heart-container.png', 35),
  ('zelda-la-switch.dungeon-items.turtle-rock.dungeon-map', 'zelda-la-switch.dungeon-items', 'Dungeon Map', 'Turtle Rock', 'check', 1, null, '/checklists/zelda-la-switch/dungeon-map.png', 36),
  ('zelda-la-switch.dungeon-items.turtle-rock.compass', 'zelda-la-switch.dungeon-items', 'Compass', 'Turtle Rock', 'check', 1, null, '/checklists/zelda-la-switch/compass.png', 37),
  ('zelda-la-switch.dungeon-items.turtle-rock.nightmare-key', 'zelda-la-switch.dungeon-items', 'Nightmare Key', 'Turtle Rock', 'check', 1, null, '/checklists/zelda-la-switch/nightmare-key.png', 38),
  ('zelda-la-switch.dungeon-items.turtle-rock.stone-beak', 'zelda-la-switch.dungeon-items', 'Stone Beak', 'Turtle Rock', 'check', 1, null, '/checklists/zelda-la-switch/stone-beak.png', 39),
  ('zelda-la-switch.dungeon-items.turtle-rock.heart-container', 'zelda-la-switch.dungeon-items', 'Heart Container', 'Turtle Rock', 'check', 1, null, '/checklists/zelda-la-switch/heart-container.png', 40),
  ('zelda-la-switch.other.complete-the-game-without-dying', 'zelda-la-switch.other', 'Complete the game without dying', null, 'check', 1, null, '/checklists/zelda-la-switch/complete-the-game-without-dying.png', 1),
  ('zelda-la-switch.other.complete-the-color-dungeon', 'zelda-la-switch.other', 'Complete the Color Dungeon', null, 'check', 1, null, '/checklists/zelda-la-switch/complete-the-color-dungeon.png', 2),
  ('zelda-la-switch.other.complete-all-24-chamber-dungeons', 'zelda-la-switch.other', 'Complete all 24 Chamber Dungeons', null, 'check', 1, null, '/checklists/zelda-la-switch/complete-all-24-chamber-dungeons.png', 3),
  ('zelda-la-switch.other.clear-the-game-in-hero-mode-without-dying', 'zelda-la-switch.other', 'Clear the game in Hero Mode without dying', null, 'check', 1, null, '/checklists/zelda-la-switch/clear-the-game-in-hero-mode-without-dying.png', 5),
  ('zelda-la-switch.other.collect-all-10-figurines-at-trendy-game', 'zelda-la-switch.other', 'Collect all 10 Figurines at Trendy Game', null, 'check', 1, null, '/checklists/zelda-la-switch/collect-all-10-figurines-at-trendy-game.png', 6),
  ('zelda-la-switch.other.unlock-all-10-warp-points', 'zelda-la-switch.other', 'Unlock all 10 Warp Points', null, 'check', 1, null, '/checklists/zelda-la-switch/unlock-all-10-warp-points.png', 7),
  ('zelda-la-switch.other.collect-the-extra-small-key-in-key-cavern', 'zelda-la-switch.other', 'Collect the extra Small Key in Key Cavern', null, 'check', 1, null, '/checklists/zelda-la-switch/collect-the-extra-small-key-in-key-cavern.png', 8),
  ('zelda-la-switch.other.obtain-all-6-amiibo-chambers', 'zelda-la-switch.amiibo', 'Obtain all 6 amiibo Chambers', null, 'check', 1, null, '/checklists/zelda-la-switch/obtain-all-6-amiibo-chambers.png', 1)
on conflict (id) do update set section_id = excluded.section_id, label = excluded.label, group_label = excluded.group_label, kind = excluded.kind, max_value = excluded.max_value, tiers = excluded.tiers, image = excluded.image, sort = excluded.sort;

-- Remove do banco o que não está mais neste arquivo
delete from checklist_items i using checklist_sections s
  where i.section_id = s.id and s.game_id = 'zelda-la-switch'
    and i.id not in ('zelda-la-switch.inventory.sword', 'zelda-la-switch.inventory.shield', 'zelda-la-switch.inventory.toadstool-magic-powder', 'zelda-la-switch.inventory.magic-powder-upgraded', 'zelda-la-switch.inventory.bombs', 'zelda-la-switch.inventory.bombs-upgraded', 'zelda-la-switch.inventory.shovel', 'zelda-la-switch.inventory.ocarina', 'zelda-la-switch.inventory.ocarina-songs', 'zelda-la-switch.inventory.bow', 'zelda-la-switch.inventory.bow-upgraded', 'zelda-la-switch.inventory.rocs-feather', 'zelda-la-switch.inventory.power-bracelet', 'zelda-la-switch.inventory.pegasus-boots', 'zelda-la-switch.inventory.hookshot', 'zelda-la-switch.inventory.magical-rod', 'zelda-la-switch.inventory.boomerang', 'zelda-la-switch.quest-status.tail-key', 'zelda-la-switch.quest-status.slime-key', 'zelda-la-switch.quest-status.angler-key', 'zelda-la-switch.quest-status.face-key', 'zelda-la-switch.quest-status.bird-key', 'zelda-la-switch.quest-status.golden-leaves', 'zelda-la-switch.quest-status.flippers', 'zelda-la-switch.quest-status.trading-quest', 'zelda-la-switch.instruments.full-moon-cello', 'zelda-la-switch.instruments.conch-horn', 'zelda-la-switch.instruments.sea-lilys-bell', 'zelda-la-switch.instruments.surf-harp', 'zelda-la-switch.instruments.wind-marimba', 'zelda-la-switch.instruments.coral-triangle', 'zelda-la-switch.instruments.organ-of-evening-calm', 'zelda-la-switch.instruments.thunder-drum', 'zelda-la-switch.collection.heart-pieces', 'zelda-la-switch.collection.secret-shells', 'zelda-la-switch.collection.fairy-bottles', 'zelda-la-switch.collection.chamber-stones', 'zelda-la-switch.dungeon-items.tail-cave.dungeon-map', 'zelda-la-switch.dungeon-items.tail-cave.compass', 'zelda-la-switch.dungeon-items.tail-cave.nightmare-key', 'zelda-la-switch.dungeon-items.tail-cave.stone-beak', 'zelda-la-switch.dungeon-items.tail-cave.heart-container', 'zelda-la-switch.dungeon-items.bottle-grotto.dungeon-map', 'zelda-la-switch.dungeon-items.bottle-grotto.compass', 'zelda-la-switch.dungeon-items.bottle-grotto.nightmare-key', 'zelda-la-switch.dungeon-items.bottle-grotto.stone-beak', 'zelda-la-switch.dungeon-items.bottle-grotto.heart-container', 'zelda-la-switch.dungeon-items.key-cavern.dungeon-map', 'zelda-la-switch.dungeon-items.key-cavern.compass', 'zelda-la-switch.dungeon-items.key-cavern.nightmare-key', 'zelda-la-switch.dungeon-items.key-cavern.stone-beak', 'zelda-la-switch.dungeon-items.key-cavern.heart-container', 'zelda-la-switch.dungeon-items.anglers-tunnel.dungeon-map', 'zelda-la-switch.dungeon-items.anglers-tunnel.compass', 'zelda-la-switch.dungeon-items.anglers-tunnel.nightmare-key', 'zelda-la-switch.dungeon-items.anglers-tunnel.stone-beak', 'zelda-la-switch.dungeon-items.anglers-tunnel.heart-container', 'zelda-la-switch.dungeon-items.catfishs-maw.dungeon-map', 'zelda-la-switch.dungeon-items.catfishs-maw.compass', 'zelda-la-switch.dungeon-items.catfishs-maw.nightmare-key', 'zelda-la-switch.dungeon-items.catfishs-maw.stone-beak', 'zelda-la-switch.dungeon-items.catfishs-maw.heart-container', 'zelda-la-switch.dungeon-items.face-shrine.dungeon-map', 'zelda-la-switch.dungeon-items.face-shrine.compass', 'zelda-la-switch.dungeon-items.face-shrine.nightmare-key', 'zelda-la-switch.dungeon-items.face-shrine.stone-beak', 'zelda-la-switch.dungeon-items.face-shrine.heart-container', 'zelda-la-switch.dungeon-items.eagle-tower.dungeon-map', 'zelda-la-switch.dungeon-items.eagle-tower.compass', 'zelda-la-switch.dungeon-items.eagle-tower.nightmare-key', 'zelda-la-switch.dungeon-items.eagle-tower.stone-beak', 'zelda-la-switch.dungeon-items.eagle-tower.heart-container', 'zelda-la-switch.dungeon-items.turtle-rock.dungeon-map', 'zelda-la-switch.dungeon-items.turtle-rock.compass', 'zelda-la-switch.dungeon-items.turtle-rock.nightmare-key', 'zelda-la-switch.dungeon-items.turtle-rock.stone-beak', 'zelda-la-switch.dungeon-items.turtle-rock.heart-container', 'zelda-la-switch.other.complete-the-game-without-dying', 'zelda-la-switch.other.complete-the-color-dungeon', 'zelda-la-switch.other.complete-all-24-chamber-dungeons', 'zelda-la-switch.other.clear-the-game-in-hero-mode-without-dying', 'zelda-la-switch.other.collect-all-10-figurines-at-trendy-game', 'zelda-la-switch.other.unlock-all-10-warp-points', 'zelda-la-switch.other.collect-the-extra-small-key-in-key-cavern', 'zelda-la-switch.other.obtain-all-6-amiibo-chambers');
delete from checklist_sections
  where game_id = 'zelda-la-switch' and id not in ('zelda-la-switch.inventory', 'zelda-la-switch.quest-status', 'zelda-la-switch.instruments', 'zelda-la-switch.collection', 'zelda-la-switch.dungeon-items', 'zelda-la-switch.other', 'zelda-la-switch.amiibo');

commit;
