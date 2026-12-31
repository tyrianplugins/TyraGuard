#!/usr/bin/env bash
# Builds both plugins into dist/. Needs JDK 25 and JDK 21 (Gradle toolchains find or download them).
set -euo pipefail
cd "$(dirname "$0")/.."
ROOT=$PWD
source upstream.properties
[ -d work/fawe ] && [ -d work/worldguard ] || scripts/prepare.sh
rm -rf dist && mkdir dist
(cd work/fawe && ./gradlew --no-daemon :worldedit-core:test :worldedit-bukkit:shadowJar)
(cd work/worldguard && ./gradlew --no-daemon :worldguard-core:test :worldguard-bukkit:shadowJar)
fawe=(work/fawe/worldedit-bukkit/build/libs/FastAsyncWorldEdit-Paper-*.jar)
wg=(work/worldguard/worldguard-bukkit/build/libs/*-dist.jar)
[ -f "${wg[0]}" ] || wg=($(ls -S work/worldguard/worldguard-bukkit/build/libs/*.jar | grep -vE 'sources|javadoc' | head -1))
cp "${fawe[0]}" "dist/TyraEdit-$fawe_tag-mc$minecraft.jar"
cp "${wg[0]}" "dist/TyraGuard-$worldguard_tag-mc$minecraft.jar"
(cd dist && sha256sum ./*.jar > SHA256SUMS && cat SHA256SUMS)
