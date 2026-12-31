#!/usr/bin/env bash
# Fetches the pinned upstream sources into work/ and applies the patches.
set -euo pipefail
cd "$(dirname "$0")/.."
ROOT=$PWD
source upstream.properties
export GIT_COMMITTER_NAME="TyraEdit build" GIT_COMMITTER_EMAIL="build@localhost" GIT_AUTHOR_NAME="TyraEdit build" GIT_AUTHOR_EMAIL="build@localhost"

fetch() { # dir repo tag commit
  rm -rf "work/$1"
  git clone -q --depth 1 --branch "$3" "$2" "work/$1"
  local head; head=$(git -C "work/$1" rev-parse HEAD)
  if [ "$head" != "$4" ]; then
    echo "ERROR: $2 tag $3 points at $head, expected $4 - refusing to build a moved tag" >&2
    exit 1
  fi
}

mkdir -p work
fetch fawe "$fawe_repo" "$fawe_tag" "$fawe_commit"
fetch worldguard "$worldguard_repo" "$worldguard_tag" "$worldguard_commit"

cd "$ROOT/work/fawe"
xargs -d '\n' git rm -q -- < "$ROOT/patches/fawe/removed-files.txt"
git apply --index "$ROOT"/patches/fawe/*.patch
git commit -q -m "TyraEdit patches"

cd "$ROOT/work/worldguard"
git am -q "$ROOT"/patches/worldguard/*.patch
echo "Sources ready in work/"
