#!/bin/sh
set -eu
project_dir=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
blood_bin=${BLOOD_BIN:-"$project_dir/.toolchain/blood-0.0.28/blood"}
if [ ! -x "$blood_bin" ]; then
    blood_bin=$(command -v blood || true)
fi
if [ -z "$blood_bin" ] || [ ! -x "$blood_bin" ]; then
    echo 'Blood не найден. Запустите python3 tools/bootstrap.py или задайте BLOOD_BIN.' >&2
    exit 1
fi
case "$("$blood_bin" --version)" in
    'blood 0.0.28 '*) ;;
    *) echo 'Для этого этапа переноса требуется Blood 0.0.28.' >&2; exit 1 ;;
esac
cd "$project_dir"
exec "$blood_bin" "$@"
