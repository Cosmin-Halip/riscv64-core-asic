# FPGA Implementation and Architectural Comparison

After completing the RTL design and software-based functional verification of the 64-bit RISC-V processor, the next stage of the project focused on FPGA synthesis and implementation in AMD Vivado. The objective was not only to verify that the RTL could be mapped onto real FPGA resources, but also to quantify the physical impact of the processor architecture, especially the effect of the combinational RISC-V M-extension operations.

Two FPGA devices were evaluated:

* a smaller **Artix-7 `xc7a35tcpg236-1`**
* a substantially larger **Defense-grade Virtex-7Q `xq7vx980trf1930-1I`**

For each FPGA, two processor configurations were implemented:

* **With M-extension arithmetic**, including combinational `MUL`, `DIV`, `REM`, `MULW`, `DIVW`, and `REMW`
* **Without the combinational M-extension operations**

This produced four separate synthesis and place-and-route experiments and allowed the influence of both the FPGA target and the processor arithmetic architecture to be compared.

---

## Experimental Configurations

| Configuration | FPGA                           | M Extension                        |
| ------------- | ------------------------------ | ---------------------------------- |
| 1             | Artix-7 `xc7a35tcpg236-1`      | With combinational M operations    |
| 2             | Artix-7 `xc7a35tcpg236-1`      | Without combinational M operations |
| 3             | Virtex-7Q `xq7vx980trf1930-1I` | With combinational M operations    |
| 4             | Virtex-7Q `xq7vx980trf1930-1I` | Without combinational M operations |

All four configurations were synthesized and implemented using AMD Vivado, with timing evaluated after placement and routing.

---

# Overall Results

| FPGA      | Configuration |       LUTs |   FFs |   DSPs | Clock Period | Timing-Closed Frequency | Setup WNS | Hold Slack | Failed Routes |
| --------- | ------------: | ---------: | ----: | -----: | -----------: | ----------------------: | --------: | ---------: | ------------: |
| Artix-7   |        With M | **14,583** | 2,213 | **13** |     287.8 ns |           **3.475 MHz** | +0.483 ns |  +0.223 ns |             0 |
| Artix-7   |     Without M |  **3,313** | 2,215 |  **0** |      16.1 ns |          **62.112 MHz** | +0.038 ns |  +0.111 ns |             0 |
| Virtex-7Q |        With M | **14,381** | 2,213 | **13** |     174.6 ns |           **5.727 MHz** | +0.283 ns |  +0.141 ns |             0 |
| Virtex-7Q |     Without M |  **3,382** | 2,215 |  **0** |      10.5 ns |          **95.238 MHz** | +0.139 ns |  +0.168 ns |             0 |

For all four implementations, the specified setup and hold timing constraints were met at the selected target periods and no routing failures were reported.

The reported frequencies are therefore best interpreted as **timing-closed implementation points**, rather than as formally characterized maximum operating frequencies obtained through a complete automated frequency sweep.

---

# 1. Artix-7 — Processor With M Extension

<table>
  <tr>
    <td align="center" width="50%">
      <img src="fpga_images/01_artix7_with_m_utilization.png" width="100%"><br>
      <b>Artix-7 with M — Resource Utilization</b>
    </td>
    <td align="center" width="50%">
      <img src="fpga_images/02_artix7_with_m_timing.png" width="100%"><br>
      <b>Artix-7 with M — Post-Route Timing</b>
    </td>
  </tr>
</table>

The first implementation used the smaller Artix-7 FPGA while retaining the original combinational M-extension arithmetic.

The post-route design used:

```text
14,583 LUTs
2,213 flip-flops
13 DSP blocks
```
<table>
  <tr>
    <td align="center" width="50%">
      <img src="fpga_images/04_artix7_with_m_device_placement.png" width="100%"><br>
      <b>Artix7_with_m_device_placement</b>
    </td>
    <td align="center" width="50%">
      <img src="fpga_images/05_fpga_slice_utilization_closeup.png" width="100%"><br>
      <b>Fpga_slice_utilization_closeup</b>
    </td>
  </tr>
</table>

The design therefore occupied a large fraction of the available LUT resources on the device, approximately 70% according to the Vivado utilization view.

The selected clock period was:

```text
287.8 ns
```

corresponding to:

```text
3.475 MHz
```

Post-route timing reported:

```text
Setup WNS: +0.483 ns
Setup TNS: 0 ns

Hold slack: +0.223 ns
Hold TNS:   0 ns

Failing setup endpoints: 0
Failing hold endpoints:  0
```

This implementation successfully met its specified timing constraints, but the low timing-closed frequency indicated that the single-cycle datapath contained an extremely long combinational path.

Vivado also mapped part of the arithmetic onto **13 dedicated DSP blocks**, while a large amount of additional logic was still required in LUTs.

---

