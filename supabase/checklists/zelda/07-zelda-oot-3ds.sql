-- Checklist: Ocarina of Time 3D (zelda-oot-3ds)
-- Gerado por scripts/export-checklists.mjs (npm run checklists:export).
-- Pode rodar de novo no SQL Editor do Supabase: atualiza tudo e remove o que
-- saiu do arquivo. Depois, "Recarregar checklists" em Configurações.

begin;

insert into checklist_games (id, franchise_id, name, logo, sort, variant_of, variant_label) values
  ('zelda-oot-3ds', 'zelda', 'Ocarina of Time 3D', '/checklists/zelda-oot-3ds/logo.png', 7, 'zelda-oot', '3DS')
on conflict (id) do update set franchise_id = excluded.franchise_id, name = excluded.name, logo = excluded.logo, sort = excluded.sort, variant_of = excluded.variant_of, variant_label = excluded.variant_label;

insert into checklist_sections (id, game_id, name, layout, weight, sort) values
  ('zelda-oot-3ds.inventory', 'zelda-oot-3ds', 'Inventory', 'grid', 1, 1),
  ('zelda-oot-3ds.quest-status', 'zelda-oot-3ds', 'Quest Status', 'grid', 1, 2),
  ('zelda-oot-3ds.equipment', 'zelda-oot-3ds', 'Equipment', 'grid', 1, 3),
  ('zelda-oot-3ds.collection', 'zelda-oot-3ds', 'Collection', 'grid', 1, 4),
  ('zelda-oot-3ds.dungeon-items', 'zelda-oot-3ds', 'Dungeon Items', 'matrix', 1, 5),
  ('zelda-oot-3ds.other', 'zelda-oot-3ds', 'Other', 'grid', 1, 6)
on conflict (id) do update set game_id = excluded.game_id, name = excluded.name, layout = excluded.layout, weight = excluded.weight, sort = excluded.sort;

