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
- Each kind of ground keeps the game's light and dark speckles around its new colour (can be
  switched off).

Buildings, walls, units, player colours and trees on the minimap are not changed.
