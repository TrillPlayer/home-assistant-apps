#!/bin/bash
set -euo pipefail
folder=$(mktemp -d)
id=
cleanup() {
    if [[ -n $id ]]; then docker rm -f "$id" >/dev/null; fi
    rm -f "$folder/options.json"
    rmdir "$folder"
}
trap cleanup EXIT
echo '{"name":"Study","server":"127.0.0.1","extra_players":[{"id":"room","name":"Desk","sink":"usb","power_entity":"switch.desk_amp"}]}' > "$folder/options.json"
id=$(docker run -d --network none --tmpfs /tmp --tmpfs /data:mode=700 \
    --mount "type=bind,source=$folder/options.json,target=/data/options.json,readonly" trill-test)
for i in {1..20}; do
    if docker logs "$id" 2>&1 | grep -Fq '[room] Desk on usb'; then break; fi
    sleep .25
done
logs=$(docker logs "$id" 2>&1)
echo "$logs"
grep -Fq '[main] Study on HA audio output' <<< "$logs"
grep -Fq '[room] Desk on usb' <<< "$logs"
docker exec "$id" test -x /opt/trill/power.sh
docker exec "$id" grep -E '^Uid:[[:space:]]+65530' /proc/1/status
docker exec "$id" grep -E '^CapEff:[[:space:]]+0+$' /proc/1/status
docker stop -t 8 "$id"
test "$(docker inspect -f '{{.State.ExitCode}}' "$id")" = 0
