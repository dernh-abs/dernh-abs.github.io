$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot

$src = Get-ChildItem -Filter *.html | Where-Object { $_.Name -ne 'index.html' } | Select-Object -First 1
if (-not $src) { Write-Host 'No source html found.'; exit 1 }

Copy-Item $src.FullName 'index.html' -Force
Write-Host ('Synced: ' + $src.Name + ' -> index.html')

git add -A
$msg = 'update ' + (Get-Date -Format 'yyyy-MM-dd HH:mm')
git commit -m $msg
if ($LASTEXITCODE -ne 0) { Write-Host 'Nothing to commit, pushing anyway.' }

git push
if ($LASTEXITCODE -ne 0) { Write-Host 'Push failed. Check credentials.'; exit 1 }
Write-Host 'Pushed to GitHub. Pages will rebuild in about a minute.'
