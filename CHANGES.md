# Changes from upstream

## TyraEdit (FastAsyncWorldEdit 2.16.3)

**Removed**
- All brushes, brush settings and brushes stored on items
- Super pickaxe, `farwand`, `lrbuild`, `floodfill`, `deltree`, `tree`, `repl`, `cycler`, `stacker`, `featureplacer`, `structureplacer`
- Commands that change the area around the player without a selection: `//fill`, `//fillr`, `//drain`, `/removeabove`, `/removebelow`, `/removenear`, `/replacenear`, `/fixwater`, `/fixlava`, `/snow`, `/thaw`, `/green`, `/ex`, `/butcher`, `/remove`
- `//regen`, `/delchunks`, `//deform`, `//generate`, `//generatebiome`, `//forest`, `//flora`, `//fall`, `//caves`, `//ores`, `//ore`, `//blob`, `//img`, `//feature`, `//structure`, `/forestgen`, `/pumpkins`, `//setblocklight`, `//setskylight`, `//removelighting`
- `//fast`, `//calc`, `//macro`, `//hmi`, `//test`
- CraftScript (`/cs`, `/.s`) and the Rhino JavaScript engine
- Schematic upload and download (`/schem share`, `/download`, `url:`), loading images from URLs, `/we debugpaste`, bStats, update checks
- `=expression` patterns and masks

**Fixed**
- WorldGuard integration: a player whose name matched a region id could edit that region. Only ownership (or an explicit permission) counts now.
- `strip-nbt` removed nothing from entities or on the single-block path because of a letter case mismatch
- Commands and tab completions that are too long (over 1024 characters) or nested too deeply (over 8 levels) are dropped before they reach the parsers
- Edits made by a player are always recorded in history, so they can be undone
- Schematic error messages no longer reveal server folders

**New defaults** (existing configs are not overwritten)
- 2 million blocks per edit, radius 64, 200 entities, 30 days of history
- Per-player schematic folders, at most 8 MB and 100 files
- Blocked: command blocks, structure blocks, jigsaws, spawners, vaults, portals, TNT, fire, lava, wither skulls, respawn anchors and similar
- `strip-nbt`: container contents, spawner data, commands
- WorldEdit command logging is on

**Kept**: selections, `//set`, `//replace`, `//walls`, `//stack`, `//move`, `//copy`/`//cut`/`//paste`, shapes, local schematics, undo/redo, `//history` rollback, `/tool inspect`, `/tool info`, snapshot restore.

Only the 1.21.11 adapter is included in the jar.

## TyraGuard (WorldGuard 7.0.17)

- 19 fixes from 7.0.18-7.0.22 and the commits after it, with their original authors (`patches/worldguard/0001`-`0019`)
- Removed: `/slay`, `/stack`, pastebin upload of reports and profiles, bStats
- On by default: no block damage from creepers, withers, the dragon, fireballs or TNT; no fire spread, lava fire or lightning fire; no enderman griefing; no mob damage to paintings, item frames or armor stands; no zombie door breaking; no crop or egg trampling; no liquids flowing into regions; infinite stacks are removed
- `/op` and `/deop` only work from the console by default
