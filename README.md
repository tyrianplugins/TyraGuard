# TyraEdit + TyraGuard

Megerősített FastAsyncWorldEdit és WorldGuard Minecraft 1.21.11-hez (Paper, Purpur, Tyrian; Java 21).

A repó nem tartalmazza a teljes upstream forrást, csak a rögzített verziókra kerülő patcheket:

| | Alap | Patchek |
|---|---|---|
| TyraEdit | FastAsyncWorldEdit 2.16.3 | `patches/fawe` |
| TyraGuard | WorldGuard 7.0.17 + 19 későbbi javítás | `patches/worldguard` |

A pluginok belső neve (`FastAsyncWorldEdit`, `WorldGuard`) és az API csomagnevei nem változtak, így a rájuk épülő pluginok megtalálják őket. Az eltávolított osztályokat (brush, tool, CraftScript) használó pluginok viszont nem fognak működni.

## Build

```
scripts/prepare.sh     # források letöltése és patchelése
scripts/build.sh       # dist/ mappába kerülnek a jarok (JDK 25 és 21 kell)
scripts/smoke-test.sh  # valódi Paper szerveren elindítja mindkettőt
```

A GitHub Actions minden pushnál ugyanezt futtatja, és csak akkor ad ki release-t, ha a szerverteszt is átment.

## Telepítés

1. Állítsd le a szervert, és ments a `plugins/FastAsyncWorldEdit` és a `plugins/WorldGuard` mappáról.
2. Töröld a régi FAWE/WorldEdit és WorldGuard jart, és tedd be a két újat.
3. **A meglévő configokat a plugin nem írja felül.** Az új alapértékekhez nevezd át a régi `config.yml` és `worldedit-config.yml` fájlt, a WorldGuardnál pedig a `config.yml`-t és a világonkénti `worlds/<világ>/config.yml` fájlokat. A `regions.yml` fájlokhoz ne nyúlj, azokban vannak a régióid.

A változások listája: [CHANGES.md](CHANGES.md). Licenc: GPLv3 (FAWE) és LGPLv3 (WorldGuard), lásd a `LICENSE-*` fájlokat.
