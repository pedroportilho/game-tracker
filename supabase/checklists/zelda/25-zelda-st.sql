-- Checklist: The Legend of Zelda: Spirit Tracks (zelda-st)
-- Gerado por scripts/export-checklists.mjs (npm run checklists:export).
-- Pode rodar de novo no SQL Editor do Supabase: atualiza tudo e remove o que
-- saiu do arquivo. Depois, "Recarregar checklists" em Configurações.

begin;

insert into checklist_games (id, franchise_id, name, logo, sort, variant_of, variant_label) values
  ('zelda-st', 'zelda', 'The Legend of Zelda: Spirit Tracks', '/checklists/zelda-st/logo.png', 25, null, null)
on conflict (id) do update set franchise_id = excluded.franchise_id, name = excluded.name, logo = excluded.logo, sort = excluded.sort, variant_of = excluded.variant_of, variant_label = excluded.variant_label;

insert into checklist_sections (id, game_id, name, layout, weight, sort) values
  ('zelda-st.inventory', 'zelda-st', 'Inventory', 'grid', 1, 1),
  ('zelda-st.quest-status', 'zelda-st', 'Quest Status', 'grid', 1, 2),
  ('zelda-st.equipment', 'zelda-st', 'Equipment', 'grid', 1, 3),
  ('zelda-st.collection', 'zelda-st', 'Collection', 'grid', 1, 4),
  ('zelda-st.treasures', 'zelda-st', 'Treasures', 'grid', 1, 5),
  ('zelda-st.dungeon-items', 'zelda-st', 'Dungeon Items', 'matrix', 1, 6),
  ('zelda-st.train-parts', 'zelda-st', 'Train Parts', 'matrix', 1, 7),
  ('zelda-st.other', 'zelda-st', 'Other', 'grid', 1, 8)
on conflict (id) do update set game_id = excluded.game_id, name = excluded.name, layout = excluded.layout, weight = excluded.weight, sort = excluded.sort;

