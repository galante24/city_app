param(
  [string]$Branch = "iphone-pwa"
)

$ErrorActionPreference = "Stop"
$root = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
Set-Location $root

flutter pub get
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

flutter analyze
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

git push origin "HEAD:$Branch"
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host "PWA/iPhone version pushed to branch $Branch. GitHub Pages will build only the web/PWA artifact."
