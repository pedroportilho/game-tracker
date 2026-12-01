-- Checklist: The Legend of Zelda (zelda-1)
-- Gerado por scripts/export-checklists.mjs (npm run checklists:export).
-- Pode rodar de novo no SQL Editor do Supabase: atualiza tudo e remove o que
-- saiu do arquivo. Depois, "Recarregar checklists" em Configurações.

begin;

insert into checklist_games (id, franchise_id, name, logo, sort, variant_of, variant_label) values
  ('zelda-1', 'zelda', 'The Legend of Zelda', '/checklists/zelda-1/logo.png', 1, null, null)
on conflict (id) do update set franchise_id = excluded.franchise_id, name = excluded.name, logo = excluded.logo, sort = excluded.sort, variant_of = excluded.variant_of, variant_label = excluded.variant_label;

insert into checklist_sections (id, game_id, name, layout, weight, sort) values
  ('zelda-1.inventory', 'zelda-1', 'Inventory', 'grid', 1, 1),
  ('zelda-1.equipment', 'zelda-1', 'Equipment', 'grid', 1, 2),
  ('zelda-1.dungeon-items', 'zelda-1', 'Dungeon Items', 'matrix', 1, 3),
  ('zelda-1.other', 'zelda-1', 'Other', 'grid', 1, 4)
on conflict (id) do update set game_id = excluded.game_id, name = excluded.name, layout = excluded.layout, weight = excluded.weight, sort = excluded.sort;

