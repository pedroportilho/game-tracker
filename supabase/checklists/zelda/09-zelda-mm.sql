-- Checklist: Majora's Mask (zelda-mm)
-- Gerado por scripts/export-checklists.mjs (npm run checklists:export).
-- Pode rodar de novo no SQL Editor do Supabase: atualiza tudo e remove o que
-- saiu do arquivo. Depois, "Recarregar checklists" em Configurações.

begin;

insert into checklist_games (id, franchise_id, name, logo, sort, variant_of, variant_label) values
  ('zelda-mm', 'zelda', 'Majora''s Mask', '/checklists/zelda-mm/logo.png', 9, null, 'N64')
on conflict (id) do update set franchise_id = excluded.franchise_id, name = excluded.name, logo = excluded.logo, sort = excluded.sort, variant_of = excluded.variant_of, variant_label = excluded.variant_label;

insert into checklist_sections (id, game_id, name, layout, weight, sort) values
  ('zelda-mm.inventory', 'zelda-mm', 'Inventory', 'grid', 1, 1),
  ('zelda-mm.quest-status', 'zelda-mm', 'Quest Status', 'grid', 1, 2),
  ('zelda-mm.equipment', 'zelda-mm', 'Equipment', 'grid', 1, 3),
  ('zelda-mm.masks', 'zelda-mm', 'Masks', 'grid', 1, 4),
  ('zelda-mm.collection', 'zelda-mm', 'Collection', 'grid', 1, 5),
  ('zelda-mm.dungeon-items', 'zelda-mm', 'Dungeon Items', 'matrix', 1, 6),
  ('zelda-mm.other', 'zelda-mm', 'Other', 'grid', 1, 7)
on conflict (id) do update set game_id = excluded.game_id, name = excluded.name, layout = excluded.layout, weight = excluded.weight, sort = excluded.sort;

