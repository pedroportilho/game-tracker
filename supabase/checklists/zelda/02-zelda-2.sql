-- Checklist: Zelda II: The Adventure of Link (zelda-2)
-- Gerado por scripts/export-checklists.mjs (npm run checklists:export).
-- Pode rodar de novo no SQL Editor do Supabase: atualiza tudo e remove o que
-- saiu do arquivo. Depois, "Recarregar checklists" em Configurações.

begin;

insert into checklist_games (id, franchise_id, name, logo, sort, variant_of, variant_label) values
  ('zelda-2', 'zelda', 'Zelda II: The Adventure of Link', '/checklists/zelda-2/logo.png', 2, null, null)
on conflict (id) do update set franchise_id = excluded.franchise_id, name = excluded.name, logo = excluded.logo, sort = excluded.sort, variant_of = excluded.variant_of, variant_label = excluded.variant_label;

insert into checklist_sections (id, game_id, name, layout, weight, sort) values
  ('zelda-2.inventory', 'zelda-2', 'Inventory', 'grid', 1, 1),
  ('zelda-2.spells', 'zelda-2', 'Spells', 'grid', 1, 2),
  ('zelda-2.collection', 'zelda-2', 'Collection', 'grid', 1, 3),
  ('zelda-2.palaces', 'zelda-2', 'Palaces', 'list', 1, 4),
  ('zelda-2.other', 'zelda-2', 'Other', 'grid', 1, 5)
on conflict (id) do update set game_id = excluded.game_id, name = excluded.name, layout = excluded.layout, weight = excluded.weight, sort = excluded.sort;

insert into checklist_items (id, section_id, label, group_label, kind, max_value, tiers, image, sort) values
  ('zelda-2.inventory.candle', 'zelda-2.inventory', 'Candle', null, 'check', 1, null, '/checklists/zelda-2/candle.png', 1),
  ('zelda-2.inventory.hammer', 'zelda-2.inventory', 'Hammer', null, 'check', 1, null, '/checklists/zelda-2/hammer.png', 2),
  ('zelda-2.inventory.handy-glove', 'zelda-2.inventory', 'Handy Glove', null, 'check', 1, null, '/checklists/zelda-2/handy-glove.png', 3),
  ('zelda-2.inventory.raft', 'zelda-2.inventory', 'Raft', null, 'check', 1, null, '/checklists/zelda-2/raft.png', 4),
  ('zelda-2.inventory.boots', 'zelda-2.inventory', 'Boots', null, 'check', 1, null, '/checklists/zelda-2/boots.png', 5),
  ('zelda-2.inventory.flute', 'zelda-2.inventory', 'Flute', null, 'check', 1, null, '/checklists/zelda-2/flute.png', 6),
  ('zelda-2.inventory.magical-key', 'zelda-2.inventory', 'Magical Key', null, 'check', 1, null, '/checklists/zelda-2/magical-key.png', 7),
  ('zelda-2.inventory.cross', 'zelda-2.inventory', 'Cross', null, 'check', 1, null, '/checklists/zelda-2/cross.png', 8),
  ('zelda-2.spells.shield', 'zelda-2.spells', 'Shield', null, 'check', 1, null, '/checklists/zelda-2/shield.png', 1),
  ('zelda-2.spells.jump', 'zelda-2.spells', 'Jump', null, 'check', 1, null, '/checklists/zelda-2/jump.png', 2),
  ('zelda-2.spells.life', 'zelda-2.spells', 'Life', null, 'check', 1, null, '/checklists/zelda-2/life.png', 3),
  ('zelda-2.spells.fairy', 'zelda-2.spells', 'Fairy', null, 'check', 1, null, '/checklists/zelda-2/fairy.png', 4),
  ('zelda-2.spells.fire', 'zelda-2.spells', 'Fire', null, 'check', 1, null, '/checklists/zelda-2/fire.png', 5),
  ('zelda-2.spells.reflect', 'zelda-2.spells', 'Reflect', null, 'check', 1, null, '/checklists/zelda-2/reflect.png', 6),
  ('zelda-2.spells.spell', 'zelda-2.spells', 'Spell', null, 'check', 1, null, '/checklists/zelda-2/spell.png', 7),
  ('zelda-2.spells.thunder', 'zelda-2.spells', 'Thunder', null, 'check', 1, null, '/checklists/zelda-2/thunder.png', 8),
  ('zelda-2.collection.heart-containers', 'zelda-2.collection', 'Heart Containers', null, 'count', 4, null, '/checklists/zelda-2/heart-containers.png', 1),
  ('zelda-2.collection.magic-containers', 'zelda-2.collection', 'Magic Containers', null, 'count', 4, null, '/checklists/zelda-2/magic-containers.png', 2),
  ('zelda-2.collection.treasure-bags', 'zelda-2.collection', 'Treasure Bags', null, 'count', 29, null, '/checklists/zelda-2/treasure-bags.png', 3),
  ('zelda-2.collection.link-dolls', 'zelda-2.collection', 'Link Dolls', null, 'count', 6, null, '/checklists/zelda-2/link-dolls.png', 4),
  ('zelda-2.palaces.parapa-palace', 'zelda-2.palaces', 'Parapa Palace', null, 'check', 1, null, null, 1),
  ('zelda-2.palaces.midoro-palace', 'zelda-2.palaces', 'Midoro Palace', null, 'check', 1, null, null, 2),
  ('zelda-2.palaces.island-palace', 'zelda-2.palaces', 'Island Palace', null, 'check', 1, null, null, 3),
  ('zelda-2.palaces.maze-island-palace', 'zelda-2.palaces', 'Maze Island Palace', null, 'check', 1, null, null, 4),
  ('zelda-2.palaces.palace-on-the-sea', 'zelda-2.palaces', 'Palace on the Sea', null, 'check', 1, null, null, 5),
  ('zelda-2.palaces.three-eye-rock-palace', 'zelda-2.palaces', 'Three Eye Rock Palace', null, 'check', 1, null, null, 6),
  ('zelda-2.palaces.great-palace', 'zelda-2.palaces', 'Great Palace', null, 'check', 1, null, null, 7),
  ('zelda-2.other.upgrade-life-to-level-8', 'zelda-2.other', 'Upgrade Life to level 8', null, 'check', 1, null, '/checklists/zelda-2/heart-containers.png', 1),
  ('zelda-2.other.upgrade-magic-to-level-8', 'zelda-2.other', 'Upgrade Magic to level 8', null, 'check', 1, null, '/checklists/zelda-2/upgrade-magic-to-level-8.png', 2),
  ('zelda-2.other.upgrade-attack-to-level-8', 'zelda-2.other', 'Upgrade Attack to level 8', null, 'check', 1, null, '/checklists/zelda-2/upgrade-attack-to-level-8.png', 3),
  ('zelda-2.other.learn-the-jump-thrust', 'zelda-2.other', 'Learn the Jump Thrust', null, 'check', 1, null, '/checklists/zelda-2/learn-the-jump-thrust.png', 4),
  ('zelda-2.other.learn-the-down-thrust', 'zelda-2.other', 'Learn the Down Thrust', null, 'check', 1, null, '/checklists/zelda-2/learn-the-down-thrust.png', 5)
