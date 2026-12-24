# Custom CPU Design (PYNQ-Z1)

A custom FPGA-based CPU implementation targeting the **Xilinx PYNQ-Z1** development board. This repository includes the RTL hardware modules (Verilog/SystemVerilog), a Vivado Block Design TCL script, a Python assembler, pre-generated FPGA overlay files, and a Jupyter Notebook for loading programs into Block RAM (BRAM), controlling CPU execution, and debugging internal registers.

---

## 🏗️ Block Diagram

![Custom CPU Block Diagram](./Block%20Diagram.png)

---

## 📁 Repository Contents

| File | Description |
| :--- | :--- |
| `Block Diagram.png` | System-level block diagram illustrating the custom CPU architecture. |
| `alu.sv` | Arithmetic Logic Unit (ALU) implementing arithmetic and logical operations. |
| `Registerfile.sv` | Register file providing general-purpose storage for CPU operands and results. |
| `PC.sv` | Program Counter module with `enable` and `halt` control signals. |
| `inst_decoder.sv` | Instruction decoder that generates control signals and handles the `HALT` operation. |
| `MUX.v` | 2-to-1 multiplexer for datapath signal selection. |
| `Invertor.v` | Utility module for signal inversion. |
| `assembler.py` | Python-based assembler that converts custom assembly instructions into machine code. |
| `prog.mem` | Machine-code memory file containing the assembled instructions for CPU execution. |
| `cpu.tcl` | Vivado TCL script for recreating the hardware Block Design. |
| `CPU_1.bit` | Generated FPGA bitstream for the PYNQ-Z1 board. |
| `CPU_1.hwh` | Hardware handoff file describing the overlay design for the PYNQ framework. |
| `cpu-bram-interface-notebook.ipynb` | Jupyter Notebook for loading programs into BRAM, controlling CPU execution, and reading internal register values on the PYNQ-Z1. |

---

## ⚙️ Core Hardware Modules

- **Program Counter (`PC.sv`):** Maintains the address of the current instruction and supports execution control through `enable` and `halt` signals.
- **Instruction Decoder (`inst_decoder.sv`):** Decodes instructions and generates the corresponding control signals, including handling the `HALT` operation.
- **ALU (`alu.sv`):** Performs arithmetic and logical operations on input operands.
- **Register File (`Registerfile.sv`):** Stores CPU operands, intermediate values, and computation results.
- **Supporting Logic (`MUX.v`, `Invertor.v`):** Implements datapath selection and signal inversion.

---

## 🚀 Getting Started

### Prerequisites

- **Hardware:** Xilinx PYNQ-Z1 FPGA development board.
- **Software:** Vivado for rebuilding or modifying the hardware design, and Python 3.x for running the assembler.
- **Board Environment:** PYNQ image with Jupyter Notebook support.

### 1. Assemble a Program

Write the desired assembly instructions using the instruction format supported by the custom assembler.

Generate the machine-code memory file (`prog.mem`) by executing:

```bash
python assembler.py
```

The generated `prog.mem` file contains the encoded instructions that will subsequently be loaded into BRAM for CPU execution.
