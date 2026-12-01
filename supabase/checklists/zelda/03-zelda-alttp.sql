-- Checklist: A Link to the Past (zelda-alttp)
-- Gerado por scripts/export-checklists.mjs (npm run checklists:export).
-- Pode rodar de novo no SQL Editor do Supabase: atualiza tudo e remove o que
-- saiu do arquivo. Depois, "Recarregar checklists" em Configurações.

begin;

insert into checklist_games (id, franchise_id, name, logo, sort, variant_of, variant_label) values
  ('zelda-alttp', 'zelda', 'A Link to the Past', '/checklists/zelda-alttp/logo.png', 3, null, null)
on conflict (id) do update set franchise_id = excluded.franchise_id, name = excluded.name, logo = excluded.logo, sort = excluded.sort, variant_of = excluded.variant_of, variant_label = excluded.variant_label;

insert into checklist_sections (id, game_id, name, layout, weight, sort) values
  ('zelda-alttp.inventory', 'zelda-alttp', 'Inventory', 'grid', 1, 1),
  ('zelda-alttp.quest-status', 'zelda-alttp', 'Quest Status', 'grid', 1, 2),
  ('zelda-alttp.equipment', 'zelda-alttp', 'Equipment', 'grid', 1, 3),
  ('zelda-alttp.dungeon-items', 'zelda-alttp', 'Dungeon Items', 'matrix', 1, 4),
  ('zelda-alttp.other', 'zelda-alttp', 'Other', 'grid', 1, 5)
on conflict (id) do update set game_id = excluded.game_id, name = excluded.name, layout = excluded.layout, weight = excluded.weight, sort = excluded.sort;

