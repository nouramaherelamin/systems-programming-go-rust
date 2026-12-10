$ErrorActionPreference = 'Stop'
$Root = $PSScriptRoot
Set-Location $Root
$log = Join-Path $Root 'OUTPUT_Assignment_4.txt'
$transcriptStarted = $false

try {
    Start-Transcript -Path $log -Force | Out-Null
    $transcriptStarted = $true
    Write-Host '========================================' -ForegroundColor Cyan
    Write-Host ' SYSTEMS PROGRAMMING - ASSIGNMENT 4'
    Write-Host ' FULL WINDOWS PROJECT RUNNER'
    Write-Host '========================================' -ForegroundColor Cyan

    if ($env:OS -ne 'Windows_NT') { throw 'This project runner supports Windows 10/11 only.' }
    & (Join-Path $Root 'install_requirements.ps1')
    if ($LASTEXITCODE -and $LASTEXITCODE -ne 0) { throw 'Prerequisite installation failed.' }

    $machine = [Environment]::GetEnvironmentVariable('Path','Machine')
    $user = [Environment]::GetEnvironmentVariable('Path','User')
    $env:Path = "$machine;$user;$env:USERPROFILE\.cargo\bin;C:\Program Files\Go\bin"

    foreach ($tool in @('go','rustc','cargo','rustup')) {
        if (-not (Get-Command $tool -ErrorAction SilentlyContinue)) { throw "$tool is not available. Close and reopen PowerShell, then run .\run.ps1 again." }
    }

    $vswhere = Join-Path ${env:ProgramFiles(x86)} 'Microsoft Visual Studio\Installer\vswhere.exe'
    $vsPath = $null
    if (Test-Path $vswhere) { $vsPath = & $vswhere -latest -products '*' -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath }
    if (-not $vsPath) { throw 'MSVC C++ Build Tools were not detected. Run .\run.ps1 again after the Build Tools installation completes.' }
    $devCmd = Join-Path $vsPath 'Common7\Tools\VsDevCmd.bat'
    if (-not (Test-Path $devCmd)) { throw 'VsDevCmd.bat was not found in the Visual Studio installation.' }
    $envLines = & cmd.exe /c "`"$devCmd`" -no_logo -arch=x64 >nul && set"
    foreach ($line in $envLines) {
        if ($line -match '^([^=]+)=(.*)$') { [Environment]::SetEnvironmentVariable($matches[1],$matches[2],'Process') }
    }

    Write-Host "`n========== TOOLCHAIN VERSIONS ==========" -ForegroundColor Cyan
    go version
    rustc --version
    cargo --version

    Copy-Item (Join-Path $Root 'q4.rs') (Join-Path $Root 'q4\src\main.rs') -Force
    Copy-Item (Join-Path $Root 'q5.rs') (Join-Path $Root 'q5\src\main.rs') -Force

    Write-Host "`n========== CARGO PROJECT Q4 ==========" -ForegroundColor Cyan
    Push-Location (Join-Path $Root 'q4')
    try { cargo run; if ($LASTEXITCODE -ne 0) { throw 'Cargo Q4 failed.' } } finally { Pop-Location }

    Write-Host "`n========== CARGO PROJECT Q5 ==========" -ForegroundColor Cyan
    Push-Location (Join-Path $Root 'q5')
    try { cargo run; if ($LASTEXITCODE -ne 0) { throw 'Cargo Q5 failed.' } } finally { Pop-Location }

    Write-Host "`n========== STRICT ASSIGNMENT TESTS ==========" -ForegroundColor Cyan
    & (Join-Path $Root 'setup_and_run.ps1')
    if ($LASTEXITCODE -and $LASTEXITCODE -ne 0) { throw 'Strict assignment tests failed.' }

    Write-Host "`n========================================" -ForegroundColor Green
    Write-Host ' ALL PROJECTS AND OUTPUT CHECKS PASSED'
    Write-Host '========================================' -ForegroundColor Green
}
catch {
    Write-Host "`nRUN FAILED: $($_.Exception.Message)" -ForegroundColor Red
    if ($transcriptStarted) { Stop-Transcript | Out-Null; $transcriptStarted = $false }
    throw
}
finally {
    if ($transcriptStarted) { Stop-Transcript | Out-Null }
}
