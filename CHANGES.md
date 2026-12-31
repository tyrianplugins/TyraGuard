# Változások az upstreamhez képest

## TyraEdit (FastAsyncWorldEdit 2.16.3)

**Eltávolítva**
- Minden brush, a brush-beállítások és a brusht tároló tárgyak kezelése
- Super pickaxe, `farwand`, `lrbuild`, `floodfill`, `deltree`, `tree`, `repl`, `cycler`, `stacker`, `featureplacer`, `structureplacer`
- Kijelölés nélkül romboló parancsok: `//fill`, `//fillr`, `//drain`, `/removeabove`, `/removebelow`, `/removenear`, `/replacenear`, `/fixwater`, `/fixlava`, `/snow`, `/thaw`, `/green`, `/ex`, `/butcher`, `/remove`
- `//regen`, `/delchunks`, `//deform`, `//generate`, `//generatebiome`, `//forest`, `//flora`, `//fall`, `//caves`, `//ores`, `//ore`, `//blob`, `//img`, `//feature`, `//structure`, `/forestgen`, `/pumpkins`, `//setblocklight`, `//setskylight`, `//removelighting`
- `//fast`, `//calc`, `//macro`, `//hmi`, `//test`
- CraftScript (`/cs`, `/.s`) és a Rhino JavaScript motor
- Schematic feltöltés és letöltés (`/schem share`, `/download`, `url:`), képletöltés URL-ről, `/we debugpaste`, bStats, frissítés-ellenőrzés
- `=kifejezés` pattern és mask

**Javítva**
- WorldGuard-integráció: akinek a neve megegyezett egy régió nevével, szerkeszthette azt a régiót. Most csak a tulajdonjog (és a külön jogosultság) számít.
- `strip-nbt`: az entitásoknál és az egyblokkos útvonalon a szűrő kis- és nagybetűk eltérése miatt nem törölt semmit
- A túl hosszú (1024 karakter felett) vagy túl mélyen egymásba ágyazott (8 szint felett) parancsokat és tab-kiegészítéseket a parser előtt eldobja
- Játékos szerkesztése mindig bekerül a historyba, így visszavonható
- A schematic hibaüzenetek nem írják ki a szerver mappáit

**Új alapértékek** (meglévő configot nem írnak felül)
- 2 millió blokk/szerkesztés, 64-es sugár, 200 entitás, 30 napos history
- Játékosonkénti schematic mappa, legfeljebb 8 MB és 100 fájl
- Tiltott blokkok: command block, structure block, jigsaw, spawner, vault, portálok, TNT, tűz, láva, wither koponya, respawn anchor és társaik
- `strip-nbt`: tárolók tartalma, spawner adat, parancsok
- WorldEdit parancsok naplózása bekapcsolva

**Megmaradt**: kijelölés, `//set`, `//replace`, `//walls`, `//stack`, `//move`, `//copy`/`//cut`/`//paste`, alakzatok, helyi schematic, undo/redo, `//history` rollback, `/tool inspect`, `/tool info`, snapshot-visszaállítás.

Csak a 1.21.11-es adapter maradt a jarban.

## TyraGuard (WorldGuard 7.0.17)

- 19 javítás a 7.0.18-7.0.22 és az utána következő commitokból (az eredeti szerzőkkel: `patches/worldguard/0001`-`0019`)
- Eltávolítva: `/slay`, `/stack`, a riportok és profilok pastebin feltöltése, bStats
- Alapból bekapcsolva: creeper, wither, sárkány, fireball és TNT blokksebzés tiltása, tűzterjedés és lávatűz tiltása, villám okozta tűz tiltása, enderman griefelés, festmény/item frame/armor stand rombolás, zombi ajtótörés, termés- és tojástaposás, folyadék befolyása régióba, végtelen stackek törlése
- `/op` és `/deop` alapból csak konzolból