insert into checklist_items (id, section_id, label, group_label, kind, max_value, tiers, image, sort) values
  ('zelda-alttp.inventory.bow', 'zelda-alttp.inventory', 'Bow', null, 'tier', 9, array['x30', 'x35', 'x40', 'x45', 'x50', 'x55', 'x60', 'x65', 'x70'], '/checklists/zelda-alttp/bow.png', 1),
  ('zelda-alttp.inventory.boomerang', 'zelda-alttp.inventory', 'Boomerang', null, 'tier', 2, array['Boomerang', 'Magical Boomerang'], '/checklists/zelda-alttp/boomerang.png', 2),
  ('zelda-alttp.inventory.hookshot', 'zelda-alttp.inventory', 'Hookshot', null, 'check', 1, null, '/checklists/zelda-alttp/hookshot.png', 3),
  ('zelda-alttp.inventory.bombs', 'zelda-alttp.inventory', 'Bombs', null, 'tier', 8, array['x10', 'x15', 'x20', 'x25', 'x30', 'x35', 'x40', 'x50'], '/checklists/zelda-alttp/bombs.png', 4),
  ('zelda-alttp.inventory.mushroom-magic-powder', 'zelda-alttp.inventory', 'Mushroom / Magic Powder', null, 'tier', 2, array['Mushroom', 'Magic Powder'], '/checklists/zelda-alttp/mushroom-magic-powder.png', 5),
  ('zelda-alttp.inventory.fire-rod', 'zelda-alttp.inventory', 'Fire Rod', null, 'check', 1, null, '/checklists/zelda-alttp/fire-rod.png', 6),
  ('zelda-alttp.inventory.ice-rod', 'zelda-alttp.inventory', 'Ice Rod', null, 'check', 1, null, '/checklists/zelda-alttp/ice-rod.png', 7),
  ('zelda-alttp.inventory.bombos-medallion', 'zelda-alttp.inventory', 'Bombos Medallion', null, 'check', 1, null, '/checklists/zelda-alttp/bombos-medallion.png', 8),
  ('zelda-alttp.inventory.ether-medallion', 'zelda-alttp.inventory', 'Ether Medallion', null, 'check', 1, null, '/checklists/zelda-alttp/ether-medallion.png', 9),
  ('zelda-alttp.inventory.quake-medallion', 'zelda-alttp.inventory', 'Quake Medallion', null, 'check', 1, null, '/checklists/zelda-alttp/quake-medallion.png', 10),
  ('zelda-alttp.inventory.lantern', 'zelda-alttp.inventory', 'Lantern', null, 'check', 1, null, '/checklists/zelda-alttp/lantern.png', 11),
  ('zelda-alttp.inventory.hammer', 'zelda-alttp.inventory', 'Hammer', null, 'check', 1, null, '/checklists/zelda-alttp/hammer.png', 12),
  ('zelda-alttp.inventory.shovel-flute', 'zelda-alttp.inventory', 'Shovel / Flute', null, 'check', 1, null, '/checklists/zelda-alttp/shovel-flute.png', 13),
  ('zelda-alttp.inventory.bug-catching-net', 'zelda-alttp.inventory', 'Bug Catching Net', null, 'check', 1, null, '/checklists/zelda-alttp/bug-catching-net.png', 14),
  ('zelda-alttp.inventory.book-of-mudora', 'zelda-alttp.inventory', 'Book of Mudora', null, 'check', 1, null, '/checklists/zelda-alttp/book-of-mudora.png', 15),
  ('zelda-alttp.inventory.cane-of-somania', 'zelda-alttp.inventory', 'Cane of Somania', null, 'check', 1, null, '/checklists/zelda-alttp/cane-of-somania.png', 16),
  ('zelda-alttp.inventory.cane-of-byma', 'zelda-alttp.inventory', 'Cane of Byma', null, 'check', 1, null, '/checklists/zelda-alttp/cane-of-byma.png', 17),
  ('zelda-alttp.inventory.magic-cape', 'zelda-alttp.inventory', 'Magic Cape', null, 'check', 1, null, '/checklists/zelda-alttp/magic-cape.png', 18),
  ('zelda-alttp.inventory.magic-mirror', 'zelda-alttp.inventory', 'Magic Mirror', null, 'check', 1, null, '/checklists/zelda-alttp/magic-mirror.png', 19),
  ('zelda-alttp.inventory.silver-arrows', 'zelda-alttp.inventory', 'Silver Arrows', null, 'check', 1, null, '/checklists/zelda-alttp/silver-arrows.png', 20),
  ('zelda-alttp.inventory.bottle-1', 'zelda-alttp.inventory', 'Bottle #1', null, 'check', 1, null, '/checklists/zelda-alttp/bottle.png', 21),
  ('zelda-alttp.inventory.bottle-2', 'zelda-alttp.inventory', 'Bottle #2', null, 'check', 1, null, '/checklists/zelda-alttp/bottle.png', 22),
  ('zelda-alttp.inventory.bottle-3', 'zelda-alttp.inventory', 'Bottle #3', null, 'check', 1, null, '/checklists/zelda-alttp/bottle.png', 23),
  ('zelda-alttp.inventory.bottle-4', 'zelda-alttp.inventory', 'Bottle #4', null, 'check', 1, null, '/checklists/zelda-alttp/bottle.png', 24),
  ('zelda-alttp.quest-status.crystal-1', 'zelda-alttp.quest-status', 'Crystal #1', null, 'check', 1, null, '/checklists/zelda-alttp/crystal.png', 1),
  ('zelda-alttp.quest-status.crystal-2', 'zelda-alttp.quest-status', 'Crystal #2', null, 'check', 1, null, '/checklists/zelda-alttp/crystal.png', 2),
  ('zelda-alttp.quest-status.crystal-3', 'zelda-alttp.quest-status', 'Crystal #3', null, 'check', 1, null, '/checklists/zelda-alttp/crystal.png', 3),
  ('zelda-alttp.quest-status.crystal-4', 'zelda-alttp.quest-status', 'Crystal #4', null, 'check', 1, null, '/checklists/zelda-alttp/crystal.png', 4),
  ('zelda-alttp.quest-status.crystal-5', 'zelda-alttp.quest-status', 'Crystal #5', null, 'check', 1, null, '/checklists/zelda-alttp/crystal.png', 5),
  ('zelda-alttp.quest-status.crystal-6', 'zelda-alttp.quest-status', 'Crystal #6', null, 'check', 1, null, '/checklists/zelda-alttp/crystal.png', 6),
  ('zelda-alttp.quest-status.crystal-7', 'zelda-alttp.quest-status', 'Crystal #7', null, 'check', 1, null, '/checklists/zelda-alttp/crystal.png', 7),
  ('zelda-alttp.quest-status.pendant-of-courage', 'zelda-alttp.quest-status', 'Pendant of Courage', null, 'check', 1, null, '/checklists/zelda-alttp/pendant-of-courage.png', 8),
  ('zelda-alttp.quest-status.pendant-of-power', 'zelda-alttp.quest-status', 'Pendant of Power', null, 'check', 1, null, '/checklists/zelda-alttp/pendant-of-power.png', 9),
  ('zelda-alttp.quest-status.pendant-of-wisdom', 'zelda-alttp.quest-status', 'Pendant of Wisdom', null, 'check', 1, null, '/checklists/zelda-alttp/pendant-of-wisdom.png', 10),
  ('zelda-alttp.equipment.sword', 'zelda-alttp.equipment', 'Sword', null, 'tier', 4, array['Fighter''s Sword', 'Master Sword', 'Tempered Sword', 'Golden Sword'], '/checklists/zelda-alttp/sword.png', 1),
  ('zelda-alttp.equipment.shield', 'zelda-alttp.equipment', 'Shield', null, 'tier', 3, array['Fighter''s Shield', 'Fire Shield', 'Mirror Shield'], '/checklists/zelda-alttp/shield.png', 2),
  ('zelda-alttp.equipment.tunic', 'zelda-alttp.equipment', 'Tunic', null, 'tier', 2, array['Blue Mail', 'Red Mail'], '/checklists/zelda-alttp/tunic.png', 3),
  ('zelda-alttp.equipment.pegasus-boots', 'zelda-alttp.equipment', 'Pegasus Boots', null, 'check', 1, null, '/checklists/zelda-alttp/pegasus-boots.png', 4),
  ('zelda-alttp.equipment.gloves', 'zelda-alttp.equipment', 'Gloves', null, 'tier', 2, array['Power Glove', 'Titan''s Mitt'], '/checklists/zelda-alttp/gloves.png', 5),
  ('zelda-alttp.equipment.zora-flippers', 'zelda-alttp.equipment', 'Zora Flippers', null, 'check', 1, null, '/checklists/zelda-alttp/zora-flippers.png', 6),
  ('zelda-alttp.equipment.moon-pearl', 'zelda-alttp.equipment', 'Moon Pearl', null, 'check', 1, null, '/checklists/zelda-alttp/moon-pearl.png', 7),
  ('zelda-alttp.dungeon-items.hyrule-castle.dungeon-map', 'zelda-alttp.dungeon-items', 'Dungeon Map', 'Hyrule Castle', 'check', 1, null, '/checklists/zelda-alttp/dungeon-map.png', 1),
  ('zelda-alttp.dungeon-items.hyrule-castle.big-key', 'zelda-alttp.dungeon-items', 'Big Key', 'Hyrule Castle', 'check', 1, null, '/checklists/zelda-alttp/big-key.png', 2),
  ('zelda-alttp.dungeon-items.hyrule-castle.heart-container', 'zelda-alttp.dungeon-items', 'Heart Container', 'Hyrule Castle', 'check', 1, null, '/checklists/zelda-alttp/heart-container.png', 3),
  ('zelda-alttp.dungeon-items.eastern-palace.dungeon-map', 'zelda-alttp.dungeon-items', 'Dungeon Map', 'Eastern Palace', 'check', 1, null, '/checklists/zelda-alttp/dungeon-map.png', 4),
  ('zelda-alttp.dungeon-items.eastern-palace.compass', 'zelda-alttp.dungeon-items', 'Compass', 'Eastern Palace', 'check', 1, null, '/checklists/zelda-alttp/compass.png', 5),
  ('zelda-alttp.dungeon-items.eastern-palace.big-key', 'zelda-alttp.dungeon-items', 'Big Key', 'Eastern Palace', 'check', 1, null, '/checklists/zelda-alttp/big-key.png', 6),
  ('zelda-alttp.dungeon-items.eastern-palace.heart-container', 'zelda-alttp.dungeon-items', 'Heart Container', 'Eastern Palace', 'check', 1, null, '/checklists/zelda-alttp/heart-container.png', 7),
  ('zelda-alttp.dungeon-items.desert-palace.dungeon-map', 'zelda-alttp.dungeon-items', 'Dungeon Map', 'Desert Palace', 'check', 1, null, '/checklists/zelda-alttp/dungeon-map.png', 8),
  ('zelda-alttp.dungeon-items.desert-palace.compass', 'zelda-alttp.dungeon-items', 'Compass', 'Desert Palace', 'check', 1, null, '/checklists/zelda-alttp/compass.png', 9),
  ('zelda-alttp.dungeon-items.desert-palace.big-key', 'zelda-alttp.dungeon-items', 'Big Key', 'Desert Palace', 'check', 1, null, '/checklists/zelda-alttp/big-key.png', 10),
  ('zelda-alttp.dungeon-items.desert-palace.heart-container', 'zelda-alttp.dungeon-items', 'Heart Container', 'Desert Palace', 'check', 1, null, '/checklists/zelda-alttp/heart-container.png', 11),
  ('zelda-alttp.dungeon-items.tower-of-hera.dungeon-map', 'zelda-alttp.dungeon-items', 'Dungeon Map', 'Tower of Hera', 'check', 1, null, '/checklists/zelda-alttp/dungeon-map.png', 12),
  ('zelda-alttp.dungeon-items.tower-of-hera.compass', 'zelda-alttp.dungeon-items', 'Compass', 'Tower of Hera', 'check', 1, null, '/checklists/zelda-alttp/compass.png', 13),
  ('zelda-alttp.dungeon-items.tower-of-hera.big-key', 'zelda-alttp.dungeon-items', 'Big Key', 'Tower of Hera', 'check', 1, null, '/checklists/zelda-alttp/big-key.png', 14),
  ('zelda-alttp.dungeon-items.tower-of-hera.heart-container', 'zelda-alttp.dungeon-items', 'Heart Container', 'Tower of Hera', 'check', 1, null, '/checklists/zelda-alttp/heart-container.png', 15),
  ('zelda-alttp.dungeon-items.dark-palace.dungeon-map', 'zelda-alttp.dungeon-items', 'Dungeon Map', 'Dark Palace', 'check', 1, null, '/checklists/zelda-alttp/dungeon-map.png', 16),
  ('zelda-alttp.dungeon-items.dark-palace.compass', 'zelda-alttp.dungeon-items', 'Compass', 'Dark Palace', 'check', 1, null, '/checklists/zelda-alttp/compass.png', 17),
  ('zelda-alttp.dungeon-items.dark-palace.big-key', 'zelda-alttp.dungeon-items', 'Big Key', 'Dark Palace', 'check', 1, null, '/checklists/zelda-alttp/big-key.png', 18),
  ('zelda-alttp.dungeon-items.dark-palace.heart-container', 'zelda-alttp.dungeon-items', 'Heart Container', 'Dark Palace', 'check', 1, null, '/checklists/zelda-alttp/heart-container.png', 19),
  ('zelda-alttp.dungeon-items.swamp-palace.dungeon-map', 'zelda-alttp.dungeon-items', 'Dungeon Map', 'Swamp Palace', 'check', 1, null, '/checklists/zelda-alttp/dungeon-map.png', 20),
  ('zelda-alttp.dungeon-items.swamp-palace.compass', 'zelda-alttp.dungeon-items', 'Compass', 'Swamp Palace', 'check', 1, null, '/checklists/zelda-alttp/compass.png', 21),
  ('zelda-alttp.dungeon-items.swamp-palace.big-key', 'zelda-alttp.dungeon-items', 'Big Key', 'Swamp Palace', 'check', 1, null, '/checklists/zelda-alttp/big-key.png', 22),
  ('zelda-alttp.dungeon-items.swamp-palace.heart-container', 'zelda-alttp.dungeon-items', 'Heart Container', 'Swamp Palace', 'check', 1, null, '/checklists/zelda-alttp/heart-container.png', 23),
  ('zelda-alttp.dungeon-items.skull-woods.dungeon-map', 'zelda-alttp.dungeon-items', 'Dungeon Map', 'Skull Woods', 'check', 1, null, '/checklists/zelda-alttp/dungeon-map.png', 24),
  ('zelda-alttp.dungeon-items.skull-woods.compass', 'zelda-alttp.dungeon-items', 'Compass', 'Skull Woods', 'check', 1, null, '/checklists/zelda-alttp/compass.png', 25),
  ('zelda-alttp.dungeon-items.skull-woods.big-key', 'zelda-alttp.dungeon-items', 'Big Key', 'Skull Woods', 'check', 1, null, '/checklists/zelda-alttp/big-key.png', 26),
  ('zelda-alttp.dungeon-items.skull-woods.heart-container', 'zelda-alttp.dungeon-items', 'Heart Container', 'Skull Woods', 'check', 1, null, '/checklists/zelda-alttp/heart-container.png', 27),
  ('zelda-alttp.dungeon-items.gargoyles-domain.dungeon-map', 'zelda-alttp.dungeon-items', 'Dungeon Map', 'Gargoyle''s Domain', 'check', 1, null, '/checklists/zelda-alttp/dungeon-map.png', 28),
  ('zelda-alttp.dungeon-items.gargoyles-domain.compass', 'zelda-alttp.dungeon-items', 'Compass', 'Gargoyle''s Domain', 'check', 1, null, '/checklists/zelda-alttp/compass.png', 29),
  ('zelda-alttp.dungeon-items.gargoyles-domain.big-key', 'zelda-alttp.dungeon-items', 'Big Key', 'Gargoyle''s Domain', 'check', 1, null, '/checklists/zelda-alttp/big-key.png', 30),
  ('zelda-alttp.dungeon-items.gargoyles-domain.heart-container', 'zelda-alttp.dungeon-items', 'Heart Container', 'Gargoyle''s Domain', 'check', 1, null, '/checklists/zelda-alttp/heart-container.png', 31),
  ('zelda-alttp.dungeon-items.ice-palace.dungeon-map', 'zelda-alttp.dungeon-items', 'Dungeon Map', 'Ice Palace', 'check', 1, null, '/checklists/zelda-alttp/dungeon-map.png', 32),
  ('zelda-alttp.dungeon-items.ice-palace.compass', 'zelda-alttp.dungeon-items', 'Compass', 'Ice Palace', 'check', 1, null, '/checklists/zelda-alttp/compass.png', 33),
  ('zelda-alttp.dungeon-items.ice-palace.big-key', 'zelda-alttp.dungeon-items', 'Big Key', 'Ice Palace', 'check', 1, null, '/checklists/zelda-alttp/big-key.png', 34),
  ('zelda-alttp.dungeon-items.ice-palace.heart-container', 'zelda-alttp.dungeon-items', 'Heart Container', 'Ice Palace', 'check', 1, null, '/checklists/zelda-alttp/heart-container.png', 35),
  ('zelda-alttp.dungeon-items.misery-mire.dungeon-map', 'zelda-alttp.dungeon-items', 'Dungeon Map', 'Misery Mire', 'check', 1, null, '/checklists/zelda-alttp/dungeon-map.png', 36),
  ('zelda-alttp.dungeon-items.misery-mire.compass', 'zelda-alttp.dungeon-items', 'Compass', 'Misery Mire', 'check', 1, null, '/checklists/zelda-alttp/compass.png', 37),
  ('zelda-alttp.dungeon-items.misery-mire.big-key', 'zelda-alttp.dungeon-items', 'Big Key', 'Misery Mire', 'check', 1, null, '/checklists/zelda-alttp/big-key.png', 38),
  ('zelda-alttp.dungeon-items.misery-mire.heart-container', 'zelda-alttp.dungeon-items', 'Heart Container', 'Misery Mire', 'check', 1, null, '/checklists/zelda-alttp/heart-container.png', 39),
  ('zelda-alttp.dungeon-items.turtle-rock.dungeon-map', 'zelda-alttp.dungeon-items', 'Dungeon Map', 'Turtle Rock', 'check', 1, null, '/checklists/zelda-alttp/dungeon-map.png', 40),
  ('zelda-alttp.dungeon-items.turtle-rock.compass', 'zelda-alttp.dungeon-items', 'Compass', 'Turtle Rock', 'check', 1, null, '/checklists/zelda-alttp/compass.png', 41),
  ('zelda-alttp.dungeon-items.turtle-rock.big-key', 'zelda-alttp.dungeon-items', 'Big Key', 'Turtle Rock', 'check', 1, null, '/checklists/zelda-alttp/big-key.png', 42),
  ('zelda-alttp.dungeon-items.turtle-rock.heart-container', 'zelda-alttp.dungeon-items', 'Heart Container', 'Turtle Rock', 'check', 1, null, '/checklists/zelda-alttp/heart-container.png', 43),
  ('zelda-alttp.dungeon-items.ganons-tower.dungeon-map', 'zelda-alttp.dungeon-items', 'Dungeon Map', 'Ganon''s Tower', 'check', 1, null, '/checklists/zelda-alttp/dungeon-map.png', 44),
  ('zelda-alttp.dungeon-items.ganons-tower.compass', 'zelda-alttp.dungeon-items', 'Compass', 'Ganon''s Tower', 'check', 1, null, '/checklists/zelda-alttp/compass.png', 45),
  ('zelda-alttp.dungeon-items.ganons-tower.big-key', 'zelda-alttp.dungeon-items', 'Big Key', 'Ganon''s Tower', 'check', 1, null, '/checklists/zelda-alttp/big-key.png', 46),
  ('zelda-alttp.other.heart-pieces', 'zelda-alttp.other', 'Heart Pieces', null, 'count', 24, null, '/checklists/zelda-alttp/heart-pieces.png', 1),
  ('zelda-alttp.other.double-magic-meter', 'zelda-alttp.other', 'Double Magic Meter', null, 'check', 1, null, '/checklists/zelda-alttp/double-magic-meter.png', 2)
