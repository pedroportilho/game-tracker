-- Checklist: Oracle of Ages (zelda-ooa)
-- Gerado por scripts/export-checklists.mjs (npm run checklists:export).
-- Pode rodar de novo no SQL Editor do Supabase: atualiza tudo e remove o que
-- saiu do arquivo. Depois, "Recarregar checklists" em Configurações.

begin;

insert into checklist_games (id, franchise_id, name, logo, sort, variant_of, variant_label) values
  ('zelda-ooa', 'zelda', 'Oracle of Ages', '/checklists/zelda-ooa/logo.png', 12, null, null)
on conflict (id) do update set franchise_id = excluded.franchise_id, name = excluded.name, logo = excluded.logo, sort = excluded.sort, variant_of = excluded.variant_of, variant_label = excluded.variant_label;

insert into checklist_sections (id, game_id, name, layout, weight, sort) values
  ('zelda-ooa.inventory', 'zelda-ooa', 'Inventory', 'grid', 1, 1),
  ('zelda-ooa.essences', 'zelda-ooa', 'Essences', 'grid', 1, 2),
  ('zelda-ooa.equipment', 'zelda-ooa', 'Equipment', 'grid', 1, 3),
  ('zelda-ooa.collection', 'zelda-ooa', 'Collection', 'grid', 1, 4),
  ('zelda-ooa.dungeon-items', 'zelda-ooa', 'Dungeon Items', 'matrix', 1, 5),
  ('zelda-ooa.other', 'zelda-ooa', 'Other', 'grid', 1, 6)
on conflict (id) do update set game_id = excluded.game_id, name = excluded.name, layout = excluded.layout, weight = excluded.weight, sort = excluded.sort;

