# Requirements and Setup

## Supported platform

- Windows 10 or Windows 11, 64-bit.
- Internet connection for first-time installation.
- Windows Package Manager (`winget`), normally installed through Microsoft App Installer.

## Required toolchains

- Go compiler.
- Rust stable toolchain using `stable-x86_64-pc-windows-msvc`.
- Cargo package manager (installed with Rust).
- Visual Studio 2022 C++ Build Tools, including the MSVC x64/x86 build tools and Windows SDK.

## Dependencies

No third-party Go modules or Rust crates are required. All five programs use their languages' standard libraries.

## Install and run the complete project

Open PowerShell in the repository root:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\run.ps1
```

`run.ps1` invokes `install_requirements.ps1`, checks the toolchains, prepares the Visual Studio developer environment, copies the root Rust source files into their Cargo project folders, runs both Cargo projects, and starts the strict output tests.

The first installation may take several minutes and may request administrator approval. If newly installed tools are not detected in the current terminal, close and reopen PowerShell, then run `.\run.ps1` again.

## Run individual programs

### Go

```powershell
go run .\q1.go
go run .\q2.go
go run .\q3.go
```

### Rust

```powershell
cd .\q4
cargo run

cd ..\q5
cargo run
```

## Automated tests

Run from the repository root:

```powershell
.\setup_and_run.ps1
```

The test script verifies required files and toolchains, compares outputs for all questions with expected output, tests three Q4 temperature inputs, and confirms that Rust reports `E0384` for an attempted assignment to an immutable variable.

`run.ps1` saves its complete PowerShell transcript to `OUTPUT_Assignment_4.txt` in the repository root.