insert into checklist_items (id, section_id, label, group_label, kind, max_value, tiers, image, sort) values
  ('zelda-oot-3ds.inventory.deku-stick', 'zelda-oot-3ds.inventory', 'Deku Stick', null, 'tier', 3, array['x10', 'x20', 'x30'], '/checklists/zelda-oot-3ds/deku-stick.png', 1),
  ('zelda-oot-3ds.inventory.deku-nut', 'zelda-oot-3ds.inventory', 'Deku Nut', null, 'tier', 3, array['x20', 'x30', 'x40'], '/checklists/zelda-oot-3ds/deku-nut.png', 2),
  ('zelda-oot-3ds.inventory.fairy-slingshot', 'zelda-oot-3ds.inventory', 'Fairy Slingshot', null, 'tier', 3, array['x30', 'x40', 'x50'], '/checklists/zelda-oot-3ds/fairy-slingshot.png', 3),
  ('zelda-oot-3ds.inventory.dins-fire', 'zelda-oot-3ds.inventory', 'Din''s Fire', null, 'check', 1, null, '/checklists/zelda-oot-3ds/dins-fire.png', 4),
  ('zelda-oot-3ds.inventory.bottle-1', 'zelda-oot-3ds.inventory', 'Bottle #1', null, 'check', 1, null, '/checklists/zelda-oot-3ds/bottle.png', 5),
  ('zelda-oot-3ds.inventory.bomb', 'zelda-oot-3ds.inventory', 'Bomb', null, 'tier', 3, array['x20', 'x30', 'x40'], '/checklists/zelda-oot-3ds/bomb.png', 6),
  ('zelda-oot-3ds.inventory.bombchu', 'zelda-oot-3ds.inventory', 'Bombchu', null, 'check', 1, null, '/checklists/zelda-oot-3ds/bombchu.png', 7),
  ('zelda-oot-3ds.inventory.fairy-bow', 'zelda-oot-3ds.inventory', 'Fairy Bow', null, 'tier', 3, array['x30', 'x40', 'x50'], '/checklists/zelda-oot-3ds/fairy-bow.png', 8),
  ('zelda-oot-3ds.inventory.farores-wind', 'zelda-oot-3ds.inventory', 'Farore''s Wind', null, 'check', 1, null, '/checklists/zelda-oot-3ds/farores-wind.png', 9),
  ('zelda-oot-3ds.inventory.bottle-2', 'zelda-oot-3ds.inventory', 'Bottle #2', null, 'check', 1, null, '/checklists/zelda-oot-3ds/bottle.png', 10),
  ('zelda-oot-3ds.inventory.boomerang', 'zelda-oot-3ds.inventory', 'Boomerang', null, 'check', 1, null, '/checklists/zelda-oot-3ds/boomerang.png', 11),
  ('zelda-oot-3ds.inventory.hookshot', 'zelda-oot-3ds.inventory', 'Hookshot', null, 'tier', 2, array['Hookshot', 'Longshot'], '/checklists/zelda-oot-3ds/hookshot.png', 12),
  ('zelda-oot-3ds.inventory.fire-arrows', 'zelda-oot-3ds.inventory', 'Fire Arrows', null, 'check', 1, null, '/checklists/zelda-oot-3ds/fire-arrows.png', 13),
  ('zelda-oot-3ds.inventory.nayrus-love', 'zelda-oot-3ds.inventory', 'Nayru''s Love', null, 'check', 1, null, '/checklists/zelda-oot-3ds/nayrus-love.png', 14),
  ('zelda-oot-3ds.inventory.bottle-3', 'zelda-oot-3ds.inventory', 'Bottle #3', null, 'check', 1, null, '/checklists/zelda-oot-3ds/bottle.png', 15),
  ('zelda-oot-3ds.inventory.lens-of-truth', 'zelda-oot-3ds.inventory', 'Lens of Truth', null, 'check', 1, null, '/checklists/zelda-oot-3ds/lens-of-truth.png', 16),
  ('zelda-oot-3ds.inventory.child-sidequest', 'zelda-oot-3ds.inventory', 'Child Sidequest', null, 'tier', 5, array['Keaton Mask', 'Skull Mask', 'Spooky Mask', 'Bunny Hood', 'Mask of Truth'], '/checklists/zelda-oot-3ds/child-sidequest.png', 17),
  ('zelda-oot-3ds.inventory.ice-arrows', 'zelda-oot-3ds.inventory', 'Ice Arrows', null, 'check', 1, null, '/checklists/zelda-oot-3ds/ice-arrows.png', 18),
  ('zelda-oot-3ds.inventory.magic-beans', 'zelda-oot-3ds.inventory', 'Magic Beans', null, 'check', 1, null, '/checklists/zelda-oot-3ds/magic-beans.png', 19),
  ('zelda-oot-3ds.inventory.bottle-4', 'zelda-oot-3ds.inventory', 'Bottle #4', null, 'check', 1, null, '/checklists/zelda-oot-3ds/bottle.png', 20),
  ('zelda-oot-3ds.inventory.megaton-hammer', 'zelda-oot-3ds.inventory', 'Megaton Hammer', null, 'check', 1, null, '/checklists/zelda-oot-3ds/megaton-hammer.png', 21),
  ('zelda-oot-3ds.inventory.adult-sidequest', 'zelda-oot-3ds.inventory', 'Adult Sidequest', null, 'tier', 11, array['Pocket Egg', 'Pocket Cucco', 'Cojiro', 'Odd Mushroom', 'Odd Poulice', 'Poacher''s Saw', 'Broken Goron''s Sword', 'Prescription', 'Eyeball Frog', 'World''s Finest Eye Drops', 'Claim Check'], '/checklists/zelda-oot-3ds/adult-sidequest.png', 22),
  ('zelda-oot-3ds.inventory.light-arrows', 'zelda-oot-3ds.inventory', 'Light Arrows', null, 'check', 1, null, '/checklists/zelda-oot-3ds/light-arrows.png', 23),
  ('zelda-oot-3ds.inventory.iron-boots', 'zelda-oot-3ds.inventory', 'Iron Boots', null, 'check', 1, null, '/checklists/zelda-oot-3ds/iron-boots.png', 24),
  ('zelda-oot-3ds.inventory.hover-boots', 'zelda-oot-3ds.inventory', 'Hover Boots', null, 'check', 1, null, '/checklists/zelda-oot-3ds/hover-boots.png', 25),
  ('zelda-oot-3ds.quest-status.kokiri-emerald', 'zelda-oot-3ds.quest-status', 'Kokiri Emerald', null, 'check', 1, null, '/checklists/zelda-oot-3ds/kokiri-emerald.png', 1),
  ('zelda-oot-3ds.quest-status.goron-ruby', 'zelda-oot-3ds.quest-status', 'Goron Ruby', null, 'check', 1, null, '/checklists/zelda-oot-3ds/goron-ruby.png', 2),
  ('zelda-oot-3ds.quest-status.zora-sapphire', 'zelda-oot-3ds.quest-status', 'Zora Sapphire', null, 'check', 1, null, '/checklists/zelda-oot-3ds/zora-sapphire.png', 3),
  ('zelda-oot-3ds.quest-status.light-medallion', 'zelda-oot-3ds.quest-status', 'Light Medallion', null, 'check', 1, null, '/checklists/zelda-oot-3ds/light-medallion.png', 4),
  ('zelda-oot-3ds.quest-status.forest-medallion', 'zelda-oot-3ds.quest-status', 'Forest Medallion', null, 'check', 1, null, '/checklists/zelda-oot-3ds/forest-medallion.png', 5),
  ('zelda-oot-3ds.quest-status.fire-medallion', 'zelda-oot-3ds.quest-status', 'Fire Medallion', null, 'check', 1, null, '/checklists/zelda-oot-3ds/fire-medallion.png', 6),
  ('zelda-oot-3ds.quest-status.water-medallion', 'zelda-oot-3ds.quest-status', 'Water Medallion', null, 'check', 1, null, '/checklists/zelda-oot-3ds/water-medallion.png', 7),
  ('zelda-oot-3ds.quest-status.shadow-medallion', 'zelda-oot-3ds.quest-status', 'Shadow Medallion', null, 'check', 1, null, '/checklists/zelda-oot-3ds/shadow-medallion.png', 8),
  ('zelda-oot-3ds.quest-status.spirit-medallion', 'zelda-oot-3ds.quest-status', 'Spirit Medallion', null, 'check', 1, null, '/checklists/zelda-oot-3ds/spirit-medallion.png', 9),
  ('zelda-oot-3ds.quest-status.ocarina', 'zelda-oot-3ds.quest-status', 'Ocarina', null, 'tier', 2, array['Fairy Ocarina', 'Ocarina of Time'], '/checklists/zelda-oot-3ds/ocarina.png', 10),
  ('zelda-oot-3ds.quest-status.shard-of-agony', 'zelda-oot-3ds.quest-status', 'Shard of Agony', null, 'check', 1, null, '/checklists/zelda-oot-3ds/shard-of-agony.png', 11),
  ('zelda-oot-3ds.quest-status.gerudo-token', 'zelda-oot-3ds.quest-status', 'Gerudo Token', null, 'check', 1, null, '/checklists/zelda-oot-3ds/gerudo-token.png', 12),
  ('zelda-oot-3ds.quest-status.wallet', 'zelda-oot-3ds.quest-status', 'Wallet', null, 'tier', 3, array['Child''s Wallet', 'Adult''s Wallet', 'Giant''s Wallet'], '/checklists/zelda-oot-3ds/wallet.png', 13),
  ('zelda-oot-3ds.quest-status.strength', 'zelda-oot-3ds.quest-status', 'Strength', null, 'tier', 3, array['Goron''s Bracelet', 'Silver Gauntlets', 'Golden Gauntlets'], '/checklists/zelda-oot-3ds/strength.png', 14),
  ('zelda-oot-3ds.quest-status.scale', 'zelda-oot-3ds.quest-status', 'Scale', null, 'tier', 2, array['Silver Scale', 'Golden Scale'], '/checklists/zelda-oot-3ds/scale.png', 15),
  ('zelda-oot-3ds.equipment.kokiri-sword', 'zelda-oot-3ds.equipment', 'Kokiri Sword', null, 'check', 1, null, '/checklists/zelda-oot-3ds/kokiri-sword.png', 1),
  ('zelda-oot-3ds.equipment.master-sword', 'zelda-oot-3ds.equipment', 'Master Sword', null, 'check', 1, null, '/checklists/zelda-oot-3ds/master-sword.png', 2),
  ('zelda-oot-3ds.equipment.biggorons-sword', 'zelda-oot-3ds.equipment', 'Biggoron''s Sword', null, 'check', 1, null, '/checklists/zelda-oot-3ds/biggorons-sword.png', 3),
  ('zelda-oot-3ds.equipment.deku-shield', 'zelda-oot-3ds.equipment', 'Deku Shield', null, 'check', 1, null, '/checklists/zelda-oot-3ds/deku-shield.png', 4),
  ('zelda-oot-3ds.equipment.hylian-shield', 'zelda-oot-3ds.equipment', 'Hylian Shield', null, 'check', 1, null, '/checklists/zelda-oot-3ds/hylian-shield.png', 5),
  ('zelda-oot-3ds.equipment.mirror-shield', 'zelda-oot-3ds.equipment', 'Mirror Shield', null, 'check', 1, null, '/checklists/zelda-oot-3ds/mirror-shield.png', 6),
  ('zelda-oot-3ds.equipment.goron-tunic', 'zelda-oot-3ds.equipment', 'Goron Tunic', null, 'check', 1, null, '/checklists/zelda-oot-3ds/goron-tunic.png', 7),
  ('zelda-oot-3ds.equipment.zora-tunic', 'zelda-oot-3ds.equipment', 'Zora Tunic', null, 'check', 1, null, '/checklists/zelda-oot-3ds/zora-tunic.png', 8),
  ('zelda-oot-3ds.collection.heart-pieces', 'zelda-oot-3ds.collection', 'Heart Pieces', null, 'count', 36, null, '/checklists/zelda-oot-3ds/heart-pieces.png', 1),
  ('zelda-oot-3ds.collection.gold-skulltulas', 'zelda-oot-3ds.collection', 'Gold Skulltulas', null, 'count', 100, null, '/checklists/zelda-oot-3ds/gold-skulltulas.png', 2),
  ('zelda-oot-3ds.collection.great-fairies', 'zelda-oot-3ds.collection', 'Great Fairies', null, 'count', 6, null, '/checklists/zelda-oot-3ds/great-fairies.png', 3),
  ('zelda-oot-3ds.collection.magic-beans-planted', 'zelda-oot-3ds.collection', 'Magic Beans Planted', null, 'count', 10, null, '/checklists/zelda-oot-3ds/magic-beans-planted.png', 4),
  ('zelda-oot-3ds.dungeon-items.deku-tree.gold-skulltulas', 'zelda-oot-3ds.dungeon-items', 'Gold Skulltulas', 'Deku Tree', 'check', 1, null, '/checklists/zelda-oot-3ds/gold-skulltulas.png', 1),
  ('zelda-oot-3ds.dungeon-items.deku-tree.dungeon-map', 'zelda-oot-3ds.dungeon-items', 'Dungeon Map', 'Deku Tree', 'check', 1, null, '/checklists/zelda-oot-3ds/dungeon-map.png', 2),
  ('zelda-oot-3ds.dungeon-items.deku-tree.compass', 'zelda-oot-3ds.dungeon-items', 'Compass', 'Deku Tree', 'check', 1, null, '/checklists/zelda-oot-3ds/compass.png', 3),
  ('zelda-oot-3ds.dungeon-items.deku-tree.heart-container', 'zelda-oot-3ds.dungeon-items', 'Heart Container', 'Deku Tree', 'check', 1, null, '/checklists/zelda-oot-3ds/heart-container.png', 4),
  ('zelda-oot-3ds.dungeon-items.dodongos-cavern.gold-skulltulas', 'zelda-oot-3ds.dungeon-items', 'Gold Skulltulas', 'Dodongo''s Cavern', 'check', 1, null, '/checklists/zelda-oot-3ds/gold-skulltulas.png', 5),
  ('zelda-oot-3ds.dungeon-items.dodongos-cavern.dungeon-map', 'zelda-oot-3ds.dungeon-items', 'Dungeon Map', 'Dodongo''s Cavern', 'check', 1, null, '/checklists/zelda-oot-3ds/dungeon-map.png', 6),
  ('zelda-oot-3ds.dungeon-items.dodongos-cavern.compass', 'zelda-oot-3ds.dungeon-items', 'Compass', 'Dodongo''s Cavern', 'check', 1, null, '/checklists/zelda-oot-3ds/compass.png', 7),
  ('zelda-oot-3ds.dungeon-items.dodongos-cavern.heart-container', 'zelda-oot-3ds.dungeon-items', 'Heart Container', 'Dodongo''s Cavern', 'check', 1, null, '/checklists/zelda-oot-3ds/heart-container.png', 8),
  ('zelda-oot-3ds.dungeon-items.jabu-jabus-belly.gold-skulltulas', 'zelda-oot-3ds.dungeon-items', 'Gold Skulltulas', 'Jabu Jabu''s Belly', 'check', 1, null, '/checklists/zelda-oot-3ds/gold-skulltulas.png', 9),
  ('zelda-oot-3ds.dungeon-items.jabu-jabus-belly.dungeon-map', 'zelda-oot-3ds.dungeon-items', 'Dungeon Map', 'Jabu Jabu''s Belly', 'check', 1, null, '/checklists/zelda-oot-3ds/dungeon-map.png', 10),
  ('zelda-oot-3ds.dungeon-items.jabu-jabus-belly.compass', 'zelda-oot-3ds.dungeon-items', 'Compass', 'Jabu Jabu''s Belly', 'check', 1, null, '/checklists/zelda-oot-3ds/compass.png', 11),
  ('zelda-oot-3ds.dungeon-items.jabu-jabus-belly.heart-container', 'zelda-oot-3ds.dungeon-items', 'Heart Container', 'Jabu Jabu''s Belly', 'check', 1, null, '/checklists/zelda-oot-3ds/heart-container.png', 12),
  ('zelda-oot-3ds.dungeon-items.forest-temple.gold-skulltulas', 'zelda-oot-3ds.dungeon-items', 'Gold Skulltulas', 'Forest Temple', 'check', 1, null, '/checklists/zelda-oot-3ds/gold-skulltulas.png', 13),
  ('zelda-oot-3ds.dungeon-items.forest-temple.dungeon-map', 'zelda-oot-3ds.dungeon-items', 'Dungeon Map', 'Forest Temple', 'check', 1, null, '/checklists/zelda-oot-3ds/dungeon-map.png', 14),
  ('zelda-oot-3ds.dungeon-items.forest-temple.compass', 'zelda-oot-3ds.dungeon-items', 'Compass', 'Forest Temple', 'check', 1, null, '/checklists/zelda-oot-3ds/compass.png', 15),
  ('zelda-oot-3ds.dungeon-items.forest-temple.boss-key', 'zelda-oot-3ds.dungeon-items', 'Boss Key', 'Forest Temple', 'check', 1, null, '/checklists/zelda-oot-3ds/boss-key.png', 16),
  ('zelda-oot-3ds.dungeon-items.forest-temple.heart-container', 'zelda-oot-3ds.dungeon-items', 'Heart Container', 'Forest Temple', 'check', 1, null, '/checklists/zelda-oot-3ds/heart-container.png', 17),
  ('zelda-oot-3ds.dungeon-items.fire-temple.gold-skulltulas', 'zelda-oot-3ds.dungeon-items', 'Gold Skulltulas', 'Fire Temple', 'check', 1, null, '/checklists/zelda-oot-3ds/gold-skulltulas.png', 18),
  ('zelda-oot-3ds.dungeon-items.fire-temple.dungeon-map', 'zelda-oot-3ds.dungeon-items', 'Dungeon Map', 'Fire Temple', 'check', 1, null, '/checklists/zelda-oot-3ds/dungeon-map.png', 19),
  ('zelda-oot-3ds.dungeon-items.fire-temple.compass', 'zelda-oot-3ds.dungeon-items', 'Compass', 'Fire Temple', 'check', 1, null, '/checklists/zelda-oot-3ds/compass.png', 20),
  ('zelda-oot-3ds.dungeon-items.fire-temple.boss-key', 'zelda-oot-3ds.dungeon-items', 'Boss Key', 'Fire Temple', 'check', 1, null, '/checklists/zelda-oot-3ds/boss-key.png', 21),
  ('zelda-oot-3ds.dungeon-items.fire-temple.heart-container', 'zelda-oot-3ds.dungeon-items', 'Heart Container', 'Fire Temple', 'check', 1, null, '/checklists/zelda-oot-3ds/heart-container.png', 22),
  ('zelda-oot-3ds.dungeon-items.ice-cavern.gold-skulltulas', 'zelda-oot-3ds.dungeon-items', 'Gold Skulltulas', 'Ice Cavern', 'check', 1, null, '/checklists/zelda-oot-3ds/gold-skulltulas.png', 23),
  ('zelda-oot-3ds.dungeon-items.ice-cavern.dungeon-map', 'zelda-oot-3ds.dungeon-items', 'Dungeon Map', 'Ice Cavern', 'check', 1, null, '/checklists/zelda-oot-3ds/dungeon-map.png', 24),
  ('zelda-oot-3ds.dungeon-items.ice-cavern.compass', 'zelda-oot-3ds.dungeon-items', 'Compass', 'Ice Cavern', 'check', 1, null, '/checklists/zelda-oot-3ds/compass.png', 25),
  ('zelda-oot-3ds.dungeon-items.water-temple.gold-skulltulas', 'zelda-oot-3ds.dungeon-items', 'Gold Skulltulas', 'Water Temple', 'check', 1, null, '/checklists/zelda-oot-3ds/gold-skulltulas.png', 26),
  ('zelda-oot-3ds.dungeon-items.water-temple.dungeon-map', 'zelda-oot-3ds.dungeon-items', 'Dungeon Map', 'Water Temple', 'check', 1, null, '/checklists/zelda-oot-3ds/dungeon-map.png', 27),
  ('zelda-oot-3ds.dungeon-items.water-temple.compass', 'zelda-oot-3ds.dungeon-items', 'Compass', 'Water Temple', 'check', 1, null, '/checklists/zelda-oot-3ds/compass.png', 28),
  ('zelda-oot-3ds.dungeon-items.water-temple.boss-key', 'zelda-oot-3ds.dungeon-items', 'Boss Key', 'Water Temple', 'check', 1, null, '/checklists/zelda-oot-3ds/boss-key.png', 29),
  ('zelda-oot-3ds.dungeon-items.water-temple.heart-container', 'zelda-oot-3ds.dungeon-items', 'Heart Container', 'Water Temple', 'check', 1, null, '/checklists/zelda-oot-3ds/heart-container.png', 30),
  ('zelda-oot-3ds.dungeon-items.bottom-of-the-well.gold-skulltulas', 'zelda-oot-3ds.dungeon-items', 'Gold Skulltulas', 'Bottom of the Well', 'check', 1, null, '/checklists/zelda-oot-3ds/gold-skulltulas.png', 31),
  ('zelda-oot-3ds.dungeon-items.bottom-of-the-well.dungeon-map', 'zelda-oot-3ds.dungeon-items', 'Dungeon Map', 'Bottom of the Well', 'check', 1, null, '/checklists/zelda-oot-3ds/dungeon-map.png', 32),
  ('zelda-oot-3ds.dungeon-items.bottom-of-the-well.compass', 'zelda-oot-3ds.dungeon-items', 'Compass', 'Bottom of the Well', 'check', 1, null, '/checklists/zelda-oot-3ds/compass.png', 33),
  ('zelda-oot-3ds.dungeon-items.shadow-temple.gold-skulltulas', 'zelda-oot-3ds.dungeon-items', 'Gold Skulltulas', 'Shadow Temple', 'check', 1, null, '/checklists/zelda-oot-3ds/gold-skulltulas.png', 34),
  ('zelda-oot-3ds.dungeon-items.shadow-temple.dungeon-map', 'zelda-oot-3ds.dungeon-items', 'Dungeon Map', 'Shadow Temple', 'check', 1, null, '/checklists/zelda-oot-3ds/dungeon-map.png', 35),
  ('zelda-oot-3ds.dungeon-items.shadow-temple.compass', 'zelda-oot-3ds.dungeon-items', 'Compass', 'Shadow Temple', 'check', 1, null, '/checklists/zelda-oot-3ds/compass.png', 36),
  ('zelda-oot-3ds.dungeon-items.shadow-temple.boss-key', 'zelda-oot-3ds.dungeon-items', 'Boss Key', 'Shadow Temple', 'check', 1, null, '/checklists/zelda-oot-3ds/boss-key.png', 37),
  ('zelda-oot-3ds.dungeon-items.shadow-temple.heart-container', 'zelda-oot-3ds.dungeon-items', 'Heart Container', 'Shadow Temple', 'check', 1, null, '/checklists/zelda-oot-3ds/heart-container.png', 38),
  ('zelda-oot-3ds.dungeon-items.spirit-temple.gold-skulltulas', 'zelda-oot-3ds.dungeon-items', 'Gold Skulltulas', 'Spirit Temple', 'check', 1, null, '/checklists/zelda-oot-3ds/gold-skulltulas.png', 39),
  ('zelda-oot-3ds.dungeon-items.spirit-temple.dungeon-map', 'zelda-oot-3ds.dungeon-items', 'Dungeon Map', 'Spirit Temple', 'check', 1, null, '/checklists/zelda-oot-3ds/dungeon-map.png', 40),
  ('zelda-oot-3ds.dungeon-items.spirit-temple.compass', 'zelda-oot-3ds.dungeon-items', 'Compass', 'Spirit Temple', 'check', 1, null, '/checklists/zelda-oot-3ds/compass.png', 41),
  ('zelda-oot-3ds.dungeon-items.spirit-temple.boss-key', 'zelda-oot-3ds.dungeon-items', 'Boss Key', 'Spirit Temple', 'check', 1, null, '/checklists/zelda-oot-3ds/boss-key.png', 42),
  ('zelda-oot-3ds.dungeon-items.spirit-temple.heart-container', 'zelda-oot-3ds.dungeon-items', 'Heart Container', 'Spirit Temple', 'check', 1, null, '/checklists/zelda-oot-3ds/heart-container.png', 43),
  ('zelda-oot-3ds.dungeon-items.ganons-castle.boss-key', 'zelda-oot-3ds.dungeon-items', 'Boss Key', 'Ganon''s Castle', 'check', 1, null, '/checklists/zelda-oot-3ds/boss-key.png', 44),
  ('zelda-oot-3ds.other.cow-in-links-house', 'zelda-oot-3ds.other', 'Cow in Link''s House', null, 'check', 1, null, '/checklists/zelda-oot-3ds/cow-in-links-house.png', 1),
  ('zelda-oot-3ds.other.learn-all-13-songs', 'zelda-oot-3ds.other', 'Learn all 13 Songs', null, 'check', 1, null, '/checklists/zelda-oot-3ds/learn-all-13-songs.png', 2),
  ('zelda-oot-3ds.other.complete-the-master-quest', 'zelda-oot-3ds.other', 'Complete the Master Quest', null, 'check', 1, null, '/checklists/zelda-oot-3ds/complete-the-master-quest.png', 3),
  ('zelda-oot-3ds.other.regular-boss-gauntlet', 'zelda-oot-3ds.other', 'Regular Boss Gauntlet', null, 'check', 1, null, '/checklists/zelda-oot-3ds/regular-boss-gauntlet.png', 4),
  ('zelda-oot-3ds.other.buy-all-the-bombchus', 'zelda-oot-3ds.other', 'Buy all the Bombchus', null, 'check', 1, null, '/checklists/zelda-oot-3ds/buy-all-the-bombchus.png', 5),
  ('zelda-oot-3ds.other.retrieve-epona', 'zelda-oot-3ds.other', 'Retrieve Epona', null, 'check', 1, null, '/checklists/zelda-oot-3ds/retrieve-epona.png', 6),
  ('zelda-oot-3ds.other.complete-all-sheikah-stone-visions', 'zelda-oot-3ds.other', 'Complete all Sheikah Stone visions', null, 'check', 1, null, '/checklists/zelda-oot-3ds/complete-all-sheikah-stone-visions.png', 7),
  ('zelda-oot-3ds.other.master-quest-boss-gauntlet', 'zelda-oot-3ds.other', 'Master Quest Boss Gauntlet', null, 'check', 1, null, '/checklists/zelda-oot-3ds/master-quest-boss-gauntlet.png', 8)