insert into checklist_items (id, section_id, label, group_label, kind, max_value, tiers, image, sort) values
  ('zelda-st.inventory.whirlwind', 'zelda-st.inventory', 'Whirlwind', null, 'check', 1, null, '/checklists/zelda-st/whirlwind.png', 1),
  ('zelda-st.inventory.boomerang', 'zelda-st.inventory', 'Boomerang', null, 'check', 1, null, '/checklists/zelda-st/boomerang.png', 2),
  ('zelda-st.inventory.whip', 'zelda-st.inventory', 'Whip', null, 'check', 1, null, '/checklists/zelda-st/whip.png', 3),
  ('zelda-st.inventory.bow', 'zelda-st.inventory', 'Bow', null, 'tier', 2, array['Bow', 'Bow of Light'], '/checklists/zelda-st/bow.png', 4),
  ('zelda-st.inventory.arrow-quiver', 'zelda-st.inventory', 'Arrow Quiver', null, 'tier', 3, array['x20', 'x30', 'x50'], '/checklists/zelda-st/bow.png', 5),
  ('zelda-st.inventory.bombs', 'zelda-st.inventory', 'Bombs', null, 'tier', 3, array['x10', 'x20', 'x30'], '/checklists/zelda-st/bombs.png', 6),
  ('zelda-st.inventory.sand-wand', 'zelda-st.inventory', 'Sand Wand', null, 'check', 1, null, '/checklists/zelda-st/sand-wand.png', 7),
  ('zelda-st.inventory.spirit-flute', 'zelda-st.inventory', 'Spirit Flute', null, 'check', 1, null, '/checklists/zelda-st/spirit-flute.png', 8),
  ('zelda-st.quest-status.prize-postcard', 'zelda-st.quest-status', 'Prize Postcard', null, 'check', 1, null, '/checklists/zelda-st/prize-postcard.png', 1),
  ('zelda-st.quest-status.club-card', 'zelda-st.quest-status', 'Club Card', null, 'check', 1, null, '/checklists/zelda-st/club-card.png', 2),
  ('zelda-st.quest-status.silver-card', 'zelda-st.quest-status', 'Silver Card', null, 'check', 1, null, '/checklists/zelda-st/silver-card.png', 3),
  ('zelda-st.quest-status.gold-card', 'zelda-st.quest-status', 'Gold Card', null, 'check', 1, null, '/checklists/zelda-st/gold-card.png', 4),
  ('zelda-st.quest-status.platinum-card', 'zelda-st.quest-status', 'Platinum Card', null, 'check', 1, null, '/checklists/zelda-st/platinum-card.png', 5),
  ('zelda-st.quest-status.diamond-card', 'zelda-st.quest-status', 'Diamond Card', null, 'check', 1, null, '/checklists/zelda-st/diamond-card.png', 6),
  ('zelda-st.quest-status.royal-engineers-certificate', 'zelda-st.quest-status', 'Royal Engineer''s Certificate', null, 'check', 1, null, '/checklists/zelda-st/royal-engineers-certificate.png', 7),
  ('zelda-st.quest-status.forest-rail-map', 'zelda-st.quest-status', 'Forest Rail Map', null, 'check', 1, null, '/checklists/zelda-st/forest-rail-map.png', 8),
  ('zelda-st.quest-status.snow-rail-map', 'zelda-st.quest-status', 'Snow Rail Map', null, 'check', 1, null, '/checklists/zelda-st/snow-rail-map.png', 9),
  ('zelda-st.quest-status.ocean-rail-map', 'zelda-st.quest-status', 'Ocean Rail Map', null, 'check', 1, null, '/checklists/zelda-st/ocean-rail-map.png', 10),
  ('zelda-st.quest-status.fire-rail-map', 'zelda-st.quest-status', 'Fire Rail Map', null, 'check', 1, null, '/checklists/zelda-st/fire-rail-map.png', 11),
  ('zelda-st.quest-status.compass-of-light', 'zelda-st.quest-status', 'Compass of Light', null, 'check', 1, null, '/checklists/zelda-st/compass-of-light.png', 12),
  ('zelda-st.quest-status.swordsmans-scroll-1', 'zelda-st.quest-status', 'Swordsman''s Scroll #1', null, 'check', 1, null, '/checklists/zelda-st/swordsmans-scroll.png', 13),
  ('zelda-st.quest-status.swordsmans-scroll-2', 'zelda-st.quest-status', 'Swordsman''s Scroll #2', null, 'check', 1, null, '/checklists/zelda-st/swordsmans-scroll-2.png', 14),
  ('zelda-st.equipment.sword', 'zelda-st.equipment', 'Sword', null, 'tier', 2, array['Recruit''s Sword', 'Lokomo Sword'], '/checklists/zelda-st/sword.png', 1),
  ('zelda-st.equipment.shield', 'zelda-st.equipment', 'Shield', null, 'tier', 2, array['Shield', 'Shield of Antiquity'], '/checklists/zelda-st/shield.png', 2),
  ('zelda-st.equipment.recruit-uniform', 'zelda-st.equipment', 'Recruit Uniform', null, 'check', 1, null, '/checklists/zelda-st/recruit-uniform.png', 3),
  ('zelda-st.equipment.rabbit-net', 'zelda-st.equipment', 'Rabbit Net', null, 'check', 1, null, '/checklists/zelda-st/rabbit-net.png', 4),
  ('zelda-st.collection.force-gems', 'zelda-st.collection', 'Force Gems', null, 'count', 25, null, '/checklists/zelda-st/force-gems.png', 1),
  ('zelda-st.collection.extra-heart-containers', 'zelda-st.collection', 'Extra Heart Containers', null, 'count', 8, null, '/checklists/zelda-st/extra-heart-containers.png', 2),
  ('zelda-st.collection.stamps', 'zelda-st.collection', 'Stamps', null, 'count', 20, null, '/checklists/zelda-st/stamps.png', 3),
  ('zelda-st.collection.rabbits', 'zelda-st.collection', 'Rabbits', null, 'count', 50, null, '/checklists/zelda-st/rabbits.png', 4),
  ('zelda-st.treasures.demon-fossil', 'zelda-st.treasures', 'Demon Fossil', null, 'check', 1, null, '/checklists/zelda-st/demon-fossil.png', 1),
  ('zelda-st.treasures.stalfos-skull', 'zelda-st.treasures', 'Stalfos Skull', null, 'check', 1, null, '/checklists/zelda-st/stalfos-skull.png', 2),
  ('zelda-st.treasures.star-fragment', 'zelda-st.treasures', 'Star Fragment', null, 'check', 1, null, '/checklists/zelda-st/star-fragment.png', 3),
  ('zelda-st.treasures.bee-larvae', 'zelda-st.treasures', 'Bee Larvae', null, 'check', 1, null, '/checklists/zelda-st/bee-larvae.png', 4),
  ('zelda-st.treasures.wood-heart', 'zelda-st.treasures', 'Wood Heart', null, 'check', 1, null, '/checklists/zelda-st/wood-heart.png', 5),
  ('zelda-st.treasures.dark-pearl-loop', 'zelda-st.treasures', 'Dark Pearl Loop', null, 'check', 1, null, '/checklists/zelda-st/dark-pearl-loop.png', 6),
  ('zelda-st.treasures.pearl-necklace', 'zelda-st.treasures', 'Pearl Necklace', null, 'check', 1, null, '/checklists/zelda-st/pearl-necklace.png', 7),
  ('zelda-st.treasures.ruto-crown', 'zelda-st.treasures', 'Ruto Crown', null, 'check', 1, null, '/checklists/zelda-st/ruto-crown.png', 8),
  ('zelda-st.treasures.dragon-scale', 'zelda-st.treasures', 'Dragon Scale', null, 'check', 1, null, '/checklists/zelda-st/dragon-scale.png', 9),
  ('zelda-st.treasures.pirate-necklace', 'zelda-st.treasures', 'Pirate Necklace', null, 'check', 1, null, '/checklists/zelda-st/pirate-necklace.png', 10),
  ('zelda-st.treasures.palace-dish', 'zelda-st.treasures', 'Palace Dish', null, 'check', 1, null, '/checklists/zelda-st/palace-dish.png', 11),
  ('zelda-st.treasures.goron-amber', 'zelda-st.treasures', 'Goron Amber', null, 'check', 1, null, '/checklists/zelda-st/goron-amber.png', 12),
  ('zelda-st.treasures.mystic-jade', 'zelda-st.treasures', 'Mystic Jade', null, 'check', 1, null, '/checklists/zelda-st/mystic-jade.png', 13),
  ('zelda-st.treasures.ancient-gold-piece', 'zelda-st.treasures', 'Ancient Gold Piece', null, 'check', 1, null, '/checklists/zelda-st/ancient-gold-piece.png', 14),
  ('zelda-st.treasures.alchemy-stone', 'zelda-st.treasures', 'Alchemy Stone', null, 'check', 1, null, '/checklists/zelda-st/alchemy-stone.png', 15),
  ('zelda-st.treasures.regal-ring', 'zelda-st.treasures', 'Regal Ring', null, 'check', 1, null, '/checklists/zelda-st/regal-ring.png', 16),
  ('zelda-st.dungeon-items.forest-temple.boss-key', 'zelda-st.dungeon-items', 'Boss Key', 'Forest Temple', 'check', 1, null, '/checklists/zelda-st/boss-key.png', 1),
  ('zelda-st.dungeon-items.forest-temple.heart-container', 'zelda-st.dungeon-items', 'Heart Container', 'Forest Temple', 'check', 1, null, '/checklists/zelda-st/heart-container.png', 2),
  ('zelda-st.dungeon-items.snow-temple.boss-key', 'zelda-st.dungeon-items', 'Boss Key', 'Snow Temple', 'check', 1, null, '/checklists/zelda-st/boss-key.png', 3),
  ('zelda-st.dungeon-items.snow-temple.heart-container', 'zelda-st.dungeon-items', 'Heart Container', 'Snow Temple', 'check', 1, null, '/checklists/zelda-st/heart-container.png', 4),
  ('zelda-st.dungeon-items.ocean-temple.boss-key', 'zelda-st.dungeon-items', 'Boss Key', 'Ocean Temple', 'check', 1, null, '/checklists/zelda-st/boss-key.png', 5),
  ('zelda-st.dungeon-items.ocean-temple.heart-container', 'zelda-st.dungeon-items', 'Heart Container', 'Ocean Temple', 'check', 1, null, '/checklists/zelda-st/heart-container.png', 6),
  ('zelda-st.dungeon-items.fire-temple.boss-key', 'zelda-st.dungeon-items', 'Boss Key', 'Fire Temple', 'check', 1, null, '/checklists/zelda-st/boss-key.png', 7),
  ('zelda-st.dungeon-items.fire-temple.heart-container', 'zelda-st.dungeon-items', 'Heart Container', 'Fire Temple', 'check', 1, null, '/checklists/zelda-st/heart-container.png', 8),
  ('zelda-st.dungeon-items.sand-temple.boss-key', 'zelda-st.dungeon-items', 'Boss Key', 'Sand Temple', 'check', 1, null, '/checklists/zelda-st/boss-key.png', 9),
  ('zelda-st.dungeon-items.sand-temple.heart-container', 'zelda-st.dungeon-items', 'Heart Container', 'Sand Temple', 'check', 1, null, '/checklists/zelda-st/heart-container.png', 10),
  ('zelda-st.train-parts.spirit-train.engine', 'zelda-st.train-parts', 'Engine', 'Spirit Train', 'check', 1, null, null, 1),
  ('zelda-st.train-parts.spirit-train.cannon', 'zelda-st.train-parts', 'Cannon', 'Spirit Train', 'check', 1, null, null, 2),
  ('zelda-st.train-parts.spirit-train.passenger-car', 'zelda-st.train-parts', 'Passenger Car', 'Spirit Train', 'check', 1, null, null, 3),
  ('zelda-st.train-parts.spirit-train.freight-car', 'zelda-st.train-parts', 'Freight Car', 'Spirit Train', 'check', 1, null, null, 4),
  ('zelda-st.train-parts.wooden-train.engine', 'zelda-st.train-parts', 'Engine', 'Wooden Train', 'check', 1, null, null, 5),
  ('zelda-st.train-parts.wooden-train.cannon', 'zelda-st.train-parts', 'Cannon', 'Wooden Train', 'check', 1, null, null, 6),
  ('zelda-st.train-parts.wooden-train.passenger-car', 'zelda-st.train-parts', 'Passenger Car', 'Wooden Train', 'check', 1, null, null, 7),
  ('zelda-st.train-parts.wooden-train.freight-car', 'zelda-st.train-parts', 'Freight Car', 'Wooden Train', 'check', 1, null, null, 8),
  ('zelda-st.train-parts.steel-train.engine', 'zelda-st.train-parts', 'Engine', 'Steel Train', 'check', 1, null, null, 9),
  ('zelda-st.train-parts.steel-train.cannon', 'zelda-st.train-parts', 'Cannon', 'Steel Train', 'check', 1, null, null, 10),
  ('zelda-st.train-parts.steel-train.passenger-car', 'zelda-st.train-parts', 'Passenger Car', 'Steel Train', 'check', 1, null, null, 11),
  ('zelda-st.train-parts.steel-train.freight-car', 'zelda-st.train-parts', 'Freight Car', 'Steel Train', 'check', 1, null, null, 12),
  ('zelda-st.train-parts.skull-train.engine', 'zelda-st.train-parts', 'Engine', 'Skull Train', 'check', 1, null, null, 13),
  ('zelda-st.train-parts.skull-train.cannon', 'zelda-st.train-parts', 'Cannon', 'Skull Train', 'check', 1, null, null, 14),
  ('zelda-st.train-parts.skull-train.passenger-car', 'zelda-st.train-parts', 'Passenger Car', 'Skull Train', 'check', 1, null, null, 15),
  ('zelda-st.train-parts.skull-train.freight-car', 'zelda-st.train-parts', 'Freight Car', 'Skull Train', 'check', 1, null, null, 16),
  ('zelda-st.train-parts.stagecoach-train.engine', 'zelda-st.train-parts', 'Engine', 'Stagecoach Train', 'check', 1, null, null, 17),
  ('zelda-st.train-parts.stagecoach-train.cannon', 'zelda-st.train-parts', 'Cannon', 'Stagecoach Train', 'check', 1, null, null, 18),
  ('zelda-st.train-parts.stagecoach-train.passenger-car', 'zelda-st.train-parts', 'Passenger Car', 'Stagecoach Train', 'check', 1, null, null, 19),
  ('zelda-st.train-parts.stagecoach-train.freight-car', 'zelda-st.train-parts', 'Freight Car', 'Stagecoach Train', 'check', 1, null, null, 20),
  ('zelda-st.train-parts.dragonhead-train.engine', 'zelda-st.train-parts', 'Engine', 'Dragonhead Train', 'check', 1, null, null, 21),
  ('zelda-st.train-parts.dragonhead-train.cannon', 'zelda-st.train-parts', 'Cannon', 'Dragonhead Train', 'check', 1, null, null, 22),
  ('zelda-st.train-parts.dragonhead-train.passenger-car', 'zelda-st.train-parts', 'Passenger Car', 'Dragonhead Train', 'check', 1, null, null, 23),
  ('zelda-st.train-parts.dragonhead-train.freight-car', 'zelda-st.train-parts', 'Freight Car', 'Dragonhead Train', 'check', 1, null, null, 24),
  ('zelda-st.train-parts.sweet-train.engine', 'zelda-st.train-parts', 'Engine', 'Sweet Train', 'check', 1, null, null, 25),
  ('zelda-st.train-parts.sweet-train.cannon', 'zelda-st.train-parts', 'Cannon', 'Sweet Train', 'check', 1, null, null, 26),
  ('zelda-st.train-parts.sweet-train.passenger-car', 'zelda-st.train-parts', 'Passenger Car', 'Sweet Train', 'check', 1, null, null, 27),
  ('zelda-st.train-parts.sweet-train.freight-car', 'zelda-st.train-parts', 'Freight Car', 'Sweet Train', 'check', 1, null, null, 28),
  ('zelda-st.train-parts.golden-train.engine', 'zelda-st.train-parts', 'Engine', 'Golden Train', 'check', 1, null, null, 29),
  ('zelda-st.train-parts.golden-train.cannon', 'zelda-st.train-parts', 'Cannon', 'Golden Train', 'check', 1, null, null, 30),
  ('zelda-st.train-parts.golden-train.passenger-car', 'zelda-st.train-parts', 'Passenger Car', 'Golden Train', 'check', 1, null, null, 31),
  ('zelda-st.train-parts.golden-train.freight-car', 'zelda-st.train-parts', 'Freight Car', 'Golden Train', 'check', 1, null, null, 32),
  ('zelda-st.other.earn-captain-rank-from-guard-captain-russell', 'zelda-st.other', 'Earn Captain Rank from Guard Captain Russell', null, 'check', 1, null, '/checklists/zelda-st/earn-captain-rank-from-guard-captain-russell.png', 1)
