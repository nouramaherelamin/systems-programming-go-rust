# Systems Programming — Assignment 4
## Go and Rust Basics

**Student:** Noura Maher Mohamed  
**Student ID:** 692400276  
**Section:** A3  

A beginner-level Systems Programming assignment containing **three Go programs** and **two Rust programs**. The exercises cover variables, data types, functions, conditional logic, structs, methods, mutability, and exact console output.

---

## Table of contents

- [Project overview](#project-overview)
- [Repository structure](#repository-structure)
- [Technologies](#technologies)
- [Requirements](#requirements)
- [Installation](#installation)
- [Run the complete project](#run-the-complete-project)
- [Run each question separately](#run-each-question-separately)
- [Questions and expected results](#questions-and-expected-results)
- [Automated tests](#automated-tests)
- [Output report](#output-report)
- [Troubleshooting](#troubleshooting)
- [Submission checklist](#submission-checklist)

---

## Project overview

| Question | Language | Main concepts | Source file |
|---|---|---|---|
| Q1 — Planet Report | Go | Variables, inferred types, strings, integers, booleans, formatted output | `q1.go` |
| Q2 — Ferry Fares | Go | Functions, `if / else if / else`, conditions, arithmetic | `q2.go` |
| Q3 — Library Shelf | Go | Structs, fields, methods, conditional descriptions | `q3.go` |
| Q4 — Temperature Desk | Rust | Variables, Celsius/Fahrenheit conversion, conditionals, mutability | `q4.rs` |
| Q5 — Student Roster | Rust | Structs, methods, borrowing with `&self`, pass/fail logic | `q5.rs` |

## Repository structure

```text
Systems_Programming_Assignment_4/
│
├── README.md
├── REQUIREMENTS.md
├── OUTPUT_Assignment_4.txt
├── .gitignore
│
├── q1.go
├── q2.go
├── q3.go
├── q4.rs
├── q5.rs
│
├── q4/
│   ├── Cargo.toml
│   └── src/
│       └── main.rs
│
├── q5/
│   ├── Cargo.toml
│   └── src/
│       └── main.rs
│
├── install_requirements.ps1
├── run.ps1
└── setup_and_run.ps1
```

**Important:** The five root-level files (`q1.go` through `q5.rs`) are the required assignment source files. The `q4/` and `q5/` directories are Cargo projects that make the Rust programs runnable with Cargo. The main runner synchronizes the root Rust files into their corresponding Cargo `src/main.rs` files before building.

---

## Technologies

- **Go** — three standalone programs.
- **Rust** — two programs.
- **Cargo** — Rust build and package manager.
- **PowerShell** — Windows installation, execution, and validation scripts.
- **Visual Studio C++ Build Tools (MSVC)** — native build tools required by the Rust MSVC target on Windows.

The programs use only the Go and Rust standard libraries. **No third-party Go modules or Rust crates are required.**

---

## Requirements

- Windows 10 or Windows 11, 64-bit.
- Internet connection for first-time installation.
- PowerShell.
- Go.
- Rust stable toolchain and Cargo.
- Visual Studio C++ Build Tools (MSVC) and Windows SDK for the Rust MSVC target.
- `winget` (Microsoft App Installer) for automatic prerequisite installation.

The installation script checks for the required tools and attempts to install missing prerequisites through `winget`. Installation may require administrator approval.

See [`REQUIREMENTS.md`](REQUIREMENTS.md) for the concise environment and setup reference.

---

## Installation

### Option 1 — Automatic installation (recommended)

1. Download or clone this repository.
2. Open **PowerShell** in the repository root (the folder containing `run.ps1`).
3. Allow script execution for the current PowerShell process only:

   ```powershell
   Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
   ```

4. Run the project:

   ```powershell
   .\run.ps1
   ```

The runner invokes the prerequisite setup script and checks the available Go and Rust toolchains. If tools are missing, the setup script attempts to install them using `winget`.

**First-run notes:**
- Installation can take several minutes.
- `winget` or the Visual Studio installer may ask for confirmation or administrator permission.
- If installation changes the PATH or Windows asks for a new terminal, close PowerShell, open a new PowerShell window in the repository folder, and run `.\run.ps1` again.
- If the required tools are already installed, the runner uses the existing installations.

### Option 2 — Manual installation

Install the following components yourself:

1. Go for Windows.
2. Rust using `rustup`, selecting the `stable-x86_64-pc-windows-msvc` toolchain.
3. Visual Studio 2022 Build Tools with the **Desktop development with C++** workload and a Windows SDK.

Then open a new PowerShell window and verify the tools:

```powershell
go version
rustc --version
cargo --version
```

If all three commands return version information, run the project using the instructions below.

---

## Run the complete project

From the repository root, run:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\run.ps1
```

`run.ps1` is the recommended entry point. It performs the full workflow:

1. Runs the prerequisite setup/check script.
2. Refreshes the environment PATH and checks Go, Rust, and Cargo.
3. Configures the Visual Studio MSVC environment needed by the Rust Windows target.
4. Synchronizes `q4.rs` and `q5.rs` into the Cargo project source folders.
5. Builds and runs the Q4 and Q5 Cargo projects.
6. Runs the strict assignment validation script.
7. Records the PowerShell execution transcript in `OUTPUT_Assignment_4.txt`.

The first run may take longer because it may install missing tools. Later runs should be faster.

---

## Run each question separately

Run these commands from the repository root.

### Go programs

```powershell
go run .\q1.go
go run .\q2.go
go run .\q3.go
```

### Rust programs with Cargo

```powershell
cd .\q4
cargo run

cd ..\q5
cargo run
```

To return to the repository root:

```powershell
cd ..
```

---

## Questions and expected results

### Q1 — Planet Report (Go)

Creates four variables and prints a planet report.

**Mars test:**

```text
Planet report
Mars is 228 million km from the Sun
Moons: 2
Rings: false
```

**Jupiter test** (changing only the four variable values):

```text
Planet report
Jupiter is 778 million km from the Sun
Moons: 95
Rings: true
```

### Q2 — Ferry Fares (Go)

Uses a reusable `ticketPrice(age, luggageKg)` function to calculate each passenger's fare from the age bands and luggage surcharge.

| Passenger | Expected fare |
|---|---:|
| Lina | 0 |
| Omar | 35 |
| Priya | 40 |
| Mateo | 39 |
| **Total** | **114** |

### Q3 — Library Shelf (Go)

Defines a `Book` struct and describes three book records.

| Title | Author | Status | Pages | Reading label |
|---|---|---|---:|---|
| River Songs | T. Okafor | AVAILABLE | 210 | short read |
| The Long Winter | R. Iversen | ON LOAN | 412 | long read |
| Star Maps | L. Chen | AVAILABLE | 95 | short read |

### Q4 — Temperature Desk (Rust)

Converts Celsius to Fahrenheit, prints a temperature label, and demonstrates updating a counter with a mutable variable.

| Celsius input | Fahrenheit | Label |
|---:|---:|---|
| 37°C | 98.6°F | Hot |
| 22°C | 71.6°F | Warm |
| 5°C | 41.0°F | Cold |

The validation also compiles an intentional immutable-variable example and checks that Rust reports **E0384**. The corrected version uses `mut` so the counter can be updated.

### Q5 — Student Roster (Rust)

Defines a `Student` struct with `is_passing(&self)` and `describe(&self)` methods.

```text
Amara Ndiaye (id 1001): grade 72, status: passing
Jorge Alvarez (id 1002): grade 45, status: not passing
```

---

## Automated tests

The strict validation script is `setup_and_run.ps1`. It checks the required source and Cargo files, verifies the toolchains, runs the programs, and compares their output against the expected output.

The validation covers:

- Q1: Mars and Jupiter reports.
- Q2: passenger fares and total.
- Q3: all three book records.
- Q4: Hot, Warm, and Cold cases.
- Q4: expected Rust immutable-variable error `E0384`.
- Q5: both student records and pass/fail statuses.

A successful run ends with:

```text
[PASS] Q1 Mars and Jupiter
[PASS] Q2 Ferry fares
[PASS] Q3 Book struct
[PASS] Q4 all three temperatures
[PASS] Q4 E0384 demonstration
[PASS] Q5 Student roster
ALL OUTPUTS MATCH THE ASSIGNMENT EXPECTATIONS.

ALL PROJECTS AND OUTPUT CHECKS PASSED
```

These checks compare program output with the assignment's expected results; they are not a substitute for reviewing the source code.

---

## Output report

`OUTPUT_Assignment_4.txt` is the execution transcript generated by `run.ps1`. It records the toolchain versions, Cargo build/run output, strict test commands, and final PASS summary.

The report should be regenerated after any source-code changes by running:

```powershell
.\run.ps1
```

Commit the latest `OUTPUT_Assignment_4.txt` so visitors can inspect the most recent recorded successful run. The committed report represents the terminal run that produced it; it is not a live test result from GitHub.

---

## Troubleshooting

### PowerShell says the script is not digitally signed

Run this in the same PowerShell window, then retry:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\run.ps1
```

This changes the execution policy only for the current PowerShell process.

### `go`, `rustc`, or `cargo` is not recognized

Close and reopen PowerShell so it reloads PATH. Then verify:

```powershell
go version
rustc --version
cargo --version
```

If a tool is still missing, rerun `.\run.ps1` so the setup script can check the prerequisites.

### Rust reports an MSVC linker or build-tools error

Confirm that Visual Studio C++ Build Tools and a Windows SDK are installed. Then reopen PowerShell and rerun the project.

### A test fails

Read the first `[FAIL]` message and the expected/actual output shown by the validation script. Check that the root source files contain the intended final code, save all files, and run `.\run.ps1` again.

---

## Submission checklist

- [ ] `q1.go`, `q2.go`, `q3.go`, `q4.rs`, and `q5.rs` are present in the repository root.
- [ ] The first line of each required source file is a comment containing the student's name and ID.
- [ ] Both Cargo projects (`q4/` and `q5/`) are included.
- [ ] `README.md`, `REQUIREMENTS.md`, and `OUTPUT_Assignment_4.txt` are included.
- [ ] `.\run.ps1` completes successfully on the target Windows environment.
- [ ] The latest output transcript is committed.
- [ ] Build artifacts such as `target/`, `.exe`, and `.pdb` files are excluded by `.gitignore`.

---

**Assignment status:** The supplied Windows run completed all strict output checks successfully. See [`OUTPUT_Assignment_4.txt`](OUTPUT_Assignment_4.txt) for the recorded execution transcript.
