# Experiment 10.1 — Satellite Docker Image Security Scanning

## Aim
Scan a Satellite Monitoring Docker image using Trivy and display identified vulnerabilities.

## Prerequisites
- Git
- Docker (Docker Desktop on Windows/macOS), running
- Trivy available on PATH: https://trivy.dev/docs/latest/getting-started/installation/
- Internet for the first image pull and vulnerability database download

On macOS: `brew install trivy`. On Windows, install Trivy using the official instructions above and reopen your terminal.

## Reproduce after cloning
Replace YOUR-USERNAME with your GitHub username (and adjust repository name if necessary).

```sh
git clone https://github.com/YOUR-USERNAME/satellite-security.git
cd satellite-security
```

macOS/Linux: `bash run.sh`

Windows PowerShell: `powershell -ExecutionPolicy Bypass -File .\run.ps1`

Alternatively, run these commands individually on either platform:

```sh
docker build -t satellite-monitor .
docker run --rm satellite-monitor
trivy image --scanners vuln --format table --output report.txt satellite-monitor
```

Display report on macOS/Linux: `cat report.txt`.
On Windows PowerShell: `Get-Content report.txt`.

Optional high/critical-only scan:

```sh
trivy image --scanners vuln --severity HIGH,CRITICAL satellite-monitor
```

## Expected result
Application prints `Satellite Anomaly Detected`. Trivy displays actual CVE IDs, affected packages, severity, installed versions and fixed versions where available. The report is generated locally as `report.txt` and is excluded from Git. Counts vary by image version and database date; zero findings are possible. The base image tag is mutable, so exact vulnerability counts are not guaranteed to reproduce.

## Conclusion (after executing)
The Satellite Monitoring Docker image was scanned using Trivy and the vulnerability report was displayed.
