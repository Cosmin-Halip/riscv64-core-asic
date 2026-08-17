## Preliminary ASIC ALU Experiments

Before implementing the complete processor core, the ALU was evaluated separately in two ASIC configurations in order to understand the physical cost of the arithmetic architecture.

The baseline ALU, containing the normal arithmetic and logical operations, was successfully taken through the RTL-to-GDSII flow and resulted in approximately **3,978 standard cells** and **31,235 µm²** of standard-cell area.

A second experiment extended the ALU with fully combinational `MUL`, `DIV`, `REM`, `MULW`, `DIVW`, and `REMW` operations. This implementation increased to approximately **77,074 standard cells** and **551,314 µm²**. Even with a relaxed **600 ns clock target**, the design still showed a setup WNS of approximately **-21.53 ns**, together with a large number of electrical violations.

| ALU configuration | Standard cells | Cell area | Timing result |
|---|---:|---:|---|
| Baseline ALU | ~3,978 | ~31,235 µm² | Clean implementation at the evaluated target |
| ALU with combinational M extension | ~77,074 | ~551,314 µm² | WNS ≈ -21.53 ns at 600 ns |

This experiment confirmed at standard-cell level the same trend previously observed during FPGA implementation: fully combinational multiplication, division, and remainder create a very large area and timing penalty in the single-cycle architecture. For this reason, the combinational M-extension operations were removed from the final full-core ASIC baseline.

### Without M extension

<table>
  <tr>
    <td align="center" width="50%">
      <img src="01_OpenROAD_full_layout_20ns.png" width="100%"><br>
      <b>OpenROAD_full_layout</b>
    </td>
    <td align="center" width="50%">
      <img src="02_KLayout_GDSII_overview.png" width="100%"><br>
      <b>KLayout_GDSII_overview</b>
    </td>
  </tr>
</table>

### With M extension

<table>
  <tr>
    <td align="center" width="50%">
      <img src="01_OpenROAD_full_layout.png" width="100%"><br>
      <b>OpenROAD_full_layout</b>
    </td>
    <td align="center" width="50%">
      <img src="02_OpenROAD_routing_zoom.png" width="100%"><br>
      <b>OpenROAD_routing_zoom</b>
    </td>
  </tr>
</table>

<table>
  <tr>
    <td align="center" width="50%">
      <img src="03_KLayout_GDSII_overview.png" width="100%"><br>
      <b>KLayout_GDSII_overview</b>
    </td>
    <td align="center" width="50%">
      <img src="04_KLayout_GDSII_zoom.png" width="100%"><br>
      <b>KLayout_GDSII_zoom</b>
    </td>
  </tr>
</table>


## 64-bit RISC-V Core — RTL to GDSII ASIC Implementation

This project presents the design and physical implementation of a custom 64-bit single-cycle RISC-V processor core, developed in Verilog and progressively extended from RTL-level design and FPGA-oriented evaluation 
toward a complete open-source ASIC RTL-to-GDSII implementation flow. The processor was initially developed and analyzed using Vivado for RTL synthesis and implementation experiments, after which the design was prepared 
for ASIC implementation using Yosys, LibreLane, OpenROAD, OpenSTA, and the SKY130 process design kit. The ASIC flow covered the main stages of a standard digital physical-design methodology, including RTL elaboration and synthesis, 
standard-cell mapping, floorplanning, power distribution network generation, standard-cell placement, clock-tree synthesis, timing optimization, global and detailed routing, parasitic extraction, multi-corner static timing analysis, 
and final physical verification. The completed implementation contains approximately 25,879 standard cells with a total standard-cell area of about 223,159 µm², and a final GDSII layout was successfully generated and inspected in both 
OpenROAD and KLayout. Physical verification results show clean DRC, LVS, and antenna checks, while hold timing is also clean across the analyzed corners with no reported hold violations. Post-route timing analysis, however, 
revealed remaining setup violations in slow process corners together with maximum slew and capacitance violations, indicating that additional timing and electrical optimization would still be required before the design could
be considered signoff-clean. The project is therefore presented as a complete educational RTL-to-GDSII implementation and physical-design study rather than a production-ready ASIC, with the remaining limitations explicitly 
documented as part of the engineering analysis.