on conflict (id) do update set section_id = excluded.section_id, label = excluded.label, group_label = excluded.group_label, kind = excluded.kind, max_value = excluded.max_value, tiers = excluded.tiers, image = excluded.image, sort = excluded.sort;

-- Remove do banco o que não está mais neste arquivo
delete from checklist_items i using checklist_sections s
  where i.section_id = s.id and s.game_id = 'zelda-alttp'
    and i.id not in ('zelda-alttp.inventory.bow', 'zelda-alttp.inventory.boomerang', 'zelda-alttp.inventory.hookshot', 'zelda-alttp.inventory.bombs', 'zelda-alttp.inventory.mushroom-magic-powder', 'zelda-alttp.inventory.fire-rod', 'zelda-alttp.inventory.ice-rod', 'zelda-alttp.inventory.bombos-medallion', 'zelda-alttp.inventory.ether-medallion', 'zelda-alttp.inventory.quake-medallion', 'zelda-alttp.inventory.lantern', 'zelda-alttp.inventory.hammer', 'zelda-alttp.inventory.shovel-flute', 'zelda-alttp.inventory.bug-catching-net', 'zelda-alttp.inventory.book-of-mudora', 'zelda-alttp.inventory.cane-of-somania', 'zelda-alttp.inventory.cane-of-byma', 'zelda-alttp.inventory.magic-cape', 'zelda-alttp.inventory.magic-mirror', 'zelda-alttp.inventory.silver-arrows', 'zelda-alttp.inventory.bottle-1', 'zelda-alttp.inventory.bottle-2', 'zelda-alttp.inventory.bottle-3', 'zelda-alttp.inventory.bottle-4', 'zelda-alttp.quest-status.crystal-1', 'zelda-alttp.quest-status.crystal-2', 'zelda-alttp.quest-status.crystal-3', 'zelda-alttp.quest-status.crystal-4', 'zelda-alttp.quest-status.crystal-5', 'zelda-alttp.quest-status.crystal-6', 'zelda-alttp.quest-status.crystal-7', 'zelda-alttp.quest-status.pendant-of-courage', 'zelda-alttp.quest-status.pendant-of-power', 'zelda-alttp.quest-status.pendant-of-wisdom', 'zelda-alttp.equipment.sword', 'zelda-alttp.equipment.shield', 'zelda-alttp.equipment.tunic', 'zelda-alttp.equipment.pegasus-boots', 'zelda-alttp.equipment.gloves', 'zelda-alttp.equipment.zora-flippers', 'zelda-alttp.equipment.moon-pearl', 'zelda-alttp.dungeon-items.hyrule-castle.dungeon-map', 'zelda-alttp.dungeon-items.hyrule-castle.big-key', 'zelda-alttp.dungeon-items.hyrule-castle.heart-container', 'zelda-alttp.dungeon-items.eastern-palace.dungeon-map', 'zelda-alttp.dungeon-items.eastern-palace.compass', 'zelda-alttp.dungeon-items.eastern-palace.big-key', 'zelda-alttp.dungeon-items.eastern-palace.heart-container', 'zelda-alttp.dungeon-items.desert-palace.dungeon-map', 'zelda-alttp.dungeon-items.desert-palace.compass', 'zelda-alttp.dungeon-items.desert-palace.big-key', 'zelda-alttp.dungeon-items.desert-palace.heart-container', 'zelda-alttp.dungeon-items.tower-of-hera.dungeon-map', 'zelda-alttp.dungeon-items.tower-of-hera.compass', 'zelda-alttp.dungeon-items.tower-of-hera.big-key', 'zelda-alttp.dungeon-items.tower-of-hera.heart-container', 'zelda-alttp.dungeon-items.dark-palace.dungeon-map', 'zelda-alttp.dungeon-items.dark-palace.compass', 'zelda-alttp.dungeon-items.dark-palace.big-key', 'zelda-alttp.dungeon-items.dark-palace.heart-container', 'zelda-alttp.dungeon-items.swamp-palace.dungeon-map', 'zelda-alttp.dungeon-items.swamp-palace.compass', 'zelda-alttp.dungeon-items.swamp-palace.big-key', 'zelda-alttp.dungeon-items.swamp-palace.heart-container', 'zelda-alttp.dungeon-items.skull-woods.dungeon-map', 'zelda-alttp.dungeon-items.skull-woods.compass', 'zelda-alttp.dungeon-items.skull-woods.big-key', 'zelda-alttp.dungeon-items.skull-woods.heart-container', 'zelda-alttp.dungeon-items.gargoyles-domain.dungeon-map', 'zelda-alttp.dungeon-items.gargoyles-domain.compass', 'zelda-alttp.dungeon-items.gargoyles-domain.big-key', 'zelda-alttp.dungeon-items.gargoyles-domain.heart-container', 'zelda-alttp.dungeon-items.ice-palace.dungeon-map', 'zelda-alttp.dungeon-items.ice-palace.compass', 'zelda-alttp.dungeon-items.ice-palace.big-key', 'zelda-alttp.dungeon-items.ice-palace.heart-container', 'zelda-alttp.dungeon-items.misery-mire.dungeon-map', 'zelda-alttp.dungeon-items.misery-mire.compass', 'zelda-alttp.dungeon-items.misery-mire.big-key', 'zelda-alttp.dungeon-items.misery-mire.heart-container', 'zelda-alttp.dungeon-items.turtle-rock.dungeon-map', 'zelda-alttp.dungeon-items.turtle-rock.compass', 'zelda-alttp.dungeon-items.turtle-rock.big-key', 'zelda-alttp.dungeon-items.turtle-rock.heart-container', 'zelda-alttp.dungeon-items.ganons-tower.dungeon-map', 'zelda-alttp.dungeon-items.ganons-tower.compass', 'zelda-alttp.dungeon-items.ganons-tower.big-key', 'zelda-alttp.other.heart-pieces', 'zelda-alttp.other.double-magic-meter');
delete from checklist_sections
  where game_id = 'zelda-alttp' and id not in ('zelda-alttp.inventory', 'zelda-alttp.quest-status', 'zelda-alttp.equipment', 'zelda-alttp.dungeon-items', 'zelda-alttp.other');

commit;
