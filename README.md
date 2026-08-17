# 64-bit RISC-V Processor — RTL, FPGA and ASIC Implementation

![RISC-V datapath architecture](docs/rtl_images/01_riscv_datapath_architecture.png)

This project presents the design, functional verification, FPGA implementation, and ASIC physical implementation of a custom 64-bit single-cycle RISC-V processor developed in Verilog.

The project originally started as a bachelor thesis focused on processor architecture and RTL design. The processor was functionally verified by executing compiler-generated RISC-V programs obtained from C/C++ source code and analyzing the resulting RTL simulation waveforms. The design was then synthesized, placed, and routed on two different FPGA devices in order to study resource utilization and timing. Finally, the processor was extended into a complete open-source **RTL-to-GDSII ASIC implementation** using Yosys, LibreLane, OpenROAD, OpenSTA, and the SKY130 PDK.

A major engineering result of the project was the analysis of the RISC-V M extension. Experimental fully combinational multiplication, division, and remainder operations were evaluated both on FPGA and in ASIC implementation. Their very large area and critical-path cost motivated their removal from the final full-core ASIC baseline and highlighted the need for a future multi-cycle arithmetic unit.


## Project Overview

The project evolved through three main stages:

```text
64-bit RISC-V RTL design
          │
          ▼
C/C++ software-based functional verification
          │
          ▼
FPGA synthesis and implementation
          │
          ├── Artix-7 with M extension
          ├── Artix-7 without M extension
          ├── Virtex-7Q with M extension
          └── Virtex-7Q without M extension
          │
          ▼
Architecture / implementation analysis
          │
          ▼
ASIC RTL-to-GDSII implementation
          │
          ▼
Post-route STA + DRC + LVS + Antenna
```

This progression allowed the same processor architecture to be evaluated from three different perspectives:

* functional RTL behavior;
* FPGA resource utilization and timing;
* standard-cell ASIC physical implementation.

---

# Processor Architecture

![RTL generated in Vivado](docs/rtl_images/02_riscv_top_level_block_diagram.png)

The processor uses a 64-bit single-cycle datapath implemented as a modular Verilog design.

The main ASIC core is:

```text
RISC_V_TOP
```

and contains the major processor blocks:

```text
RISC_V_TOP
│
├── Program Counter system
├── Control Unit
├── Register File
├── Immediate Generator
├── ALU Control
├── 64-bit ALU
├── Branch / jump logic
└── Datapath multiplexers and adders
```

The principal RTL modules are stored under:

```text
rtl/
```

including:

```text
RISC_V_TOP.v
ALU.v
ALU_Control.v
ALU_sistem.v
Control.v
Registers.v
ImmGen.v
PC_sistem.v
PC_V2.v
Mux.v
Mux3.v
Add.v
...
```

The processor follows a single-cycle execution model, meaning that the complete datapath required by an instruction must execute within one processor clock period.

---

# Instruction Support

The original thesis RTL version implemented 49 hardware instruction mnemonics, covering:

* integer arithmetic;
* logical operations;
* shifts;
* loads and stores;
* signed and unsigned branches;
* jumps;
* upper-immediate operations;
* RV64 word operations;
* experimental M-extension operations.

The original RTL experimentation also included:

```text
MUL
DIV
REM
MULW
DIVW
REMW
```

Several assembler pseudo-instructions were used during software testing, including:

```text
MV
LI
NOP
J
RET
BNEZ
SEXT.W
ZEXT.B
```

The processor has not been validated using a complete official RISC-V ISA compliance suite, so this project does not claim full architectural compliance beyond the functionality that was implemented and tested.

---

# Functional RTL Verification

The original processor was tested using a combination of:

```text
C / C++ source programs
        │
        ▼
RISC-V compiler / toolchain
        │
        ▼
RISC-V assembly
        │
        ▼
Machine-code instruction stream
        │
        ▼
Verilog processor simulation
        │
        ▼
Waveform inspection
```

This approach allowed the processor to execute compiler-generated instruction sequences instead of relying only on individually constructed instruction tests.

The simulation environment included behavioral instruction and data memories and allowed important internal signals to be inspected, including:

```text
Program Counter
Instruction
Register operands
Immediate value
ALU result
Memory address
Memory data
Write-back data
Control signals
```

The compiler-generated startup code was also analyzed, including the reset handler, `_start`, `.bss` initialization, stack/global-pointer preparation, and transfer of execution into `main()`.

### Software Tests

The verification campaign progressively moved from simple arithmetic operations to larger programs.

