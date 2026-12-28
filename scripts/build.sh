#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
root=$(cd .. && pwd)
thoth="$root/thoth"
"$root/docs_interlis_guru/scripts/prepare-local.sh" "$PWD"
mkdir -p build
sed "s|url: https://github.com/edigonzales/learn_interlis_guru.git|url: $PWD|" biblios.yml > biblios.local.yml
exec java -jar "$thoth"/thoth-biblios/build/libs/*-all.jar "${@:-build}" --config biblios.local.yml --output "$PWD/build/site" --use-local-working-tree
