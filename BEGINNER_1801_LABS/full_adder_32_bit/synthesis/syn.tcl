# ---------------------------------------------------------------------
# Yosys Synthesis Script
# Usage: yosys -s synth.ys
# ---------------------------------------------------------------------

# 1. SETUP & READ DESIGNS
# ---------------------------------------------------------------------
echo on
# Read the technology library (Liberty format)
read_liberty -lib definitions/my_stdcells.lib

# Read your Verilog/SystemVerilog design files
read_verilog -sv src/my_design.v
read_verilog -sv src/submodule.v

# 2. ELABORATION & HIERARCHY CHECK
# ---------------------------------------------------------------------
# Check hierarchy and set the top-level module
# This ensures all submodules are present and parameters are resolved
hierarchy -check -top my_design_top

# 3. COARSE SYNTHESIS (Behavioral to Generic Logic)
# ---------------------------------------------------------------------
# Convert processes (always blocks) to netlist elements
proc

# Flatten design (optional, usually good for area, bad for debug)
# flatten

# Optimize generic logic (constant folding, dead code removal)
opt

# Extract and optimize Finite State Machines
fsm
opt

# Translate memories to basic memory cells
memory
opt

# 4. FINE SYNTHESIS (Generic Logic to Gate Primitives)
# ---------------------------------------------------------------------
# Map coarse generic cells (adders, muxes) to gate-level primitives
techmap
opt

# 5. TECHNOLOGY MAPPING (Mapping to Specific Library)
# ---------------------------------------------------------------------
# Map Flip-Flops to your library cells first
dfflibmap -liberty definitions/my_stdcells.lib

# Map combinational logic to library cells using ABC
# -constr allows specifying constraints if needed
abc -liberty definitions/my_stdcells.lib 

# Final clean-up of unused wires/cells created during mapping
clean -purge

# 6. SANITY CHECKS & REPORTING
# ---------------------------------------------------------------------
# Print statistics (Area, Cell count) using library data
stat -liberty definitions/my_stdcells.lib

# Check for logic loops or consistency issues
check
ltp -noff  # Longest Topological Path (estimates critical path depth)

# 7. WRITE OUTPUTS
# ---------------------------------------------------------------------
# Write the synthesized gate-level netlist
write_verilog -noattr -noexpr netlist/my_design_syn.v

# Write other formats if needed (BLIF, EDIF, JSON)
# write_json netlist/my_design.json
