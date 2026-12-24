# Custom CPU Design (PYNQ-Z1)

## Overview

This project demonstrates the design and FPGA implementation of a custom CPU on the **Xilinx PYNQ-Z1** development board.

The project comprises Verilog/SystemVerilog RTL modules, Vivado Tcl scripts for hardware design creation and overlay generation, a Python-based assembler, and a PYNQ Jupyter Notebook for program loading, CPU control, and register-level debugging.

The Zynq Processing System (PS) communicates with the Programmable Logic (PL) through AXI interfaces. This allows the PS to load machine instructions into Block RAM (BRAM), control CPU execution, and access internal register values for debugging.

Vivado Integrated Logic Analyzer (ILA) is used to capture internal hardware signals and examine CPU operation through waveform analysis.

## Architecture and Block Diagram

![Custom CPU Block Diagram](Block%20Diagram.png)

The architecture consists of the Program Counter, instruction fetch interface, instruction decoder, register file, sign extender, multiplexers, and Arithmetic Logic Unit (ALU). These components work together to fetch, decode, and execute instructions.

## Repository Contents

### RTL Design Files

| File | Category | Description |
|---|---|---|
| `PC.v` | RTL | Implements the Program Counter to maintain and update the current instruction address. |
| `Instruction_Decoder.v` | RTL | Decodes instructions and generates the corresponding control signals and operand information. |
| `RegisterFile.v` | RTL | Implements the general-purpose register file for storing operands and computation results. |
| `ALU.v` / `alu.sv` | RTL | Implements arithmetic and logical operations. |
| `Sign_Extender.v` | RTL | Extends signed immediate values to the CPU datapath width. |
| `MUX.v` | RTL | Selects between datapath inputs based on control signals. |

### Software and Program Files

| File | Category | Description |
|---|---|---|
| `assembler.py` | Software | Converts assembly instructions into machine-code instructions. |
| `prog.mem` | Memory | Contains the generated machine-code instructions to be loaded into BRAM. |

### Vivado Hardware Design Files

| File | Category | Description |
|---|---|---|
| `cpu.tcl` | Vivado | Recreates the Vivado block design and configures the required hardware IP and connections. |
| `export_overlay.tcl` | Vivado | Exports the generated FPGA bitstream and hardware handoff file into the `overlay` directory. |
| `Block Diagram.png` | Documentation | Shows the system-level architecture of the custom CPU. |

### FPGA Overlay and PYNQ Interface Files

| File | Category | Description |
|---|---|---|
| `overlay/CPU_1.bit` | Overlay | FPGA bitstream used to configure the PYNQ-Z1 programmable logic. |
| `overlay/CPU_1.hwh` | Overlay | Hardware handoff file containing the overlay IP and address information. |
| `cpu-bram-interface-notebook.ipynb` | PYNQ | Jupyter Notebook for loading instructions into BRAM, controlling CPU execution, and inspecting register values. |

## Core Hardware Modules

- **Program Counter (`PC.v`):** Maintains the address of the current instruction and updates it during sequential execution and control-flow changes.
- **Instruction Decoder (`Instruction_Decoder.v`):** Decodes instruction fields and generates the control signals required for instruction execution.
- **Register File (`RegisterFile.v`):** Stores source operands and computation results in the CPU registers.
- **Arithmetic Logic Unit (`ALU.v`):** Performs the arithmetic and logical operations specified by the decoded instruction.
- **Sign Extender (`Sign_Extender.v`):** Extends signed immediate operands to the required CPU datapath width.
- **Multiplexer (`MUX.v`):** Selects the appropriate input for different datapath operations based on control signals.

## Getting Started

### Prerequisites

- **Hardware:** Xilinx PYNQ-Z1 FPGA development board.
- **FPGA Design Tool:** Xilinx Vivado Design Suite.
- **Target FPGA:** `xc7z020clg400-1`.
- **Programming Language:** Python 3.x.
- **Board Environment:** PYNQ image with Jupyter Notebook access.

### Step 1: Assemble the Program

Write the assembly program using the instruction format supported by `assembler.py`.

Run the assembler with the source assembly file and the destination memory file as arguments:

```bash
python assembler.py <Source File Name> <Destination File Name>
```

For example:

```bash
python assembler.py program.asm prog.mem
```

This generates `prog.mem`, which contains the machine-code instructions that will be loaded into BRAM through the PYNQ notebook.
<!-- 
### Step 2: Create the Vivado Project

