# True Minimap Colours

The minimap and the map previews show the ground in the colours you actually see in the game.

The game paints its minimap from a fixed list of colours, one per kind of ground, that often
does not match the ground pictures (and never matches a texture pack). This module looks at the
real ground pictures the game has loaded - including pictures replaced by texture mods - and uses
their average colour instead:

- **When a map starts** (game, skirmish, map editor), every kind of ground (sand, earth, grass,
  scrub, thick scrub, beach, rocks, boulders, pebbles, iron, marsh, sea, river, ford) gets the
  average colour of the ground pictures drawn on that map.
- What it learns is remembered between games, so the colours are right from the very start of
  the next game, also for maps you have not played yet.
- **Map previews** in the load, save and map lists are recoloured to match, also for maps saved
  before. Maps saved with this module already store the new colours.
- Units are drawn bigger on the minimap so they are easier to see (dot size is a setting,
  1 = like the normal game).
- Hill shading: ground rising towards the top left is lit and ground falling away is shaded, so
  hills, valleys and cliffs show on the minimap and the map previews (strength is a setting).
- The game's light and dark speckles and its dark shading on slopes can be toned down or switched
  off (by default the speckles are cut to 20 % and slopes are shaded like the normal game).
- Raised ground keeps its own colour (the normal game paints everything higher up in one sand
  colour), and the minimap gets brighter the higher the ground is, so hills and plateaus stand out.
  Both the height brightness and the overall brightness can be set.

Buildings, walls, units, player colours and trees on the minimap are not changed.
