#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
root=$(cd .. && pwd)
lab="$root/interlis-lab-web-component"
thoth="$root/thoth"
(cd "$lab" && npm run build)
(cd "$thoth" && ./gradlew :thoth-biblios:fatJar "-PinterlisLabDist=$lab/dist")
mkdir -p build
sed "s|url: https://github.com/edigonzales/learn_interlis_guru.git|url: $PWD|" biblios.yml > biblios.local.yml
exec java -jar "$thoth"/thoth-biblios/build/libs/*-all.jar "${@:-build}" --config biblios.local.yml --output "$PWD/build/site" --use-local-working-tree