insert into checklist_items (id, section_id, label, group_label, kind, max_value, tiers, image, sort) values
  ('zelda-1.inventory.boomerang', 'zelda-1.inventory', 'Boomerang', null, 'tier', 2, array['Boomerang', 'Magical Boomerang'], '/checklists/zelda-1/boomerang.png', 1),
  ('zelda-1.inventory.bombs', 'zelda-1.inventory', 'Bombs', null, 'tier', 3, array['Bombs x8', 'Bombs x12', 'Bombs x16'], '/checklists/zelda-1/bombs.png', 2),
  ('zelda-1.inventory.bow', 'zelda-1.inventory', 'Bow', null, 'tier', 2, array['Bow', 'Bow w/Silver Arrows'], '/checklists/zelda-1/bow.png', 3),
  ('zelda-1.inventory.candle', 'zelda-1.inventory', 'Candle', null, 'tier', 2, array['Blue Candle', 'Red Candle'], '/checklists/zelda-1/candle.png', 4),
  ('zelda-1.inventory.recorder', 'zelda-1.inventory', 'Recorder', null, 'check', 1, null, '/checklists/zelda-1/recorder.png', 5),
  ('zelda-1.inventory.food', 'zelda-1.inventory', 'Food', null, 'check', 1, null, '/checklists/zelda-1/food.png', 6),
  ('zelda-1.inventory.potion', 'zelda-1.inventory', 'Potion', null, 'check', 1, null, '/checklists/zelda-1/potion.png', 7),
  ('zelda-1.inventory.magical-rod', 'zelda-1.inventory', 'Magical Rod', null, 'check', 1, null, '/checklists/zelda-1/magical-rod.png', 8),
  ('zelda-1.equipment.raft', 'zelda-1.equipment', 'Raft', null, 'check', 1, null, '/checklists/zelda-1/raft.png', 1),
  ('zelda-1.equipment.book-of-magic', 'zelda-1.equipment', 'Book of Magic', null, 'check', 1, null, '/checklists/zelda-1/book-of-magic.png', 2),
  ('zelda-1.equipment.ring', 'zelda-1.equipment', 'Ring', null, 'tier', 2, array['Blue Ring', 'Red Ring'], '/checklists/zelda-1/ring.png', 3),
  ('zelda-1.equipment.stepladder', 'zelda-1.equipment', 'Stepladder', null, 'check', 1, null, '/checklists/zelda-1/stepladder.png', 4),
  ('zelda-1.equipment.magical-key', 'zelda-1.equipment', 'Magical Key', null, 'check', 1, null, '/checklists/zelda-1/magical-key.png', 5),
  ('zelda-1.equipment.power-bracelet', 'zelda-1.equipment', 'Power Bracelet', null, 'check', 1, null, '/checklists/zelda-1/power-bracelet.png', 6),
  ('zelda-1.equipment.sword', 'zelda-1.equipment', 'Sword', null, 'tier', 3, array['Sword', 'White Sword', 'Magical Sword'], '/checklists/zelda-1/sword.png', 7),
  ('zelda-1.equipment.shield', 'zelda-1.equipment', 'Shield', null, 'tier', 2, array['Wooden Shield', 'Magical Shield'], '/checklists/zelda-1/shield.png', 8),
  ('zelda-1.dungeon-items.the-eagle.dungeon-map', 'zelda-1.dungeon-items', 'Dungeon Map', 'The Eagle', 'check', 1, null, '/checklists/zelda-1/dungeon-map.png', 1),
  ('zelda-1.dungeon-items.the-eagle.compass', 'zelda-1.dungeon-items', 'Compass', 'The Eagle', 'check', 1, null, '/checklists/zelda-1/compass.png', 2),
  ('zelda-1.dungeon-items.the-eagle.triforce-fragment', 'zelda-1.dungeon-items', 'Triforce Fragment', 'The Eagle', 'check', 1, null, '/checklists/zelda-1/triforce-fragment.png', 3),
  ('zelda-1.dungeon-items.the-eagle.heart-container', 'zelda-1.dungeon-items', 'Heart Container', 'The Eagle', 'check', 1, null, '/checklists/zelda-1/heart-container.png', 4),
  ('zelda-1.dungeon-items.the-moon.dungeon-map', 'zelda-1.dungeon-items', 'Dungeon Map', 'The Moon', 'check', 1, null, '/checklists/zelda-1/dungeon-map.png', 5),
  ('zelda-1.dungeon-items.the-moon.compass', 'zelda-1.dungeon-items', 'Compass', 'The Moon', 'check', 1, null, '/checklists/zelda-1/compass.png', 6),
  ('zelda-1.dungeon-items.the-moon.triforce-fragment', 'zelda-1.dungeon-items', 'Triforce Fragment', 'The Moon', 'check', 1, null, '/checklists/zelda-1/triforce-fragment.png', 7),
  ('zelda-1.dungeon-items.the-moon.heart-container', 'zelda-1.dungeon-items', 'Heart Container', 'The Moon', 'check', 1, null, '/checklists/zelda-1/heart-container.png', 8),
  ('zelda-1.dungeon-items.the-manji.dungeon-map', 'zelda-1.dungeon-items', 'Dungeon Map', 'The Manji', 'check', 1, null, '/checklists/zelda-1/dungeon-map.png', 9),
  ('zelda-1.dungeon-items.the-manji.compass', 'zelda-1.dungeon-items', 'Compass', 'The Manji', 'check', 1, null, '/checklists/zelda-1/compass.png', 10),
  ('zelda-1.dungeon-items.the-manji.triforce-fragment', 'zelda-1.dungeon-items', 'Triforce Fragment', 'The Manji', 'check', 1, null, '/checklists/zelda-1/triforce-fragment.png', 11),
  ('zelda-1.dungeon-items.the-manji.heart-container', 'zelda-1.dungeon-items', 'Heart Container', 'The Manji', 'check', 1, null, '/checklists/zelda-1/heart-container.png', 12),
  ('zelda-1.dungeon-items.the-snake.dungeon-map', 'zelda-1.dungeon-items', 'Dungeon Map', 'The Snake', 'check', 1, null, '/checklists/zelda-1/dungeon-map.png', 13),
  ('zelda-1.dungeon-items.the-snake.compass', 'zelda-1.dungeon-items', 'Compass', 'The Snake', 'check', 1, null, '/checklists/zelda-1/compass.png', 14),
  ('zelda-1.dungeon-items.the-snake.triforce-fragment', 'zelda-1.dungeon-items', 'Triforce Fragment', 'The Snake', 'check', 1, null, '/checklists/zelda-1/triforce-fragment.png', 15),
  ('zelda-1.dungeon-items.the-snake.heart-container', 'zelda-1.dungeon-items', 'Heart Container', 'The Snake', 'check', 1, null, '/checklists/zelda-1/heart-container.png', 16),
  ('zelda-1.dungeon-items.the-lizard.dungeon-map', 'zelda-1.dungeon-items', 'Dungeon Map', 'The Lizard', 'check', 1, null, '/checklists/zelda-1/dungeon-map.png', 17),
  ('zelda-1.dungeon-items.the-lizard.compass', 'zelda-1.dungeon-items', 'Compass', 'The Lizard', 'check', 1, null, '/checklists/zelda-1/compass.png', 18),
  ('zelda-1.dungeon-items.the-lizard.triforce-fragment', 'zelda-1.dungeon-items', 'Triforce Fragment', 'The Lizard', 'check', 1, null, '/checklists/zelda-1/triforce-fragment.png', 19),
  ('zelda-1.dungeon-items.the-lizard.heart-container', 'zelda-1.dungeon-items', 'Heart Container', 'The Lizard', 'check', 1, null, '/checklists/zelda-1/heart-container.png', 20),
  ('zelda-1.dungeon-items.the-dragon.dungeon-map', 'zelda-1.dungeon-items', 'Dungeon Map', 'The Dragon', 'check', 1, null, '/checklists/zelda-1/dungeon-map.png', 21),
  ('zelda-1.dungeon-items.the-dragon.compass', 'zelda-1.dungeon-items', 'Compass', 'The Dragon', 'check', 1, null, '/checklists/zelda-1/compass.png', 22),
  ('zelda-1.dungeon-items.the-dragon.triforce-fragment', 'zelda-1.dungeon-items', 'Triforce Fragment', 'The Dragon', 'check', 1, null, '/checklists/zelda-1/triforce-fragment.png', 23),
  ('zelda-1.dungeon-items.the-dragon.heart-container', 'zelda-1.dungeon-items', 'Heart Container', 'The Dragon', 'check', 1, null, '/checklists/zelda-1/heart-container.png', 24),
  ('zelda-1.dungeon-items.the-demon.dungeon-map', 'zelda-1.dungeon-items', 'Dungeon Map', 'The Demon', 'check', 1, null, '/checklists/zelda-1/dungeon-map.png', 25),
  ('zelda-1.dungeon-items.the-demon.compass', 'zelda-1.dungeon-items', 'Compass', 'The Demon', 'check', 1, null, '/checklists/zelda-1/compass.png', 26),
  ('zelda-1.dungeon-items.the-demon.triforce-fragment', 'zelda-1.dungeon-items', 'Triforce Fragment', 'The Demon', 'check', 1, null, '/checklists/zelda-1/triforce-fragment.png', 27),
  ('zelda-1.dungeon-items.the-demon.heart-container', 'zelda-1.dungeon-items', 'Heart Container', 'The Demon', 'check', 1, null, '/checklists/zelda-1/heart-container.png', 28),
  ('zelda-1.dungeon-items.the-lion.dungeon-map', 'zelda-1.dungeon-items', 'Dungeon Map', 'The Lion', 'check', 1, null, '/checklists/zelda-1/dungeon-map.png', 29),
  ('zelda-1.dungeon-items.the-lion.compass', 'zelda-1.dungeon-items', 'Compass', 'The Lion', 'check', 1, null, '/checklists/zelda-1/compass.png', 30),
  ('zelda-1.dungeon-items.the-lion.triforce-fragment', 'zelda-1.dungeon-items', 'Triforce Fragment', 'The Lion', 'check', 1, null, '/checklists/zelda-1/triforce-fragment.png', 31),
  ('zelda-1.dungeon-items.the-lion.heart-container', 'zelda-1.dungeon-items', 'Heart Container', 'The Lion', 'check', 1, null, '/checklists/zelda-1/heart-container.png', 32),
  ('zelda-1.dungeon-items.death-mountain.dungeon-map', 'zelda-1.dungeon-items', 'Dungeon Map', 'Death Mountain', 'check', 1, null, '/checklists/zelda-1/dungeon-map.png', 33),
  ('zelda-1.dungeon-items.death-mountain.compass', 'zelda-1.dungeon-items', 'Compass', 'Death Mountain', 'check', 1, null, '/checklists/zelda-1/compass.png', 34),
  ('zelda-1.other.heart-containers', 'zelda-1.other', 'Heart Containers', null, 'count', 5, null, '/checklists/zelda-1/heart-container.png', 1),
  ('zelda-1.other.complete-the-second-quest', 'zelda-1.other', 'Complete the Second Quest', null, 'check', 1, null, '/checklists/zelda-1/complete-the-second-quest.png', 2),
  ('zelda-1.other.deliver-the-letter', 'zelda-1.other', 'Deliver the Letter', null, 'check', 1, null, '/checklists/zelda-1/deliver-the-letter.png', 3)
