$ErrorActionPreference = 'Stop'
$Root = $PSScriptRoot
$Temp = Join-Path $env:TEMP 'SystemsProgramming_Assignment4_Tests'
New-Item -ItemType Directory -Force -Path $Temp | Out-Null

function Step([string]$Message) {
    Write-Host "`n========== $Message ==========" -ForegroundColor Cyan
}
function Fail([string]$Message) {
    throw $Message
}
function Write-Utf8NoBom([string]$Path, [string]$Content) {
    [IO.File]::WriteAllText($Path, $Content, [Text.UTF8Encoding]::new($false))
}
function Normalize-Output([string]$Value) {
    return (($Value -replace "`r`n", "`n" -replace "`r", "`n").Trim())
}
function Invoke-Captured([string]$Exe, [string[]]$ArgsList) {
    Write-Host "`n> $Exe $($ArgsList -join ' ')" -ForegroundColor DarkGray
    $lines = & $Exe @ArgsList 2>&1
    $code = $LASTEXITCODE
    $output = ($lines | Out-String)
    if ($code -ne 0) { Write-Host $output; Fail "Command failed ($code): $Exe" }
    return $output
}
function Assert-Output([string]$Name, [string]$Actual, [string]$Expected) {
    if ((Normalize-Output $Actual) -cne (Normalize-Output $Expected)) {
        Write-Host "`nExpected:`n$Expected`nActual:`n$Actual" -ForegroundColor Red
        Fail "$Name output did not match the expected output exactly."
    }
    Write-Host "[PASS] $Name - output matches exactly" -ForegroundColor Green
}

Step 'CHECKING REQUIRED FILES'
$required = @('q1.go','q2.go','q3.go','q4.rs','q5.rs','q4\Cargo.toml','q4\src\main.rs','q5\Cargo.toml','q5\src\main.rs')
foreach ($file in $required) {
    if (-not (Test-Path (Join-Path $Root $file))) { Fail "Missing required file: $file" }
}
foreach ($file in @('q1.go','q2.go','q3.go','q4.rs','q5.rs')) {
    $first = (Get-Content (Join-Path $Root $file) -TotalCount 1)
    if (-not $first.TrimStart().StartsWith('//')) { Fail "$file must start with the student name/ID comment." }
}
Write-Host '[PASS] All required source and Cargo files exist.' -ForegroundColor Green

Step 'CHECKING TOOLCHAINS'
foreach ($tool in @('go','rustc','cargo')) {
    if (-not (Get-Command $tool -ErrorAction SilentlyContinue)) { Fail "$tool is missing. Run .\run.ps1 to install prerequisites." }
}
Write-Host (Invoke-Captured 'go' @('version'))
Write-Host (Invoke-Captured 'rustc' @('--version'))
Write-Host (Invoke-Captured 'cargo' @('--version'))

Step 'QUESTION 1 - MARS'
$expectedQ1 = @'
Planet report
Mars is 228 million km from the Sun
Moons: 2
Rings: false
'@
$actual = Invoke-Captured 'go' @('run',(Join-Path $Root 'q1.go'))
Assert-Output 'Q1 Mars' $actual $expectedQ1

Step 'QUESTION 1 - JUPITER'
$q1 = Get-Content (Join-Path $Root 'q1.go') -Raw
$q1 = $q1.Replace('planet := "Mars"','planet := "Jupiter"').Replace('distance := 228','distance := 778').Replace('moons := 2','moons := 95').Replace('hasRings := false','hasRings := true')
if ($q1 -notmatch 'planet := "Jupiter"' -or $q1 -notmatch 'distance := 778' -or $q1 -notmatch 'moons := 95' -or $q1 -notmatch 'hasRings := true') { Fail 'Could not create Jupiter test variant.' }
$q1Temp = Join-Path $Temp 'q1_jupiter.go'
Write-Utf8NoBom $q1Temp $q1
$expectedJupiter = @'
Planet report
Jupiter is 778 million km from the Sun
Moons: 95
Rings: true
'@
$actual = Invoke-Captured 'go' @('run',$q1Temp)
Assert-Output 'Q1 Jupiter' $actual $expectedJupiter

