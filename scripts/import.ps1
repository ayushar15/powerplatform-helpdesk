# Packs the HelpDesk solution from source and imports it into the connected environment.
# Prerequisite: pac auth create --environment https://<your-org>.crm.dynamics.com

$SolutionName = "HelpDesk"
$Root = Split-Path -Parent $PSScriptRoot
$Out = Join-Path $Root "out"
New-Item -ItemType Directory -Force -Path $Out | Out-Null

pac solution pack --folder "$Root/solution/$SolutionName" --zipfile "$Out/$SolutionName.zip"
pac solution import --path "$Out/$SolutionName.zip" --publish-changes

Write-Host "Imported $SolutionName." -ForegroundColor Green
