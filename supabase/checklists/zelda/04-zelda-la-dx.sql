-- Checklist: Link's Awakening DX (zelda-la-dx)
-- Gerado por scripts/export-checklists.mjs (npm run checklists:export).
-- Pode rodar de novo no SQL Editor do Supabase: atualiza tudo e remove o que
-- saiu do arquivo. Depois, "Recarregar checklists" em Configurações.

begin;

insert into checklist_games (id, franchise_id, name, logo, sort, variant_of, variant_label) values
  ('zelda-la-dx', 'zelda', 'Link''s Awakening DX', '/checklists/zelda-la-dx/logo.png', 4, null, 'Game Boy Color')
on conflict (id) do update set franchise_id = excluded.franchise_id, name = excluded.name, logo = excluded.logo, sort = excluded.sort, variant_of = excluded.variant_of, variant_label = excluded.variant_label;

insert into checklist_sections (id, game_id, name, layout, weight, sort) values
  ('zelda-la-dx.inventory', 'zelda-la-dx', 'Inventory', 'grid', 1, 1),
  ('zelda-la-dx.quest-status', 'zelda-la-dx', 'Quest Status', 'grid', 1, 2),
  ('zelda-la-dx.instruments', 'zelda-la-dx', 'Instruments', 'grid', 1, 3),
  ('zelda-la-dx.collection', 'zelda-la-dx', 'Collection', 'grid', 1, 4),
  ('zelda-la-dx.dungeon-items', 'zelda-la-dx', 'Dungeon Items', 'matrix', 1, 5),
  ('zelda-la-dx.other', 'zelda-la-dx', 'Other', 'grid', 1, 6),
  ('zelda-la-dx.dx-only', 'zelda-la-dx', 'DX Only', 'grid', 1, 7)
on conflict (id) do update set game_id = excluded.game_id, name = excluded.name, layout = excluded.layout, weight = excluded.weight, sort = excluded.sort;

