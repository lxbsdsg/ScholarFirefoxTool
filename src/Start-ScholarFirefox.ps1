$ErrorActionPreference = "Stop"

. (Join-Path $PSScriptRoot "Common.ps1")

$runtime = Initialize-ScholarRuntime
$firefox = Get-ScholarFirefoxPath
$trust = $null

try {
    $trust = Enable-ScholarTemporaryTrust

    $firefoxArgs = @("-no-remote", "-profile", ('"{0}"' -f $runtime.ProfileDir)) + $args
    if ($args.Count -eq 0) {
        $firefoxArgs += "https://scholar.edu.cn/"
    }

    Start-Process -FilePath $firefox -ArgumentList $firefoxArgs | Out-Null

    $seen = $false
    for ($i = 0; $i -lt 40 -and -not $seen; $i++) {
        Start-Sleep -Milliseconds 500
        $seen = $null -ne (Get-ScholarRuntimeProcesses -ProfileDir $runtime.ProfileDir |
            Select-Object -First 1)
    }

    if (-not $seen) {
        throw "Firefox did not start with the Scholar profile."
    }

    while ($true) {
        Start-Sleep -Seconds 2
        $running = Get-ScholarRuntimeProcesses -ProfileDir $runtime.ProfileDir |
            Select-Object -First 1
        if (-not $running) {
            break
        }
    }
}
finally {
    if ($trust) {
        Disable-ScholarTemporaryTrust -Thumbprint $trust.Thumbprint -AddedByTool $trust.AddedByTool -LeasePath $trust.LeasePath
    }
}
