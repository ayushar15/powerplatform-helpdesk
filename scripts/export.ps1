# Exports the HelpDesk solution from the connected environment and unpacks it into source control.
# Prerequisite: pac auth create --environment https://<your-org>.crm.dynamics.com

$SolutionName = "HelpDesk"
$Root = Split-Path -Parent $PSScriptRoot
$Out = Join-Path $Root "out"
New-Item -ItemType Directory -Force -Path $Out | Out-Null

pac solution export --name $SolutionName --path "$Out/$SolutionName.zip" --overwrite
pac solution export --name $SolutionName --path "$Out/${SolutionName}_managed.zip" --managed --overwrite

pac solution unpack --zipfile "$Out/$SolutionName.zip" --folder "$Root/solution/$SolutionName" --allowDelete --allowWrite

Write-Host "Done. Review changes in solution/$SolutionName, then commit." -ForegroundColor Green
