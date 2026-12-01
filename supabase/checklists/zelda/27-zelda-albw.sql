-- Checklist: The Legend of Zelda: A Link Between Worlds (zelda-albw)
-- Gerado por scripts/export-checklists.mjs (npm run checklists:export).
-- Pode rodar de novo no SQL Editor do Supabase: atualiza tudo e remove o que
-- saiu do arquivo. Depois, "Recarregar checklists" em Configurações.

begin;

insert into checklist_games (id, franchise_id, name, logo, sort, variant_of, variant_label) values
  ('zelda-albw', 'zelda', 'The Legend of Zelda: A Link Between Worlds', '/checklists/zelda-albw/logo.png', 27, null, null)
on conflict (id) do update set franchise_id = excluded.franchise_id, name = excluded.name, logo = excluded.logo, sort = excluded.sort, variant_of = excluded.variant_of, variant_label = excluded.variant_label;

insert into checklist_sections (id, game_id, name, layout, weight, sort) values
  ('zelda-albw.inventory', 'zelda-albw', 'Inventory', 'grid', 1, 1),
  ('zelda-albw.quest-status', 'zelda-albw', 'Quest Status', 'grid', 1, 2),
  ('zelda-albw.equipment', 'zelda-albw', 'Equipment', 'grid', 1, 3),
  ('zelda-albw.collection', 'zelda-albw', 'Collection', 'grid', 1, 4),
  ('zelda-albw.dungeon-items', 'zelda-albw', 'Dungeon Items', 'matrix', 1, 5),
  ('zelda-albw.other', 'zelda-albw', 'Other', 'grid', 1, 6)
on conflict (id) do update set game_id = excluded.game_id, name = excluded.name, layout = excluded.layout, weight = excluded.weight, sort = excluded.sort;

