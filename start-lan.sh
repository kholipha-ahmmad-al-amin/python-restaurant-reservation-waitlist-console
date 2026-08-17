#!/usr/bin/env bash
set -euo pipefail
python3 -m http.server 10020 --bind 0.0.0.0