| Test  | Functionality                               |
| ----- | ------------------------------------------- |
| 01    | Integer increment                           |
| 02    | Global integer variable                     |
| 03    | Unsigned integer                            |
| 04–07 | Narrow signed/unsigned data types           |
| 08    | Multiple local/global variables             |
| 09    | Global vector sorting                       |
| 10    | Swapping two values                         |
| 11    | Local vector sorting                        |
| 12    | Maximum value search                        |
| 13    | Minimum value search                        |
| 14    | Prime-number detection                      |
| 15    | Palindrome detection                        |
| 16    | Sum of digits                               |
| 17    | Greatest common divisor                     |
| 18    | Least common multiple using a function call |
| 19    | Divisor-set generation                      |

The more complex tests exercised combinations of:

```text
loops
conditional branches
arrays
loads / stores
address generation
function calls
stack operations
MUL / DIV / REM
signed and unsigned arithmetic
```

<table>
  <tr>
    <td align="center" width="33%">
      <img src="docs/rtl_images/33_test10_swap_values_cpp.png" width="100%"><br>
      <b>C/C++ source code</b>
    </td>
    <td align="center" width="33%">
      <img src="docs/rtl_images/09_test01_integer_increment_assembly.png" width="100%"><br>
      <b>Generated RISC-V assembly</b>
    </td>
    <td align="center" width="33%">
      <img src="docs/rtl_images/10_test01_integer_increment_memory_result.png" width="100%"><br>
      <b>RTL simulation result</b>
    </td>
  </tr>
</table>

These tests provided functional evidence that the datapath, control logic, register file, memory interface, and PC-control logic could work together while executing realistic compiler-generated software.

Detailed verification methodology and individual test descriptions are available in:

```text
docs/rtl_functional_verification.md
```

---

# FPGA Implementation Study

After functional verification, the processor was synthesized, placed, and routed using AMD Vivado.

Two FPGA devices were evaluated:

* Artix-7 `xc7a35tcpg236-1`
* Defense-grade Virtex-7Q `xq7vx980trf1930-1I`

For each FPGA, two processor configurations were implemented:

1. original RTL with combinational M-extension arithmetic;
2. reduced processor without combinational `MUL`, `DIV`, `REM`, `MULW`, `DIVW`, and `REMW`.

This created a direct 2 × 2 comparison between architecture and target FPGA.

## FPGA Results

| FPGA      | Configuration |   LUTs |   FFs | DSPs | Timing-Closed Frequency |
| --------- | ------------: | -----: | ----: | ---: | ----------------------: |
| Artix-7   |        With M | 14,583 | 2,213 |   13 |           **3.475 MHz** |
| Artix-7   |     Without M |  3,313 | 2,215 |    0 |          **62.112 MHz** |
| Virtex-7Q |        With M | 14,381 | 2,213 |   13 |           **5.727 MHz** |
| Virtex-7Q |     Without M |  3,382 | 2,215 |    0 |          **95.238 MHz** |

All four selected implementation points met their specified setup and hold constraints and reported zero failed routes.

The frequencies above are described as post-route timing-closed implementation points, rather than formally characterized exact Fmax values.

---

## Effect of the M Extension

The architectural difference produced a very large implementation penalty.

### Artix-7

```text
With M:       14,583 LUTs / 3.475 MHz
Without M:     3,313 LUTs / 62.112 MHz
```

Removing the combinational M operations reduced LUT usage by approximately 77% and increased the timing-closed clock frequency by approximately 17.9×.

### Virtex-7Q

```text
With M:       14,381 LUTs / 5.727 MHz
Without M:     3,382 LUTs / 95.238 MHz
```

Here, LUT usage decreased by approximately 76.5%, while the timing-closed clock frequency increased by approximately 16.6×.

The flip-flop count remained almost unchanged in all four cases, at approximately:

```text
2,213–2,215 FFs
```

This indicates that the major implementation difference came from additional combinational arithmetic logic, rather than additional processor state.

The larger Virtex-7Q improved timing compared with the smaller Artix-7, but changing the architecture produced a much larger improvement than simply targeting a larger FPGA.

This result became one of the main motivations for reconsidering the fully combinational implementation of the M extension.

Detailed FPGA reports and comparison are documented in:

```text
docs/fpga_implementation_comparison.md
```

---

# From FPGA Results to ASIC Architecture

The FPGA experiments showed that fully combinational multiplication, division, and remainder were a poor match for the single-cycle architecture.

