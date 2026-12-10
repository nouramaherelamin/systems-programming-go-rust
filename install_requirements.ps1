$ErrorActionPreference = 'Stop'

function Refresh-Path {
    $machine = [Environment]::GetEnvironmentVariable('Path', 'Machine')
    $user = [Environment]::GetEnvironmentVariable('Path', 'User')
    $env:Path = "$machine;$user;$env:USERPROFILE\.cargo\bin;C:\Program Files\Go\bin"
}

function Install-Winget {
    param([string[]]$ArgsList)
    & winget @ArgsList
    if ($LASTEXITCODE -ne 0) { throw "winget failed with exit code $LASTEXITCODE" }
}

if ($env:OS -ne 'Windows_NT') { throw 'This setup is for Windows 10/11 only.' }
if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    throw 'Windows Package Manager (winget) is missing. Install Microsoft App Installer, then rerun .\run.ps1.'
}

Refresh-Path
if (-not (Get-Command go -ErrorAction SilentlyContinue)) {
    Write-Host 'Installing Go...' -ForegroundColor Yellow
    Install-Winget @('install','--id','GoLang.Go','-e','--accept-package-agreements','--accept-source-agreements')
    Refresh-Path
}

if (-not (Get-Command rustup -ErrorAction SilentlyContinue)) {
    Write-Host 'Installing Rust (rustup)...' -ForegroundColor Yellow
    Install-Winget @('install','--id','Rustlang.Rustup','-e','--accept-package-agreements','--accept-source-agreements')
    Refresh-Path
}

$vswhere = Join-Path ${env:ProgramFiles(x86)} 'Microsoft Visual Studio\Installer\vswhere.exe'
$hasMSVC = $false
if (Test-Path $vswhere) {
    $vsPath = & $vswhere -latest -products '*' -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath
    if ($vsPath) { $hasMSVC = $true }
}

if (-not $hasMSVC) {
    Write-Host 'Installing Visual Studio 2022 C++ Build Tools. This can take several minutes and may request administrator approval...' -ForegroundColor Yellow
    Install-Winget @('install','--id','Microsoft.VisualStudio.2022.BuildTools','-e','--accept-package-agreements','--accept-source-agreements','--override','--wait --quiet --add Microsoft.VisualStudio.Workload.VCTools --includeRecommended')
}

Refresh-Path
foreach ($tool in @('go','rustup')) {
    if (-not (Get-Command $tool -ErrorAction SilentlyContinue)) {
        throw "$tool was installed or detected but is not available in this PowerShell session. Close PowerShell, reopen it, and run .\run.ps1 again."
    }
}

& rustup toolchain install stable-x86_64-pc-windows-msvc
if ($LASTEXITCODE -ne 0) { throw 'Rust MSVC toolchain installation failed.' }
& rustup default stable-x86_64-pc-windows-msvc
if ($LASTEXITCODE -ne 0) { throw 'Could not set the Rust MSVC toolchain as default.' }

Write-Host 'Required toolchains are installed.' -ForegroundColor Green
