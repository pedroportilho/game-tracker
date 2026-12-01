-- Checklist: Ocarina of Time (zelda-oot)
-- Gerado por scripts/export-checklists.mjs (npm run checklists:export).
-- Pode rodar de novo no SQL Editor do Supabase: atualiza tudo e remove o que
-- saiu do arquivo. Depois, "Recarregar checklists" em Configurações.

begin;

insert into checklist_games (id, franchise_id, name, logo, sort, variant_of, variant_label) values
  ('zelda-oot', 'zelda', 'Ocarina of Time', '/checklists/zelda-oot/logo.png', 6, null, 'N64')
on conflict (id) do update set franchise_id = excluded.franchise_id, name = excluded.name, logo = excluded.logo, sort = excluded.sort, variant_of = excluded.variant_of, variant_label = excluded.variant_label;

insert into checklist_sections (id, game_id, name, layout, weight, sort) values
  ('zelda-oot.inventory', 'zelda-oot', 'Inventory', 'grid', 1, 1),
  ('zelda-oot.quest-status', 'zelda-oot', 'Quest Status', 'grid', 1, 2),
  ('zelda-oot.equipment', 'zelda-oot', 'Equipment', 'grid', 1, 3),
  ('zelda-oot.collection', 'zelda-oot', 'Collection', 'grid', 1, 4),
  ('zelda-oot.dungeon-items', 'zelda-oot', 'Dungeon Items', 'matrix', 1, 5),
  ('zelda-oot.other', 'zelda-oot', 'Other', 'grid', 1, 6)
on conflict (id) do update set game_id = excluded.game_id, name = excluded.name, layout = excluded.layout, weight = excluded.weight, sort = excluded.sort;