Project Goals

The main objectives of this project were to:

-design a modular 64-bit RISC-V processor in Verilog;
-understand the hardware implementation of a single-cycle CPU datapath;
-synthesize the RTL into standard cells;
-perform a complete ASIC physical-design flow;
-analyze timing after placement and routing;
-understand the impact of PVT corners and physical parasitics;
-perform DRC, LVS and antenna verification;
-generate and inspect the final GDSII layout.

Processor Architecture

-The ASIC top level is:

RISC_V_TOP

-The core contains the main blocks required by the single-cycle datapath:
```text
RISC_V_TOP
│
├── PC system
│   ├── PC register
│   ├── adders
│   └── next-PC selection
│
├── Control
│
├── Register File
│
├── Immediate Generator
│
├── ALU system
│   ├── ALU Control
│   └── 64-bit ALU
│
└── Multiplexers / datapath logic
```
Main RTL modules include:

RISC_V_TOP.v
ALU.v
ALU_Control.v
ALU_sistem.v
Add.v
Control.v
ImmGen.v
Mux.v
Mux3.v
PC_V2.v
PC_sistem.v
Registers.v
dmuxr.v
muxr.v
shift_left_1.v
singlereg64.v

-The implementation is a single-cycle architecture, meaning that each instruction completes its datapath operation within one processor clock cycle.

ASIC Top-Level Interface

-For the ASIC implementation, instruction and data memories are intentionally kept outside the hardened processor core.

-This allows the CPU datapath itself to be characterized independently from a specific memory implementation.

-Behavioral instruction/data memories used during earlier development are therefore not part of the final ASIC hierarchy.

RTL Pre-Check

-Before physical implementation, the RTL hierarchy was checked with Yosys.

-The checks were used to verify:

~correct hierarchy resolution;
~structural consistency;
~absence of unintended latches;
~removal of unused modules;
~absence of the experimental combinational M-extension arithmetic from the final ASIC core.

The final Yosys structural check reported 0 problems.

During an earlier stage of the project, the processor's ALU was extended with combinational implementations of several RISC-V M-extension operations, including MUL, DIV, REM, MULW, DIVW, and REMW. 
This experiment was useful for evaluating the physical cost of supporting multiplication, division, and remainder directly within a single-cycle datapath. The resulting ASIC implementation showed 
that the division and remainder operations, especially in 64-bit form, introduced a substantial increase in both hardware area and critical-path delay. Because these operations were implemented entirely 
as combinational logic, their delay became part of the processor's single-cycle timing path and significantly reduced the achievable clock frequency.

For the final full-core ASIC implementation, the combinational M-extension operations were therefore intentionally removed in order to obtain a more practical and physically manageable baseline design. 
RV64 word-level arithmetic and shift operations such as ADDIW, SLLIW, SRAIW, ADDW, and SUBW were retained, since they do not introduce the same extreme area and timing penalties. A more realistic future 
implementation of the RISC-V M extension would use a dedicated execution unit, with multiplication and especially division and remainder handled over multiple clock cycles. Such an approach would prevent 
these long arithmetic operations from defining the critical path of the entire processor and would provide a much better trade-off between area, timing, and architectural functionality.

ASIC Flow

The processor was implemented using the following flow:
```text
Verilog RTL
    │
    ▼
RTL lint / elaboration
    │
    ▼
Yosys synthesis
    │
    ▼
SKY130 standard-cell mapping
    │
    ▼
Floorplanning
    │
    ▼
Power Distribution Network
    │
    ▼
Standard-cell placement
    │
    ▼
Clock Tree Synthesis
    │
    ▼
Timing optimization
    │
    ▼
Global routing
    │
    ▼
Detailed routing
    │
    ▼
Parasitic extraction
    │
    ▼
Post-route multi-corner STA
    │
    ├── DRC
    ├── LVS
    ├── Antenna verification
    │
    ▼
GDSII
```
Toolchain
-Verilog — RTL
-Yosys — synthesis
-LibreLane — RTL-to-GDSII flow orchestration
-OpenROAD — floorplanning, placement, CTS and routing
-OpenSTA — static timing analysis
-SKY130 — process design kit / standard-cell technology
-Magic — physical verification
-Netgen — LVS
-KLayout — DRC and GDSII visualization
-Ubuntu / WSL2
-Nix — reproducible LibreLane environment

