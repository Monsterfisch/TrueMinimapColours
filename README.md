# True Minimap Colours

A UCP3 module for Stronghold Crusader and Stronghold Crusader Extreme: the minimap and the map
previews show the ground in the colours of the real ground pictures (texture packs included)
instead of the game's fixed colour table. See
[module/locale/description-en.md](module/locale/description-en.md).

## Install

Copy `module/` into `ucp/modules/true-minimap-colours-<version>` (or install the release zip in
the UCP3 GUI), press **F5** and enable **True Minimap Colours**.

## How it works

- The game colours the minimap from one table (OpenSHC `MiniMapDefinedData`, VAN `0xB39364`):
  `renderMinimapTileColors` (VAN `0x4B58D0`) sorts every tile into one of 15 kinds of ground by its
  logic flags and picks one of 4 or 8 speckle variants by the random layer.
- Every tile's ground picture is its GfxLayer frame; the pixels are at
  `[TextureRenderCore+0x78] + offsets[frame]` (diamond + optional TGX part), in screen format.
- When the whole minimap is redrawn (`setTileColorsDependingOnMapSize(0, 100)`: map start,
  rotation) an asm filter calls lua, which averages the ground pictures (only frames of the ground
  gm1 files) per kind over the map and rewrites the table, keeping the game's speckle offsets.
- Which pictures each kind used is kept in `ucp/true-minimap-colours.lua`; the colours of all maps
  are computed from it with the pictures loaded in the current game.
- Saved previews are 8 bit + a 256 colour 555 palette; `convertLoadedMinimapColors` gets a hook
  before it reads the palette, which swaps every colour the old table can produce (all light
  levels) for the new one.