# 2. Artix-7 — Processor Without M Extension

<table>
  <tr>
    <td align="center" width="50%">
      <img src="fpga_images/03_artix7_without_m_utilization.png" width="100%"><br>
      <b>Artix-7 without M — Resource Utilization</b>
    </td>
    <td align="center" width="50%">
      <img src="fpga_images/04_artix7_without_m_timing.png" width="100%"><br>
      <b>Artix-7 without M — Post-Route Timing</b>
    </td>
  </tr>
</table>

The same Artix-7 FPGA was then used with the combinational M-extension operations removed.

The post-route implementation required:

```text
3,313 LUTs
2,215 flip-flops
0 DSP blocks
```
![Artix7_without_m_device_placement](fpga_images/01_artix7_without_m_device_placement.png)


The LUT count decreased dramatically while the flip-flop count remained almost unchanged.

The clock period was reduced to:

```text
16.1 ns
```

corresponding to:

```text
62.112 MHz
```

Post-route timing remained clean:

```text
Setup WNS: +0.038 ns
Setup TNS: 0 ns

Hold slack: +0.111 ns
Hold TNS:   0 ns

Failing setup endpoints: 0
Failing hold endpoints:  0
```

This result showed that removing the combinational M-extension arithmetic had a major effect on both FPGA area and timing.

---

# Artix-7 Direct Comparison

On exactly the same FPGA device, removing the M-extension operations changed the implementation from:

```text
14,583 LUTs
13 DSP blocks
3.475 MHz
```

to:

```text
3,313 LUTs
0 DSP blocks
62.112 MHz
```

This corresponds to an approximate **77.3% reduction in LUT usage**.

The timing-closed frequency increased by approximately:

```text
62.112 / 3.475 ≈ 17.9×
```

At the same time, the number of flip-flops remained effectively constant:

```text
With M:     2,213 FF
Without M:  2,215 FF
```

This is an important observation because it shows that the large implementation penalty did not come from significantly more architectural state. Instead, it came primarily from the additional combinational arithmetic logic.

---

# 3. Virtex-7Q — Processor With M Extension

<table>
  <tr>
    <td align="center" width="50%">
      <img src="fpga_images/05_virtex7q_with_m_utilization.png" width="100%"><br>
      <b>Virtex-7q with M — Resource Utilization</b>
    </td>
    <td align="center" width="50%">
      <img src="fpga_images/06_virtex7q_with_m_timing.png" width="100%"><br>
      <b>Virtex-7q with M — Post-Route Timing</b>
    </td>
  </tr>
</table>

The M-extension version was also implemented on a much larger Defense-grade Virtex-7Q FPGA.

The resulting design used:

```text
14,381 LUTs
2,213 flip-flops
13 DSP blocks
```
![Virtex7q_with_m_device_placement](fpga_images/03_virtex7q_with_m_device_placement.png)

Although these absolute resource counts are very similar to the Artix-7 implementation, they represent only a small fraction of the available resources on the larger device.

The clock period used for the timing-closed implementation was:

```text
174.6 ns
```

corresponding to:

```text
5.727 MHz
```

Timing results were:

```text
Setup WNS: +0.283 ns
Setup TNS: 0 ns

Hold slack: +0.141 ns
Hold TNS:   0 ns

Failing setup endpoints: 0
Failing hold endpoints:  0
```

Moving the design from the smaller Artix-7 to the larger Virtex-7Q improved the timing-closed frequency from approximately 3.48 MHz to 5.73 MHz.

However, the processor remained relatively slow even though FPGA resource utilization was no longer a significant limitation.

This provided an important indication that the dominant limitation was architectural rather than simply a lack of FPGA capacity.

---

# 4. Virtex-7Q — Processor Without M Extension

<table>
  <tr>
    <td align="center" width="50%">
      <img src="fpga_images/07_virtex7q_without_m_utilization.png" width="100%"><br>
      <b>Virtex-7q without M — Resource Utilization</b>
    </td>
    <td align="center" width="50%">
      <img src="fpga_images/08_virtex7q_without_m_timing.png" width="100%"><br>
      <b>Virtex-7q without M — Post-Route Timing</b>
    </td>
  </tr>
</table>

The final FPGA configuration used the Virtex-7Q device with the combinational M-extension operations removed.

The implementation required:

```text
3,382 LUTs
2,215 flip-flops
0 DSP blocks
```
![Virtex7q_without_m_device_placement](fpga_images/02_virtex7q_without_m_device_placement.png)

The selected clock period was:

```text
10.5 ns
```

corresponding to:

```text
95.238 MHz
```

Post-route timing reported:

```text
Setup WNS: +0.139 ns
Setup TNS: 0 ns

Hold slack: +0.168 ns
Hold TNS:   0 ns

Failing setup endpoints: 0
Failing hold endpoints:  0
```

