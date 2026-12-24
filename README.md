# FIFO-Based DMA Controller

A Verilog-based DMA controller implementation featuring Basic DMA, Burst DMA, and FIFO-Based DMA architectures, with functional simulation, performance comparison, synthesis analysis, and physical-design implementation using open-source EDA tools.

![FIFO-Based DMA Controller - PPA Dashboard](results/physical_design/reports/ppa_dashboard.png)

## Overview

Direct Memory Access (DMA) enables data transfers between memory and peripherals without requiring continuous CPU intervention.

This project implements and compares three DMA architectures to investigate the impact of FIFO buffering and burst-oriented transfers on data-transfer performance.

The project covers the digital design flow from RTL development and simulation to synthesis, floorplanning, placement, routing, and physical-layout analysis.

## Key Features

- Three DMA architectures implemented in Verilog.
- Basic DMA data-transfer implementation.
- Burst DMA implementation.
- FIFO-based DMA implementation.
- Separate testbenches for all three architectures.
- Functional simulation and waveform analysis.
- Performance comparison using transfer cycles and throughput.
- Logic synthesis and standard-cell analysis.
- OpenROAD-based physical-design exploration.
- Final layout generation in GDSII, DEF, and ODB formats.
- Design-rule and antenna-report analysis.

## Architecture Comparison

| Architecture | Description |
|---|---|
| Basic DMA | Baseline DMA transfer implementation |
| Burst DMA | DMA implementation supporting burst-oriented transfers |
| FIFO DMA | FIFO-buffered DMA implementation |

The primary objective is to evaluate how FIFO buffering affects transfer efficiency compared with the other implementations.

## Repository Structure

```text
fifo-based-dma-controller/
│
├── documentation/
│   ├── asic_ppt.md
│   ├── asic_ppt.pdf
│   ├── asic_ppt.pptx
│   └── asic_project.pdf
│
├── images/
│   ├── cell_distribution.png
│   ├── drc_analysis.png
│   ├── floorplan.png
│   ├── routing_detailed.png
│   └── standard_cell_placement.png
│
├── rtl/
│   ├── basic_dma.v
│   ├── burst_dma.v
│   └── fifo_dma.v
│
├── testbench/
│   ├── basic_dma_tb.v
│   ├── burst_dma_tb.v
│   └── fifo_dma_tb.v
│
├── scripts/
│   ├── analysis/
│   └── physical_design/
│
└── results/
    ├── simulation/
    │   ├── performance/
    │   └── waveforms/
    │
    ├── synthesis/
    │
    └── physical_design/
        ├── final_layout/
        └── reports/
```

## Simulation Results

The three architectures were evaluated using 8-word and 32-word data transfers.

### Performance comparison

| Architecture | Transfer Size | Cycles | Time | Throughput |
|---|---:|---:|---:|---:|
| Basic DMA | 8 words | 17 | 170 ns | 0.471 words/cycle |
| Burst DMA | 8 words | 16 | 165 ns | 0.500 words/cycle |
| FIFO DMA | 8 words | 9 | 90 ns | 0.889 words/cycle |
| Basic DMA | 32 words | 65 | 650 ns | 0.492 words/cycle |
| Burst DMA | 32 words | 64 | 645 ns | 0.500 words/cycle |
| FIFO DMA | 32 words | 33 | 330 ns | 0.970 words/cycle |

### Key observations

- FIFO DMA achieved the highest measured throughput in both test cases.
- For an 8-word transfer, FIFO DMA reduced the number of cycles by approximately 47.1% compared with Basic DMA.
- For a 32-word transfer, FIFO DMA reduced the number of cycles by approximately 49.2%.
- Burst DMA showed a smaller improvement over Basic DMA in these test cases.

### Simulation waveforms

**Basic DMA**

![Basic DMA waveform](results/simulation/waveforms/basic_dma_waveform.png)

**Burst DMA**

![Burst DMA waveform](results/simulation/waveforms/burst_dma_waveform.png)

**FIFO DMA**

![FIFO DMA waveform](results/simulation/waveforms/fifo_dma_waveform.png)

## Synthesis Analysis

The RTL designs were synthesized, and the resulting netlist and cell-distribution data were analyzed.

Selected mapped-cell counts from the reported synthesis results:

| Cell | Count |
|---|---:|
| `clkinv_1` | 171 |
| `dfxtp_1` | 167 |
| `mux2_1` | 129 |

These values represent mapped netlist cell counts, not final placed-cell counts.

Synthesis outputs:

- `results/synthesis/fifo_dma_netlist.v`
- `results/synthesis/cell_distribution.csv`

## Physical Design Implementation

The physical-design flow was explored using OpenROAD and the SKY130 HD standard-cell platform.

The implementation included:

1. Floorplanning
2. I/O pin placement
3. Tapcell insertion
4. Standard-cell placement
5. Routing
6. Physical-layout generation
7. DRC and antenna analysis
8. Timing-report analysis

### Physical-design visualizations

**Standard-cell placement**

![Standard Cell Placement](images/standard_cell_placement.png)

**Routing**

![Detailed Routing](images/routing_detailed.png)

**Physical layout**

![Physical Layout](images/floorplan.png)

**DRC analysis**

![DRC Analysis](images/drc_analysis.png)

### Final layout files

The generated physical-design deliverables are available under:

`results/physical_design/final_layout/`

- `fifo_final.gds` — GDSII layout
- `fifo_final.def` — Design Exchange Format
- `fifo_final.odb` — OpenDB database

## Design Space Exploration

Floorplan utilization was explored at multiple settings.

Selected floorplan-stage results:

| Utilization | Reported Area (µm²) | HPWL (µm) |
|---:|---:|---:|
| 47% | 7772 | Not available |
| 58% | 8090 | 10010.55 |
| 74% | 8053 | 9790.09 |

These are floorplan-stage results and should not be interpreted as final routed-area measurements.

## Tools and Technologies

| Category | Tools / Technologies |
|---|---|
| RTL Design | Verilog HDL |
| Simulation | Verilog testbenches |
| Synthesis | Yosys |
| Physical Design | OpenROAD |
| Process Platform | SKY130 HD |
| Analysis | Python, CSV |
| Layout Inspection | KLayout |
| Version Control | Git and GitHub |

## Known Limitations

This repository contains the results of a physical-design exploration, not a fully signed-off ASIC implementation.

- The physical-design reports contain 49 DRC violations.
- The antenna report contains two net/pin violations.
- Some timing-analysis outputs require further validation; the available logs include a network-linking error and an OpenRCX extraction failure.
- Physical-design Tcl scripts currently contain machine-specific SKY130 PDK paths and may require path updates before execution on another system.
- The reported simulation and physical-design results should be interpreted within the scope of the implemented test cases and flow.

These limitations are documented to distinguish experimental results from sign-off-quality results.

## Future Improvements

- Improve FIFO control and transfer-handling logic.
- Expand simulation coverage with additional transfer scenarios.
- Investigate DRC and antenna violations.
- Resolve timing-analysis and parasitic-extraction issues.
- Make physical-design scripts portable across systems.
- Explore further PPA optimization opportunities.

## Documentation

Detailed project documentation and presentation materials are available in the [`documentation/`](documentation/) directory.

## Author

**Soumyadeep Dutta**

Electronics Engineering — VLSI Design and Technology

GitHub: [soumyadeepdutta0205-sudo](https://github.com/soumyadeepdutta0205-sudo)

---

*This project was developed as an exploration of DMA architectures, RTL implementation, synthesis, and open-source ASIC physical-design workflows.*