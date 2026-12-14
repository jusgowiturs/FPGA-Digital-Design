

### Zynq PS-to-PL BRAM Data Transfer (PYNQ-Z2 / xc7z020clg400-1)

This project demonstrates AXI-based Block RAM (BRAM) data transfer between the Zynq Processing System (ARM Cortex-A9) and Programmable Logic (PL) on an xc7z020clg400-1 FPGA board (such as PYNQ-Z2), along with a hardware counter driving 4 onboard status LEDs (led[3:0]).

### Block Design Overview
![BRAM](BRAM.jpg)

### Architecture & Key Components

- Zynq7 Processing System (`processing_system7_0`): Provides the 50 MHz PL fabric clock (`FCLK_CLK0`), reset (`FCLK_RESET0_N`), and Master AXI GP0 interface (M_AXI_GP0).
- AXI SmartConnect (`axi_smc`): Bridges the Zynq PS AXI master interface to the AXI BRAM Controller.
- AXI BRAM Controller (`axi_bram_ctrl_0`) & Block Memory Generator (`blk_mem_gen_0`): Maps PL Block RAM into the PS memory address space for direct read/write transfers.
- Hardware Heartbeat (`c_counter_binary_0` + `xlslice_0`): A 32-bit binary counter driven by FCLK_CLK0, slicing the upper 4 bits ([28:24]) to blink led[3:0] as a visual hardware heartbeat.
### Interface View of PS and BRAM
![BRAM](BRAM_InterfaceView.jpg)

### Repository Contents


File	Description
| File                      | Description                                                                                                |
| ------------------------- | ---------------------------------------------------------------------------------------------------------- |
| `BRAM_L_Sbar.tcl`         | Vivado Block Design Tcl script (File → Export → Export Block Design) to recreate the IP Integrator design. |
| `led.xdc`                 | Pin constraints file mapping `led[3:0]` to physical FPGA pins using LVCMOS33.                              |
| `BRAM.bit`                |  FPGA configuration bitstream generated using Vivado.                                          |
| `BRAM.hwh`                | Hardware handoff file matching `BRAM.bit`, required by the PYNQ Overlay.                                   |
| `prog.mem`                | Memory initialization data file loaded into BRAM using the PYNQ Python notebook for read/write verification.                                            |
| `BRAM_READ_WRITE.ipynb`   | PYNQ Jupyter Notebook for loading the overlay and evaluating BRAM data transfers.                          |


### Option 1: Quick Run on PYNQ Board (Pre-Built Bitstream)

You can run the design directly on your PYNQ board without rebuilding the Vivado project.