Physical Implementation Configuration

-The final implementation uses:
| Parameter | Value |
|---|---|
| Design | `RISC_V_TOP` |
| Clock port | `clk` |
| Clock period | **60 ns** |
| Target clock | **16.67 MHz** |
| Floorplan mode | Relative |
| Core utilization target | **40%** |

-The configuration file is available at:
asic/config.json

-The 60 ns period was selected as a conservative target to obtain a complete first full-core physical implementation.

-It should not be interpreted as the maximum achievable internal clock frequency.

Final Implementation Results

| Metric | Result |
|---|---|
| Technology | SKY130 |
| Architecture | 64-bit single-cycle RISC-V core |
| RTL language | Verilog |
| Target period | **60 ns** |
| Target frequency | **16.67 MHz** |
| Standard cells | **25,879** |
| Standard-cell area | **223,159 µm²** |
| DRC | **PASS** |
| LVS | **PASS** |
| Antenna | **PASS** |
| Hold violations | **0** |
| Worst global setup slack | **-12.376 ns** |
| Maximum slew violations | **5,872** |
| Maximum capacitance violations | **65** |
| GDSII | **Generated** |


### Post-Route Physical Design

-After placement, clock-tree synthesis, and routing were completed, the final physical implementation of the processor was inspected in OpenROAD. At this stage, the design is 
no longer just RTL or a synthesized netlist: the standard cells have fixed physical locations, the clock network has been built, the power distribution network is present, 
and the signal connections have been routed across multiple metal layers.

-The final OpenROAD layout therefore shows how the processor is physically organized on silicon. A closer view makes it possible to see the dense routing between standard cells,
the clock and power structures, and the way different metal layers are used to connect the design.

### Static Timing Analysis

-After routing, the real interconnect between cells introduces additional resistance and capacitance, so timing must be checked again using the post-route design rather than only 
the synthesized logic.

-For this reason, static timing analysis was performed after parasitic extraction. The processor was analyzed under several PVT conditions, meaning different combinations of process
speed, supply voltage, and temperature.

-The main process corners were:

TT — typical transistor behavior
SS — slower transistor behavior
FF — faster transistor behavior

-These corners are important because the same circuit can behave differently depending on manufacturing variation, voltage, and temperature. A design that meets timing under typical 
conditions may still fail under a slow corner, which is why several conditions were evaluated instead of relying on a single nominal case.

### Selected Multi-Corner Results

| Corner | Setup WNS | Setup Violations | Hold WNS |
|---|---:|---:|---:|
| `nom_tt_025C_1v80` | **+11.781 ns** | 0 | **+0.527 ns** |
| `max_tt_025C_1v80` | **+10.633 ns** | 0 | **+0.552 ns** |
| `nom_ff_n40C_1v95` | **+20.294 ns** | 0 | **+0.248 ns** |
| `max_ff_n40C_1v95` | **+19.519 ns** | 0 | **+0.264 ns** |
| `nom_ss_100C_1v60` | **-10.309 ns** | 703 | **+1.272 ns** |
| `min_ss_100C_1v60` | **-8.329 ns** | 215 | **+1.203 ns** |
| `max_ss_100C_1v60` | **-12.376 ns** | 1,252 | **+1.321 ns** |

-The worst setup corner was:

max_ss_100C_1v60

with approximately:

WNS = -12.376 ns
TNS = -3559.67 ns

-The most challenging setup condition was max_ss_100C_1v60, which represents a slow process corner at high temperature and reduced supply voltage. Under these conditions, 
the circuit operates more slowly and the worst timing path reported a setup slack of approximately -12.38 ns. A negative slack means that the signal did not reach its
destination within the required timing constraint. The reported TNS of -3559.67 ns represents the accumulated negative slack across all violating setup endpoints in this
corner. Therefore, although the physical implementation was completed successfully, additional timing optimization would be required to achieve full setup closure across
the slow PVT corners.

### Global Timing vs. Internal Core Timing