on conflict (id) do update set section_id = excluded.section_id, label = excluded.label, group_label = excluded.group_label, kind = excluded.kind, max_value = excluded.max_value, tiers = excluded.tiers, image = excluded.image, sort = excluded.sort;

-- Remove do banco o que não está mais neste arquivo
delete from checklist_items i using checklist_sections s
  where i.section_id = s.id and s.game_id = 'zelda-oot-3ds'
    and i.id not in ('zelda-oot-3ds.inventory.deku-stick', 'zelda-oot-3ds.inventory.deku-nut', 'zelda-oot-3ds.inventory.fairy-slingshot', 'zelda-oot-3ds.inventory.dins-fire', 'zelda-oot-3ds.inventory.bottle-1', 'zelda-oot-3ds.inventory.bomb', 'zelda-oot-3ds.inventory.bombchu', 'zelda-oot-3ds.inventory.fairy-bow', 'zelda-oot-3ds.inventory.farores-wind', 'zelda-oot-3ds.inventory.bottle-2', 'zelda-oot-3ds.inventory.boomerang', 'zelda-oot-3ds.inventory.hookshot', 'zelda-oot-3ds.inventory.fire-arrows', 'zelda-oot-3ds.inventory.nayrus-love', 'zelda-oot-3ds.inventory.bottle-3', 'zelda-oot-3ds.inventory.lens-of-truth', 'zelda-oot-3ds.inventory.child-sidequest', 'zelda-oot-3ds.inventory.ice-arrows', 'zelda-oot-3ds.inventory.magic-beans', 'zelda-oot-3ds.inventory.bottle-4', 'zelda-oot-3ds.inventory.megaton-hammer', 'zelda-oot-3ds.inventory.adult-sidequest', 'zelda-oot-3ds.inventory.light-arrows', 'zelda-oot-3ds.inventory.iron-boots', 'zelda-oot-3ds.inventory.hover-boots', 'zelda-oot-3ds.quest-status.kokiri-emerald', 'zelda-oot-3ds.quest-status.goron-ruby', 'zelda-oot-3ds.quest-status.zora-sapphire', 'zelda-oot-3ds.quest-status.light-medallion', 'zelda-oot-3ds.quest-status.forest-medallion', 'zelda-oot-3ds.quest-status.fire-medallion', 'zelda-oot-3ds.quest-status.water-medallion', 'zelda-oot-3ds.quest-status.shadow-medallion', 'zelda-oot-3ds.quest-status.spirit-medallion', 'zelda-oot-3ds.quest-status.ocarina', 'zelda-oot-3ds.quest-status.shard-of-agony', 'zelda-oot-3ds.quest-status.gerudo-token', 'zelda-oot-3ds.quest-status.wallet', 'zelda-oot-3ds.quest-status.strength', 'zelda-oot-3ds.quest-status.scale', 'zelda-oot-3ds.equipment.kokiri-sword', 'zelda-oot-3ds.equipment.master-sword', 'zelda-oot-3ds.equipment.biggorons-sword', 'zelda-oot-3ds.equipment.deku-shield', 'zelda-oot-3ds.equipment.hylian-shield', 'zelda-oot-3ds.equipment.mirror-shield', 'zelda-oot-3ds.equipment.goron-tunic', 'zelda-oot-3ds.equipment.zora-tunic', 'zelda-oot-3ds.collection.heart-pieces', 'zelda-oot-3ds.collection.gold-skulltulas', 'zelda-oot-3ds.collection.great-fairies', 'zelda-oot-3ds.collection.magic-beans-planted', 'zelda-oot-3ds.dungeon-items.deku-tree.gold-skulltulas', 'zelda-oot-3ds.dungeon-items.deku-tree.dungeon-map', 'zelda-oot-3ds.dungeon-items.deku-tree.compass', 'zelda-oot-3ds.dungeon-items.deku-tree.heart-container', 'zelda-oot-3ds.dungeon-items.dodongos-cavern.gold-skulltulas', 'zelda-oot-3ds.dungeon-items.dodongos-cavern.dungeon-map', 'zelda-oot-3ds.dungeon-items.dodongos-cavern.compass', 'zelda-oot-3ds.dungeon-items.dodongos-cavern.heart-container', 'zelda-oot-3ds.dungeon-items.jabu-jabus-belly.gold-skulltulas', 'zelda-oot-3ds.dungeon-items.jabu-jabus-belly.dungeon-map', 'zelda-oot-3ds.dungeon-items.jabu-jabus-belly.compass', 'zelda-oot-3ds.dungeon-items.jabu-jabus-belly.heart-container', 'zelda-oot-3ds.dungeon-items.forest-temple.gold-skulltulas', 'zelda-oot-3ds.dungeon-items.forest-temple.dungeon-map', 'zelda-oot-3ds.dungeon-items.forest-temple.compass', 'zelda-oot-3ds.dungeon-items.forest-temple.boss-key', 'zelda-oot-3ds.dungeon-items.forest-temple.heart-container', 'zelda-oot-3ds.dungeon-items.fire-temple.gold-skulltulas', 'zelda-oot-3ds.dungeon-items.fire-temple.dungeon-map', 'zelda-oot-3ds.dungeon-items.fire-temple.compass', 'zelda-oot-3ds.dungeon-items.fire-temple.boss-key', 'zelda-oot-3ds.dungeon-items.fire-temple.heart-container', 'zelda-oot-3ds.dungeon-items.ice-cavern.gold-skulltulas', 'zelda-oot-3ds.dungeon-items.ice-cavern.dungeon-map', 'zelda-oot-3ds.dungeon-items.ice-cavern.compass', 'zelda-oot-3ds.dungeon-items.water-temple.gold-skulltulas', 'zelda-oot-3ds.dungeon-items.water-temple.dungeon-map', 'zelda-oot-3ds.dungeon-items.water-temple.compass', 'zelda-oot-3ds.dungeon-items.water-temple.boss-key', 'zelda-oot-3ds.dungeon-items.water-temple.heart-container', 'zelda-oot-3ds.dungeon-items.bottom-of-the-well.gold-skulltulas', 'zelda-oot-3ds.dungeon-items.bottom-of-the-well.dungeon-map', 'zelda-oot-3ds.dungeon-items.bottom-of-the-well.compass', 'zelda-oot-3ds.dungeon-items.shadow-temple.gold-skulltulas', 'zelda-oot-3ds.dungeon-items.shadow-temple.dungeon-map', 'zelda-oot-3ds.dungeon-items.shadow-temple.compass', 'zelda-oot-3ds.dungeon-items.shadow-temple.boss-key', 'zelda-oot-3ds.dungeon-items.shadow-temple.heart-container', 'zelda-oot-3ds.dungeon-items.spirit-temple.gold-skulltulas', 'zelda-oot-3ds.dungeon-items.spirit-temple.dungeon-map', 'zelda-oot-3ds.dungeon-items.spirit-temple.compass', 'zelda-oot-3ds.dungeon-items.spirit-temple.boss-key', 'zelda-oot-3ds.dungeon-items.spirit-temple.heart-container', 'zelda-oot-3ds.dungeon-items.ganons-castle.boss-key', 'zelda-oot-3ds.other.cow-in-links-house', 'zelda-oot-3ds.other.learn-all-13-songs', 'zelda-oot-3ds.other.complete-the-master-quest', 'zelda-oot-3ds.other.regular-boss-gauntlet', 'zelda-oot-3ds.other.buy-all-the-bombchus', 'zelda-oot-3ds.other.retrieve-epona', 'zelda-oot-3ds.other.complete-all-sheikah-stone-visions', 'zelda-oot-3ds.other.master-quest-boss-gauntlet');
delete from checklist_sections
  where game_id = 'zelda-oot-3ds' and id not in ('zelda-oot-3ds.inventory', 'zelda-oot-3ds.quest-status', 'zelda-oot-3ds.equipment', 'zelda-oot-3ds.collection', 'zelda-oot-3ds.dungeon-items', 'zelda-oot-3ds.other');

commit;
