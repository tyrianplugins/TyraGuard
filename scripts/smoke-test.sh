#!/usr/bin/env bash
# Boots a real Paper server with both plugins and checks that they enable and that the removed commands are gone.
set -euo pipefail
cd "$(dirname "$0")/.."
source upstream.properties
UA="TyraEdit-CI (https://github.com/tyrianplugins)"
rm -rf work/server && mkdir -p work/server/plugins
url=$(curl -fsSL -A "$UA" "https://fill.papermc.io/v3/projects/paper/versions/$minecraft/builds/latest" | jq -r '.downloads["server:default"].url')
curl -fsSL -A "$UA" -o work/server/paper.jar "$url"
cp dist/*.jar work/server/plugins/
cd work/server
echo "eula=true" > eula.txt
printf 'online-mode=false\nlevel-type=minecraft\\:flat\nserver-ip=127.0.0.1\n' > server.properties
mkfifo in
java -Xmx2G -jar paper.jar --nogui < in > server.log 2>&1 &
pid=$!
exec 3> in
trap 'kill $pid 2>/dev/null || true' EXIT
for _ in $(seq 180); do grep -q 'Done (' server.log && break; kill -0 $pid || break; sleep 2; done
fail() { echo "SMOKE TEST FAILED: $1"; tail -150 server.log; exit 1; }
grep -q 'Done (' server.log || fail "server did not start"

gone="//regen //fill //drain //calc //fast brush superpickaxe cs butcher remove removenear removeabove replacenear forestgen delchunks slay stack"
for c in $gone; do echo "$c" >&3; sleep 0.3; done
sleep 2
expected=$(wc -w <<< "$gone")
actual=$(grep -c 'Unknown or incomplete command\|Unknown command' server.log || true)
[ "$actual" -ge "$expected" ] || fail "only $actual of $expected removed commands are unknown"
echo "worldedit version" >&3; echo "wg version" >&3; echo "rg list -w world" >&3
sleep 3

# a real edit through the 1.21.11 adapter, then undo (the console strips one leading slash)
echo "forceload add 0 0" >&3; sleep 1
for c in "//world world" "//pos1 0,100,0" "//pos2 3,103,3" "//set diamond_block"; do echo "$c" >&3; sleep 1; done
sleep 4
echo "execute if block 0 100 0 minecraft:diamond_block if block 3 103 3 minecraft:diamond_block run say EDIT_OK" >&3; sleep 1
echo "undo" >&3; sleep 4
echo "execute if block 0 100 0 minecraft:air if block 3 103 3 minecraft:air run say UNDO_OK" >&3; sleep 1
# TNT is on the default blocked list, but the console is exempt from limits, so it is not tested here
echo stop >&3
for _ in $(seq 60); do kill -0 $pid 2>/dev/null || break; sleep 1; done

grep -qE 'Error occurred while enabling|Could not load .*plugins|NoClassDefFoundError|NoSuchMethodError|UnsupportedClassVersionError' server.log && fail "plugin error in log"
grep -q 'Enabling FastAsyncWorldEdit' server.log || fail "TyraEdit was not enabled"
grep -q 'Enabling WorldGuard' server.log || fail "TyraGuard was not enabled"
grep -qE '\\[(Server|Not Secure).*EDIT_OK|\\] EDIT_OK'  server.log || fail "the //set edit did not change the blocks"
grep -qE '\\[(Server|Not Secure).*UNDO_OK|\\] UNDO_OK'  server.log || fail "undo did not restore the blocks"
echo "----- server log -----"; cat server.log; echo "----- end of server log -----"
echo "Smoke test passed: both plugins enabled, $expected removed commands are gone, edit and undo work."