insert into checklist_items (id, section_id, label, group_label, kind, max_value, tiers, image, sort) values
  ('zelda-ooa.inventory.sword', 'zelda-ooa.inventory', 'Sword', null, 'tier', 3, array['Wooden Sword', 'Noble Sword', 'Master Sword'], '/checklists/zelda-ooa/sword.png', 1),
  ('zelda-ooa.inventory.shield', 'zelda-ooa.inventory', 'Shield', null, 'tier', 3, array['Wooden Shield', 'Iron Shield', 'Mirror Shield'], '/checklists/zelda-ooa/shield.png', 2),
  ('zelda-ooa.inventory.seeds', 'zelda-ooa.inventory', 'Seeds', null, 'tier', 3, array['Seeds x20', 'Seeds x50', 'Seeds x99'], '/checklists/zelda-ooa/seeds.png', 3),
  ('zelda-ooa.inventory.bombs', 'zelda-ooa.inventory', 'Bombs', null, 'tier', 3, array['Bombs x20', 'Bombs x30', 'Bombs x50'], '/checklists/zelda-ooa/bombs.png', 4),
  ('zelda-ooa.inventory.boomerang', 'zelda-ooa.inventory', 'Boomerang', null, 'check', 1, null, '/checklists/zelda-ooa/boomerang.png', 5),
  ('zelda-ooa.inventory.harp-of-ages', 'zelda-ooa.inventory', 'Harp of Ages', null, 'tier', 3, array['Song x1', 'Songs x2', 'Songs x3'], '/checklists/zelda-ooa/harp-of-ages.png', 6),
  ('zelda-ooa.inventory.shovel', 'zelda-ooa.inventory', 'Shovel', null, 'check', 1, null, '/checklists/zelda-ooa/shovel.png', 7),
  ('zelda-ooa.inventory.power-bracelet', 'zelda-ooa.inventory', 'Power Bracelet', null, 'tier', 2, array['L-1', 'L-2'], '/checklists/zelda-ooa/power-bracelet.png', 8),
  ('zelda-ooa.inventory.rocs-feather', 'zelda-ooa.inventory', 'Roc''s Feather', null, 'check', 1, null, '/checklists/zelda-ooa/rocs-feather.png', 9),
  ('zelda-ooa.inventory.flute', 'zelda-ooa.inventory', 'Flute', null, 'check', 1, null, '/checklists/zelda-ooa/flute.png', 10),
  ('zelda-ooa.inventory.switch-hook', 'zelda-ooa.inventory', 'Switch Hook', null, 'tier', 2, array['L-1', 'L-2'], '/checklists/zelda-ooa/switch-hook.png', 11),
  ('zelda-ooa.inventory.seed-shooter', 'zelda-ooa.inventory', 'Seed Shooter', null, 'check', 1, null, '/checklists/zelda-ooa/seed-shooter.png', 12),
  ('zelda-ooa.inventory.bombchu', 'zelda-ooa.inventory', 'Bombchu', null, 'check', 1, null, '/checklists/zelda-ooa/bombchu.png', 13),
  ('zelda-ooa.inventory.biggorons-sword', 'zelda-ooa.inventory', 'Biggoron''s Sword', null, 'check', 1, null, '/checklists/zelda-ooa/biggorons-sword.png', 14),
  ('zelda-ooa.inventory.cane-of-somaria', 'zelda-ooa.inventory', 'Cane of Somaria', null, 'check', 1, null, '/checklists/zelda-ooa/cane-of-somaria.png', 15),
  ('zelda-ooa.essences.eternal-spirit', 'zelda-ooa.essences', 'Eternal Spirit', null, 'check', 1, null, '/checklists/zelda-ooa/eternal-spirit.png', 1),
  ('zelda-ooa.essences.ancient-wood', 'zelda-ooa.essences', 'Ancient Wood', null, 'check', 1, null, '/checklists/zelda-ooa/ancient-wood.png', 2),
  ('zelda-ooa.essences.echoing-howl', 'zelda-ooa.essences', 'Echoing Howl', null, 'check', 1, null, '/checklists/zelda-ooa/echoing-howl.png', 3),
  ('zelda-ooa.essences.burning-flame', 'zelda-ooa.essences', 'Burning Flame', null, 'check', 1, null, '/checklists/zelda-ooa/burning-flame.png', 4),
  ('zelda-ooa.essences.huge-maku-seed', 'zelda-ooa.essences', 'Huge Maku Seed', null, 'check', 1, null, '/checklists/zelda-ooa/huge-maku-seed.png', 5),
  ('zelda-ooa.essences.sacred-soil', 'zelda-ooa.essences', 'Sacred Soil', null, 'check', 1, null, '/checklists/zelda-ooa/sacred-soil.png', 6),
  ('zelda-ooa.essences.lonely-peak', 'zelda-ooa.essences', 'Lonely Peak', null, 'check', 1, null, '/checklists/zelda-ooa/lonely-peak.png', 7),
  ('zelda-ooa.essences.rolling-sea', 'zelda-ooa.essences', 'Rolling Sea', null, 'check', 1, null, '/checklists/zelda-ooa/rolling-sea.png', 8),
  ('zelda-ooa.essences.falling-star', 'zelda-ooa.essences', 'Falling Star', null, 'check', 1, null, '/checklists/zelda-ooa/falling-star.png', 9),
  ('zelda-ooa.equipment.trading-sequence', 'zelda-ooa.equipment', 'Trading Sequence', null, 'tier', 11, array['Poe Clock', 'Stationary', 'Stink Bag', 'Tasty Meat', 'Dumbbell', 'Cheesy Mustache', 'Funny Joke', 'Touching Book', 'Magic Oar', 'Sea Ukulele', 'Broken Sword'], '/checklists/zelda-ooa/trading-sequence.png', 1),
  ('zelda-ooa.equipment.mermaid-keys', 'zelda-ooa.equipment', 'Mermaid Keys', null, 'tier', 2, array['One Key', 'Two Keys'], '/checklists/zelda-ooa/mermaid-keys.png', 2),
  ('zelda-ooa.equipment.brother-emblem', 'zelda-ooa.equipment', 'Brother Emblem', null, 'check', 1, null, '/checklists/zelda-ooa/brother-emblem.png', 3),
  ('zelda-ooa.equipment.tokay-eyeball', 'zelda-ooa.equipment', 'Tokay Eyeball', null, 'check', 1, null, '/checklists/zelda-ooa/tokay-eyeball.png', 4),
  ('zelda-ooa.equipment.graveyard-key', 'zelda-ooa.equipment', 'Graveyard Key', null, 'check', 1, null, '/checklists/zelda-ooa/graveyard-key.png', 5),
  ('zelda-ooa.equipment.crown-key', 'zelda-ooa.equipment', 'Crown Key', null, 'check', 1, null, '/checklists/zelda-ooa/crown-key.png', 6),
  ('zelda-ooa.equipment.library-key', 'zelda-ooa.equipment', 'Library Key', null, 'check', 1, null, '/checklists/zelda-ooa/library-key.png', 7),
  ('zelda-ooa.equipment.zoras-flippers', 'zelda-ooa.equipment', 'Zora''s Flippers', null, 'tier', 2, array['Zora''s Flippers', 'Mermaid Suit'], '/checklists/zelda-ooa/zoras-flippers.png', 8),
  ('zelda-ooa.equipment.island-chart', 'zelda-ooa.equipment', 'Island Chart', null, 'check', 1, null, '/checklists/zelda-ooa/island-chart.png', 9),
  ('zelda-ooa.collection.ring-box', 'zelda-ooa.collection', 'Ring Box', null, 'tier', 3, array['L-1', 'L-2', 'L-3'], '/checklists/zelda-ooa/ring-box.png', 1),
  ('zelda-ooa.collection.rings', 'zelda-ooa.collection', 'Rings', null, 'count', 64, null, '/checklists/zelda-ooa/rings.png', 2),
  ('zelda-ooa.collection.heart-pieces', 'zelda-ooa.collection', 'Heart Pieces', null, 'count', 12, null, '/checklists/zelda-ooa/heart-pieces.png', 3),
  ('zelda-ooa.dungeon-items.spirits-grave.dungeon-map', 'zelda-ooa.dungeon-items', 'Dungeon Map', 'Spirit''s Grave', 'check', 1, null, '/checklists/zelda-ooa/dungeon-map.png', 1),
  ('zelda-ooa.dungeon-items.spirits-grave.compass', 'zelda-ooa.dungeon-items', 'Compass', 'Spirit''s Grave', 'check', 1, null, '/checklists/zelda-ooa/compass.png', 2),
  ('zelda-ooa.dungeon-items.spirits-grave.boss-key', 'zelda-ooa.dungeon-items', 'Boss Key', 'Spirit''s Grave', 'check', 1, null, '/checklists/zelda-ooa/boss-key.png', 3),
  ('zelda-ooa.dungeon-items.spirits-grave.heart-container', 'zelda-ooa.dungeon-items', 'Heart Container', 'Spirit''s Grave', 'check', 1, null, '/checklists/zelda-ooa/heart-container.png', 4),
  ('zelda-ooa.dungeon-items.wing-dungeon.dungeon-map', 'zelda-ooa.dungeon-items', 'Dungeon Map', 'Wing Dungeon', 'check', 1, null, '/checklists/zelda-ooa/dungeon-map.png', 5),
  ('zelda-ooa.dungeon-items.wing-dungeon.compass', 'zelda-ooa.dungeon-items', 'Compass', 'Wing Dungeon', 'check', 1, null, '/checklists/zelda-ooa/compass.png', 6),
  ('zelda-ooa.dungeon-items.wing-dungeon.boss-key', 'zelda-ooa.dungeon-items', 'Boss Key', 'Wing Dungeon', 'check', 1, null, '/checklists/zelda-ooa/boss-key.png', 7),
  ('zelda-ooa.dungeon-items.wing-dungeon.heart-container', 'zelda-ooa.dungeon-items', 'Heart Container', 'Wing Dungeon', 'check', 1, null, '/checklists/zelda-ooa/heart-container.png', 8),
  ('zelda-ooa.dungeon-items.moonlit-grotto.dungeon-map', 'zelda-ooa.dungeon-items', 'Dungeon Map', 'Moonlit Grotto', 'check', 1, null, '/checklists/zelda-ooa/dungeon-map.png', 9),
  ('zelda-ooa.dungeon-items.moonlit-grotto.compass', 'zelda-ooa.dungeon-items', 'Compass', 'Moonlit Grotto', 'check', 1, null, '/checklists/zelda-ooa/compass.png', 10),
  ('zelda-ooa.dungeon-items.moonlit-grotto.boss-key', 'zelda-ooa.dungeon-items', 'Boss Key', 'Moonlit Grotto', 'check', 1, null, '/checklists/zelda-ooa/boss-key.png', 11),
  ('zelda-ooa.dungeon-items.moonlit-grotto.heart-container', 'zelda-ooa.dungeon-items', 'Heart Container', 'Moonlit Grotto', 'check', 1, null, '/checklists/zelda-ooa/heart-container.png', 12),
  ('zelda-ooa.dungeon-items.skull-dungeon.dungeon-map', 'zelda-ooa.dungeon-items', 'Dungeon Map', 'Skull Dungeon', 'check', 1, null, '/checklists/zelda-ooa/dungeon-map.png', 13),
  ('zelda-ooa.dungeon-items.skull-dungeon.compass', 'zelda-ooa.dungeon-items', 'Compass', 'Skull Dungeon', 'check', 1, null, '/checklists/zelda-ooa/compass.png', 14),
  ('zelda-ooa.dungeon-items.skull-dungeon.boss-key', 'zelda-ooa.dungeon-items', 'Boss Key', 'Skull Dungeon', 'check', 1, null, '/checklists/zelda-ooa/boss-key.png', 15),
  ('zelda-ooa.dungeon-items.skull-dungeon.heart-container', 'zelda-ooa.dungeon-items', 'Heart Container', 'Skull Dungeon', 'check', 1, null, '/checklists/zelda-ooa/heart-container.png', 16),
  ('zelda-ooa.dungeon-items.crown-dungeon.dungeon-map', 'zelda-ooa.dungeon-items', 'Dungeon Map', 'Crown Dungeon', 'check', 1, null, '/checklists/zelda-ooa/dungeon-map.png', 17),
  ('zelda-ooa.dungeon-items.crown-dungeon.compass', 'zelda-ooa.dungeon-items', 'Compass', 'Crown Dungeon', 'check', 1, null, '/checklists/zelda-ooa/compass.png', 18),
  ('zelda-ooa.dungeon-items.crown-dungeon.boss-key', 'zelda-ooa.dungeon-items', 'Boss Key', 'Crown Dungeon', 'check', 1, null, '/checklists/zelda-ooa/boss-key.png', 19),
  ('zelda-ooa.dungeon-items.crown-dungeon.heart-container', 'zelda-ooa.dungeon-items', 'Heart Container', 'Crown Dungeon', 'check', 1, null, '/checklists/zelda-ooa/heart-container.png', 20),
  ('zelda-ooa.dungeon-items.mermaids-cave.dungeon-map', 'zelda-ooa.dungeon-items', 'Dungeon Map', 'Mermaid''s Cave', 'check', 1, null, '/checklists/zelda-ooa/dungeon-map.png', 21),
  ('zelda-ooa.dungeon-items.mermaids-cave.compass', 'zelda-ooa.dungeon-items', 'Compass', 'Mermaid''s Cave', 'check', 1, null, '/checklists/zelda-ooa/compass.png', 22),
  ('zelda-ooa.dungeon-items.mermaids-cave.boss-key', 'zelda-ooa.dungeon-items', 'Boss Key', 'Mermaid''s Cave', 'check', 1, null, '/checklists/zelda-ooa/boss-key.png', 23),
  ('zelda-ooa.dungeon-items.mermaids-cave.heart-container', 'zelda-ooa.dungeon-items', 'Heart Container', 'Mermaid''s Cave', 'check', 1, null, '/checklists/zelda-ooa/heart-container.png', 24),
  ('zelda-ooa.dungeon-items.jabu-jabus-belly.dungeon-map', 'zelda-ooa.dungeon-items', 'Dungeon Map', 'Jabu-Jabu''s Belly', 'check', 1, null, '/checklists/zelda-ooa/dungeon-map.png', 25),
  ('zelda-ooa.dungeon-items.jabu-jabus-belly.compass', 'zelda-ooa.dungeon-items', 'Compass', 'Jabu-Jabu''s Belly', 'check', 1, null, '/checklists/zelda-ooa/compass.png', 26),
  ('zelda-ooa.dungeon-items.jabu-jabus-belly.boss-key', 'zelda-ooa.dungeon-items', 'Boss Key', 'Jabu-Jabu''s Belly', 'check', 1, null, '/checklists/zelda-ooa/boss-key.png', 27),
  ('zelda-ooa.dungeon-items.jabu-jabus-belly.heart-container', 'zelda-ooa.dungeon-items', 'Heart Container', 'Jabu-Jabu''s Belly', 'check', 1, null, '/checklists/zelda-ooa/heart-container.png', 28),
  ('zelda-ooa.dungeon-items.ancient-tomb.dungeon-map', 'zelda-ooa.dungeon-items', 'Dungeon Map', 'Ancient Tomb', 'check', 1, null, '/checklists/zelda-ooa/dungeon-map.png', 29),
  ('zelda-ooa.dungeon-items.ancient-tomb.compass', 'zelda-ooa.dungeon-items', 'Compass', 'Ancient Tomb', 'check', 1, null, '/checklists/zelda-ooa/compass.png', 30),
  ('zelda-ooa.dungeon-items.ancient-tomb.boss-key', 'zelda-ooa.dungeon-items', 'Boss Key', 'Ancient Tomb', 'check', 1, null, '/checklists/zelda-ooa/boss-key.png', 31),
  ('zelda-ooa.dungeon-items.ancient-tomb.heart-container', 'zelda-ooa.dungeon-items', 'Heart Container', 'Ancient Tomb', 'check', 1, null, '/checklists/zelda-ooa/heart-container.png', 32),
  ('zelda-ooa.other.find-all-16-patches-of-soft-soil', 'zelda-ooa.other', 'Find all 16 patches of Soft Soil', null, 'check', 1, null, '/checklists/zelda-ooa/find-all-16-patches-of-soft-soil.png', 1),
  ('zelda-ooa.other.see-bipsom-to-adulthood', 'zelda-ooa.other', 'See Bipsom to adulthood', null, 'check', 1, null, '/checklists/zelda-ooa/see-bipsom-to-adulthood.png', 2),
  ('zelda-ooa.other.complete-a-linked-game', 'zelda-ooa.other', 'Complete a Linked Game', null, 'check', 1, null, '/checklists/zelda-ooa/complete-a-linked-game.png', 3)