insert into checklist_items (id, section_id, label, group_label, kind, max_value, tiers, image, sort) values
  ('zelda-oot.inventory.deku-stick', 'zelda-oot.inventory', 'Deku Stick', null, 'tier', 3, array['x10', 'x20', 'x30'], '/checklists/zelda-oot/deku-stick.png', 1),
  ('zelda-oot.inventory.deku-nut', 'zelda-oot.inventory', 'Deku Nut', null, 'tier', 3, array['x20', 'x30', 'x40'], '/checklists/zelda-oot/deku-nut.png', 2),
  ('zelda-oot.inventory.fairy-slingshot', 'zelda-oot.inventory', 'Fairy Slingshot', null, 'tier', 3, array['x30', 'x40', 'x50'], '/checklists/zelda-oot/fairy-slingshot.png', 3),
  ('zelda-oot.inventory.dins-fire', 'zelda-oot.inventory', 'Din''s Fire', null, 'check', 1, null, '/checklists/zelda-oot/dins-fire.png', 4),
  ('zelda-oot.inventory.bottle-1', 'zelda-oot.inventory', 'Bottle #1', null, 'check', 1, null, '/checklists/zelda-oot/bottle.png', 5),
  ('zelda-oot.inventory.bomb', 'zelda-oot.inventory', 'Bomb', null, 'tier', 3, array['x20', 'x30', 'x40'], '/checklists/zelda-oot/bomb.png', 6),
  ('zelda-oot.inventory.bombchu', 'zelda-oot.inventory', 'Bombchu', null, 'check', 1, null, '/checklists/zelda-oot/bombchu.png', 7),
  ('zelda-oot.inventory.fairy-bow', 'zelda-oot.inventory', 'Fairy Bow', null, 'tier', 3, array['x30', 'x40', 'x50'], '/checklists/zelda-oot/fairy-bow.png', 8),
  ('zelda-oot.inventory.farores-wind', 'zelda-oot.inventory', 'Farore''s Wind', null, 'check', 1, null, '/checklists/zelda-oot/farores-wind.png', 9),
  ('zelda-oot.inventory.bottle-2', 'zelda-oot.inventory', 'Bottle #2', null, 'check', 1, null, '/checklists/zelda-oot/bottle.png', 10),
  ('zelda-oot.inventory.boomerang', 'zelda-oot.inventory', 'Boomerang', null, 'check', 1, null, '/checklists/zelda-oot/boomerang.png', 11),
  ('zelda-oot.inventory.hookshot', 'zelda-oot.inventory', 'Hookshot', null, 'tier', 2, array['Hookshot', 'Longshot'], '/checklists/zelda-oot/hookshot.png', 12),
  ('zelda-oot.inventory.fire-arrows', 'zelda-oot.inventory', 'Fire Arrows', null, 'check', 1, null, '/checklists/zelda-oot/fire-arrows.png', 13),
  ('zelda-oot.inventory.nayrus-love', 'zelda-oot.inventory', 'Nayru''s Love', null, 'check', 1, null, '/checklists/zelda-oot/nayrus-love.png', 14),
  ('zelda-oot.inventory.bottle-3', 'zelda-oot.inventory', 'Bottle #3', null, 'check', 1, null, '/checklists/zelda-oot/bottle.png', 15),
  ('zelda-oot.inventory.lens-of-truth', 'zelda-oot.inventory', 'Lens of Truth', null, 'check', 1, null, '/checklists/zelda-oot/lens-of-truth.png', 16),
  ('zelda-oot.inventory.child-sidequest', 'zelda-oot.inventory', 'Child Sidequest', null, 'tier', 5, array['Keaton Mask', 'Skull Mask', 'Spooky Mask', 'Bunny Hood', 'Mask of Truth'], '/checklists/zelda-oot/child-sidequest.png', 17),
  ('zelda-oot.inventory.ice-arrows', 'zelda-oot.inventory', 'Ice Arrows', null, 'check', 1, null, '/checklists/zelda-oot/ice-arrows.png', 18),
  ('zelda-oot.inventory.magic-beans', 'zelda-oot.inventory', 'Magic Beans', null, 'check', 1, null, '/checklists/zelda-oot/magic-beans.png', 19),
  ('zelda-oot.inventory.bottle-4', 'zelda-oot.inventory', 'Bottle #4', null, 'check', 1, null, '/checklists/zelda-oot/bottle.png', 20),
  ('zelda-oot.inventory.megaton-hammer', 'zelda-oot.inventory', 'Megaton Hammer', null, 'check', 1, null, '/checklists/zelda-oot/megaton-hammer.png', 21),
  ('zelda-oot.inventory.adult-sidequest', 'zelda-oot.inventory', 'Adult Sidequest', null, 'tier', 11, array['Pocket Egg', 'Pocket Cucco', 'Cojiro', 'Odd Mushroom', 'Odd Poulice', 'Poacher''s Saw', 'Broken Goron''s Sword', 'Prescription', 'Eyeball Frog', 'World''s Finest Eye Drops', 'Claim Check'], '/checklists/zelda-oot/adult-sidequest.png', 22),
  ('zelda-oot.inventory.light-arrows', 'zelda-oot.inventory', 'Light Arrows', null, 'check', 1, null, '/checklists/zelda-oot/light-arrows.png', 23),
  ('zelda-oot.inventory.ocarina', 'zelda-oot.inventory', 'Ocarina', null, 'tier', 2, array['Fairy Ocarina', 'Ocarina of Time'], '/checklists/zelda-oot/ocarina.png', 24),
  ('zelda-oot.quest-status.kokiri-emerald', 'zelda-oot.quest-status', 'Kokiri Emerald', null, 'check', 1, null, '/checklists/zelda-oot/kokiri-emerald.png', 1),
  ('zelda-oot.quest-status.goron-ruby', 'zelda-oot.quest-status', 'Goron Ruby', null, 'check', 1, null, '/checklists/zelda-oot/goron-ruby.png', 2),
  ('zelda-oot.quest-status.zora-sapphire', 'zelda-oot.quest-status', 'Zora Sapphire', null, 'check', 1, null, '/checklists/zelda-oot/zora-sapphire.png', 3),
  ('zelda-oot.quest-status.light-medallion', 'zelda-oot.quest-status', 'Light Medallion', null, 'check', 1, null, '/checklists/zelda-oot/light-medallion.png', 4),
  ('zelda-oot.quest-status.forest-medallion', 'zelda-oot.quest-status', 'Forest Medallion', null, 'check', 1, null, '/checklists/zelda-oot/forest-medallion.png', 5),
  ('zelda-oot.quest-status.fire-medallion', 'zelda-oot.quest-status', 'Fire Medallion', null, 'check', 1, null, '/checklists/zelda-oot/fire-medallion.png', 6),
  ('zelda-oot.quest-status.water-medallion', 'zelda-oot.quest-status', 'Water Medallion', null, 'check', 1, null, '/checklists/zelda-oot/water-medallion.png', 7),
  ('zelda-oot.quest-status.shadow-medallion', 'zelda-oot.quest-status', 'Shadow Medallion', null, 'check', 1, null, '/checklists/zelda-oot/shadow-medallion.png', 8),
  ('zelda-oot.quest-status.spirit-medallion', 'zelda-oot.quest-status', 'Spirit Medallion', null, 'check', 1, null, '/checklists/zelda-oot/spirit-medallion.png', 9),
  ('zelda-oot.quest-status.stone-of-agony', 'zelda-oot.quest-status', 'Stone of Agony', null, 'check', 1, null, '/checklists/zelda-oot/stone-of-agony.png', 10),
  ('zelda-oot.quest-status.gerudo-token', 'zelda-oot.quest-status', 'Gerudo Token', null, 'check', 1, null, '/checklists/zelda-oot/gerudo-token.png', 11),
  ('zelda-oot.quest-status.wallet', 'zelda-oot.quest-status', 'Wallet', null, 'tier', 3, array['Child''s Wallet', 'Adult''s Wallet', 'Giant''s Wallet'], '/checklists/zelda-oot/wallet.png', 12),
  ('zelda-oot.quest-status.strength', 'zelda-oot.quest-status', 'Strength', null, 'tier', 3, array['Goron''s Bracelet', 'Silver Gauntlets', 'Golden Gauntlets'], '/checklists/zelda-oot/strength.png', 13),
  ('zelda-oot.quest-status.scale', 'zelda-oot.quest-status', 'Scale', null, 'tier', 2, array['Silver Scale', 'Golden Scale'], '/checklists/zelda-oot/scale.png', 14),
  ('zelda-oot.equipment.kokiri-sword', 'zelda-oot.equipment', 'Kokiri Sword', null, 'check', 1, null, '/checklists/zelda-oot/kokiri-sword.png', 1),
  ('zelda-oot.equipment.master-sword', 'zelda-oot.equipment', 'Master Sword', null, 'check', 1, null, '/checklists/zelda-oot/master-sword.png', 2),
  ('zelda-oot.equipment.biggorons-sword', 'zelda-oot.equipment', 'Biggoron''s Sword', null, 'check', 1, null, '/checklists/zelda-oot/biggorons-sword.png', 3),
  ('zelda-oot.equipment.deku-shield', 'zelda-oot.equipment', 'Deku Shield', null, 'check', 1, null, '/checklists/zelda-oot/deku-shield.png', 4),
  ('zelda-oot.equipment.hylian-shield', 'zelda-oot.equipment', 'Hylian Shield', null, 'check', 1, null, '/checklists/zelda-oot/hylian-shield.png', 5),
  ('zelda-oot.equipment.mirror-shield', 'zelda-oot.equipment', 'Mirror Shield', null, 'check', 1, null, '/checklists/zelda-oot/mirror-shield.png', 6),
  ('zelda-oot.equipment.goron-tunic', 'zelda-oot.equipment', 'Goron Tunic', null, 'check', 1, null, '/checklists/zelda-oot/goron-tunic.png', 7),
  ('zelda-oot.equipment.zora-tunic', 'zelda-oot.equipment', 'Zora Tunic', null, 'check', 1, null, '/checklists/zelda-oot/zora-tunic.png', 8),
  ('zelda-oot.equipment.iron-boots', 'zelda-oot.equipment', 'Iron Boots', null, 'check', 1, null, '/checklists/zelda-oot/iron-boots.png', 9),
  ('zelda-oot.equipment.hover-boots', 'zelda-oot.equipment', 'Hover Boots', null, 'check', 1, null, '/checklists/zelda-oot/hover-boots.png', 10),
  ('zelda-oot.collection.heart-pieces', 'zelda-oot.collection', 'Heart Pieces', null, 'count', 36, null, '/checklists/zelda-oot/heart-pieces.png', 1),
  ('zelda-oot.collection.gold-skulltulas', 'zelda-oot.collection', 'Gold Skulltulas', null, 'count', 100, null, '/checklists/zelda-oot/gold-skulltulas.png', 2),
  ('zelda-oot.collection.great-fairies', 'zelda-oot.collection', 'Great Fairies', null, 'count', 6, null, '/checklists/zelda-oot/great-fairies.png', 3),
  ('zelda-oot.collection.magic-beans-planted', 'zelda-oot.collection', 'Magic Beans Planted', null, 'count', 10, null, '/checklists/zelda-oot/magic-beans-planted.png', 4),
  ('zelda-oot.dungeon-items.deku-tree.dungeon-map', 'zelda-oot.dungeon-items', 'Dungeon Map', 'Deku Tree', 'check', 1, null, '/checklists/zelda-oot/dungeon-map.png', 1),
  ('zelda-oot.dungeon-items.deku-tree.compass', 'zelda-oot.dungeon-items', 'Compass', 'Deku Tree', 'check', 1, null, '/checklists/zelda-oot/compass.png', 2),
  ('zelda-oot.dungeon-items.deku-tree.heart-container', 'zelda-oot.dungeon-items', 'Heart Container', 'Deku Tree', 'check', 1, null, '/checklists/zelda-oot/heart-container.png', 3),
  ('zelda-oot.dungeon-items.dodongos-cavern.dungeon-map', 'zelda-oot.dungeon-items', 'Dungeon Map', 'Dodongo''s Cavern', 'check', 1, null, '/checklists/zelda-oot/dungeon-map.png', 4),
  ('zelda-oot.dungeon-items.dodongos-cavern.compass', 'zelda-oot.dungeon-items', 'Compass', 'Dodongo''s Cavern', 'check', 1, null, '/checklists/zelda-oot/compass.png', 5),
  ('zelda-oot.dungeon-items.dodongos-cavern.heart-container', 'zelda-oot.dungeon-items', 'Heart Container', 'Dodongo''s Cavern', 'check', 1, null, '/checklists/zelda-oot/heart-container.png', 6),
  ('zelda-oot.dungeon-items.jabu-jabus-belly.dungeon-map', 'zelda-oot.dungeon-items', 'Dungeon Map', 'Jabu Jabu''s Belly', 'check', 1, null, '/checklists/zelda-oot/dungeon-map.png', 7),
  ('zelda-oot.dungeon-items.jabu-jabus-belly.compass', 'zelda-oot.dungeon-items', 'Compass', 'Jabu Jabu''s Belly', 'check', 1, null, '/checklists/zelda-oot/compass.png', 8),
  ('zelda-oot.dungeon-items.jabu-jabus-belly.heart-container', 'zelda-oot.dungeon-items', 'Heart Container', 'Jabu Jabu''s Belly', 'check', 1, null, '/checklists/zelda-oot/heart-container.png', 9),
  ('zelda-oot.dungeon-items.forest-temple.dungeon-map', 'zelda-oot.dungeon-items', 'Dungeon Map', 'Forest Temple', 'check', 1, null, '/checklists/zelda-oot/dungeon-map.png', 10),
  ('zelda-oot.dungeon-items.forest-temple.compass', 'zelda-oot.dungeon-items', 'Compass', 'Forest Temple', 'check', 1, null, '/checklists/zelda-oot/compass.png', 11),
  ('zelda-oot.dungeon-items.forest-temple.boss-key', 'zelda-oot.dungeon-items', 'Boss Key', 'Forest Temple', 'check', 1, null, '/checklists/zelda-oot/boss-key.png', 12),
  ('zelda-oot.dungeon-items.forest-temple.heart-container', 'zelda-oot.dungeon-items', 'Heart Container', 'Forest Temple', 'check', 1, null, '/checklists/zelda-oot/heart-container.png', 13),
  ('zelda-oot.dungeon-items.fire-temple.dungeon-map', 'zelda-oot.dungeon-items', 'Dungeon Map', 'Fire Temple', 'check', 1, null, '/checklists/zelda-oot/dungeon-map.png', 14),
  ('zelda-oot.dungeon-items.fire-temple.compass', 'zelda-oot.dungeon-items', 'Compass', 'Fire Temple', 'check', 1, null, '/checklists/zelda-oot/compass.png', 15),
  ('zelda-oot.dungeon-items.fire-temple.boss-key', 'zelda-oot.dungeon-items', 'Boss Key', 'Fire Temple', 'check', 1, null, '/checklists/zelda-oot/boss-key.png', 16),
  ('zelda-oot.dungeon-items.fire-temple.heart-container', 'zelda-oot.dungeon-items', 'Heart Container', 'Fire Temple', 'check', 1, null, '/checklists/zelda-oot/heart-container.png', 17),
  ('zelda-oot.dungeon-items.ice-cavern.dungeon-map', 'zelda-oot.dungeon-items', 'Dungeon Map', 'Ice Cavern', 'check', 1, null, '/checklists/zelda-oot/dungeon-map.png', 18),
  ('zelda-oot.dungeon-items.ice-cavern.compass', 'zelda-oot.dungeon-items', 'Compass', 'Ice Cavern', 'check', 1, null, '/checklists/zelda-oot/compass.png', 19),
  ('zelda-oot.dungeon-items.water-temple.dungeon-map', 'zelda-oot.dungeon-items', 'Dungeon Map', 'Water Temple', 'check', 1, null, '/checklists/zelda-oot/dungeon-map.png', 20),
  ('zelda-oot.dungeon-items.water-temple.compass', 'zelda-oot.dungeon-items', 'Compass', 'Water Temple', 'check', 1, null, '/checklists/zelda-oot/compass.png', 21),
  ('zelda-oot.dungeon-items.water-temple.boss-key', 'zelda-oot.dungeon-items', 'Boss Key', 'Water Temple', 'check', 1, null, '/checklists/zelda-oot/boss-key.png', 22),
  ('zelda-oot.dungeon-items.water-temple.heart-container', 'zelda-oot.dungeon-items', 'Heart Container', 'Water Temple', 'check', 1, null, '/checklists/zelda-oot/heart-container.png', 23),
  ('zelda-oot.dungeon-items.bottom-of-the-well.dungeon-map', 'zelda-oot.dungeon-items', 'Dungeon Map', 'Bottom of the Well', 'check', 1, null, '/checklists/zelda-oot/dungeon-map.png', 24),
  ('zelda-oot.dungeon-items.bottom-of-the-well.compass', 'zelda-oot.dungeon-items', 'Compass', 'Bottom of the Well', 'check', 1, null, '/checklists/zelda-oot/compass.png', 25),
  ('zelda-oot.dungeon-items.shadow-temple.dungeon-map', 'zelda-oot.dungeon-items', 'Dungeon Map', 'Shadow Temple', 'check', 1, null, '/checklists/zelda-oot/dungeon-map.png', 26),
  ('zelda-oot.dungeon-items.shadow-temple.compass', 'zelda-oot.dungeon-items', 'Compass', 'Shadow Temple', 'check', 1, null, '/checklists/zelda-oot/compass.png', 27),
  ('zelda-oot.dungeon-items.shadow-temple.boss-key', 'zelda-oot.dungeon-items', 'Boss Key', 'Shadow Temple', 'check', 1, null, '/checklists/zelda-oot/boss-key.png', 28),
  ('zelda-oot.dungeon-items.shadow-temple.heart-container', 'zelda-oot.dungeon-items', 'Heart Container', 'Shadow Temple', 'check', 1, null, '/checklists/zelda-oot/heart-container.png', 29),
  ('zelda-oot.dungeon-items.spirit-temple.dungeon-map', 'zelda-oot.dungeon-items', 'Dungeon Map', 'Spirit Temple', 'check', 1, null, '/checklists/zelda-oot/dungeon-map.png', 30),
  ('zelda-oot.dungeon-items.spirit-temple.compass', 'zelda-oot.dungeon-items', 'Compass', 'Spirit Temple', 'check', 1, null, '/checklists/zelda-oot/compass.png', 31),
  ('zelda-oot.dungeon-items.spirit-temple.boss-key', 'zelda-oot.dungeon-items', 'Boss Key', 'Spirit Temple', 'check', 1, null, '/checklists/zelda-oot/boss-key.png', 32),
  ('zelda-oot.dungeon-items.spirit-temple.heart-container', 'zelda-oot.dungeon-items', 'Heart Container', 'Spirit Temple', 'check', 1, null, '/checklists/zelda-oot/heart-container.png', 33),
  ('zelda-oot.dungeon-items.ganons-castle.boss-key', 'zelda-oot.dungeon-items', 'Boss Key', 'Ganon''s Castle', 'check', 1, null, '/checklists/zelda-oot/boss-key.png', 34),
  ('zelda-oot.other.cow-in-links-house', 'zelda-oot.other', 'Cow in Link''s House', null, 'check', 1, null, '/checklists/zelda-oot/cow-in-links-house.png', 1),
  ('zelda-oot.other.learn-all-13-songs', 'zelda-oot.other', 'Learn all 13 Songs', null, 'check', 1, null, '/checklists/zelda-oot/learn-all-13-songs.png', 2),
  ('zelda-oot.other.buy-all-the-bombchus', 'zelda-oot.other', 'Buy all the Bombchus', null, 'check', 1, null, '/checklists/zelda-oot/buy-all-the-bombchus.png', 3),
  ('zelda-oot.other.retrieve-epona', 'zelda-oot.other', 'Retrieve Epona', null, 'check', 1, null, '/checklists/zelda-oot/retrieve-epona.png', 4)
