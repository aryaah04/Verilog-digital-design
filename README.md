# Verilog Digital Design Projects 

A collection of digital design projects implemented using Verilog HDL and simulated using Icarus Verilog.

##  Tools Used
- Verilog HDL
- Icarus Verilog
- GTKWave
- VS Code

##  Projects

### 1. Asynchronous Counter
- Designed a counter with asynchronous reset.
- Implemented and tested using a Verilog testbench.

### 2. Synchronous Counter
- Designed a counter with synchronous reset.
- Verified its behaviour through simulation.

##  Simulation
The designs were simulated using Icarus Verilog.

Example commands:

```bash
iverilog -o counter_sim counter.v tb_simple_counter.v
vvp counter_sim
```

##  Learning Objectives
- Understanding synchronous and asynchronous reset.
- Learning Verilog module design.
- Writing testbenches.
- Simulating and verifying digital circuits.

---

More digital design projects will be added as I continue learning Verilog HDL.