This was the fastest timing-closed FPGA implementation obtained among the four evaluated configurations.

---

# Virtex-7Q Direct Comparison

On the Virtex-7Q device, removing the combinational M extension changed the implementation from:

```text
14,381 LUTs
13 DSP blocks
5.727 MHz
```

to:

```text
3,382 LUTs
0 DSP blocks
95.238 MHz
```

This represents an approximate **76.5% reduction in LUT usage**.

The timing-closed frequency increased by approximately:

```text
95.238 / 5.727 ≈ 16.6×
```

The number of flip-flops again remained essentially unchanged:

```text
With M:     2,213 FF
Without M:  2,215 FF
```

The same architectural trend therefore appeared independently on two different FPGA devices.

---

# Effect of FPGA Device Selection

The FPGA comparison also shows the effect of moving the same processor architecture to a larger and more capable device.

For the M-extension version:

```text
Artix-7:    3.475 MHz
Virtex-7Q:  5.727 MHz
```

This is approximately a:

```text
1.65×
```

increase in timing-closed frequency.

For the processor without the combinational M extension:

```text
Artix-7:    62.112 MHz
Virtex-7Q:  95.238 MHz
```

which represents approximately:

```text
1.53×
```

improvement.

The larger FPGA therefore improved timing in both processor configurations.

However, the improvement obtained simply by changing the FPGA was much smaller than the improvement obtained by changing the processor architecture.

This is one of the most important conclusions of the experiment.

---

# Resource Comparison

The absolute LUT counts were remarkably similar between the two FPGA families for equivalent processor configurations.

With the M extension:

```text
Artix-7:    14,583 LUTs
Virtex-7Q:  14,381 LUTs
```

Without the M extension:

```text
Artix-7:    3,313 LUTs
Virtex-7Q:  3,382 LUTs
```

This shows that the underlying logical complexity of the processor remained broadly similar when the target FPGA changed.

What changed substantially was the proportion of the FPGA occupied by the design.

On the smaller Artix-7 device, the M-extension implementation occupied approximately 70% of available LUT resources.

On the much larger Virtex-7Q device, approximately the same absolute amount of logic occupied only around 2% of the available LUT capacity.

Therefore:

```text
larger FPGA
    ≠
less logical complexity
```

Instead:

```text
larger FPGA
    =
more available physical resources
+
different routing / timing characteristics
```

---

# Effect of the M Extension on Area

The strongest resource trend was consistent across both FPGA families.

### Artix-7

```text
With M:     14,583 LUTs
Without M:   3,313 LUTs

Reduction: ~77.3%
```

### Virtex-7Q

```text
With M:     14,381 LUTs
Without M:   3,382 LUTs

Reduction: ~76.5%
```

The close agreement between the two results indicates that the increase was fundamentally related to the additional arithmetic hardware rather than to a peculiarity of one specific FPGA.

The M-extension implementations also used:

```text
13 DSP blocks
```

on both FPGA devices, while the reduced configurations required no DSP resources.

---

# Effect of the M Extension on Timing

The timing impact was even more significant than the area impact.

### Artix-7

```text
With M:       3.475 MHz
Without M:   62.112 MHz

Improvement: ~17.9×
```

### Virtex-7Q

```text
With M:       5.727 MHz
Without M:   95.238 MHz

Improvement: ~16.6×
```

Because the processor uses a single-cycle architecture, every instruction must complete its required combinational datapath before the next active clock edge.

When operations such as division and remainder are implemented as fully combinational logic, the processor clock period must be long enough to accommodate those operations.

Conceptually:

```text
With combinational M extension:

Register
   │
   ▼
Operand selection
   │
   ▼
64-bit arithmetic
   │
   ├── MUL
   ├── DIV
   └── REM
   │
   ▼
Result selection / write-back
   │
   ▼
Register
```

The clock period is therefore constrained by the slowest operation in this path.

After the expensive combinational M operations were removed:

```text
Register
   │
   ▼
Operand selection
   │
   ▼
ADD / SUB / logic / shifts
   │
   ▼
Result selection
   │
   ▼
Register
```

the critical combinational delay was greatly reduced.

---

# Flip-Flop Count as an Architectural Indicator

Another useful observation is that the flip-flop count changed very little between all four implementations:

```text
~2,213–2,215 FFs
```

This is consistent with the fact that the main architectural state of the processor remained unchanged.

The register file, program counter, and other sequential state elements still existed in both versions.

The large differences instead appeared in:

```text
LUT count
DSP usage
critical-path delay
```

This strongly suggests that the M-extension penalty was concentrated in the combinational datapath.

---

# Power Estimates

Vivado also generated implementation-level power estimates.