1. Open Xilinx Vivado.
2. Select **Create Project**.
3. Specify the project name and project location.
4. Select **RTL Project**.
5. Choose **Boards** or **Parts**, depending on the available board definitions.
6. Select the target FPGA part:

   ```text
   xc7z020clg400-1
   ```

7. Complete the project creation wizard.

### Step 3: Add RTL Design Sources

If the Tcl script does not already include the RTL source files, add them manually.

1. Navigate to **Project Manager → Add Sources**.
2. Select **Add or Create Design Sources**.
3. Add the required RTL files:

   ```text
   PC.v
   Instruction_Decoder.v
   RegisterFile.v
   ALU.v
   Sign_Extender.v
   MUX.v
   ```

4. Click **Finish**.

Include only the source files required by the current hardware design. If `cpu.tcl` already adds these files to the project, avoid adding them again manually. -->

### Step 1: Create the Hardware Design Using the Tcl Script

1. Open the **Tcl Console** in Vivado.
2. Navigate to the directory containing `cpu.tcl`, or specify its complete path.
3. Execute the following command:

   ```tcl
   source cpu.tcl
   ```

4. Allow Vivado to create the block design and configure the required IP blocks and connections.
5. Check the block design for errors.

<!-- ### Step 2: Create the HDL Wrapper and Set the Top Module

After creating the block design, generate its HDL wrapper.

1. Open the **Sources** window.
2. Expand **Design Sources**.
3. Locate the generated block design, for example, `design_1.bd`.
4. Right-click the block design.
5. Select **Create HDL Wrapper**.
6. In the HDL wrapper dialog, choose:

   **Let Vivado manage wrapper and auto-update**

7. Click **OK**.

Vivado generates the HDL wrapper and adds it to the Design Sources hierarchy.

8. Locate the generated wrapper file, for example:

   ```text
   design_1_wrapper.v
   ```

9. Right-click the generated wrapper file.
10. Select **Set as Top**.

The HDL wrapper should now be identified as the top module in the Design Sources hierarchy.

**Important:** The HDL wrapper provides the top-level interface for the block design. Set the generated wrapper as the top module rather than an individual RTL module such as the ALU, Program Counter, or Register File.

### Step 6: Validate the Design and Generate the Bitstream

1. Open the block design.
2. Select **Validate Design** and resolve any reported errors.
3. Verify that the generated HDL wrapper is set as the top module.
4. Run **Synthesis**.
5. After successful synthesis, run **Implementation**.
6. Generate the FPGA bitstream.
 -->
Once bitstream generation is complete, proceed with overlay export.

<!-- ### Step 7: Export the PYNQ Overlay

The `export_overlay.tcl` script exports the generated bitstream and hardware handoff file into the `overlay` directory.

1. Open the **Tcl Console** in Vivado.
2. Navigate to the directory containing `export_overlay.tcl`, or specify its complete path.
3. Execute:

   ```tcl
   source export_overlay.tcl
   ```

4. The script creates an `overlay` directory and copies the generated overlay files into it. -->

The resulting directory structure is:

```text
overlay/
├── CPU_1.bit
└── CPU_1.hwh
```

- `CPU_1.bit` contains the FPGA configuration data.
- `CPU_1.hwh` contains the hardware metadata required by the PYNQ overlay framework.

Both files must correspond to the same Vivado hardware design.

### Step 2: Deploy the Design on PYNQ-Z1

Copy the following files to the PYNQ-Z1 board:

```text
CPU_1.bit
CPU_1.hwh
prog.mem
cpu-bram-interface-notebook.ipynb
```

Open the Jupyter Notebook interface on the PYNQ-Z1 board and load:

```text
cpu-bram-interface-notebook.ipynb
```

### Step 3: Load and Execute the Program

The notebook performs the following operations:

1. Loads the FPGA overlay using the generated bitstream.
2. Accesses BRAM and AXI GPIO peripherals through their memory-mapped interfaces.
3. Asserts CPU reset to hold the processor inactive during program loading.
4. Writes the machine-code instructions from `prog.mem` into BRAM.
5. Releases CPU reset and enables execution.
6. Allows the CPU to execute the loaded instructions.
7. Reads the internal register values through the GPIO debug interface.

The AXI GPIO interface provides CPU reset and enable control and allows the notebook to select the register whose value needs to be inspected.

**Note:** The notebook currently uses a fixed execution delay before reading the register values. This delay does not guarantee that the program has completed execution.