An additional ASIC experiment was later performed on the M-extension ALU. The physical implementation confirmed the same general trend: fully combinational 64-bit division and remainder produced very large standard-cell area and extremely long critical paths.

For the final full-core ASIC implementation, the following experimental operations were therefore removed:

```text
MUL
DIV
REM
MULW
DIVW
REMW
```

while RV64 word arithmetic and shift operations such as:

```text
ADDIW
SLLIW
SRAIW
ADDW
SUBW
```

were retained.

A future implementation would more realistically use a dedicated multi-cycle M unit, especially for division and remainder.

---

# ASIC RTL-to-GDSII Implementation

The reduced processor core was taken through a complete open-source ASIC physical-design flow using the SKY130 PDK.

The implementation flow was:

```text
Verilog RTL
    │
    ▼
RTL linting / elaboration
    │
    ▼
Yosys synthesis
    │
    ▼
Standard-cell mapping
    │
    ▼
Floorplanning
    │
    ▼
Power Distribution Network
    │
    ▼
Placement
    │
    ▼
Clock Tree Synthesis
    │
    ▼
Timing optimization
    │
    ▼
Global + detailed routing
    │
    ▼
Parasitic extraction
    │
    ▼
Multi-corner post-route STA
    │
    ├── DRC
    ├── LVS
    └── Antenna verification
    │
    ▼
GDSII
```

### ASIC Toolchain

* Verilog
* Yosys
* LibreLane
* OpenROAD
* OpenSTA
* SKY130
* Magic
* Netgen
* KLayout
* Ubuntu / WSL2
* Nix

---

# ASIC Configuration

The final full-core ASIC baseline used:

```text
Design:          RISC_V_TOP
Clock:           clk
Clock period:    60 ns
Target clock:    16.67 MHz
Floorplan:       Relative
Core utilization target: 40%
```

Instruction and data memories were kept outside the physical `RISC_V_TOP` core so that the processor datapath could be implemented independently from a specific SRAM implementation.

The LibreLane configuration is available at:

```text
asic/config.json
```

---

# ASIC Results

| Metric                         |          Result |
| ------------------------------ | --------------: |
| Technology                     |          SKY130 |
| Standard cells                 |      **25,879** |
| Standard-cell area             | **223,159 µm²** |
| DRC                            |        **PASS** |
| LVS                            |        **PASS** |
| Antenna                        |        **PASS** |
| Hold violations                |           **0** |
| Worst global setup slack       |  **-12.376 ns** |
| Maximum slew violations        |       **5,872** |
| Maximum capacitance violations |          **65** |
| GDSII                          |   **Generated** |

![LibreLane completed flow](docs/02_librelane_flow_complete.png)

---

# Physical Implementation

The final physical design was inspected using OpenROAD.

![OpenROAD full layout](docs/03_openroad_full_layout.png)

A closer view shows standard-cell placement, dense multi-layer signal routing, and power-distribution structures.

![OpenROAD routing detail](docs/04_openroad_routing_zoom.png)

The final GDSII was also inspected in KLayout.

![GDSII overview](docs/05_klayout_gds_overview.png)

![GDSII close-up](docs/06_klayout_gds_closeup.png)

---

# Post-Route Timing

Timing was analyzed after routing and parasitic extraction across multiple PVT corners.

The processor met setup timing in typical and fast conditions, while slow process corners remained critical.

The worst global setup result was observed at:

```text
max_ss_100C_1v60
```

with approximately:

```text
WNS = -12.376 ns
TNS = -3559.67 ns
```

This means that full setup timing closure was not achieved across all slow PVT conditions.

The worst global path was identified as an external input-to-output path and was affected by the generic fallback I/O timing constraints used by LibreLane.

For that reason, the internal processor timing was also analyzed separately.

---

## Internal Register-to-Register Timing

At the nominal:

```text
nom_tt_025C_1v80
```

corner, an internal register-to-register timing analysis reported approximately:

```text
Data arrival time: ~21.23 ns
Setup slack:       ~+39.88 ns
at a 60 ns target period
```

This corresponds to an estimated nominal internal period of approximately:

```text
~20.1 ns
```

or roughly:

```text
~49.7 MHz
```

This value is presented only as an **estimated nominal internal register-to-register capability**, not as a guaranteed worst-case processor Fmax.

The implementation was optimized for the 60 ns target, and a dedicated worst-corner frequency-closure run near 20 ns was not completed.

---

# Physical Verification

The final ASIC implementation achieved:

```text
DRC:      PASS
LVS:      PASS
Antenna:  PASS
Hold:     PASS
```

However, slow-corner setup violations and electrical violations remain:

```text
Max slew violations: 5,872
Max capacitance violations: 65
```

Detailed ASIC implementation, timing, and physical-verification results are documented in:

```text
docs/asic_implementation.md
```

---

# Main Engineering Findings

The project produced several important architectural and physical-design observations.

### RTL functionality does not directly indicate physical cost

A compact Verilog expression may synthesize into a very large hardware structure.

### Fully combinational DIV/REM are expensive

The M-extension experiments showed major area and timing penalties on both FPGA and ASIC implementations.

### Architecture mattered more than FPGA size

Moving to a larger FPGA improved timing by approximately 1.5–1.65×, while removing the combinational M-extension improved timing by approximately 16–18×.

### Single-cycle architectures are critical-path limited

Every supported operation must fit within one clock period, so a long-latency operation can limit the frequency of the complete processor.

### Post-route timing is more meaningful than RTL timing

Real routing introduces resistance and capacitance that affect propagation delays.

### DRC/LVS success does not imply timing closure

Physical correctness and electrical/timing closure are separate requirements.

### PVT conditions matter

The processor met setup timing in typical and fast ASIC corners but failed in slow conditions.

### Global timing is not always internal processor timing

I/O constraints may dominate the worst global timing path, so internal register-to-register paths were analyzed separately.

---

# Repository Structure

```text
riscv64-core-asic/
│
├── rtl/
│   └── Verilog processor modules
│
├── asic/
│   └── config.json
│
├── results/
│   ├── metrics/
│   ├── timing/
│   └── verification/
│
├── docs/
│   ├── rtl_functional_verification.md
│   ├── fpga_implementation_comparison.md
│   ├── asic_implementation.md
│   └── implementation images
│
├── .gitignore
└── README.md
```

---

# Detailed Documentation

Additional project details are separated from the main README to keep the repository easy to navigate.

### RTL and Software Verification

```text
docs/rtl_functional_verification.md
```

Contains:

* processor RTL organization;
* testbench structure;
* implemented instruction groups;
* pseudo-instruction explanation;
* compiler-generated startup code;
* reset handler;
* `_start`;
* `.bss` / `zero_loop`;
* detailed descriptions of software Tests 01–19;
* waveform-based verification methodology.

### FPGA Implementation Study

```text
docs/fpga_implementation_comparison.md
```

Contains:

* Artix-7 with M;
* Artix-7 without M;
* Virtex-7Q with M;
* Virtex-7Q without M;
* utilization;
* timing;
* power estimates;
* architecture comparison;
* interpretation of LUT / FF / DSP differences;
* M-extension impact.

### ASIC Physical Implementation

```text
docs/asic_implementation.md
```

Contains:

* RTL pre-check;
* Yosys synthesis;
* LibreLane configuration;
* floorplanning;
* PDN;
* placement;
* CTS;
* routing;
* parasitic extraction;
* PVT timing analysis;
* internal vs global timing;
* DRC;
* LVS;
* antenna;
* slew/cap violations;
* GDSII inspection;
* limitations and future closure work.

---

Current ASIC limitations include:

* slow-corner setup violations;
* slew and capacitance violations;
* generic fallback I/O timing constraints;
* no complete power/IR-drop/EM signoff;
* no completed worst-case internal Fmax characterization;
* no multi-cycle M-extension unit.

---

# Future Work

Possible future extensions include:

* dedicated multi-cycle `MUL/DIV/REM` unit;
* UART / GPIO / timer peripherals;
* memory-mapped peripheral interface;
* interrupts;
* SRAM integration;
* custom SDC constraints;
* timing/electrical closure across slow corners;
* pipelining or other microarchitectural improvements;
* power and IR-drop analysis.

---

## Summary

This project demonstrates the development of a processor from architectural RTL through software verification, FPGA implementation, and ASIC physical design.

```text
Architecture
    ↓
Verilog RTL
    ↓
Compiler-generated software tests
    ↓
RTL functional verification
    ↓
FPGA synthesis + place-and-route
    ↓
Architecture comparison
    ↓
ASIC synthesis
    ↓
Floorplan / PDN / Placement / CTS
    ↓
Routing + Parasitics
    ↓
Post-route STA
    ↓
DRC / LVS / Antenna
    ↓
GDSII
```

The work demonstrates not only how to implement a processor in Verilog, but also how architectural decisions affect real FPGA and ASIC area, timing, routing, and physical implementation.