on conflict (id) do update set section_id = excluded.section_id, label = excluded.label, group_label = excluded.group_label, kind = excluded.kind, max_value = excluded.max_value, tiers = excluded.tiers, image = excluded.image, sort = excluded.sort;

-- Remove do banco o que não está mais neste arquivo
delete from checklist_items i using checklist_sections s
  where i.section_id = s.id and s.game_id = 'zelda-2'
    and i.id not in ('zelda-2.inventory.candle', 'zelda-2.inventory.hammer', 'zelda-2.inventory.handy-glove', 'zelda-2.inventory.raft', 'zelda-2.inventory.boots', 'zelda-2.inventory.flute', 'zelda-2.inventory.magical-key', 'zelda-2.inventory.cross', 'zelda-2.spells.shield', 'zelda-2.spells.jump', 'zelda-2.spells.life', 'zelda-2.spells.fairy', 'zelda-2.spells.fire', 'zelda-2.spells.reflect', 'zelda-2.spells.spell', 'zelda-2.spells.thunder', 'zelda-2.collection.heart-containers', 'zelda-2.collection.magic-containers', 'zelda-2.collection.treasure-bags', 'zelda-2.collection.link-dolls', 'zelda-2.palaces.parapa-palace', 'zelda-2.palaces.midoro-palace', 'zelda-2.palaces.island-palace', 'zelda-2.palaces.maze-island-palace', 'zelda-2.palaces.palace-on-the-sea', 'zelda-2.palaces.three-eye-rock-palace', 'zelda-2.palaces.great-palace', 'zelda-2.other.upgrade-life-to-level-8', 'zelda-2.other.upgrade-magic-to-level-8', 'zelda-2.other.upgrade-attack-to-level-8', 'zelda-2.other.learn-the-jump-thrust', 'zelda-2.other.learn-the-down-thrust');
delete from checklist_sections
  where game_id = 'zelda-2' and id not in ('zelda-2.inventory', 'zelda-2.spells', 'zelda-2.collection', 'zelda-2.palaces', 'zelda-2.other');

commit;
