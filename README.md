\# ARM Cortex-M3 (AT426) and FTEL UART IP Integration



\## Project Overview

An ARM Cortex-M3 based SoC implemented on the PYNQ-Z2 FPGA using Arm DesignStart AT426 and FTEL UART IP in Xilinx Vivado.



The system executes bare-metal C firmware and transmits "Hello World" to a computer through an external FT232 USB-to-UART converter.





\## System Architecture



```mermaid

flowchart TD

&#x20;   A\["ARM Cortex-M3 (AT426)"] -->|AXI3| B\["AXI Protocol Converter"]

&#x20;   B -->|AXI4-Lite| C\["AXI-to-APB Bridge"]

&#x20;   C -->|APB3| D\["FTEL UART IP"]

&#x20;   D -->|UART TX| E\["FT232 USB-UART"]

&#x20;   E --> F\["Tera Term"]



&#x20;   A --- G\["ITCM - 32 KB"]

&#x20;   A --- H\["DTCM - 32 KB"]

```



\## Hardware and Tools



\- FPGA Board: PYNQ-Z2 (XC7Z020)

\- Processor: ARM Cortex-M3 DesignStart AT426

\- UART IP: FTEL APB UART

\- Development Tool: Xilinx Vivado 2022.1

\- Compiler: ARM GNU Toolchain

\- Debugging Tool: Integrated Logic Analyzer (ILA)

\- Serial Terminal: Tera Term



\## Technical Specifications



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



\## Key Features



\- IP-based SoC design using Vivado IP Integrator

\- AXI3 to AXI4-Lite protocol conversion

\- AXI-to-APB peripheral communication

\- Memory-mapped UART registers

\- Bare-metal firmware execution

\- ITCM firmware initialization

\- DTCM stack allocation

\- Hardware debugging using ILA

\- FPGA implementation and timing analysis



\## Implementation Results



| Parameter | Result |

|---|---|

| Worst Negative Slack (WNS) | +0.012 ns |

| Worst Hold Slack (WHS) | +0.058 ns |

| Setup and Hold Violations | 0 |

| UART Transmission | Successful |



\### Hardware Output



Hello World



UART reception, interrupt-driven communication and DMA are future verification tasks.



\## Third-Party IP



\- Arm Cortex-M3 DesignStart FPGA (AT426)

\- FTEL UART IP



FTEL UART reference:

https://github.com/nguyenquanicd/021\_UART



Third-party IP source files are not redistributed in this repository. Users must obtain them separately under their applicable license terms.



\## Author



Adithya Das A



VLSI / RTL Design Intern



TXR Academy