Step 'QUESTION 2 - FERRY FARES'
$expectedQ2 = @'
Lina pays 0
Omar pays 35
Priya pays 40
Mateo pays 39
Total collected: 114
'@
$actual = Invoke-Captured 'go' @('run',(Join-Path $Root 'q2.go'))
Assert-Output 'Q2 Ferry fares' $actual $expectedQ2

Step 'QUESTION 3 - BOOK STRUCT'
$expectedQ3 = @'
River Songs by T. Okafor (AVAILABLE, 210 pages, short read)
The Long Winter by R. Iversen (ON LOAN, 412 pages, long read)
Star Maps by L. Chen (AVAILABLE, 95 pages, short read)
'@
$actual = Invoke-Captured 'go' @('run',(Join-Path $Root 'q3.go'))
Assert-Output 'Q3 Book struct' $actual $expectedQ3

Step 'QUESTION 4 - TEMPERATURE CASES'
$q4 = Get-Content (Join-Path $Root 'q4.rs') -Raw
$pattern = 'let\s+celsius(?:\s*:\s*f64)?\s*=\s*\d+(?:\.\d+)?\s*;'
if ([regex]::Matches($q4,$pattern).Count -ne 1) { Fail 'q4.rs must contain exactly one celsius declaration.' }
foreach ($case in @(@{C=37; F='98.6'; Label='Hot'},@{C=22; F='71.6'; Label='Warm'},@{C=5; F='41.0'; Label='Cold'})) {
    $source = Join-Path $Temp "q4_$($case.C).rs"
    $exe = Join-Path $Temp "q4_$($case.C).exe"
    $variant = [regex]::Replace($q4,$pattern,"let celsius: f64 = $($case.C).0;",1)
    Write-Utf8NoBom $source $variant
    $null = Invoke-Captured 'rustc' @($source,'-o',$exe)
    $expected = @"
$($case.C) C is $($case.F) F
Label: $($case.Label)
Counter is now 1
"@
    $actual = Invoke-Captured $exe @()
    Assert-Output "Q4 $($case.C) degrees" $actual $expected
}

Step 'QUESTION 4 - IMMUTABILITY ERROR E0384'
$demo = @'
fn main() {
    let count = 0;
    count = count + 1;
}
'@
$demoSource = Join-Path $Temp 'immutability_demo.rs'
$demoExe = Join-Path $Temp 'immutability_demo.exe'
Write-Utf8NoBom $demoSource $demo
$previous = $ErrorActionPreference
$ErrorActionPreference = 'Continue'
$errorLines = & rustc $demoSource '-o' $demoExe 2>&1
$demoCode = $LASTEXITCODE
$ErrorActionPreference = $previous
$errorText = $errorLines | Out-String
if ($demoCode -eq 0 -or $errorText -notmatch 'E0384') { Fail 'Expected compiler error E0384 was not detected.' }
Write-Host '[PASS] Rust immutability error E0384 detected.' -ForegroundColor Green

Step 'QUESTION 5 - STUDENT ROSTER'
$expectedQ5 = @'
Amara Ndiaye (id 1001): grade 72, status: passing
Jorge Alvarez (id 1002): grade 45, status: not passing
'@
$q5Exe = Join-Path $Temp 'q5.exe'
$null = Invoke-Captured 'rustc' @((Join-Path $Root 'q5.rs'),'-o',$q5Exe)
$actual = Invoke-Captured $q5Exe @()
Assert-Output 'Q5 Student roster' $actual $expectedQ5

Step 'FINAL TEST SUMMARY'
Write-Host '[PASS] Q1 Mars and Jupiter' -ForegroundColor Green
Write-Host '[PASS] Q2 Ferry fares' -ForegroundColor Green
Write-Host '[PASS] Q3 Book struct' -ForegroundColor Green
Write-Host '[PASS] Q4 all three temperatures' -ForegroundColor Green
Write-Host '[PASS] Q4 E0384 demonstration' -ForegroundColor Green
Write-Host '[PASS] Q5 Student roster' -ForegroundColor Green
Write-Host 'ALL OUTPUTS MATCH THE ASSIGNMENT EXPECTATIONS.' -ForegroundColor Green