insert into checklist_items (id, section_id, label, group_label, kind, max_value, tiers, image, sort) values
  ('zelda-albw.inventory.bombs', 'zelda-albw.inventory', 'Bombs', null, 'tier', 3, array['Borrowed', 'Owned', 'Upgraded'], '/checklists/zelda-albw/bombs.png', 1),
  ('zelda-albw.inventory.hookshot', 'zelda-albw.inventory', 'Hookshot', null, 'tier', 3, array['Borrowed', 'Owned', 'Upgraded'], '/checklists/zelda-albw/hookshot.png', 2),
  ('zelda-albw.inventory.boomerang', 'zelda-albw.inventory', 'Boomerang', null, 'tier', 3, array['Borrowed', 'Owned', 'Upgraded'], '/checklists/zelda-albw/boomerang.png', 3),
  ('zelda-albw.inventory.bow', 'zelda-albw.inventory', 'Bow', null, 'tier', 3, array['Borrowed', 'Owned', 'Upgraded'], '/checklists/zelda-albw/bow.png', 4),
  ('zelda-albw.inventory.bow-of-light', 'zelda-albw.inventory', 'Bow of Light', null, 'check', 1, null, '/checklists/zelda-albw/bow-of-light.png', 5),
  ('zelda-albw.inventory.fire-rod', 'zelda-albw.inventory', 'Fire Rod', null, 'tier', 3, array['Borrowed', 'Owned', 'Upgraded'], '/checklists/zelda-albw/fire-rod.png', 6),
  ('zelda-albw.inventory.ice-rod', 'zelda-albw.inventory', 'Ice Rod', null, 'tier', 3, array['Borrowed', 'Owned', 'Upgraded'], '/checklists/zelda-albw/ice-rod.png', 7),
  ('zelda-albw.inventory.sand-rod', 'zelda-albw.inventory', 'Sand Rod', null, 'tier', 3, array['Borrowed', 'Owned', 'Upgraded'], '/checklists/zelda-albw/sand-rod.png', 8),
  ('zelda-albw.inventory.tornado-rod', 'zelda-albw.inventory', 'Tornado Rod', null, 'tier', 3, array['Borrowed', 'Owned', 'Upgraded'], '/checklists/zelda-albw/tornado-rod.png', 9),
  ('zelda-albw.inventory.hammer', 'zelda-albw.inventory', 'Hammer', null, 'tier', 3, array['Borrowed', 'Owned', 'Upgraded'], '/checklists/zelda-albw/hammer.png', 10),
  ('zelda-albw.inventory.hint-glasses', 'zelda-albw.inventory', 'Hint Glasses', null, 'check', 1, null, '/checklists/zelda-albw/hint-glasses.png', 11),
  ('zelda-albw.inventory.net', 'zelda-albw.inventory', 'Net', null, 'tier', 2, array['Net', 'Super Net'], '/checklists/zelda-albw/net.png', 12),
  ('zelda-albw.inventory.lamp', 'zelda-albw.inventory', 'Lamp', null, 'tier', 2, array['Lamp', 'Super Lamp'], '/checklists/zelda-albw/lamp.png', 13),
  ('zelda-albw.inventory.foul-fruit', 'zelda-albw.inventory', 'Foul Fruit', null, 'check', 1, null, '/checklists/zelda-albw/foul-fruit.png', 14),
  ('zelda-albw.inventory.scoot-fruit', 'zelda-albw.inventory', 'Scoot Fruit', null, 'check', 1, null, '/checklists/zelda-albw/scoot-fruit.png', 15),
  ('zelda-albw.inventory.bottle-1', 'zelda-albw.inventory', 'Bottle #1', null, 'check', 1, null, '/checklists/zelda-albw/bottle.png', 16),
  ('zelda-albw.inventory.bottle-2', 'zelda-albw.inventory', 'Bottle #2', null, 'check', 1, null, '/checklists/zelda-albw/bottle.png', 17),
  ('zelda-albw.inventory.bottle-3', 'zelda-albw.inventory', 'Bottle #3', null, 'check', 1, null, '/checklists/zelda-albw/bottle.png', 18),
  ('zelda-albw.inventory.bottle-4', 'zelda-albw.inventory', 'Bottle #4', null, 'check', 1, null, '/checklists/zelda-albw/bottle.png', 19),
  ('zelda-albw.inventory.bottle-5', 'zelda-albw.inventory', 'Bottle #5', null, 'check', 1, null, '/checklists/zelda-albw/bottle.png', 20),
  ('zelda-albw.quest-status.seres', 'zelda-albw.quest-status', 'Seres', null, 'check', 1, null, '/checklists/zelda-albw/seres.png', 1),
  ('zelda-albw.quest-status.oren', 'zelda-albw.quest-status', 'Oren', null, 'check', 1, null, '/checklists/zelda-albw/oren.png', 2),
  ('zelda-albw.quest-status.osfala', 'zelda-albw.quest-status', 'Osfala', null, 'check', 1, null, '/checklists/zelda-albw/osfala.png', 3),
  ('zelda-albw.quest-status.gulley', 'zelda-albw.quest-status', 'Gulley', null, 'check', 1, null, '/checklists/zelda-albw/gulley.png', 4),
  ('zelda-albw.quest-status.rosso', 'zelda-albw.quest-status', 'Rosso', null, 'check', 1, null, '/checklists/zelda-albw/rosso.png', 5),
  ('zelda-albw.quest-status.irene', 'zelda-albw.quest-status', 'Irene', null, 'check', 1, null, '/checklists/zelda-albw/irene.png', 6),
  ('zelda-albw.quest-status.impa', 'zelda-albw.quest-status', 'Impa', null, 'check', 1, null, '/checklists/zelda-albw/impa.png', 7),
  ('zelda-albw.quest-status.pendant-of-courage', 'zelda-albw.quest-status', 'Pendant of Courage', null, 'check', 1, null, '/checklists/zelda-albw/pendant-of-courage.png', 8),
  ('zelda-albw.quest-status.pendant-of-power', 'zelda-albw.quest-status', 'Pendant of Power', null, 'check', 1, null, '/checklists/zelda-albw/pendant-of-power.png', 9),
  ('zelda-albw.quest-status.pendant-of-wisdom', 'zelda-albw.quest-status', 'Pendant of Wisdom', null, 'check', 1, null, '/checklists/zelda-albw/pendant-of-wisdom.png', 10),
  ('zelda-albw.equipment.sword', 'zelda-albw.equipment', 'Sword', null, 'tier', 4, array['Forgotten Sword', 'Master Sword', 'Master Sword Lv.2', 'Master Sword Lv.3'], '/checklists/zelda-albw/sword.png', 1),
  ('zelda-albw.equipment.blue-red-mail', 'zelda-albw.equipment', 'Blue / Red Mail', null, 'check', 1, null, '/checklists/zelda-albw/blue-red-mail.png', 2),
  ('zelda-albw.equipment.shield', 'zelda-albw.equipment', 'Shield', null, 'tier', 2, array['Shield', 'Hylian Shield'], '/checklists/zelda-albw/shield.png', 3),
  ('zelda-albw.equipment.bracelet', 'zelda-albw.equipment', 'Bracelet', null, 'tier', 2, array['Power Glove', 'Titan''s Mitt'], '/checklists/zelda-albw/bracelet.png', 4),
  ('zelda-albw.equipment.ravios-bracelet', 'zelda-albw.equipment', 'Ravio''s Bracelet', null, 'check', 1, null, '/checklists/zelda-albw/ravios-bracelet.png', 5),
  ('zelda-albw.equipment.pegasus-boots', 'zelda-albw.equipment', 'Pegasus Boots', null, 'check', 1, null, '/checklists/zelda-albw/pegasus-boots.png', 6),
  ('zelda-albw.equipment.zoras-flippers', 'zelda-albw.equipment', 'Zora''s Flippers', null, 'check', 1, null, '/checklists/zelda-albw/zoras-flippers.png', 7),
  ('zelda-albw.equipment.bee-badge', 'zelda-albw.equipment', 'Bee Badge', null, 'check', 1, null, '/checklists/zelda-albw/bee-badge.png', 8),
  ('zelda-albw.equipment.stamina-scroll', 'zelda-albw.equipment', 'Stamina Scroll', null, 'check', 1, null, '/checklists/zelda-albw/stamina-scroll.png', 9),
  ('zelda-albw.collection.heart-pieces', 'zelda-albw.collection', 'Heart Pieces', null, 'count', 28, null, '/checklists/zelda-albw/heart-pieces.png', 1),
  ('zelda-albw.collection.maiamai', 'zelda-albw.collection', 'Maiamai', null, 'count', 100, null, '/checklists/zelda-albw/maiamai.png', 2),
  ('zelda-albw.dungeon-items.eastern-palace.compass', 'zelda-albw.dungeon-items', 'Compass', 'Eastern Palace', 'check', 1, null, '/checklists/zelda-albw/compass.png', 1),
  ('zelda-albw.dungeon-items.eastern-palace.big-key', 'zelda-albw.dungeon-items', 'Big Key', 'Eastern Palace', 'check', 1, null, '/checklists/zelda-albw/big-key.png', 2),
  ('zelda-albw.dungeon-items.eastern-palace.heart-container', 'zelda-albw.dungeon-items', 'Heart Container', 'Eastern Palace', 'check', 1, null, '/checklists/zelda-albw/heart-container.png', 3),
  ('zelda-albw.dungeon-items.tower-of-hera.compass', 'zelda-albw.dungeon-items', 'Compass', 'Tower of Hera', 'check', 1, null, '/checklists/zelda-albw/compass.png', 4),
  ('zelda-albw.dungeon-items.tower-of-hera.big-key', 'zelda-albw.dungeon-items', 'Big Key', 'Tower of Hera', 'check', 1, null, '/checklists/zelda-albw/big-key.png', 5),
  ('zelda-albw.dungeon-items.tower-of-hera.heart-container', 'zelda-albw.dungeon-items', 'Heart Container', 'Tower of Hera', 'check', 1, null, '/checklists/zelda-albw/heart-container.png', 6),
  ('zelda-albw.dungeon-items.house-of-gales.compass', 'zelda-albw.dungeon-items', 'Compass', 'House of Gales', 'check', 1, null, '/checklists/zelda-albw/compass.png', 7),
  ('zelda-albw.dungeon-items.house-of-gales.big-key', 'zelda-albw.dungeon-items', 'Big Key', 'House of Gales', 'check', 1, null, '/checklists/zelda-albw/big-key.png', 8),
  ('zelda-albw.dungeon-items.house-of-gales.heart-container', 'zelda-albw.dungeon-items', 'Heart Container', 'House of Gales', 'check', 1, null, '/checklists/zelda-albw/heart-container.png', 9),
  ('zelda-albw.dungeon-items.hyrule-castle.big-key', 'zelda-albw.dungeon-items', 'Big Key', 'Hyrule Castle', 'check', 1, null, '/checklists/zelda-albw/big-key.png', 10),
  ('zelda-albw.dungeon-items.thieves-hideout.compass', 'zelda-albw.dungeon-items', 'Compass', 'Thieves'' Hideout', 'check', 1, null, '/checklists/zelda-albw/compass.png', 11),
  ('zelda-albw.dungeon-items.thieves-hideout.big-key', 'zelda-albw.dungeon-items', 'Big Key', 'Thieves'' Hideout', 'check', 1, null, '/checklists/zelda-albw/big-key.png', 12),
  ('zelda-albw.dungeon-items.thieves-hideout.heart-container', 'zelda-albw.dungeon-items', 'Heart Container', 'Thieves'' Hideout', 'check', 1, null, '/checklists/zelda-albw/heart-container.png', 13),
  ('zelda-albw.dungeon-items.desert-palace.compass', 'zelda-albw.dungeon-items', 'Compass', 'Desert Palace', 'check', 1, null, '/checklists/zelda-albw/compass.png', 14),
  ('zelda-albw.dungeon-items.desert-palace.big-key', 'zelda-albw.dungeon-items', 'Big Key', 'Desert Palace', 'check', 1, null, '/checklists/zelda-albw/big-key.png', 15),
  ('zelda-albw.dungeon-items.desert-palace.heart-container', 'zelda-albw.dungeon-items', 'Heart Container', 'Desert Palace', 'check', 1, null, '/checklists/zelda-albw/heart-container.png', 16),
  ('zelda-albw.dungeon-items.dark-palace.compass', 'zelda-albw.dungeon-items', 'Compass', 'Dark Palace', 'check', 1, null, '/checklists/zelda-albw/compass.png', 17),
  ('zelda-albw.dungeon-items.dark-palace.big-key', 'zelda-albw.dungeon-items', 'Big Key', 'Dark Palace', 'check', 1, null, '/checklists/zelda-albw/big-key.png', 18),
  ('zelda-albw.dungeon-items.dark-palace.heart-container', 'zelda-albw.dungeon-items', 'Heart Container', 'Dark Palace', 'check', 1, null, '/checklists/zelda-albw/heart-container.png', 19),
  ('zelda-albw.dungeon-items.swamp-palace.compass', 'zelda-albw.dungeon-items', 'Compass', 'Swamp Palace', 'check', 1, null, '/checklists/zelda-albw/compass.png', 20),
  ('zelda-albw.dungeon-items.swamp-palace.big-key', 'zelda-albw.dungeon-items', 'Big Key', 'Swamp Palace', 'check', 1, null, '/checklists/zelda-albw/big-key.png', 21),
  ('zelda-albw.dungeon-items.swamp-palace.heart-container', 'zelda-albw.dungeon-items', 'Heart Container', 'Swamp Palace', 'check', 1, null, '/checklists/zelda-albw/heart-container.png', 22),
  ('zelda-albw.dungeon-items.skull-woods.compass', 'zelda-albw.dungeon-items', 'Compass', 'Skull Woods', 'check', 1, null, '/checklists/zelda-albw/compass.png', 23),
  ('zelda-albw.dungeon-items.skull-woods.big-key', 'zelda-albw.dungeon-items', 'Big Key', 'Skull Woods', 'check', 1, null, '/checklists/zelda-albw/big-key.png', 24),
  ('zelda-albw.dungeon-items.skull-woods.heart-container', 'zelda-albw.dungeon-items', 'Heart Container', 'Skull Woods', 'check', 1, null, '/checklists/zelda-albw/heart-container.png', 25),
  ('zelda-albw.dungeon-items.turtle-rock.compass', 'zelda-albw.dungeon-items', 'Compass', 'Turtle Rock', 'check', 1, null, '/checklists/zelda-albw/compass.png', 26),
  ('zelda-albw.dungeon-items.turtle-rock.big-key', 'zelda-albw.dungeon-items', 'Big Key', 'Turtle Rock', 'check', 1, null, '/checklists/zelda-albw/big-key.png', 27),
  ('zelda-albw.dungeon-items.turtle-rock.heart-container', 'zelda-albw.dungeon-items', 'Heart Container', 'Turtle Rock', 'check', 1, null, '/checklists/zelda-albw/heart-container.png', 28),
  ('zelda-albw.dungeon-items.ice-ruins.compass', 'zelda-albw.dungeon-items', 'Compass', 'Ice Ruins', 'check', 1, null, '/checklists/zelda-albw/compass.png', 29),
  ('zelda-albw.dungeon-items.ice-ruins.big-key', 'zelda-albw.dungeon-items', 'Big Key', 'Ice Ruins', 'check', 1, null, '/checklists/zelda-albw/big-key.png', 30),
  ('zelda-albw.dungeon-items.ice-ruins.heart-container', 'zelda-albw.dungeon-items', 'Heart Container', 'Ice Ruins', 'check', 1, null, '/checklists/zelda-albw/heart-container.png', 31),
  ('zelda-albw.other.learn-the-great-spin', 'zelda-albw.other', 'Learn the Great Spin', null, 'check', 1, null, '/checklists/zelda-albw/learn-the-great-spin.png', 1),
  ('zelda-albw.other.complete-the-runaway-item-seller-side-quest', 'zelda-albw.other', 'Complete the Runaway Item Seller Side Quest', null, 'check', 1, null, '/checklists/zelda-albw/complete-the-runaway-item-seller-side-quest.png', 2),
  ('zelda-albw.other.get-20-streetpass-apples', 'zelda-albw.other', 'Get 20 Streetpass Apples', null, 'check', 1, null, '/checklists/zelda-albw/get-20-streetpass-apples.png', 3),
  ('zelda-albw.other.defeat-gramps', 'zelda-albw.other', 'Defeat Gramps', null, 'check', 1, null, '/checklists/zelda-albw/defeat-gramps.png', 4),
  ('zelda-albw.other.find-all-28-fissures', 'zelda-albw.other', 'Find all 28 Fissures', null, 'check', 1, null, '/checklists/zelda-albw/find-all-28-fissures.png', 5),
  ('zelda-albw.other.activate-all-22-weather-vanes', 'zelda-albw.other', 'Activate all 22 Weather Vanes', null, 'check', 1, null, '/checklists/zelda-albw/activate-all-22-weather-vanes.png', 6),
  ('zelda-albw.other.get-999-99-seconds-on-cucco-ranch', 'zelda-albw.other', 'Get 999.99 seconds on Cucco Ranch', null, 'check', 1, null, '/checklists/zelda-albw/get-999-99-seconds-on-cucco-ranch.png', 7),
  ('zelda-albw.other.complete-hero-mode', 'zelda-albw.other', 'Complete Hero Mode', null, 'check', 1, null, '/checklists/zelda-albw/complete-hero-mode.png', 8)