-The worst global setup path was found to be:
```text
Instruction[22]
      │
      ▼
combinational datapath
      │
      ▼
Data_mux_out[55]
```
-This is an input-to-output path, not an internal register-to-register path.

-The generic fallback timing constraints used for this implementation include external input/output timing budgets. Therefore, the global WNS should not be interpreted directly as the 
processor's internal Fmax.

### Internal Register-to-Register Characterization

-The final post-route database was also analyzed separately using only internal register-to-register paths.

-At the nominal:

nom_tt_025C_1v80

corner, a representative worst reported internal path was:

Startpoint: _23048_   rising-edge flip-flop
Endpoint:   _23686_   rising-edge flip-flop

Timing:

| Internal Timing Metric | Value |
|---|---:|
| Target clock period | **60.00 ns** |
| Launch clock network delay | **~1.52 ns** |
| Data arrival time | **~21.23 ns** |
| Data required time | **~61.11 ns** |
| Setup slack | **~+39.88 ns** |

This gives an approximate nominal internal period estimate of:

~20.1 ns

or approximately:

~49.7 MHz

This value is presented only as an estimated nominal internal register-to-register capability.

It is not a guaranteed worst-case Fmax, because:

the implementation was optimized for a 60 ns target;
the estimate comes from the nominal TT corner;
a dedicated implementation run near 20 ns was not completed;
slow-corner internal Fmax was not separately closed.

The detailed summary is available at:

results/timing/internal_reg_to_reg_nominal_summary.txt
Hold Timing

The final multi-corner analysis reported:

Worst hold slack:  +0.2245 ns
Hold TNS:           0 ns
Hold violations:    0

Therefore, hold timing is clean in the analyzed corners.

### Electrical Violations

Although physical verification passed, electrical closure is incomplete.

Worst reported values include:

Maximum slew violations:  5,872
Maximum cap violations:       65

These violations indicate that additional physical optimization would be required for a signoff-quality implementation.

Possible future improvements include:

buffer insertion;
cell resizing;
fanout reduction;
placement optimization;
routing optimization;
custom timing constraints;
clock-network refinement.


### DRC

The final layout passes Design Rule Checking:

DRC: PASS

DRC verifies that the physical geometry complies with the manufacturing design rules of the process.

Relevant reports are stored under:

results/verification/

### LVS

The final layout also passes Layout Versus Schematic verification:

LVS: PASS

This verifies that the connectivity extracted from the physical layout matches the expected implementation netlist.

Report:

results/verification/lvs_netgen.rpt

### Antenna Verification

Final antenna verification reports:

Antenna: PASS
Violating nets: 0
Violating pins: 0

Antenna-protection diodes were inserted during the physical-design flow.

Report:

results/verification/antenna_summary.rpt

### OpenROAD Physical Design Images

<table>
  <tr>
    <td align="center" width="50%">
      <img src="03_openroad_full_layout.png" width="100%"><br>
      <b>OpenROAD_full_layout</b>
    </td>
    <td align="center" width="50%">
      <img src="04_openroad_routing_zoom.png" width="100%"><br>
      <b>OpenROAD_routing_zoom</b>
    </td>
  </tr>
</table>

### Final GDSII

A complete GDSII layout was generated at the end of the LibreLane flow and inspected using KLayout.

<table>
  <tr>
    <td align="center" width="50%">
      <img src="05_klayout_gds_overview.png" width="100%"><br>
      <b>Klayout_gds_overview</b>
    </td>
    <td align="center" width="50%">
      <img src="06_klayout_gds_closeup.png" width="100%"><br>
      <b>Klayout_gds_closeup</b>
    </td>
  </tr>
</table>

The close-up below shows dense local routing, standard-cell structures, vias and upper-metal routing / power distribution.


