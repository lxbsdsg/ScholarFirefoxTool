$ErrorActionPreference = "Stop"

. (Join-Path $PSScriptRoot "Common.ps1")

$runtime = Get-ScholarRuntime
$running = Get-ScholarRuntimeProcesses -ProfileDir $runtime.ProfileDir

if ($running) {
    throw "Close the Scholar Firefox window before uninstalling."
}

if (Test-Path -LiteralPath $runtime.MarkerPath) {
    $ownedThumbprint = (Get-Content -LiteralPath $runtime.MarkerPath -Raw).Trim()
    if ($ownedThumbprint) {
        Get-ChildItem "Cert:\CurrentUser\Root" |
            Where-Object { $_.Thumbprint -eq $ownedThumbprint } |
            Remove-Item -Force -ErrorAction SilentlyContinue
    }
    Remove-Item -LiteralPath $runtime.MarkerPath -Force -ErrorAction SilentlyContinue
}

$localAppData = [IO.Path]::GetFullPath([Environment]::GetFolderPath("LocalApplicationData"))
$expectedDataDir = [IO.Path]::GetFullPath((Join-Path $localAppData "ScholarFirefoxTool"))
$actualDataDir = [IO.Path]::GetFullPath($runtime.DataDir)

if ($actualDataDir -ne $expectedDataDir) {
    throw "Refusing to remove a non-default data directory: $actualDataDir"
}

if (Test-Path -LiteralPath $actualDataDir) {
    Remove-Item -LiteralPath $actualDataDir -Recurse -Force
}

Write-Host "Scholar Firefox runtime data removed."