on conflict (id) do update set section_id = excluded.section_id, label = excluded.label, group_label = excluded.group_label, kind = excluded.kind, max_value = excluded.max_value, tiers = excluded.tiers, image = excluded.image, sort = excluded.sort;

-- Remove do banco o que não está mais neste arquivo
delete from checklist_items i using checklist_sections s
  where i.section_id = s.id and s.game_id = 'zelda-1'
    and i.id not in ('zelda-1.inventory.boomerang', 'zelda-1.inventory.bombs', 'zelda-1.inventory.bow', 'zelda-1.inventory.candle', 'zelda-1.inventory.recorder', 'zelda-1.inventory.food', 'zelda-1.inventory.potion', 'zelda-1.inventory.magical-rod', 'zelda-1.equipment.raft', 'zelda-1.equipment.book-of-magic', 'zelda-1.equipment.ring', 'zelda-1.equipment.stepladder', 'zelda-1.equipment.magical-key', 'zelda-1.equipment.power-bracelet', 'zelda-1.equipment.sword', 'zelda-1.equipment.shield', 'zelda-1.dungeon-items.the-eagle.dungeon-map', 'zelda-1.dungeon-items.the-eagle.compass', 'zelda-1.dungeon-items.the-eagle.triforce-fragment', 'zelda-1.dungeon-items.the-eagle.heart-container', 'zelda-1.dungeon-items.the-moon.dungeon-map', 'zelda-1.dungeon-items.the-moon.compass', 'zelda-1.dungeon-items.the-moon.triforce-fragment', 'zelda-1.dungeon-items.the-moon.heart-container', 'zelda-1.dungeon-items.the-manji.dungeon-map', 'zelda-1.dungeon-items.the-manji.compass', 'zelda-1.dungeon-items.the-manji.triforce-fragment', 'zelda-1.dungeon-items.the-manji.heart-container', 'zelda-1.dungeon-items.the-snake.dungeon-map', 'zelda-1.dungeon-items.the-snake.compass', 'zelda-1.dungeon-items.the-snake.triforce-fragment', 'zelda-1.dungeon-items.the-snake.heart-container', 'zelda-1.dungeon-items.the-lizard.dungeon-map', 'zelda-1.dungeon-items.the-lizard.compass', 'zelda-1.dungeon-items.the-lizard.triforce-fragment', 'zelda-1.dungeon-items.the-lizard.heart-container', 'zelda-1.dungeon-items.the-dragon.dungeon-map', 'zelda-1.dungeon-items.the-dragon.compass', 'zelda-1.dungeon-items.the-dragon.triforce-fragment', 'zelda-1.dungeon-items.the-dragon.heart-container', 'zelda-1.dungeon-items.the-demon.dungeon-map', 'zelda-1.dungeon-items.the-demon.compass', 'zelda-1.dungeon-items.the-demon.triforce-fragment', 'zelda-1.dungeon-items.the-demon.heart-container', 'zelda-1.dungeon-items.the-lion.dungeon-map', 'zelda-1.dungeon-items.the-lion.compass', 'zelda-1.dungeon-items.the-lion.triforce-fragment', 'zelda-1.dungeon-items.the-lion.heart-container', 'zelda-1.dungeon-items.death-mountain.dungeon-map', 'zelda-1.dungeon-items.death-mountain.compass', 'zelda-1.other.heart-containers', 'zelda-1.other.complete-the-second-quest', 'zelda-1.other.deliver-the-letter');
delete from checklist_sections
  where game_id = 'zelda-1' and id not in ('zelda-1.inventory', 'zelda-1.equipment', 'zelda-1.dungeon-items', 'zelda-1.other');

commit;