on conflict (id) do update set section_id = excluded.section_id, label = excluded.label, group_label = excluded.group_label, kind = excluded.kind, max_value = excluded.max_value, tiers = excluded.tiers, image = excluded.image, sort = excluded.sort;

-- Remove do banco o que não está mais neste arquivo
delete from checklist_items i using checklist_sections s
  where i.section_id = s.id and s.game_id = 'zelda-oot'
    and i.id not in ('zelda-oot.inventory.deku-stick', 'zelda-oot.inventory.deku-nut', 'zelda-oot.inventory.fairy-slingshot', 'zelda-oot.inventory.dins-fire', 'zelda-oot.inventory.bottle-1', 'zelda-oot.inventory.bomb', 'zelda-oot.inventory.bombchu', 'zelda-oot.inventory.fairy-bow', 'zelda-oot.inventory.farores-wind', 'zelda-oot.inventory.bottle-2', 'zelda-oot.inventory.boomerang', 'zelda-oot.inventory.hookshot', 'zelda-oot.inventory.fire-arrows', 'zelda-oot.inventory.nayrus-love', 'zelda-oot.inventory.bottle-3', 'zelda-oot.inventory.lens-of-truth', 'zelda-oot.inventory.child-sidequest', 'zelda-oot.inventory.ice-arrows', 'zelda-oot.inventory.magic-beans', 'zelda-oot.inventory.bottle-4', 'zelda-oot.inventory.megaton-hammer', 'zelda-oot.inventory.adult-sidequest', 'zelda-oot.inventory.light-arrows', 'zelda-oot.inventory.ocarina', 'zelda-oot.quest-status.kokiri-emerald', 'zelda-oot.quest-status.goron-ruby', 'zelda-oot.quest-status.zora-sapphire', 'zelda-oot.quest-status.light-medallion', 'zelda-oot.quest-status.forest-medallion', 'zelda-oot.quest-status.fire-medallion', 'zelda-oot.quest-status.water-medallion', 'zelda-oot.quest-status.shadow-medallion', 'zelda-oot.quest-status.spirit-medallion', 'zelda-oot.quest-status.stone-of-agony', 'zelda-oot.quest-status.gerudo-token', 'zelda-oot.quest-status.wallet', 'zelda-oot.quest-status.strength', 'zelda-oot.quest-status.scale', 'zelda-oot.equipment.kokiri-sword', 'zelda-oot.equipment.master-sword', 'zelda-oot.equipment.biggorons-sword', 'zelda-oot.equipment.deku-shield', 'zelda-oot.equipment.hylian-shield', 'zelda-oot.equipment.mirror-shield', 'zelda-oot.equipment.goron-tunic', 'zelda-oot.equipment.zora-tunic', 'zelda-oot.equipment.iron-boots', 'zelda-oot.equipment.hover-boots', 'zelda-oot.collection.heart-pieces', 'zelda-oot.collection.gold-skulltulas', 'zelda-oot.collection.great-fairies', 'zelda-oot.collection.magic-beans-planted', 'zelda-oot.dungeon-items.deku-tree.dungeon-map', 'zelda-oot.dungeon-items.deku-tree.compass', 'zelda-oot.dungeon-items.deku-tree.heart-container', 'zelda-oot.dungeon-items.dodongos-cavern.dungeon-map', 'zelda-oot.dungeon-items.dodongos-cavern.compass', 'zelda-oot.dungeon-items.dodongos-cavern.heart-container', 'zelda-oot.dungeon-items.jabu-jabus-belly.dungeon-map', 'zelda-oot.dungeon-items.jabu-jabus-belly.compass', 'zelda-oot.dungeon-items.jabu-jabus-belly.heart-container', 'zelda-oot.dungeon-items.forest-temple.dungeon-map', 'zelda-oot.dungeon-items.forest-temple.compass', 'zelda-oot.dungeon-items.forest-temple.boss-key', 'zelda-oot.dungeon-items.forest-temple.heart-container', 'zelda-oot.dungeon-items.fire-temple.dungeon-map', 'zelda-oot.dungeon-items.fire-temple.compass', 'zelda-oot.dungeon-items.fire-temple.boss-key', 'zelda-oot.dungeon-items.fire-temple.heart-container', 'zelda-oot.dungeon-items.ice-cavern.dungeon-map', 'zelda-oot.dungeon-items.ice-cavern.compass', 'zelda-oot.dungeon-items.water-temple.dungeon-map', 'zelda-oot.dungeon-items.water-temple.compass', 'zelda-oot.dungeon-items.water-temple.boss-key', 'zelda-oot.dungeon-items.water-temple.heart-container', 'zelda-oot.dungeon-items.bottom-of-the-well.dungeon-map', 'zelda-oot.dungeon-items.bottom-of-the-well.compass', 'zelda-oot.dungeon-items.shadow-temple.dungeon-map', 'zelda-oot.dungeon-items.shadow-temple.compass', 'zelda-oot.dungeon-items.shadow-temple.boss-key', 'zelda-oot.dungeon-items.shadow-temple.heart-container', 'zelda-oot.dungeon-items.spirit-temple.dungeon-map', 'zelda-oot.dungeon-items.spirit-temple.compass', 'zelda-oot.dungeon-items.spirit-temple.boss-key', 'zelda-oot.dungeon-items.spirit-temple.heart-container', 'zelda-oot.dungeon-items.ganons-castle.boss-key', 'zelda-oot.other.cow-in-links-house', 'zelda-oot.other.learn-all-13-songs', 'zelda-oot.other.buy-all-the-bombchus', 'zelda-oot.other.retrieve-epona');
delete from checklist_sections
  where game_id = 'zelda-oot' and id not in ('zelda-oot.inventory', 'zelda-oot.quest-status', 'zelda-oot.equipment', 'zelda-oot.collection', 'zelda-oot.dungeon-items', 'zelda-oot.other');

commit;