insert into checklist_items (id, section_id, label, group_label, kind, max_value, tiers, image, sort) values
  ('zelda-la-dx.inventory.sword', 'zelda-la-dx.inventory', 'Sword', null, 'tier', 2, array['L-1', 'L-2'], '/checklists/zelda-la-dx/sword.png', 1),
  ('zelda-la-dx.inventory.shield', 'zelda-la-dx.inventory', 'Shield', null, 'tier', 2, array['Shield', 'Mirror Shield'], '/checklists/zelda-la-dx/shield.png', 2),
  ('zelda-la-dx.inventory.toadstool-magic-powder', 'zelda-la-dx.inventory', 'Toadstool / Magic Powder', null, 'tier', 2, array['Toadstool', 'Magic Powder'], '/checklists/zelda-la-dx/toadstool-magic-powder.png', 3),
  ('zelda-la-dx.inventory.magic-powder-upgraded', 'zelda-la-dx.inventory', 'Magic Powder (Upgraded)', null, 'check', 1, null, '/checklists/zelda-la-dx/toadstool-magic-powder.png', 4),
  ('zelda-la-dx.inventory.bombs', 'zelda-la-dx.inventory', 'Bombs', null, 'check', 1, null, '/checklists/zelda-la-dx/bombs.png', 5),
  ('zelda-la-dx.inventory.bombs-upgraded', 'zelda-la-dx.inventory', 'Bombs (Upgraded)', null, 'check', 1, null, '/checklists/zelda-la-dx/bombs.png', 6),
  ('zelda-la-dx.inventory.shovel', 'zelda-la-dx.inventory', 'Shovel', null, 'check', 1, null, '/checklists/zelda-la-dx/shovel.png', 7),
  ('zelda-la-dx.inventory.ocarina', 'zelda-la-dx.inventory', 'Ocarina', null, 'check', 1, null, '/checklists/zelda-la-dx/ocarina.png', 8),
  ('zelda-la-dx.inventory.ocarina-songs', 'zelda-la-dx.inventory', 'Ocarina Songs', null, 'tier', 3, array['One Song', 'Two Songs', 'Three Songs'], '/checklists/zelda-la-dx/ocarina.png', 9),
  ('zelda-la-dx.inventory.bow', 'zelda-la-dx.inventory', 'Bow', null, 'check', 1, null, '/checklists/zelda-la-dx/bow.png', 10),
  ('zelda-la-dx.inventory.bow-upgraded', 'zelda-la-dx.inventory', 'Bow (Upgraded)', null, 'check', 1, null, '/checklists/zelda-la-dx/bow.png', 11),
  ('zelda-la-dx.inventory.rocs-feather', 'zelda-la-dx.inventory', 'Roc''s Feather', null, 'check', 1, null, '/checklists/zelda-la-dx/rocs-feather.png', 12),
  ('zelda-la-dx.inventory.power-bracelet', 'zelda-la-dx.inventory', 'Power Bracelet', null, 'tier', 2, array['L-1', 'L-2'], '/checklists/zelda-la-dx/power-bracelet.png', 13),
  ('zelda-la-dx.inventory.pegasus-boots', 'zelda-la-dx.inventory', 'Pegasus Boots', null, 'check', 1, null, '/checklists/zelda-la-dx/pegasus-boots.png', 14),
  ('zelda-la-dx.inventory.hookshot', 'zelda-la-dx.inventory', 'Hookshot', null, 'check', 1, null, '/checklists/zelda-la-dx/hookshot.png', 15),
  ('zelda-la-dx.inventory.fire-rod', 'zelda-la-dx.inventory', 'Fire Rod', null, 'check', 1, null, '/checklists/zelda-la-dx/fire-rod.png', 16),
  ('zelda-la-dx.inventory.boomerang', 'zelda-la-dx.inventory', 'Boomerang', null, 'check', 1, null, '/checklists/zelda-la-dx/boomerang.png', 17),
  ('zelda-la-dx.quest-status.tail-key', 'zelda-la-dx.quest-status', 'Tail Key', null, 'check', 1, null, '/checklists/zelda-la-dx/tail-key.png', 1),
  ('zelda-la-dx.quest-status.slime-key', 'zelda-la-dx.quest-status', 'Slime Key', null, 'check', 1, null, '/checklists/zelda-la-dx/slime-key.png', 2),
  ('zelda-la-dx.quest-status.angler-key', 'zelda-la-dx.quest-status', 'Angler Key', null, 'check', 1, null, '/checklists/zelda-la-dx/angler-key.png', 3),
  ('zelda-la-dx.quest-status.face-key', 'zelda-la-dx.quest-status', 'Face Key', null, 'check', 1, null, '/checklists/zelda-la-dx/face-key.png', 4),
  ('zelda-la-dx.quest-status.bird-key', 'zelda-la-dx.quest-status', 'Bird Key', null, 'check', 1, null, '/checklists/zelda-la-dx/bird-key.png', 5),
  ('zelda-la-dx.quest-status.golden-leaves', 'zelda-la-dx.quest-status', 'Golden Leaves', null, 'count', 5, null, '/checklists/zelda-la-dx/golden-leaves.png', 6),
  ('zelda-la-dx.quest-status.flippers', 'zelda-la-dx.quest-status', 'Flippers', null, 'check', 1, null, '/checklists/zelda-la-dx/flippers.png', 7),
  ('zelda-la-dx.quest-status.trading-quest', 'zelda-la-dx.quest-status', 'Trading Quest', null, 'tier', 14, array['Yoshi Doll', 'Ribbon', 'Dog Food', 'Bananas', 'Stick', 'HoneyComb', 'Pineapple', 'Hibiscus', 'Letter', 'Broom', 'Hook', 'Necklace', 'Mermaid Scale', 'Magnifying Glass'], '/checklists/zelda-la-dx/trading-quest.png', 8),
  ('zelda-la-dx.instruments.full-moon-cello', 'zelda-la-dx.instruments', 'Full Moon Cello', null, 'check', 1, null, '/checklists/zelda-la-dx/full-moon-cello.png', 1),
  ('zelda-la-dx.instruments.conch-horn', 'zelda-la-dx.instruments', 'Conch Horn', null, 'check', 1, null, '/checklists/zelda-la-dx/conch-horn.png', 2),
  ('zelda-la-dx.instruments.sea-lilys-bell', 'zelda-la-dx.instruments', 'Sea Lily''s Bell', null, 'check', 1, null, '/checklists/zelda-la-dx/sea-lilys-bell.png', 3),
  ('zelda-la-dx.instruments.surf-harp', 'zelda-la-dx.instruments', 'Surf Harp', null, 'check', 1, null, '/checklists/zelda-la-dx/surf-harp.png', 4),
  ('zelda-la-dx.instruments.wind-marimba', 'zelda-la-dx.instruments', 'Wind Marimba', null, 'check', 1, null, '/checklists/zelda-la-dx/wind-marimba.png', 5),
  ('zelda-la-dx.instruments.coral-triangle', 'zelda-la-dx.instruments', 'Coral Triangle', null, 'check', 1, null, '/checklists/zelda-la-dx/coral-triangle.png', 6),
  ('zelda-la-dx.instruments.organ-of-evening-calm', 'zelda-la-dx.instruments', 'Organ of Evening Calm', null, 'check', 1, null, '/checklists/zelda-la-dx/organ-of-evening-calm.png', 7),
  ('zelda-la-dx.instruments.thunder-drum', 'zelda-la-dx.instruments', 'Thunder Drum', null, 'check', 1, null, '/checklists/zelda-la-dx/thunder-drum.png', 8),
  ('zelda-la-dx.collection.heart-pieces', 'zelda-la-dx.collection', 'Heart Pieces', null, 'count', 12, null, '/checklists/zelda-la-dx/heart-pieces.png', 1),
  ('zelda-la-dx.collection.secret-shells', 'zelda-la-dx.collection', 'Secret Shells', null, 'count', 26, null, '/checklists/zelda-la-dx/secret-shells.png', 2),
  ('zelda-la-dx.dungeon-items.tail-cave.dungeon-map', 'zelda-la-dx.dungeon-items', 'Dungeon Map', 'Tail Cave', 'check', 1, null, '/checklists/zelda-la-dx/dungeon-map.png', 1),
  ('zelda-la-dx.dungeon-items.tail-cave.compass', 'zelda-la-dx.dungeon-items', 'Compass', 'Tail Cave', 'check', 1, null, '/checklists/zelda-la-dx/compass.png', 2),
  ('zelda-la-dx.dungeon-items.tail-cave.nightmare-key', 'zelda-la-dx.dungeon-items', 'Nightmare Key', 'Tail Cave', 'check', 1, null, '/checklists/zelda-la-dx/nightmare-key.png', 3),
  ('zelda-la-dx.dungeon-items.tail-cave.stone-slab-beak', 'zelda-la-dx.dungeon-items', 'Stone Slab/Beak', 'Tail Cave', 'check', 1, null, '/checklists/zelda-la-dx/stone-slab-beak.png', 4),
  ('zelda-la-dx.dungeon-items.tail-cave.heart-container', 'zelda-la-dx.dungeon-items', 'Heart Container', 'Tail Cave', 'check', 1, null, '/checklists/zelda-la-dx/heart-container.png', 5),
  ('zelda-la-dx.dungeon-items.bottle-grotto.dungeon-map', 'zelda-la-dx.dungeon-items', 'Dungeon Map', 'Bottle Grotto', 'check', 1, null, '/checklists/zelda-la-dx/dungeon-map.png', 6),
  ('zelda-la-dx.dungeon-items.bottle-grotto.compass', 'zelda-la-dx.dungeon-items', 'Compass', 'Bottle Grotto', 'check', 1, null, '/checklists/zelda-la-dx/compass.png', 7),
  ('zelda-la-dx.dungeon-items.bottle-grotto.nightmare-key', 'zelda-la-dx.dungeon-items', 'Nightmare Key', 'Bottle Grotto', 'check', 1, null, '/checklists/zelda-la-dx/nightmare-key.png', 8),
  ('zelda-la-dx.dungeon-items.bottle-grotto.stone-slab-beak', 'zelda-la-dx.dungeon-items', 'Stone Slab/Beak', 'Bottle Grotto', 'check', 1, null, '/checklists/zelda-la-dx/stone-slab-beak.png', 9),
  ('zelda-la-dx.dungeon-items.bottle-grotto.heart-container', 'zelda-la-dx.dungeon-items', 'Heart Container', 'Bottle Grotto', 'check', 1, null, '/checklists/zelda-la-dx/heart-container.png', 10),
  ('zelda-la-dx.dungeon-items.key-cavern.dungeon-map', 'zelda-la-dx.dungeon-items', 'Dungeon Map', 'Key Cavern', 'check', 1, null, '/checklists/zelda-la-dx/dungeon-map.png', 11),
  ('zelda-la-dx.dungeon-items.key-cavern.compass', 'zelda-la-dx.dungeon-items', 'Compass', 'Key Cavern', 'check', 1, null, '/checklists/zelda-la-dx/compass.png', 12),
  ('zelda-la-dx.dungeon-items.key-cavern.nightmare-key', 'zelda-la-dx.dungeon-items', 'Nightmare Key', 'Key Cavern', 'check', 1, null, '/checklists/zelda-la-dx/nightmare-key.png', 13),
  ('zelda-la-dx.dungeon-items.key-cavern.stone-slab-beak', 'zelda-la-dx.dungeon-items', 'Stone Slab/Beak', 'Key Cavern', 'check', 1, null, '/checklists/zelda-la-dx/stone-slab-beak.png', 14),
  ('zelda-la-dx.dungeon-items.key-cavern.heart-container', 'zelda-la-dx.dungeon-items', 'Heart Container', 'Key Cavern', 'check', 1, null, '/checklists/zelda-la-dx/heart-container.png', 15),
  ('zelda-la-dx.dungeon-items.anglers-tunnel.dungeon-map', 'zelda-la-dx.dungeon-items', 'Dungeon Map', 'Angler''s Tunnel', 'check', 1, null, '/checklists/zelda-la-dx/dungeon-map.png', 16),
  ('zelda-la-dx.dungeon-items.anglers-tunnel.compass', 'zelda-la-dx.dungeon-items', 'Compass', 'Angler''s Tunnel', 'check', 1, null, '/checklists/zelda-la-dx/compass.png', 17),
  ('zelda-la-dx.dungeon-items.anglers-tunnel.nightmare-key', 'zelda-la-dx.dungeon-items', 'Nightmare Key', 'Angler''s Tunnel', 'check', 1, null, '/checklists/zelda-la-dx/nightmare-key.png', 18),
  ('zelda-la-dx.dungeon-items.anglers-tunnel.stone-slab-beak', 'zelda-la-dx.dungeon-items', 'Stone Slab/Beak', 'Angler''s Tunnel', 'check', 1, null, '/checklists/zelda-la-dx/stone-slab-beak.png', 19),
  ('zelda-la-dx.dungeon-items.anglers-tunnel.heart-container', 'zelda-la-dx.dungeon-items', 'Heart Container', 'Angler''s Tunnel', 'check', 1, null, '/checklists/zelda-la-dx/heart-container.png', 20),
  ('zelda-la-dx.dungeon-items.catfishs-maw.dungeon-map', 'zelda-la-dx.dungeon-items', 'Dungeon Map', 'Catfish''s Maw', 'check', 1, null, '/checklists/zelda-la-dx/dungeon-map.png', 21),
  ('zelda-la-dx.dungeon-items.catfishs-maw.compass', 'zelda-la-dx.dungeon-items', 'Compass', 'Catfish''s Maw', 'check', 1, null, '/checklists/zelda-la-dx/compass.png', 22),
  ('zelda-la-dx.dungeon-items.catfishs-maw.nightmare-key', 'zelda-la-dx.dungeon-items', 'Nightmare Key', 'Catfish''s Maw', 'check', 1, null, '/checklists/zelda-la-dx/nightmare-key.png', 23),
  ('zelda-la-dx.dungeon-items.catfishs-maw.stone-slab-beak', 'zelda-la-dx.dungeon-items', 'Stone Slab/Beak', 'Catfish''s Maw', 'check', 1, null, '/checklists/zelda-la-dx/stone-slab-beak.png', 24),
  ('zelda-la-dx.dungeon-items.catfishs-maw.heart-container', 'zelda-la-dx.dungeon-items', 'Heart Container', 'Catfish''s Maw', 'check', 1, null, '/checklists/zelda-la-dx/heart-container.png', 25),
  ('zelda-la-dx.dungeon-items.face-shrine.dungeon-map', 'zelda-la-dx.dungeon-items', 'Dungeon Map', 'Face Shrine', 'check', 1, null, '/checklists/zelda-la-dx/dungeon-map.png', 26),
  ('zelda-la-dx.dungeon-items.face-shrine.compass', 'zelda-la-dx.dungeon-items', 'Compass', 'Face Shrine', 'check', 1, null, '/checklists/zelda-la-dx/compass.png', 27),
  ('zelda-la-dx.dungeon-items.face-shrine.nightmare-key', 'zelda-la-dx.dungeon-items', 'Nightmare Key', 'Face Shrine', 'check', 1, null, '/checklists/zelda-la-dx/nightmare-key.png', 28),
  ('zelda-la-dx.dungeon-items.face-shrine.stone-slab-beak', 'zelda-la-dx.dungeon-items', 'Stone Slab/Beak', 'Face Shrine', 'check', 1, null, '/checklists/zelda-la-dx/stone-slab-beak.png', 29),
  ('zelda-la-dx.dungeon-items.face-shrine.heart-container', 'zelda-la-dx.dungeon-items', 'Heart Container', 'Face Shrine', 'check', 1, null, '/checklists/zelda-la-dx/heart-container.png', 30),
  ('zelda-la-dx.dungeon-items.eagle-tower.dungeon-map', 'zelda-la-dx.dungeon-items', 'Dungeon Map', 'Eagle Tower', 'check', 1, null, '/checklists/zelda-la-dx/dungeon-map.png', 31),
  ('zelda-la-dx.dungeon-items.eagle-tower.compass', 'zelda-la-dx.dungeon-items', 'Compass', 'Eagle Tower', 'check', 1, null, '/checklists/zelda-la-dx/compass.png', 32),
  ('zelda-la-dx.dungeon-items.eagle-tower.nightmare-key', 'zelda-la-dx.dungeon-items', 'Nightmare Key', 'Eagle Tower', 'check', 1, null, '/checklists/zelda-la-dx/nightmare-key.png', 33),
  ('zelda-la-dx.dungeon-items.eagle-tower.stone-slab-beak', 'zelda-la-dx.dungeon-items', 'Stone Slab/Beak', 'Eagle Tower', 'check', 1, null, '/checklists/zelda-la-dx/stone-slab-beak.png', 34),
  ('zelda-la-dx.dungeon-items.eagle-tower.heart-container', 'zelda-la-dx.dungeon-items', 'Heart Container', 'Eagle Tower', 'check', 1, null, '/checklists/zelda-la-dx/heart-container.png', 35),
  ('zelda-la-dx.dungeon-items.turtle-rock.dungeon-map', 'zelda-la-dx.dungeon-items', 'Dungeon Map', 'Turtle Rock', 'check', 1, null, '/checklists/zelda-la-dx/dungeon-map.png', 36),
  ('zelda-la-dx.dungeon-items.turtle-rock.compass', 'zelda-la-dx.dungeon-items', 'Compass', 'Turtle Rock', 'check', 1, null, '/checklists/zelda-la-dx/compass.png', 37),
  ('zelda-la-dx.dungeon-items.turtle-rock.nightmare-key', 'zelda-la-dx.dungeon-items', 'Nightmare Key', 'Turtle Rock', 'check', 1, null, '/checklists/zelda-la-dx/nightmare-key.png', 38),
  ('zelda-la-dx.dungeon-items.turtle-rock.stone-slab-beak', 'zelda-la-dx.dungeon-items', 'Stone Slab/Beak', 'Turtle Rock', 'check', 1, null, '/checklists/zelda-la-dx/stone-slab-beak.png', 39),
  ('zelda-la-dx.dungeon-items.turtle-rock.heart-container', 'zelda-la-dx.dungeon-items', 'Heart Container', 'Turtle Rock', 'check', 1, null, '/checklists/zelda-la-dx/heart-container.png', 40),
  ('zelda-la-dx.other.complete-the-game-without-dying', 'zelda-la-dx.other', 'Complete the game without dying', null, 'check', 1, null, '/checklists/zelda-la-dx/complete-the-game-without-dying.png', 1),
  ('zelda-la-dx.dx-only.complete-the-color-dungeon', 'zelda-la-dx.dx-only', 'Complete the Color Dungeon', null, 'check', 1, null, '/checklists/zelda-la-dx/complete-the-color-dungeon.png', 1),
  ('zelda-la-dx.dx-only.complete-the-travels-of-link-album', 'zelda-la-dx.dx-only', 'Complete The Travels of Link Album', null, 'count', 12, null, '/checklists/zelda-la-dx/complete-the-travels-of-link-album.png', 2)