Repository Structure
```text
riscv64-core-asic/
│
├── rtl/
│   ├── RISC_V_TOP.v
│   ├── ALU.v
│   ├── ALU_Control.v
│   ├── ALU_sistem.v
│   ├── Add.v
│   ├── Control.v
│   ├── ImmGen.v
│   ├── Mux.v
│   ├── Mux3.v
│   ├── PC_V2.v
│   ├── PC_sistem.v
│   ├── Registers.v
│   ├── dmuxr.v
│   ├── muxr.v
│   ├── shift_left_1.v
│   └── singlereg64.v
│
├── asic/
│   └── config.json
│
├── results/
│   ├── metrics/
│   │   ├── metrics.csv
│   │   └── metrics.json
│   │
│   ├── timing/
│   │   ├── internal_reg_to_reg_nominal_summary.txt
│   │   ├── nominal_tt_025C_1v80.rpt
│   │   └── worst_setup_max_ss_100C_1v60.rpt
│   │
│   └── verification/
│       ├── antenna_summary.rpt
│       ├── drc_klayout.json
│       ├── drc_magic.rpt
│       └── lvs_netgen.rpt
│
├── docs/
│   ├── 01_yosys_precheck.png
│   ├── 02_librelane_flow_complete.png
│   ├── 03_openroad_full_layout.png
│   ├── 04_openroad_routing_zoom.png
│   ├── 05_klayout_gds_overview.png
│   └── 06_klayout_gds_closeup.png
│
├── .gitignore
└── README.md
```
### Running the ASIC Flow

The repository assumes a working LibreLane environment with the required SKY130 dependencies.

From the repository root:

librelane asic/config.json

After a completed run, the final physical database can be inspected in OpenROAD:

librelane --last-run --flow OpenInOpenROAD asic/config.json

or the final layout can be inspected in KLayout:

librelane --last-run --flow OpenInKLayout asic/config.json

Generated run directories and large physical-design databases are intentionally excluded from the repository.

### Engineering Findings

Several important implementation lessons resulted from the project.

1. RTL complexity and physical complexity are not equivalent

An operation that is compact in Verilog may synthesize into a very large and slow physical structure.

2. Combinational division is expensive

Experimental combinational 64-bit DIV/REM logic caused a major area and timing penalty.

A multi-cycle divider is a more suitable architectural approach for this type of core.

3. Single-cycle architectures are critical-path limited

The entire processor clock period must accommodate the longest active combinational datapath.

4. Routing parasitics matter

Post-route timing differs from synthesis timing because real wires introduce resistance and capacitance.

5. PVT corners matter

A design that meets timing in typical or fast conditions can fail significantly in slow voltage/temperature corners.

6. DRC/LVS success does not imply timing closure

Physical correctness and timing correctness are separate requirements.

7. Setup and hold are different problems

This implementation has no reported hold violations, while slow-corner setup violations remain.

8. I/O constraints can dominate global timing

The worst overall timing path is not necessarily the worst internal processor path.

Internal register-to-register analysis was therefore performed separately.


### Limitations

Current limitations include:

slow-corner setup violations;
maximum slew violations;
maximum capacitance violations;
use of generic fallback I/O timing constraints;
no dedicated production-quality SDC;
no completed worst-case internal Fmax closure;
no full power / IR-drop signoff;
no electromigration signoff;
no silicon fabrication;
no dedicated multi-cycle M-extension execution unit.
Future Work

Possible extensions include:

custom SDC constraints for the processor interface;
setup and electrical closure across slow corners;
multi-cycle MUL/DIV/REM execution unit;
UART, GPIO and timer peripherals;
memory-mapped peripheral bus;
interrupt support;
integrated SRAM macros;
power analysis and IR-drop characterization;
further microarchitectural optimization or pipelining.


### Summary

This project demonstrates the complete progression from a custom processor RTL design to a physically routed ASIC layout:
```text
Processor Architecture
        ↓
Verilog RTL
        ↓
Synthesis
        ↓
Standard Cells
        ↓
Floorplanning
        ↓
PDN
        ↓
Placement
        ↓
CTS
        ↓
Routing
        ↓
Parasitic Extraction
        ↓
Multi-Corner STA
        ↓
DRC / LVS / Antenna
        ↓
GDSII
```
The final implementation contains approximately 25.9k standard cells and 223k µm² of standard-cell area, with DRC, LVS, antenna and hold checks passing.

The remaining slow-corner setup and electrical violations are intentionally documented rather than hidden, providing a realistic view of the difference between completing an RTL-to-GDSII flow and achieving full ASIC signoff closure.
