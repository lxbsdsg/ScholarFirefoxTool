$ErrorActionPreference = "Stop"

. (Join-Path $PSScriptRoot "Common.ps1")

$firefox = Get-ScholarFirefoxPath
$runtime = Initialize-ScholarRuntime

Write-Host "Scholar Firefox initialized."
Write-Host "Firefox: $firefox"
Write-Host "Profile: $($runtime.ProfileDir)"