## Memory-Mapped Interface

The following memory-mapped addresses are used by the PYNQ notebook.

| Peripheral | Base Address | Range |
|---|---:|---:|
| BRAM | `0x40000000` | `0x1000` |
| AXI GPIO | `0x41200000` | `0x80` |

The BRAM occupies a 4 KB address range, providing storage for 1024 words of 32 bits each.

### AXI GPIO Control Signals

| Bit | Signal | Description |
|---|---|---|
| `[7]` | `en` | Controls CPU execution. |
| `[6]` | `rst_n` | Active-low CPU reset signal. |
| `[4:0]` | Debug address | Selects the register to be read. |

## CPU Register Debugging

The register file contains eight 32-bit registers, R0 through R7.

The debug interface uses byte addressing to select a register. Since each register occupies four bytes, the debug address is calculated as:

\[
\text{Debug Address} = \text{Register Index} \times 4
\]

| Register | Debug Address |
|---|---:|
| R0 | `0x00` |
| R1 | `0x04` |
| R2 | `0x08` |
| R3 | `0x0C` |
| R4 | `0x10` |
| R5 | `0x14` |
| R6 | `0x18` |
| R7 | `0x1C` |

The notebook selects the required register through the AXI GPIO debug interface and reads its current value.

## Hardware Debugging Using Integrated Logic Analyzer (ILA)

Vivado Integrated Logic Analyzer (ILA) is used to monitor internal CPU signals directly inside the FPGA. It captures signal activity during hardware execution and displays the captured data as waveforms in Vivado Hardware Manager.

ILA helps verify instruction fetching, instruction decoding, ALU operations, register-file writeback, branch decisions, reset behavior, and AXI transactions.

### ILA Probe Signals

The following signals are useful for observing CPU operation. The actual probe selection depends on the signals available in the design and the debugging requirement.

| Signal | Description |
|---|---|
| `clk` | CPU clock used for sampling the internal signals. |
| `reset_n` | Active-low CPU reset signal. |
| `en` | CPU execution enable signal. |
| `PC` | Current instruction address. |
| `instruction` | Instruction fetched from BRAM. |
| `op` | Decoded operation code. |
| `rd` | Destination register address. |
| `rs1` | First source register address. |
| `rs2` | Second source register address. |
| `imm` | Sign-extended immediate value. |
| `alu_result` | ALU output. |
| `reg_write_en` | Register-file write enable signal. |
| `write_data` | Data written into the register file. |
| `branch_taken` | Indicates whether a branch is taken. |

For AXI transaction debugging, the following signals can also be monitored:

- `AWADDR`, `AWVALID`, and `AWREADY`
- `WDATA`, `WVALID`, and `WREADY`
- `BRESP` and `BVALID`
- `ARADDR`, `ARVALID`, and `ARREADY`
- `RDATA`, `RVALID`, and `RREADY`

<!-- ### Adding ILA to the Vivado Design

1. Open the Vivado project.
2. Open the block design.
3. Add an **ILA IP** from the IP Catalog, if it is not already included.
4. Configure the ILA clock and the required probe widths.
5. Connect the ILA clock to the clock domain of the signals being monitored.
6. Connect the required CPU internal signals to the ILA probe inputs.
7. Connect the ILA reset to the appropriate reset signal.
8. Validate the block design.
9. Regenerate the HDL wrapper if required.
10. Run synthesis and implementation.
11. Generate the updated bitstream.
12. Run `export_overlay.tcl` to export the updated overlay files.

**Important:** The ILA clock must be synchronous to the signals being sampled. Signals from different clock domains require appropriate clock-domain handling and separate ILA clock domains where necessary.
 -->
### Capturing and Viewing Waveforms

1. Program the FPGA with the updated bitstream.
2. Open **Hardware Manager** in Vivado.
3. Select **Open Target → Auto Connect** to connect to the FPGA board.
4. Verify that Vivado detects the configured ILA cores.
5. Open the ILA dashboard.
6. Configure the required trigger conditions.
7. Set the capture depth.
8. Start the trigger or capture operation.
9. Execute the CPU program from the PYNQ notebook.
10. Inspect the captured signals in the waveform window.

The captured waveforms help verify the sequence of instruction execution and the behavior of the CPU datapath.

### Example Debugging Sequence

For a typical instruction execution, ILA waveforms can be used to observe the following operations:

1. The Program Counter generates the instruction address.
2. The instruction fetch interface retrieves the corresponding instruction from BRAM.
3. The instruction decoder extracts the opcode and register fields.
4. The register file provides the source operands.
5. The ALU performs the selected operation.
6. The register file writes back the computation result.
7. The Program Counter updates to the next instruction address or branch target.

For AXI debugging, ILA can also capture address, data, handshake, and response signals to help identify incomplete or stalled transactions.

## Captured ILA Waveforms

Two ILA cores, `hw_ila_1` and `hw_ila_2`, are used to examine CPU execution, BRAM instruction fetching, and AXI-based register debugging on the FPGA hardware.

### 1. CPU Execution and Register Debugging (`hw_ila_1`)

![ILA Waveform 1 - CPU Execution and Register Readback](./SampleILA1.jpg)

**Trigger condition:**

- `xlslice_1_Dout` (`en`) = `1`
- `xlslice_2_Dout` (`rst_n`) = `1`
- Trigger captured at sample `512`.

**Waveform observations:**

- When `rst_n` and `en` are asserted high, `PC_0_address` advances through successive instruction addresses:

  ```text
  0x00000000
  0x00000004
  0x00000008
  0x0000000C
  0x00000010
  0x00000014
  ```

- The BRAM output signal, `axi_bram_ctrl_0_bram_doutb`, provides the corresponding 32-bit machine instructions:

  ```text
  0x00002203
  0x00002402
  0x00000600
  0x00000640
  0x00006241
  0x0000507E
  ```

- The instruction decoder extracts the destination register indices through `instr_decoder_0_rd`, showing values such as `1`, `2`, `3`, `1`, and `0`.

- When `xlslice_0_Dout`, the debug address, is set to `0x08`, register R2 is selected.

- `RegisterFile_0_dbg_data` changes from `0x00000000` to `0x00000002`, confirming that the expected result is available through the register debug interface.

### 2. BRAM Clock and Instruction Fetch Timing (`hw_ila_2`)

![ILA Waveform 2 - BRAM Clock and Instruction Fetch Timing](./SampleILA2.jpg)

**Trigger condition:**

- `PC_0_address_1` = `8` (`0x00000008`)
- Trigger captured at sample `525`.

**Waveform observations:**

- `Invertor_0_IN1Bar` provides the inverted CPU clock to the BRAM read port (`clkb`).

- This clock arrangement allows BRAM instruction reads to occur between Program Counter updates.

- The BRAM status signal `axi_bram_ctrl_0_bram_rstb_busy` remains at `0` during the observed operation.

- When `PC_0_address_1` reaches `0x00000008`, the BRAM output signal `axi_bram_ctrl_0_bram_doutb_1` changes from `0x00002402` to `0x00000600`.

- Subsequent instruction values are observed as:

  ```text
  0x00000640   // PC = 0x0C
  0x00006241   // PC = 0x10
  0x0000507E   // PC = 0x14
  ```

These observations demonstrate the relationship between the CPU clock, BRAM read timing, and Program Counter updates during instruction fetching.

## Hardware Design Flow

The overall hardware and software development process is summarized below:

- Write the assembly program.
- Run `assembler.py` to generate `prog.mem`.
- Create the Vivado project for the target FPGA.
<!-- - Add the required RTL source files, if they are not already included by the Tcl script. -->
- Run `cpu.tcl` to create the hardware block design.
<!-- 6. Generate the HDL wrapper and set it as the top module.
7. Validate the design and generate the FPGA bitstream.
8. Run `export_overlay.tcl` to export the `.bit` and `.hwh` files into the `overlay` directory. -->
- Copy the overlay files, program file, and notebook to the PYNQ-Z1 board.
- Load the overlay and write the instructions into BRAM through the PS-to-PL AXI interface.
- Release reset and enable CPU execution.
- Read the CPU register values through the debug interface.
- Use Vivado ILA to capture and inspect internal CPU waveforms when required.

## Project Objective

The objective of this project is to understand the implementation of a custom CPU on an FPGA and explore the interaction between processor RTL, memory, AXI interfaces, and the Zynq Processing System.

The project provides practical experience with:

- RTL design and CPU datapath implementation.
- Instruction decoding and execution.
- Register-file and BRAM interfacing.
- Vivado block design and IP integration.
- AXI-based PS-to-PL communication.
- FPGA synthesis, implementation, and bitstream generation.
- PYNQ-based hardware control and debugging.
- On-chip waveform capture and analysis using Vivado ILA.
