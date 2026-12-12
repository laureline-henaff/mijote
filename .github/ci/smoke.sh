#!/usr/bin/env bash
set -euo pipefail

npm ci
npm run migrate

node --require dotenv/config server.js &
server_pid=$!
trap 'kill "$server_pid" 2>/dev/null || true' EXIT

base_url="http://127.0.0.1:${PORT}"
curl --fail --silent --show-error --retry 10 --retry-connrefused \
    --retry-max-time 20 --max-time 5 "$base_url/" --output /dev/null

for target in \
    /recettes.html \
    /ingredients.html \
    /statistiques.html \
    /vendor/bootstrap/css/bootstrap.min.css \
    /vendor/bootstrap/js/bootstrap.bundle.min.js \
    /vendor/bootstrap-icons/bootstrap-icons.css \
    /vendor/bootstrap-icons/fonts/bootstrap-icons.woff2 \
    /vendor/jquery/jquery.min.js \
    /vendor/chart.js/chart.umd.js
do
    curl --fail --silent --show-error --max-time 5 "$base_url$target" --output /dev/null
done

node --input-type=module <<'JS'
import assert from 'node:assert/strict'

for (const [resource, example] of [
    ['ingredients', 'aubergine'],
    ['recettes', 'Ratatouille'],
]) {
    const response = await fetch(`http://127.0.0.1:${process.env.PORT}/api/${resource}`, {
        signal: AbortSignal.timeout(5000),
    })
    assert.equal(response.status, 200, resource)
    const items = await response.json()
    assert.ok(Array.isArray(items) && items.some(item => item.nom === example), resource)
}
JS
