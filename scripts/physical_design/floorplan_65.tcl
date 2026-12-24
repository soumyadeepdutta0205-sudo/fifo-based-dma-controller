# =========================================================
# FIFO DMA - OpenROAD Physical Design
# Sky130 HD
# =========================================================

# Technology LEF - contains SITE definitions
read_lef /home/soumyadeep25/Work/vlsi/tools/OpenROAD-flow-scripts/flow/platforms/sky130hd/lef/sky130_fd_sc_hd.tlef

# Standard-cell LEF
read_lef /home/soumyadeep25/Work/vlsi/tools/OpenROAD-flow-scripts/flow/platforms/sky130hd/lef/sky130_fd_sc_hd_merged.lef

# Timing library
read_liberty /home/soumyadeep25/Work/vlsi/tools/OpenROAD-flow-scripts/flow/platforms/sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib

# Synthesized netlist
read_verilog fifo_dma_netlist.v

# Top-level design
link_design fifo_dma

# Clock
create_clock -name clk -period 10 [get_ports clk]

# Floorplan
initialize_floorplan \
    -utilization 65 \
    -aspect_ratio 1.0 \
    -core_space 10 \
    -site unithd

make_tracks

# =========================================================
# IO PINS
# =========================================================

place_pins -hor_layers met3 -ver_layers met2

# =========================================================
# TAPCELLS
# =========================================================

tapcell \
    -tapcell_master sky130_fd_sc_hd__tapvpwrvgnd_1 \
    -endcap_master sky130_fd_sc_hd__decap_3

# =========================================================
# SAVE FLOORPLAN
# =========================================================

write_def fifo_dma_floorplan.def

puts "=============================================="
puts "FIFO DMA FLOORPLAN COMPLETE"
puts "=============================================="
