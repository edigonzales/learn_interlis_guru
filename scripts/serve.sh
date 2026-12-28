#!/bin/sh
set -eu
exec "$(dirname "$0")/build.sh" serve --port "${1:-8092}"
