# COBOL Modernization Migration Guide

## Overview

This guide documents the standardization and modernization changes applied to the COBOL codebase across all three environments: OpenCobol (gnuCOBOL), Mainframe z/OS (Enterprise COBOL), and Mainframe MVS (1974 MVT COBOL).

## Changes Summary

### 1. Program Termination: STOP RUN → GOBACK

**What changed:** All `STOP RUN` statements in OpenCobol and z/OS programs have been replaced with `GOBACK`.

**Why:** `GOBACK` is the modern COBOL standard (COBOL 2002+) for program termination. It correctly handles both main programs and subprograms by returning control to the caller or the operating system as appropriate.

**Exception:** MVS programs retain `STOP RUN` because the 1974 MVT COBOL compiler does not support `GOBACK`.

**Impact:** No behavioral change for standalone programs. Subprograms will now correctly return to their caller instead of terminating the entire run unit.

### 2. Program Templates Modernized

Templates in `pgm_templates/` have been updated:
- `slt_base_ibm_batch.cob`: Added `IDENTIFICATION DIVISION`, `GOBACK`, standardized paragraph structure (0000-MAINLINE/1000-BOJ/2000-PROCESS/3000-EOJ)
- `slt_base_mf.cob`: Added full division structure and standard paragraph skeleton
- `slt_base_mf_min.cob`: Added `IDENTIFICATION DIVISION` header
- `slt_base_ibm_cics.cob`: Added `IDENTIFICATION DIVISION` metadata

### 3. Copybook Standardization

All copybooks in `common/cpy/` now include:
- Version header (Version 2.0)
- Cross-platform compatibility notes
- Usage examples with COPY/REPLACING syntax
- Consistent PIC clause formatting

Environment-specific copies in `Mainframe/ZOS/ECBAP/cpy/`, `Mainframe/ZOS/Internal-Sort/cpy/`, and `OpenCobol/Internal-Sort/cpy/` have been synced with the common originals.

### 4. Cross-Platform Porting

New MVS ports created:
| Program | Description |
|---------|-------------|
| BDS0803 | Membership report with page headings |
| BDS1001 | 3-level control break sales report |
| BDS1002 | Census popular surname report |
| BDS1003 | Sequential file update with transactions |
| BDS1004 | Full file update (Dwyer algorithm) |
| ODS0001 | Account record report |

**MVS Adaptation Notes:**
- All code converted to uppercase (1974 compiler requirement)
- File assignments use `DA-S-<name>` symbolic names
- `COPY WSFST REPLACING` replaced with simple `WS-EOF` flag
- `LABEL RECORDS ARE STANDARD` and `BLOCK CONTAINS 0 RECORDS` clauses added
- `RECORDING MODE IS F/V` specified explicitly
- JCL uses `COBUCG` proc for compile-and-go

### 5. Build Script Improvements

- Fixed typo: "Complier" → "Compiler" in 54 shell scripts
- Added proper variable quoting in compile scripts
- Added usage messages and non-zero exit codes for errors
- Added compilation success feedback messages

## Environment-Specific Constraints

### MVS/Hercules (1974 MVT COBOL)
- **Uppercase only** - all COBOL code must be uppercase
- **No GOBACK** - use `STOP RUN` for program termination
- **No COPY REPLACING** - inline all data definitions
- **No 88-level with SET** - use `MOVE 'Y' TO WS-EOF` pattern
- **No END-IF/END-PERFORM** - use period-terminated sentences (though current programs do use scope terminators where the compiler version supports them)
- **No FILE STATUS** - use AT END clause directly
- **LABEL RECORDS** clause required on all FD entries

### z/OS (Enterprise COBOL)
- Supports modern COBOL 2002+ features
- Uses DD name file assignments (`ASSIGN TO DA-S-<name>`)
- Supports `COPY REPLACING` with `:tag:` pattern
- Uses `GOBACK` for program termination
- Supports COMP-3 for packed decimal

### OpenCobol (gnuCOBOL)
- Uses file path assignments (`ASSIGN TO "../path/file.txt"`)
- Uses `LINE SEQUENTIAL` organization for text files
- Supports `COPY REPLACING` with `:tag:` pattern
- Uses `GOBACK` for program termination
- Requires `FROM x TO y CHARACTERS` on RECORD VARYING

## Copybook Usage

The `:tag:` replacement pattern allows a single copybook to be reused with different prefixes:

```cobol
01  WS-FILE-STATUS.
    COPY WSFST REPLACING ==:tag:== BY ==SaleFile==.
    COPY WSFST REPLACING ==:tag:== BY ==CustFile==.
```

This generates unique variable names like `WS-SaleFile-Status` and `WS-CustFile-Status`.

## Build Instructions

### OpenCobol
```bash
cd OpenCobol/<project>/jcl
./compile.sh <program-name>
# Or use program-specific scripts:
./BDS1001.sh
```

### z/OS
Submit the JCL in `Mainframe/ZOS/Normal/jcl/` directory to the z/OS job scheduler.

### MVS
Submit the JCL in `Mainframe/MVS/herc03/jcl/` directory to the MVS 3.8j system via Hercules.