on conflict (id) do update set section_id = excluded.section_id, label = excluded.label, group_label = excluded.group_label, kind = excluded.kind, max_value = excluded.max_value, tiers = excluded.tiers, image = excluded.image, sort = excluded.sort;

-- Remove do banco o que não está mais neste arquivo
delete from checklist_items i using checklist_sections s
  where i.section_id = s.id and s.game_id = 'zelda-albw'
    and i.id not in ('zelda-albw.inventory.bombs', 'zelda-albw.inventory.hookshot', 'zelda-albw.inventory.boomerang', 'zelda-albw.inventory.bow', 'zelda-albw.inventory.bow-of-light', 'zelda-albw.inventory.fire-rod', 'zelda-albw.inventory.ice-rod', 'zelda-albw.inventory.sand-rod', 'zelda-albw.inventory.tornado-rod', 'zelda-albw.inventory.hammer', 'zelda-albw.inventory.hint-glasses', 'zelda-albw.inventory.net', 'zelda-albw.inventory.lamp', 'zelda-albw.inventory.foul-fruit', 'zelda-albw.inventory.scoot-fruit', 'zelda-albw.inventory.bottle-1', 'zelda-albw.inventory.bottle-2', 'zelda-albw.inventory.bottle-3', 'zelda-albw.inventory.bottle-4', 'zelda-albw.inventory.bottle-5', 'zelda-albw.quest-status.seres', 'zelda-albw.quest-status.oren', 'zelda-albw.quest-status.osfala', 'zelda-albw.quest-status.gulley', 'zelda-albw.quest-status.rosso', 'zelda-albw.quest-status.irene', 'zelda-albw.quest-status.impa', 'zelda-albw.quest-status.pendant-of-courage', 'zelda-albw.quest-status.pendant-of-power', 'zelda-albw.quest-status.pendant-of-wisdom', 'zelda-albw.equipment.sword', 'zelda-albw.equipment.blue-red-mail', 'zelda-albw.equipment.shield', 'zelda-albw.equipment.bracelet', 'zelda-albw.equipment.ravios-bracelet', 'zelda-albw.equipment.pegasus-boots', 'zelda-albw.equipment.zoras-flippers', 'zelda-albw.equipment.bee-badge', 'zelda-albw.equipment.stamina-scroll', 'zelda-albw.collection.heart-pieces', 'zelda-albw.collection.maiamai', 'zelda-albw.dungeon-items.eastern-palace.compass', 'zelda-albw.dungeon-items.eastern-palace.big-key', 'zelda-albw.dungeon-items.eastern-palace.heart-container', 'zelda-albw.dungeon-items.tower-of-hera.compass', 'zelda-albw.dungeon-items.tower-of-hera.big-key', 'zelda-albw.dungeon-items.tower-of-hera.heart-container', 'zelda-albw.dungeon-items.house-of-gales.compass', 'zelda-albw.dungeon-items.house-of-gales.big-key', 'zelda-albw.dungeon-items.house-of-gales.heart-container', 'zelda-albw.dungeon-items.hyrule-castle.big-key', 'zelda-albw.dungeon-items.thieves-hideout.compass', 'zelda-albw.dungeon-items.thieves-hideout.big-key', 'zelda-albw.dungeon-items.thieves-hideout.heart-container', 'zelda-albw.dungeon-items.desert-palace.compass', 'zelda-albw.dungeon-items.desert-palace.big-key', 'zelda-albw.dungeon-items.desert-palace.heart-container', 'zelda-albw.dungeon-items.dark-palace.compass', 'zelda-albw.dungeon-items.dark-palace.big-key', 'zelda-albw.dungeon-items.dark-palace.heart-container', 'zelda-albw.dungeon-items.swamp-palace.compass', 'zelda-albw.dungeon-items.swamp-palace.big-key', 'zelda-albw.dungeon-items.swamp-palace.heart-container', 'zelda-albw.dungeon-items.skull-woods.compass', 'zelda-albw.dungeon-items.skull-woods.big-key', 'zelda-albw.dungeon-items.skull-woods.heart-container', 'zelda-albw.dungeon-items.turtle-rock.compass', 'zelda-albw.dungeon-items.turtle-rock.big-key', 'zelda-albw.dungeon-items.turtle-rock.heart-container', 'zelda-albw.dungeon-items.ice-ruins.compass', 'zelda-albw.dungeon-items.ice-ruins.big-key', 'zelda-albw.dungeon-items.ice-ruins.heart-container', 'zelda-albw.other.learn-the-great-spin', 'zelda-albw.other.complete-the-runaway-item-seller-side-quest', 'zelda-albw.other.get-20-streetpass-apples', 'zelda-albw.other.defeat-gramps', 'zelda-albw.other.find-all-28-fissures', 'zelda-albw.other.activate-all-22-weather-vanes', 'zelda-albw.other.get-999-99-seconds-on-cucco-ranch', 'zelda-albw.other.complete-hero-mode');
delete from checklist_sections
  where game_id = 'zelda-albw' and id not in ('zelda-albw.inventory', 'zelda-albw.quest-status', 'zelda-albw.equipment', 'zelda-albw.collection', 'zelda-albw.dungeon-items', 'zelda-albw.other');

commit;