1. [Network Setup](https://pynq.readthedocs.io/en/v2.7.0/appendix/assign_a_static_ip.html) (Direct Ethernet Connection)

1. Connect an Ethernet cable directly between your laptop/PC and the PYNQ board.
2. Configure your PC/laptop's Ethernet adapter with a static IP on the same subnet as the board:
	- Laptop IP address: 192.168.2.9
	- Subnet mask: 255.255.255.0
	- Default gateway: (Leave blank)
	- DNS server: (Leave blank)
3. Power on the PYNQ board (set boot jumper to SD for [Pynq-Z1](https://pynq.readthedocs.io/en/v2.6.1/getting_started/pynq_z1_setup.html)/[Pynq-Z2](https://pynq.readthedocs.io/en/v2.6.1/getting_started/pynq_z2_setup.html)).



2. Access Jupyter & Upload Files

1. Open your browser and navigate to:text
http://192.168.2.99:9090
Use code with caution.
(Replace 192.168.2.99 with your board's static IP address if customized).
2. Log in using the default PYNQ password: `xilinx`.
3. Create a new folder in Jupyter and upload the following files:
	- `BRAM.bit`
	- `BRAM.hwh` (must have the exact same base filename as the .bit file)
	- `prog.mem`
	- Your evaluation `BRAM_READ_WRITE.ipynb` notebook

3. Execute & Verify

1. Open the `BRAM_READ_WRITE.ipynb` notebook and run the cells sequentially (similar to Google Colab).
2. Confirm that the 4 onboard LEDs (led[3:0]) start counting/blinking as soon as Overlay("BRAM.bit") loads, and verify the BRAM read/write output in the notebook.

### Option 2: Manually Recreate the Hardware Design in Vivado 
Rebuild the Hardware Design from Scratch in Vivado (2022.2)

Use this option if you want to understand, modify, or recreate the hardware architecture manually instead of using the provided Tcl script.

1. Create a New Project:
	-	Open Vivado 2022.2 and create a new RTL project.
	-	Select the FPGA part xc7z020clg400-1 (PYNQ-Z2).
2. Recreate the Block Design:
	-	Create a new IP Integrator Block Design named BRAM_L_Sbar.
	-	Add and configure the required IP cores:
		-	Zynq7 Processing System
		-	AXI SmartConnect
		-	AXI BRAM Controller
		-	Block Memory Generator
		-	Binary Counter
		-	Slice IP
3. 	Configure the AXI interfaces, clock, reset, BRAM connections, and LED outputs as shown in the Block Design Overview.
4. 	Add Constraints:
	-	Go to Add Sources → Add or Create Constraints.
	Add led.xdc to map led[3:0] to the physical FPGA pins.
5. 	Create HDL Wrapper:
	-	In the Sources window, right-click BRAM_L_Sbar.bd and select Create HDL Wrapper.
	-	Select Let Vivado manage wrapper and auto-update.
6.	Generate Bitstream:
	-	Run synthesis and implementation, then generate the FPGA bitstream using Generate Bitstream in the Flow Navigator.
	-	Collect the .bit and .hwh Files:
	-	Copy the generated bitstream from:
	```<project>.runs/impl_1/BRAM_L_Sbar_wrapper.bit```
	-	Copy the hardware handoff file from:
	```<project>.gen/sources_1/bd/BRAM_L_Sbar/hw_handoff/BRAM_L_Sbar.hwh```
	-	Rename both files with the same base filename (e.g., BRAM.bit and BRAM.hwh).

7.	Run on PYNQ:
	-	Follow Option 1 → Step 2: Access Jupyter & Upload Files onwards to load the overlay and evaluate the BRAM data transfers.

### Option 3: Rebuild Using the Provided Tcl Script
Use this option to recreate the IP Integrator block design automatically using the supplied Tcl script and regenerate the FPGA bitstream.

1. Create a New Project:
	- Open Vivado and create a new RTL project targeting xc7z020clg400-1 (or your PYNQ-Z2 board part).
2. Recreate the Block Design:
	- In the Vivado Tcl Console, navigate to this repository folder (using forward slashes /) and source the block design script:tcl
	```
	cd D:/path/to/repo
	source BRAM_L_Sbar.tcl
	```
Use code with caution.
3. Add Constraints:
	- Go to Add Sources > Add or create constraints, and add led.xdc.
4. Create HDL Wrapper:
	- In the Sources window, right-click BRAM_L_Sbar (BRAM_L_Sbar.bd) and select Create HDL Wrapper (Let Vivado manage wrapper and auto-update).
5. Generate Bitstream:
	- Click Generate Bitstream in the Flow Navigator.
6. Collect .bit and .hwh for PYNQ:
	- Copy the generated bitstream from:
<project>.runs/impl_1/BRAM_L_Sbar_wrapper.bit
	- Copy the hardware handoff file from:
<project>.gen/sources_1/bd/BRAM_L_Sbar/hw_handoff/BRAM_L_Sbar.hwh
	- Rename both files so they share the exact same prefix (e.g., BRAM.bit and BRAM.hwh).


7. Run on PYNQ:
	-	Follow Option 1 → Step 2: Access Jupyter & Upload Files onwards to load the overlay and evaluate the BRAM data transfers.