insert into checklist_items (id, section_id, label, group_label, kind, max_value, tiers, image, sort) values
  ('zelda-mm.inventory.bomb', 'zelda-mm.inventory', 'Bomb', null, 'tier', 3, array['Bomb Bag', 'Big Bomb Bag', 'Biggest Bomb Bag'], '/checklists/zelda-mm/bomb.png', 1),
  ('zelda-mm.inventory.bombchu', 'zelda-mm.inventory', 'Bombchu', null, 'check', 1, null, '/checklists/zelda-mm/bombchu.png', 2),
  ('zelda-mm.inventory.powder-keg', 'zelda-mm.inventory', 'Powder Keg', null, 'check', 1, null, '/checklists/zelda-mm/powder-keg.png', 3),
  ('zelda-mm.inventory.deku-nut', 'zelda-mm.inventory', 'Deku Nut', null, 'check', 1, null, '/checklists/zelda-mm/deku-nut.png', 4),
  ('zelda-mm.inventory.deku-stick', 'zelda-mm.inventory', 'Deku Stick', null, 'check', 1, null, '/checklists/zelda-mm/deku-stick.png', 5),
  ('zelda-mm.inventory.magic-beans', 'zelda-mm.inventory', 'Magic Beans', null, 'check', 1, null, '/checklists/zelda-mm/magic-beans.png', 6),
  ('zelda-mm.inventory.heros-bow', 'zelda-mm.inventory', 'Hero''s Bow', null, 'tier', 3, array['Quiver', 'Big Quiver', 'Biggest Quiver'], '/checklists/zelda-mm/heros-bow.png', 7),
  ('zelda-mm.inventory.fire-arrow', 'zelda-mm.inventory', 'Fire Arrow', null, 'check', 1, null, '/checklists/zelda-mm/fire-arrow.png', 8),
  ('zelda-mm.inventory.ice-arrow', 'zelda-mm.inventory', 'Ice Arrow', null, 'check', 1, null, '/checklists/zelda-mm/ice-arrow.png', 9),
  ('zelda-mm.inventory.light-arrow', 'zelda-mm.inventory', 'Light Arrow', null, 'check', 1, null, '/checklists/zelda-mm/light-arrow.png', 10),
  ('zelda-mm.inventory.hookshot', 'zelda-mm.inventory', 'Hookshot', null, 'check', 1, null, '/checklists/zelda-mm/hookshot.png', 11),
  ('zelda-mm.inventory.lens-of-truth', 'zelda-mm.inventory', 'Lens of Truth', null, 'check', 1, null, '/checklists/zelda-mm/lens-of-truth.png', 12),
  ('zelda-mm.inventory.bottle-1', 'zelda-mm.inventory', 'Bottle #1', null, 'check', 1, null, '/checklists/zelda-mm/bottle.png', 13),
  ('zelda-mm.inventory.bottle-2', 'zelda-mm.inventory', 'Bottle #2', null, 'check', 1, null, '/checklists/zelda-mm/bottle.png', 14),
  ('zelda-mm.inventory.bottle-3', 'zelda-mm.inventory', 'Bottle #3', null, 'check', 1, null, '/checklists/zelda-mm/bottle.png', 15),
  ('zelda-mm.inventory.bottle-4', 'zelda-mm.inventory', 'Bottle #4', null, 'check', 1, null, '/checklists/zelda-mm/bottle.png', 16),
  ('zelda-mm.inventory.bottle-5', 'zelda-mm.inventory', 'Bottle #5', null, 'check', 1, null, '/checklists/zelda-mm/bottle.png', 17),
  ('zelda-mm.inventory.bottle-6', 'zelda-mm.inventory', 'Bottle #6', null, 'check', 1, null, '/checklists/zelda-mm/bottle.png', 18),
  ('zelda-mm.inventory.pictograph-box', 'zelda-mm.inventory', 'Pictograph Box', null, 'check', 1, null, '/checklists/zelda-mm/pictograph-box.png', 19),
  ('zelda-mm.inventory.ocarina-of-time', 'zelda-mm.inventory', 'Ocarina of Time', null, 'check', 1, null, '/checklists/zelda-mm/ocarina-of-time.png', 20),
  ('zelda-mm.inventory.deku-pipes', 'zelda-mm.inventory', 'Deku Pipes', null, 'check', 1, null, '/checklists/zelda-mm/deku-pipes.png', 21),
  ('zelda-mm.inventory.goron-drums', 'zelda-mm.inventory', 'Goron Drums', null, 'check', 1, null, '/checklists/zelda-mm/goron-drums.png', 22),
  ('zelda-mm.inventory.zora-guitar', 'zelda-mm.inventory', 'Zora Guitar', null, 'check', 1, null, '/checklists/zelda-mm/zora-guitar.png', 23),
  ('zelda-mm.inventory.great-fairys-sword', 'zelda-mm.inventory', 'Great Fairy''s Sword', null, 'check', 1, null, '/checklists/zelda-mm/great-fairys-sword.png', 24),
  ('zelda-mm.quest-status.odolwas-remains', 'zelda-mm.quest-status', 'Odolwa''s Remains', null, 'check', 1, null, '/checklists/zelda-mm/odolwas-remains.png', 1),
  ('zelda-mm.quest-status.gohts-remains', 'zelda-mm.quest-status', 'Goht''s Remains', null, 'check', 1, null, '/checklists/zelda-mm/gohts-remains.png', 2),
  ('zelda-mm.quest-status.gyorgs-remains', 'zelda-mm.quest-status', 'Gyorg''s Remains', null, 'check', 1, null, '/checklists/zelda-mm/gyorgs-remains.png', 3),
  ('zelda-mm.quest-status.twinmolds-remains', 'zelda-mm.quest-status', 'Twinmold''s Remains', null, 'check', 1, null, '/checklists/zelda-mm/twinmolds-remains.png', 4),
  ('zelda-mm.equipment.sword', 'zelda-mm.equipment', 'Sword', null, 'tier', 2, array['Razor Sword', 'Gilded Sword'], '/checklists/zelda-mm/sword.png', 1),
  ('zelda-mm.equipment.mirror-shield', 'zelda-mm.equipment', 'Mirror Shield', null, 'check', 1, null, '/checklists/zelda-mm/mirror-shield.png', 2),
  ('zelda-mm.equipment.wallet', 'zelda-mm.equipment', 'Wallet', null, 'tier', 2, array['Adult Wallet', 'Giant Wallet'], '/checklists/zelda-mm/wallet.png', 3),
  ('zelda-mm.masks.deku-mask', 'zelda-mm.masks', 'Deku Mask', null, 'check', 1, null, '/checklists/zelda-mm/deku-mask.png', 1),
  ('zelda-mm.masks.great-fairys-mask', 'zelda-mm.masks', 'Great Fairy''s Mask', null, 'check', 1, null, '/checklists/zelda-mm/great-fairys-mask.png', 2),
  ('zelda-mm.masks.kafeis-mask', 'zelda-mm.masks', 'Kafei''s Mask', null, 'check', 1, null, '/checklists/zelda-mm/kafeis-mask.png', 3),
  ('zelda-mm.masks.bremen-mask', 'zelda-mm.masks', 'Bremen Mask', null, 'check', 1, null, '/checklists/zelda-mm/bremen-mask.png', 4),
  ('zelda-mm.masks.kamaros-mask', 'zelda-mm.masks', 'Kamaro''s Mask', null, 'check', 1, null, '/checklists/zelda-mm/kamaros-mask.png', 5),
  ('zelda-mm.masks.blast-mask', 'zelda-mm.masks', 'Blast Mask', null, 'check', 1, null, '/checklists/zelda-mm/blast-mask.png', 6),
  ('zelda-mm.masks.goron-mask', 'zelda-mm.masks', 'Goron Mask', null, 'check', 1, null, '/checklists/zelda-mm/goron-mask.png', 7),
  ('zelda-mm.masks.bunny-hood', 'zelda-mm.masks', 'Bunny Hood', null, 'check', 1, null, '/checklists/zelda-mm/bunny-hood.png', 8),
  ('zelda-mm.masks.keaton-mask', 'zelda-mm.masks', 'Keaton Mask', null, 'check', 1, null, '/checklists/zelda-mm/keaton-mask.png', 9),
  ('zelda-mm.masks.postmans-hat', 'zelda-mm.masks', 'Postman''s Hat', null, 'check', 1, null, '/checklists/zelda-mm/postmans-hat.png', 10),
  ('zelda-mm.masks.mask-of-truth', 'zelda-mm.masks', 'Mask of Truth', null, 'check', 1, null, '/checklists/zelda-mm/mask-of-truth.png', 11),
  ('zelda-mm.masks.mask-of-scents', 'zelda-mm.masks', 'Mask of Scents', null, 'check', 1, null, '/checklists/zelda-mm/mask-of-scents.png', 12),
  ('zelda-mm.masks.zora-mask', 'zelda-mm.masks', 'Zora Mask', null, 'check', 1, null, '/checklists/zelda-mm/zora-mask.png', 13),
  ('zelda-mm.masks.don-geros-mask', 'zelda-mm.masks', 'Don Gero''s Mask', null, 'check', 1, null, '/checklists/zelda-mm/don-geros-mask.png', 14),
  ('zelda-mm.masks.romanis-mask', 'zelda-mm.masks', 'Romani''s Mask', null, 'check', 1, null, '/checklists/zelda-mm/romanis-mask.png', 15),
  ('zelda-mm.masks.garos-mask', 'zelda-mm.masks', 'Garo''s Mask', null, 'check', 1, null, '/checklists/zelda-mm/garos-mask.png', 16),
  ('zelda-mm.masks.captains-hat', 'zelda-mm.masks', 'Captain''s Hat', null, 'check', 1, null, '/checklists/zelda-mm/captains-hat.png', 17),
  ('zelda-mm.masks.stone-mask', 'zelda-mm.masks', 'Stone Mask', null, 'check', 1, null, '/checklists/zelda-mm/stone-mask.png', 18),
  ('zelda-mm.masks.fierce-deitys-mask', 'zelda-mm.masks', 'Fierce Deity''s Mask', null, 'check', 1, null, '/checklists/zelda-mm/fierce-deitys-mask.png', 19),
  ('zelda-mm.masks.troupe-leaders-mask', 'zelda-mm.masks', 'Troupe Leader''s Mask', null, 'check', 1, null, '/checklists/zelda-mm/troupe-leaders-mask.png', 20),
  ('zelda-mm.masks.all-night-mask', 'zelda-mm.masks', 'All-Night Mask', null, 'check', 1, null, '/checklists/zelda-mm/all-night-mask.png', 21),
  ('zelda-mm.masks.gibdo-mask', 'zelda-mm.masks', 'Gibdo Mask', null, 'check', 1, null, '/checklists/zelda-mm/gibdo-mask.png', 22),
  ('zelda-mm.masks.couples-mask', 'zelda-mm.masks', 'Couple''s Mask', null, 'check', 1, null, '/checklists/zelda-mm/couples-mask.png', 23),
  ('zelda-mm.masks.giants-mask', 'zelda-mm.masks', 'Giant''s Mask', null, 'check', 1, null, '/checklists/zelda-mm/giants-mask.png', 24),
  ('zelda-mm.collection.heart-pieces', 'zelda-mm.collection', 'Heart Pieces', null, 'count', 52, null, '/checklists/zelda-mm/heart-pieces.png', 1),
  ('zelda-mm.dungeon-items.woodfall-temple.dungeon-map', 'zelda-mm.dungeon-items', 'Dungeon Map', 'Woodfall Temple', 'check', 1, null, '/checklists/zelda-mm/dungeon-map.png', 1),
  ('zelda-mm.dungeon-items.woodfall-temple.compass', 'zelda-mm.dungeon-items', 'Compass', 'Woodfall Temple', 'check', 1, null, '/checklists/zelda-mm/compass.png', 2),
  ('zelda-mm.dungeon-items.woodfall-temple.boss-key', 'zelda-mm.dungeon-items', 'Boss Key', 'Woodfall Temple', 'check', 1, null, '/checklists/zelda-mm/boss-key.png', 3),
  ('zelda-mm.dungeon-items.woodfall-temple.heart-container', 'zelda-mm.dungeon-items', 'Heart Container', 'Woodfall Temple', 'check', 1, null, '/checklists/zelda-mm/heart-container.png', 4),
  ('zelda-mm.dungeon-items.snowhead-temple.dungeon-map', 'zelda-mm.dungeon-items', 'Dungeon Map', 'Snowhead Temple', 'check', 1, null, '/checklists/zelda-mm/dungeon-map.png', 5),
  ('zelda-mm.dungeon-items.snowhead-temple.compass', 'zelda-mm.dungeon-items', 'Compass', 'Snowhead Temple', 'check', 1, null, '/checklists/zelda-mm/compass.png', 6),
  ('zelda-mm.dungeon-items.snowhead-temple.boss-key', 'zelda-mm.dungeon-items', 'Boss Key', 'Snowhead Temple', 'check', 1, null, '/checklists/zelda-mm/boss-key.png', 7),
  ('zelda-mm.dungeon-items.snowhead-temple.heart-container', 'zelda-mm.dungeon-items', 'Heart Container', 'Snowhead Temple', 'check', 1, null, '/checklists/zelda-mm/heart-container.png', 8),
  ('zelda-mm.dungeon-items.great-bay-temple.dungeon-map', 'zelda-mm.dungeon-items', 'Dungeon Map', 'Great Bay Temple', 'check', 1, null, '/checklists/zelda-mm/dungeon-map.png', 9),
  ('zelda-mm.dungeon-items.great-bay-temple.compass', 'zelda-mm.dungeon-items', 'Compass', 'Great Bay Temple', 'check', 1, null, '/checklists/zelda-mm/compass.png', 10),
  ('zelda-mm.dungeon-items.great-bay-temple.boss-key', 'zelda-mm.dungeon-items', 'Boss Key', 'Great Bay Temple', 'check', 1, null, '/checklists/zelda-mm/boss-key.png', 11),
  ('zelda-mm.dungeon-items.great-bay-temple.heart-container', 'zelda-mm.dungeon-items', 'Heart Container', 'Great Bay Temple', 'check', 1, null, '/checklists/zelda-mm/heart-container.png', 12),
  ('zelda-mm.dungeon-items.stone-tower-temple.dungeon-map', 'zelda-mm.dungeon-items', 'Dungeon Map', 'Stone Tower Temple', 'check', 1, null, '/checklists/zelda-mm/dungeon-map.png', 13),
  ('zelda-mm.dungeon-items.stone-tower-temple.compass', 'zelda-mm.dungeon-items', 'Compass', 'Stone Tower Temple', 'check', 1, null, '/checklists/zelda-mm/compass.png', 14),
  ('zelda-mm.dungeon-items.stone-tower-temple.boss-key', 'zelda-mm.dungeon-items', 'Boss Key', 'Stone Tower Temple', 'check', 1, null, '/checklists/zelda-mm/boss-key.png', 15),
  ('zelda-mm.dungeon-items.stone-tower-temple.heart-container', 'zelda-mm.dungeon-items', 'Heart Container', 'Stone Tower Temple', 'check', 1, null, '/checklists/zelda-mm/heart-container.png', 16),
  ('zelda-mm.other.learn-all-10-songs', 'zelda-mm.other', 'Learn all 10 songs', null, 'check', 1, null, '/checklists/zelda-mm/learn-all-10-songs.png', 1),
  ('zelda-mm.other.complete-the-bombers-notebook', 'zelda-mm.other', 'Complete the Bombers'' Notebook', null, 'check', 1, null, '/checklists/zelda-mm/complete-the-bombers-notebook.png', 2),
  ('zelda-mm.other.buy-all-maps-from-tingle', 'zelda-mm.other', 'Buy all maps from Tingle', null, 'check', 1, null, '/checklists/zelda-mm/buy-all-maps-from-tingle.png', 3),
  ('zelda-mm.other.activate-all-10-owl-statues', 'zelda-mm.other', 'Activate all 10 Owl Statues', null, 'check', 1, null, '/checklists/zelda-mm/activate-all-10-owl-statues.png', 4),
  ('zelda-mm.other.magic-power', 'zelda-mm.other', 'Magic Power', null, 'check', 1, null, '/checklists/zelda-mm/magic-power.png', 5),
  ('zelda-mm.other.super-spin-attack', 'zelda-mm.other', 'Super Spin Attack', null, 'check', 1, null, '/checklists/zelda-mm/super-spin-attack.png', 6),
  ('zelda-mm.other.doubled-magic-meter', 'zelda-mm.other', 'Doubled Magic Meter', null, 'check', 1, null, '/checklists/zelda-mm/magic-power.png', 7),
  ('zelda-mm.other.enhanced-defense', 'zelda-mm.other', 'Enhanced Defense', null, 'check', 1, null, '/checklists/zelda-mm/enhanced-defense.png', 8)
