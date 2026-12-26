# RISC-V Processor

A 32-bit RISC-V (RV32I) processor written in SystemVerilog for the
Digilent Basys 3 FPGA board, with VGA output.

## Status

- [X] ALU
- [ ] Register file
- [ ] Immediate generator and decoder
- [ ] Single-cycle processor in simulation
- [ ] Running on the Basys 3
- [ ] VGA text mode (80x30)
- [ ] C programs
- [ ] VGA graphics mode (320x240)
- [ ] Five-stage pipeline

## Repository layout

| Folder | Contents |
| --- | --- |
| `rtl/core` | Processor modules |
| `rtl/periph` | Peripherals, including VGA |
| `rtl/soc` | Processor, memory and peripherals joined together |
| `fpga/basys3` | Board top module and pin constraints |
| `tb` | Testbenches |
| `sw` | Assembly and C programs |
| `scripts` | Simulation and build scripts |
| `docs` | Diagrams and design notes |

## Requirements

- AMD Vivado
- Digilent Basys 3 (Artix-7 XC7A35T)

## Running a test

From the repository folder, for example for the ALU:

```
xvlog -sv rtl/core/alu.sv tb/alu_tb.sv
xelab alu_tb -R
```
