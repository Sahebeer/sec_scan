#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
docker build -t satellite-monitor .
docker run --rm satellite-monitor
trivy image --scanners vuln --format table --output report.txt satellite-monitor
cat report.txt
