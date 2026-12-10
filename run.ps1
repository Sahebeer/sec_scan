$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
docker build -t satellite-monitor .
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
docker run --rm satellite-monitor
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
trivy image --scanners vuln --format table --output report.txt satellite-monitor
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
Get-Content report.txt
