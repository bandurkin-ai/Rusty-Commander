#!/bin/sh
set -eu
project_dir=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
cd "$project_dir"
./tools/blood.sh check
./tools/blood.sh test
./tools/blood.sh lint
./tools/blood.sh build -o commander
python3 tools/smoke.py