on conflict (id) do update set section_id = excluded.section_id, label = excluded.label, group_label = excluded.group_label, kind = excluded.kind, max_value = excluded.max_value, tiers = excluded.tiers, image = excluded.image, sort = excluded.sort;

-- Remove do banco o que não está mais neste arquivo
delete from checklist_items i using checklist_sections s
  where i.section_id = s.id and s.game_id = 'zelda-st'
    and i.id not in ('zelda-st.inventory.whirlwind', 'zelda-st.inventory.boomerang', 'zelda-st.inventory.whip', 'zelda-st.inventory.bow', 'zelda-st.inventory.arrow-quiver', 'zelda-st.inventory.bombs', 'zelda-st.inventory.sand-wand', 'zelda-st.inventory.spirit-flute', 'zelda-st.quest-status.prize-postcard', 'zelda-st.quest-status.club-card', 'zelda-st.quest-status.silver-card', 'zelda-st.quest-status.gold-card', 'zelda-st.quest-status.platinum-card', 'zelda-st.quest-status.diamond-card', 'zelda-st.quest-status.royal-engineers-certificate', 'zelda-st.quest-status.forest-rail-map', 'zelda-st.quest-status.snow-rail-map', 'zelda-st.quest-status.ocean-rail-map', 'zelda-st.quest-status.fire-rail-map', 'zelda-st.quest-status.compass-of-light', 'zelda-st.quest-status.swordsmans-scroll-1', 'zelda-st.quest-status.swordsmans-scroll-2', 'zelda-st.equipment.sword', 'zelda-st.equipment.shield', 'zelda-st.equipment.recruit-uniform', 'zelda-st.equipment.rabbit-net', 'zelda-st.collection.force-gems', 'zelda-st.collection.extra-heart-containers', 'zelda-st.collection.stamps', 'zelda-st.collection.rabbits', 'zelda-st.treasures.demon-fossil', 'zelda-st.treasures.stalfos-skull', 'zelda-st.treasures.star-fragment', 'zelda-st.treasures.bee-larvae', 'zelda-st.treasures.wood-heart', 'zelda-st.treasures.dark-pearl-loop', 'zelda-st.treasures.pearl-necklace', 'zelda-st.treasures.ruto-crown', 'zelda-st.treasures.dragon-scale', 'zelda-st.treasures.pirate-necklace', 'zelda-st.treasures.palace-dish', 'zelda-st.treasures.goron-amber', 'zelda-st.treasures.mystic-jade', 'zelda-st.treasures.ancient-gold-piece', 'zelda-st.treasures.alchemy-stone', 'zelda-st.treasures.regal-ring', 'zelda-st.dungeon-items.forest-temple.boss-key', 'zelda-st.dungeon-items.forest-temple.heart-container', 'zelda-st.dungeon-items.snow-temple.boss-key', 'zelda-st.dungeon-items.snow-temple.heart-container', 'zelda-st.dungeon-items.ocean-temple.boss-key', 'zelda-st.dungeon-items.ocean-temple.heart-container', 'zelda-st.dungeon-items.fire-temple.boss-key', 'zelda-st.dungeon-items.fire-temple.heart-container', 'zelda-st.dungeon-items.sand-temple.boss-key', 'zelda-st.dungeon-items.sand-temple.heart-container', 'zelda-st.train-parts.spirit-train.engine', 'zelda-st.train-parts.spirit-train.cannon', 'zelda-st.train-parts.spirit-train.passenger-car', 'zelda-st.train-parts.spirit-train.freight-car', 'zelda-st.train-parts.wooden-train.engine', 'zelda-st.train-parts.wooden-train.cannon', 'zelda-st.train-parts.wooden-train.passenger-car', 'zelda-st.train-parts.wooden-train.freight-car', 'zelda-st.train-parts.steel-train.engine', 'zelda-st.train-parts.steel-train.cannon', 'zelda-st.train-parts.steel-train.passenger-car', 'zelda-st.train-parts.steel-train.freight-car', 'zelda-st.train-parts.skull-train.engine', 'zelda-st.train-parts.skull-train.cannon', 'zelda-st.train-parts.skull-train.passenger-car', 'zelda-st.train-parts.skull-train.freight-car', 'zelda-st.train-parts.stagecoach-train.engine', 'zelda-st.train-parts.stagecoach-train.cannon', 'zelda-st.train-parts.stagecoach-train.passenger-car', 'zelda-st.train-parts.stagecoach-train.freight-car', 'zelda-st.train-parts.dragonhead-train.engine', 'zelda-st.train-parts.dragonhead-train.cannon', 'zelda-st.train-parts.dragonhead-train.passenger-car', 'zelda-st.train-parts.dragonhead-train.freight-car', 'zelda-st.train-parts.sweet-train.engine', 'zelda-st.train-parts.sweet-train.cannon', 'zelda-st.train-parts.sweet-train.passenger-car', 'zelda-st.train-parts.sweet-train.freight-car', 'zelda-st.train-parts.golden-train.engine', 'zelda-st.train-parts.golden-train.cannon', 'zelda-st.train-parts.golden-train.passenger-car', 'zelda-st.train-parts.golden-train.freight-car', 'zelda-st.other.earn-captain-rank-from-guard-captain-russell');
delete from checklist_sections
  where game_id = 'zelda-st' and id not in ('zelda-st.inventory', 'zelda-st.quest-status', 'zelda-st.equipment', 'zelda-st.collection', 'zelda-st.treasures', 'zelda-st.dungeon-items', 'zelda-st.train-parts', 'zelda-st.other');

commit;