| FPGA      | Configuration | Estimated Total Power |  Dynamic |   Static |
| --------- | ------------- | --------------------: | -------: | -------: |
| Artix-7   | With M        |              ~0.096 W | ~0.027 W | ~0.068 W |
| Artix-7   | Without M     |              ~0.177 W | ~0.108 W | ~0.069 W |
| Virtex-7Q | With M        |              ~0.407 W | ~0.040 W | ~0.367 W |
| Virtex-7Q | Without M     |              ~0.543 W | ~0.175 W | ~0.368 W |


All reports indicate a **Medium confidence level**, and the implementations were operating at significantly different clock frequencies.

For example:

```text
Artix-7 with M:       3.475 MHz
Artix-7 without M:   62.112 MHz
```

and:

```text
Virtex-7Q with M:       5.727 MHz
Virtex-7Q without M:   95.238 MHz
```

Dynamic power depends strongly on switching activity and clock frequency, so the total-power values are not directly normalized architectural comparisons.

The Virtex-7Q also has a substantially larger estimated static device power than the Artix-7.

Therefore, the power values are documented as **Vivado implementation estimates**, not as measured board-level consumption and not as evidence that one processor configuration is intrinsically more energy-efficient than another.

---

# Timing Interpretation

All four implementations reported:

```text
TNS = 0
0 failing setup endpoints
0 failing hold endpoints
```

at their selected clock periods.

The small positive WNS values show that the clock targets were close to the limits of the corresponding implemented paths.

---

# Key Findings

The FPGA experiments produced several important engineering conclusions.

### 1. The M extension dramatically increased combinational resource usage

On both FPGA devices, removing the experimental combinational M-extension arithmetic reduced LUT usage by approximately **76–77%**.

### 2. The M extension had an even larger impact on timing

Removing the combinational M operations improved the timing-closed frequency by approximately:

```text
17.9× on Artix-7
16.6× on Virtex-7Q
```

### 3. The amount of sequential state remained almost unchanged

The design consistently used approximately:

```text
2.2k flip-flops
```

indicating that the main difference was located in combinational logic rather than architectural state.

### 4. Moving to a larger FPGA helped, but did not solve the architectural problem

The Virtex-7Q improved timing relative to the Artix-7, but the version containing combinational M operations still remained below 6 MHz.

This showed that simply using a larger FPGA could not compensate for an excessively long single-cycle arithmetic path.

### 5. Architecture mattered more than FPGA size

Changing from Artix-7 to Virtex-7Q improved frequency by roughly 1.5–1.65×.

Removing the combinational M extension improved frequency by roughly 16–18×.

Therefore, modifying the architecture had a much larger impact than simply targeting a larger device.

---

# Connection to the ASIC Implementation

The FPGA experiments became an important intermediate stage between the original thesis RTL and the later ASIC physical implementation.

The overall development path became:

```text
64-bit RISC-V RTL
        │
        ▼
C/C++ software-based verification
        │
        ▼
FPGA implementation
        │
        ├── Artix-7 with M
        ├── Artix-7 without M
        ├── Virtex-7Q with M
        └── Virtex-7Q without M
        │
        ▼
Area and timing comparison
        │
        ▼
Combinational M extension identified
as a major physical bottleneck
        │
        ▼
Standalone ASIC M-extension experiment
        │
        ▼
Large area and timing penalty confirmed
in standard-cell implementation
        │
        ▼
Final ASIC processor baseline
without combinational M operations
        │
        ▼
RTL → GDSII
```

The FPGA and ASIC results therefore led to the same general architectural conclusion: a fully combinational implementation of the M extension, particularly division and remainder, is poorly suited to this single-cycle processor architecture.

A more practical future implementation would separate these operations into a dedicated execution unit, for example:

```text
                ┌───────────────┐
Register File ─►│ Main ALU      │──► single-cycle operations
                └───────────────┘

                ┌───────────────┐
Register File ─►│ M Unit        │
                │               │
                │ MUL           │
                │ Iterative DIV │
                │ REM           │
                └───────┬───────┘
                        │
                  busy / done
```

This would allow normal arithmetic, logical, branch, and memory-address operations to retain a short critical path while long-latency operations are executed across multiple clock cycles.

---

# FPGA Experiment Summary

The complete FPGA study demonstrates that the processor architecture was evaluated not only at the RTL simulation level, but also after actual synthesis, placement, routing, and static timing analysis on two different FPGA families.

The comparison provided quantitative evidence of the physical cost of architectural decisions and directly influenced the later ASIC implementation strategy.

In particular, the experiments showed that the combinational M extension caused:

```text
~4.3× more LUT usage
13 DSP blocks instead of 0
~16–18× lower timing-closed clock frequency
```

while changing the number of sequential state elements only minimally.

This FPGA implementation stage therefore served as an important bridge between **functional RTL verification** and **ASIC physical design**, demonstrating how architectural choices made at the Verilog level translate into real resource usage and timing constraints after implementation.
