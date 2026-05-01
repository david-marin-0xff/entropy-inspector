# Entropy Inspector

Entropy Inspector is a lightweight Swift-based forensic utility for macOS that visualizes Shannon entropy inside files.

The goal of the project is to help reverse engineers, malware analysts, and low-level developers quickly identify:

- structured regions
- compressed regions
- encrypted regions
- suspicious binary patterns

using entropy analysis and visual inspection techniques.

---

# Features (Current Prototype)

## File Entropy Analysis

Calculates overall Shannon entropy for a file.

Provides:
- entropy score
- entropy classification:
  - LOW
  - MEDIUM
  - HIGH

---

## Block-Based Entropy Scanning

Files are split into fixed-size blocks (currently 512 bytes).

Each block is analyzed independently to reveal:
- localized randomness
- structured sections
- entropy transitions

---

## Terminal Heatmap Visualization

Entropy values are rendered as visual bars directly in the terminal.

Example:

```text
Offset: 0000 | Entropy: 7.82 | HIGH | ████████████████████████████
Offset: 0512 | Entropy: 1.00 | LOW  | ███
```

---

## Modular Swift Architecture

Current project structure:

```text
Sources/
├── main.swift
├── EntropyAnalyzer.swift
└── EntropyBlock.swift
```

---

# Technical Details

Entropy is calculated using Shannon Entropy:

H(X) = -Σ p(x) log₂ p(x)

Entropy range:
- 0 → predictable/repetitive
- 8 → highly random

Used to help identify:
- encrypted data
- compressed data
- packed executables
- embedded payloads
- binary structure transitions

---

# Current CLI Usage

Run the analyzer:

```bash
swift run EntropyInspector -- <filename>
```

Examples:

```bash
swift run EntropyInspector -- random.bin
swift run EntropyInspector -- repetitive.bin
swift run EntropyInspector -- sample.txt
```

---

# Planned Features

## Native macOS GUI

SwiftUI-based interface including:
- file picker
- entropy summary
- visual heatmap
- analysis table

---

## Interactive Heatmap

Clickable entropy regions for:
- byte inspection
- localized analysis
- binary navigation

---

## Hex Viewer Integration

Integrated binary viewer synchronized with entropy blocks.

---

## String Extraction

Detection of:
- ASCII strings
- UTF-8 strings
- suspicious embedded text

---

## File Type Detection

Magic number and signature detection for:
- PE
- ELF
- Mach-O
- ZIP
- PNG
- PDF
- more

---

## Entropy Graphs

Additional visualizations:
- line graphs
- entropy timelines
- comparative views

---

# Target Users

- reverse engineers
- malware analysts
- security researchers
- binary analysts
- low-level programmers
- curious developers

---

# Status

Current status:
- Working CLI prototype
- Entropy engine implemented
- Block-based analysis implemented
- Terminal visualization implemented

Next milestone:
- Native macOS GUI prototype

---

# License

MIT License (planned)