on conflict (id) do update set section_id = excluded.section_id, label = excluded.label, group_label = excluded.group_label, kind = excluded.kind, max_value = excluded.max_value, tiers = excluded.tiers, image = excluded.image, sort = excluded.sort;

-- Remove do banco o que não está mais neste arquivo
delete from checklist_items i using checklist_sections s
  where i.section_id = s.id and s.game_id = 'zelda-ooa'
    and i.id not in ('zelda-ooa.inventory.sword', 'zelda-ooa.inventory.shield', 'zelda-ooa.inventory.seeds', 'zelda-ooa.inventory.bombs', 'zelda-ooa.inventory.boomerang', 'zelda-ooa.inventory.harp-of-ages', 'zelda-ooa.inventory.shovel', 'zelda-ooa.inventory.power-bracelet', 'zelda-ooa.inventory.rocs-feather', 'zelda-ooa.inventory.flute', 'zelda-ooa.inventory.switch-hook', 'zelda-ooa.inventory.seed-shooter', 'zelda-ooa.inventory.bombchu', 'zelda-ooa.inventory.biggorons-sword', 'zelda-ooa.inventory.cane-of-somaria', 'zelda-ooa.essences.eternal-spirit', 'zelda-ooa.essences.ancient-wood', 'zelda-ooa.essences.echoing-howl', 'zelda-ooa.essences.burning-flame', 'zelda-ooa.essences.huge-maku-seed', 'zelda-ooa.essences.sacred-soil', 'zelda-ooa.essences.lonely-peak', 'zelda-ooa.essences.rolling-sea', 'zelda-ooa.essences.falling-star', 'zelda-ooa.equipment.trading-sequence', 'zelda-ooa.equipment.mermaid-keys', 'zelda-ooa.equipment.brother-emblem', 'zelda-ooa.equipment.tokay-eyeball', 'zelda-ooa.equipment.graveyard-key', 'zelda-ooa.equipment.crown-key', 'zelda-ooa.equipment.library-key', 'zelda-ooa.equipment.zoras-flippers', 'zelda-ooa.equipment.island-chart', 'zelda-ooa.collection.ring-box', 'zelda-ooa.collection.rings', 'zelda-ooa.collection.heart-pieces', 'zelda-ooa.dungeon-items.spirits-grave.dungeon-map', 'zelda-ooa.dungeon-items.spirits-grave.compass', 'zelda-ooa.dungeon-items.spirits-grave.boss-key', 'zelda-ooa.dungeon-items.spirits-grave.heart-container', 'zelda-ooa.dungeon-items.wing-dungeon.dungeon-map', 'zelda-ooa.dungeon-items.wing-dungeon.compass', 'zelda-ooa.dungeon-items.wing-dungeon.boss-key', 'zelda-ooa.dungeon-items.wing-dungeon.heart-container', 'zelda-ooa.dungeon-items.moonlit-grotto.dungeon-map', 'zelda-ooa.dungeon-items.moonlit-grotto.compass', 'zelda-ooa.dungeon-items.moonlit-grotto.boss-key', 'zelda-ooa.dungeon-items.moonlit-grotto.heart-container', 'zelda-ooa.dungeon-items.skull-dungeon.dungeon-map', 'zelda-ooa.dungeon-items.skull-dungeon.compass', 'zelda-ooa.dungeon-items.skull-dungeon.boss-key', 'zelda-ooa.dungeon-items.skull-dungeon.heart-container', 'zelda-ooa.dungeon-items.crown-dungeon.dungeon-map', 'zelda-ooa.dungeon-items.crown-dungeon.compass', 'zelda-ooa.dungeon-items.crown-dungeon.boss-key', 'zelda-ooa.dungeon-items.crown-dungeon.heart-container', 'zelda-ooa.dungeon-items.mermaids-cave.dungeon-map', 'zelda-ooa.dungeon-items.mermaids-cave.compass', 'zelda-ooa.dungeon-items.mermaids-cave.boss-key', 'zelda-ooa.dungeon-items.mermaids-cave.heart-container', 'zelda-ooa.dungeon-items.jabu-jabus-belly.dungeon-map', 'zelda-ooa.dungeon-items.jabu-jabus-belly.compass', 'zelda-ooa.dungeon-items.jabu-jabus-belly.boss-key', 'zelda-ooa.dungeon-items.jabu-jabus-belly.heart-container', 'zelda-ooa.dungeon-items.ancient-tomb.dungeon-map', 'zelda-ooa.dungeon-items.ancient-tomb.compass', 'zelda-ooa.dungeon-items.ancient-tomb.boss-key', 'zelda-ooa.dungeon-items.ancient-tomb.heart-container', 'zelda-ooa.other.find-all-16-patches-of-soft-soil', 'zelda-ooa.other.see-bipsom-to-adulthood', 'zelda-ooa.other.complete-a-linked-game');
delete from checklist_sections
  where game_id = 'zelda-ooa' and id not in ('zelda-ooa.inventory', 'zelda-ooa.essences', 'zelda-ooa.equipment', 'zelda-ooa.collection', 'zelda-ooa.dungeon-items', 'zelda-ooa.other');

commit;