on conflict (id) do update set section_id = excluded.section_id, label = excluded.label, group_label = excluded.group_label, kind = excluded.kind, max_value = excluded.max_value, tiers = excluded.tiers, image = excluded.image, sort = excluded.sort;

-- Remove do banco o que não está mais neste arquivo
delete from checklist_items i using checklist_sections s
  where i.section_id = s.id and s.game_id = 'zelda-mm'
    and i.id not in ('zelda-mm.inventory.bomb', 'zelda-mm.inventory.bombchu', 'zelda-mm.inventory.powder-keg', 'zelda-mm.inventory.deku-nut', 'zelda-mm.inventory.deku-stick', 'zelda-mm.inventory.magic-beans', 'zelda-mm.inventory.heros-bow', 'zelda-mm.inventory.fire-arrow', 'zelda-mm.inventory.ice-arrow', 'zelda-mm.inventory.light-arrow', 'zelda-mm.inventory.hookshot', 'zelda-mm.inventory.lens-of-truth', 'zelda-mm.inventory.bottle-1', 'zelda-mm.inventory.bottle-2', 'zelda-mm.inventory.bottle-3', 'zelda-mm.inventory.bottle-4', 'zelda-mm.inventory.bottle-5', 'zelda-mm.inventory.bottle-6', 'zelda-mm.inventory.pictograph-box', 'zelda-mm.inventory.ocarina-of-time', 'zelda-mm.inventory.deku-pipes', 'zelda-mm.inventory.goron-drums', 'zelda-mm.inventory.zora-guitar', 'zelda-mm.inventory.great-fairys-sword', 'zelda-mm.quest-status.odolwas-remains', 'zelda-mm.quest-status.gohts-remains', 'zelda-mm.quest-status.gyorgs-remains', 'zelda-mm.quest-status.twinmolds-remains', 'zelda-mm.equipment.sword', 'zelda-mm.equipment.mirror-shield', 'zelda-mm.equipment.wallet', 'zelda-mm.masks.deku-mask', 'zelda-mm.masks.great-fairys-mask', 'zelda-mm.masks.kafeis-mask', 'zelda-mm.masks.bremen-mask', 'zelda-mm.masks.kamaros-mask', 'zelda-mm.masks.blast-mask', 'zelda-mm.masks.goron-mask', 'zelda-mm.masks.bunny-hood', 'zelda-mm.masks.keaton-mask', 'zelda-mm.masks.postmans-hat', 'zelda-mm.masks.mask-of-truth', 'zelda-mm.masks.mask-of-scents', 'zelda-mm.masks.zora-mask', 'zelda-mm.masks.don-geros-mask', 'zelda-mm.masks.romanis-mask', 'zelda-mm.masks.garos-mask', 'zelda-mm.masks.captains-hat', 'zelda-mm.masks.stone-mask', 'zelda-mm.masks.fierce-deitys-mask', 'zelda-mm.masks.troupe-leaders-mask', 'zelda-mm.masks.all-night-mask', 'zelda-mm.masks.gibdo-mask', 'zelda-mm.masks.couples-mask', 'zelda-mm.masks.giants-mask', 'zelda-mm.collection.heart-pieces', 'zelda-mm.dungeon-items.woodfall-temple.dungeon-map', 'zelda-mm.dungeon-items.woodfall-temple.compass', 'zelda-mm.dungeon-items.woodfall-temple.boss-key', 'zelda-mm.dungeon-items.woodfall-temple.heart-container', 'zelda-mm.dungeon-items.snowhead-temple.dungeon-map', 'zelda-mm.dungeon-items.snowhead-temple.compass', 'zelda-mm.dungeon-items.snowhead-temple.boss-key', 'zelda-mm.dungeon-items.snowhead-temple.heart-container', 'zelda-mm.dungeon-items.great-bay-temple.dungeon-map', 'zelda-mm.dungeon-items.great-bay-temple.compass', 'zelda-mm.dungeon-items.great-bay-temple.boss-key', 'zelda-mm.dungeon-items.great-bay-temple.heart-container', 'zelda-mm.dungeon-items.stone-tower-temple.dungeon-map', 'zelda-mm.dungeon-items.stone-tower-temple.compass', 'zelda-mm.dungeon-items.stone-tower-temple.boss-key', 'zelda-mm.dungeon-items.stone-tower-temple.heart-container', 'zelda-mm.other.learn-all-10-songs', 'zelda-mm.other.complete-the-bombers-notebook', 'zelda-mm.other.buy-all-maps-from-tingle', 'zelda-mm.other.activate-all-10-owl-statues', 'zelda-mm.other.magic-power', 'zelda-mm.other.super-spin-attack', 'zelda-mm.other.doubled-magic-meter', 'zelda-mm.other.enhanced-defense');
delete from checklist_sections
  where game_id = 'zelda-mm' and id not in ('zelda-mm.inventory', 'zelda-mm.quest-status', 'zelda-mm.equipment', 'zelda-mm.masks', 'zelda-mm.collection', 'zelda-mm.dungeon-items', 'zelda-mm.other');

commit;
