$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$version = (Get-Content (Join-Path $projectRoot "VERSION") -Raw).Trim()
$buildRoot = Join-Path $projectRoot "build"
$distRoot = Join-Path $projectRoot "dist"
$stage = Join-Path $buildRoot "ScholarFirefoxTool-$version"
$zipPath = Join-Path $distRoot "ScholarFirefoxTool-$version.zip"

if (Test-Path -LiteralPath $stage) {
    Remove-Item -LiteralPath $stage -Recurse -Force
}
if (Test-Path -LiteralPath $zipPath) {
    Remove-Item -LiteralPath $zipPath -Force
}

New-Item -ItemType Directory -Force -Path $stage, $distRoot | Out-Null

$items = @(
    "ABOUT.md",
    "LICENSE",
    "README.md",
    "TECHNICAL.md",
    "VERSION",
    "Initialize.cmd",
    "Start-ScholarFirefox.cmd",
    "Start-ScholarFirefox.vbs",
    "Uninstall.cmd",
    "certs",
    "src"
)

foreach ($item in $items) {
    $source = Join-Path $projectRoot $item
    if (-not (Test-Path -LiteralPath $source)) {
        throw "Missing build input: $source"
    }
    Copy-Item -LiteralPath $source -Destination $stage -Recurse -Force
}

Compress-Archive -Path (Join-Path $stage "*") -DestinationPath $zipPath -CompressionLevel Optimal

$hash = Get-FileHash -Path $zipPath -Algorithm SHA256
Write-Host "Built: $zipPath"
Write-Host "SHA256: $($hash.Hash)"
