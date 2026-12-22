
# ARM Cortex-M3 (AT426) and FTEL UART IP Integration

## Project Overview

An ARM Cortex-M3 based SoC implemented on the PYNQ-Z2 FPGA using Arm DesignStart AT426 and FTEL UART IP in Xilinx Vivado.

The system executes bare-metal C firmware and transmits "Hello World" to a computer through an external FT232 USB-to-UART converter.

## System Architecture

```text
ARM Cortex-M3 (AT426)
        |
       AXI3
        |
AXI Protocol Converter
        |
    AXI4-Lite
        |
  AXI-to-APB Bridge
        |
       APB3
        |
    FTEL UART IP
        |
   FT232 USB-UART
        |
      Tera Term
```

### Vivado Block Design

![Vivado Block Design](images/block_design.png)

## Hardware and Tools

- FPGA Board: PYNQ-Z2 (XC7Z020)
- Processor: ARM Cortex-M3 DesignStart AT426
- UART IP: FTEL APB UART
- Development Tool: Xilinx Vivado 2022.1
- Compiler: ARM GNU Toolchain
- Debugging Tool: Integrated Logic Analyzer (ILA)
- Serial Terminal: Tera Term
- USB-to-UART Converter: FT232

## Technical Specifications

| Parameter | Configuration |
|---|---|
| Board Clock | 125 MHz |
| System Clock | 50 MHz |
| ITCM | 32 KB |
| DTCM | 32 KB |
| UART Base Address | 0x40000000 |
| Baud Rate | 9600 |
| UART Format | 8N1 |
| Oversampling | 16x |
| Reset Button | BTN0 |

## Memory Map

| Memory | Start Address | End Address |
|---|---|---|
| ITCM | 0x00000000 | 0x00007FFF |
| DTCM | 0x20000000 | 0x20007FFF |
| UART | 0x40000000 | 0x40000FFF |

## Key Features

- IP-based SoC design using Vivado IP Integrator
- AXI3 to AXI4-Lite protocol conversion
- AXI-to-APB peripheral communication
- Memory-mapped UART registers
- Bare-metal firmware execution
- ITCM firmware initialization
- DTCM stack allocation
- Hardware debugging using ILA
- FPGA implementation and timing analysis

## Implementation Results

| Parameter | Result |
|---|---|
| Worst Negative Slack (WNS) | +0.012 ns |
| Worst Hold Slack (WHS) | +0.058 ns |
| Setup Violations | 0 |
| Hold Violations | 0 |
| UART Transmission | Successful |

## Hardware Verification

The Cortex-M3 successfully transmits Hello World through the FTEL UART IP at 9600 baud using the PYNQ-Z2 FPGA.

### Tera Term Output

![UART Output](images/uart_output.png)

### ILA Hardware Debugging

A reset polarity issue was identified and corrected using the Integrated Logic Analyzer (ILA).

| Signal | Value | Status |
|---|---|---|
| peripheral_aresetn | 1 | Reset released |
| LOCKUP | 0 | Processor not locked up |
| UART_TX | 1 | UART idle state |

![ILA Debugging](images/ila_debug.png)

## Repository Structure

```text
ARM-Cortex-M3-AT426-FTEL-UART/
├── constraints/
├── firmware/
│   ├── main.c
│   ├── startup.S
│   ├── link.ld
│   ├── build.ps1
│   └── hex2mem.py
├── images/
│   ├── block_design.png
│   ├── uart_output.png
│   └── ila_debug.png
└── README.md
```

## Conclusion

The ARM Cortex-M3 AT426 and FTEL UART IP were successfully integrated and implemented on the PYNQ-Z2 FPGA. Bare-metal firmware execution and UART transmission were demonstrated on real hardware.

The routed design met the reported setup and hold timing requirements. Remaining implementation warnings require further review.

## Future Scope

- UART reception and loopback verification
- Interrupt-driven UART communication
- DMA-based data transfer
- Integration of additional APB peripherals

## Third-Party IP

- Arm Cortex-M3 DesignStart FPGA (AT426)
- FTEL UART IP

FTEL UART reference:
https://github.com/nguyenquanicd/021_UART

Third-party IP source files are not redistributed in this repository. Users must obtain them separately under their applicable license terms.

## Project Documentation

[Download Detailed Project Report (PDF)](docs/AT426_FTEL_UART_Project_Report.pdf)

## Author

**Adithya Das A**

VLSI / RTL Design Intern  
TXR Academy