on conflict (id) do update set section_id = excluded.section_id, label = excluded.label, group_label = excluded.group_label, kind = excluded.kind, max_value = excluded.max_value, tiers = excluded.tiers, image = excluded.image, sort = excluded.sort;

-- Remove do banco o que não está mais neste arquivo
delete from checklist_items i using checklist_sections s
  where i.section_id = s.id and s.game_id = 'zelda-la-dx'
    and i.id not in ('zelda-la-dx.inventory.sword', 'zelda-la-dx.inventory.shield', 'zelda-la-dx.inventory.toadstool-magic-powder', 'zelda-la-dx.inventory.magic-powder-upgraded', 'zelda-la-dx.inventory.bombs', 'zelda-la-dx.inventory.bombs-upgraded', 'zelda-la-dx.inventory.shovel', 'zelda-la-dx.inventory.ocarina', 'zelda-la-dx.inventory.ocarina-songs', 'zelda-la-dx.inventory.bow', 'zelda-la-dx.inventory.bow-upgraded', 'zelda-la-dx.inventory.rocs-feather', 'zelda-la-dx.inventory.power-bracelet', 'zelda-la-dx.inventory.pegasus-boots', 'zelda-la-dx.inventory.hookshot', 'zelda-la-dx.inventory.fire-rod', 'zelda-la-dx.inventory.boomerang', 'zelda-la-dx.quest-status.tail-key', 'zelda-la-dx.quest-status.slime-key', 'zelda-la-dx.quest-status.angler-key', 'zelda-la-dx.quest-status.face-key', 'zelda-la-dx.quest-status.bird-key', 'zelda-la-dx.quest-status.golden-leaves', 'zelda-la-dx.quest-status.flippers', 'zelda-la-dx.quest-status.trading-quest', 'zelda-la-dx.instruments.full-moon-cello', 'zelda-la-dx.instruments.conch-horn', 'zelda-la-dx.instruments.sea-lilys-bell', 'zelda-la-dx.instruments.surf-harp', 'zelda-la-dx.instruments.wind-marimba', 'zelda-la-dx.instruments.coral-triangle', 'zelda-la-dx.instruments.organ-of-evening-calm', 'zelda-la-dx.instruments.thunder-drum', 'zelda-la-dx.collection.heart-pieces', 'zelda-la-dx.collection.secret-shells', 'zelda-la-dx.dungeon-items.tail-cave.dungeon-map', 'zelda-la-dx.dungeon-items.tail-cave.compass', 'zelda-la-dx.dungeon-items.tail-cave.nightmare-key', 'zelda-la-dx.dungeon-items.tail-cave.stone-slab-beak', 'zelda-la-dx.dungeon-items.tail-cave.heart-container', 'zelda-la-dx.dungeon-items.bottle-grotto.dungeon-map', 'zelda-la-dx.dungeon-items.bottle-grotto.compass', 'zelda-la-dx.dungeon-items.bottle-grotto.nightmare-key', 'zelda-la-dx.dungeon-items.bottle-grotto.stone-slab-beak', 'zelda-la-dx.dungeon-items.bottle-grotto.heart-container', 'zelda-la-dx.dungeon-items.key-cavern.dungeon-map', 'zelda-la-dx.dungeon-items.key-cavern.compass', 'zelda-la-dx.dungeon-items.key-cavern.nightmare-key', 'zelda-la-dx.dungeon-items.key-cavern.stone-slab-beak', 'zelda-la-dx.dungeon-items.key-cavern.heart-container', 'zelda-la-dx.dungeon-items.anglers-tunnel.dungeon-map', 'zelda-la-dx.dungeon-items.anglers-tunnel.compass', 'zelda-la-dx.dungeon-items.anglers-tunnel.nightmare-key', 'zelda-la-dx.dungeon-items.anglers-tunnel.stone-slab-beak', 'zelda-la-dx.dungeon-items.anglers-tunnel.heart-container', 'zelda-la-dx.dungeon-items.catfishs-maw.dungeon-map', 'zelda-la-dx.dungeon-items.catfishs-maw.compass', 'zelda-la-dx.dungeon-items.catfishs-maw.nightmare-key', 'zelda-la-dx.dungeon-items.catfishs-maw.stone-slab-beak', 'zelda-la-dx.dungeon-items.catfishs-maw.heart-container', 'zelda-la-dx.dungeon-items.face-shrine.dungeon-map', 'zelda-la-dx.dungeon-items.face-shrine.compass', 'zelda-la-dx.dungeon-items.face-shrine.nightmare-key', 'zelda-la-dx.dungeon-items.face-shrine.stone-slab-beak', 'zelda-la-dx.dungeon-items.face-shrine.heart-container', 'zelda-la-dx.dungeon-items.eagle-tower.dungeon-map', 'zelda-la-dx.dungeon-items.eagle-tower.compass', 'zelda-la-dx.dungeon-items.eagle-tower.nightmare-key', 'zelda-la-dx.dungeon-items.eagle-tower.stone-slab-beak', 'zelda-la-dx.dungeon-items.eagle-tower.heart-container', 'zelda-la-dx.dungeon-items.turtle-rock.dungeon-map', 'zelda-la-dx.dungeon-items.turtle-rock.compass', 'zelda-la-dx.dungeon-items.turtle-rock.nightmare-key', 'zelda-la-dx.dungeon-items.turtle-rock.stone-slab-beak', 'zelda-la-dx.dungeon-items.turtle-rock.heart-container', 'zelda-la-dx.other.complete-the-game-without-dying', 'zelda-la-dx.dx-only.complete-the-color-dungeon', 'zelda-la-dx.dx-only.complete-the-travels-of-link-album');
delete from checklist_sections
  where game_id = 'zelda-la-dx' and id not in ('zelda-la-dx.inventory', 'zelda-la-dx.quest-status', 'zelda-la-dx.instruments', 'zelda-la-dx.collection', 'zelda-la-dx.dungeon-items', 'zelda-la-dx.other', 'zelda-la-dx.dx-only');

commit;
