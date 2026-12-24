# AXI-GPIO Loadable Counter (PYNQ-Z1)

A Zynq PS–PL hardware/software co-design on the **Xilinx PYNQ-Z1** implementing a loadable counter controlled from the Processing System (PS) via AXI-GPIO and Python MMIO (`GPIO_AXI_Interface.ipynb`). The Vivado block design is fully automated via TCL, and the exported hardware platform (`.xsa`) is included alongside the design layout diagram.

## 🏗️ Architecture & Block Diagram

![Design Layout](./Design_Layoutnoloop.png)

System-level Vivado block design connecting the Zynq Processing System to the loadable counter in Programmable Logic (PL) via AXI-GPIO interfaces.

## 📁 Repository Contents

| File | Category | Description |
| :--- | :--- | :--- |
| `Design_Layoutnoloop.png` | Documentation | Vivado block design layout diagram for the AXI-GPIO loadable counter. |
| `GPIO_AXI_Interface.ipynb` | PYNQ | Jupyter Notebook for loading the overlay and controlling/reading the counter via MMIO. |
| `GPIO_Counter_Interface.tcl` | Vivado | Fully automated TCL script to recreate the Vivado hardware Block Design. |
| `GPIO_Counter_Interface_wrapper.xsa` | Hardware | Exported Xilinx Support Archive (XSA) containing the hardware platform definition. |

## 🚀 Getting Started

### Prerequisites
* **Hardware:** Xilinx PYNQ-Z1 FPGA development board.
* **Software:** Xilinx Vivado (to rebuild the block design from the TCL script or regenerate bitstream/handoff files).
* **Board Environment:** PYNQ image with Jupyter Notebook access.

### 1. Rebuild Hardware in Vivado (Optional)
Run the automated TCL script in Vivado to recreate the complete block design:

```tcl
source GPIO_Counter_Interface.tcl
