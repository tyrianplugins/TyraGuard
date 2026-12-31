# TyraEdit + TyraGuard

Hardened FastAsyncWorldEdit and WorldGuard for Minecraft 1.21.11 (Paper, Purpur, Tyrian; Java 21).

This repository does not carry the full upstream sources, only the patches applied to pinned versions:

| | Base | Patches |
|---|---|---|
| TyraEdit | FastAsyncWorldEdit 2.16.3 | `patches/fawe` |
| TyraGuard | WorldGuard 7.0.17 + 19 later fixes | `patches/worldguard` |

The internal plugin names (`FastAsyncWorldEdit`, `WorldGuard`) and the API packages are unchanged, so plugins that depend on them still find them. Plugins that use the removed classes (brushes, tools, CraftScript) will not work.

## Building

```
scripts/prepare.sh     # download the upstream sources and apply the patches
scripts/build.sh       # build both jars into dist/ (needs JDK 25 and 21)
scripts/smoke-test.sh  # start both plugins on a real Paper server
```

GitHub Actions runs the same steps on every push and only publishes a release if the server test passes.

## Installing

1. Stop the server and back up `plugins/FastAsyncWorldEdit` and `plugins/WorldGuard`.
2. Delete the old FAWE/WorldEdit and WorldGuard jars and add the two new ones.
3. **Existing configs are not overwritten.** To get the new defaults, rename your old `config.yml` and `worldedit-config.yml` (FAWE), and `config.yml` and `worlds/<world>/config.yml` (WorldGuard). Leave the `regions.yml` files alone: they hold your regions.

See [CHANGES.md](CHANGES.md) for the full list of changes. Licences: GPLv3 (FAWE) and LGPLv3 (WorldGuard), see the `LICENSE-*` files.
