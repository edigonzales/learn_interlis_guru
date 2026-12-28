#!/bin/sh
# From the site root, install the exact tested renderer and component distributions.
set -eu
archive=$(node -p 'require("./components.lock.json").archive')
if [ "$#" = 0 ]; then
  mkdir -p build
  file="build/$archive"
  curl -fsSL "${COMPONENT_RELEASE_BASE:?Missing release URL}/$archive" -o "$file"
else
  file=$1
fi
node --input-type=module - "$file" <<'JS'
import {readFileSync} from 'node:fs'
import {createHash} from 'node:crypto'
const expected=JSON.parse(readFileSync('components.lock.json')).sha256
if(createHash('sha256').update(readFileSync(process.argv[2])).digest('hex')!==expected)
  throw Error('Unexpected release checksum')
JS
tar xzf "$file"
