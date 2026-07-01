# 16-tap-Lowpass-FIR-filter
16-Tap Low-Pass FIR Filter implemented in Verilog HDL with MATLAB-designed Q1.15 coefficients and a pipelined adder tree architecture.


## Overview

This project presents the RTL implementation of a **16-Tap Low-Pass Finite Impulse Response (FIR) Filter** using **Verilog HDL**. The filter coefficients were designed in **MATLAB** using a Hamming window and converted to **Q1.15 fixed-point format** for hardware implementation.

The architecture is modular and consists of a shift register, multiplier array, and a pipelined adder tree to improve timing performance.



## Features

- 16-Tap Low-Pass FIR Filter
- MATLAB-based coefficient generation
- Fixed-point Q1.15 coefficient representation
- Verilog HDL RTL implementation
- Modular architecture
- External coefficient loading using `$readmemh`
- Pipelined adder tree for faster operation
- Testbench for functional verification



## Specifications

| Parameter | Value |
|-----------|-------|
| Filter Type | Low-Pass FIR |
| Number of Taps | 16 |
| Filter Order | 15 |
| Sampling Frequency | 8 kHz |
| Cutoff Frequency | 1 kHz |
| Window | Hamming |
| Data Width | 16 bits |
| Coefficient Format | Signed Q1.15 |

---

## Architecture

```
             Input Sample
                  │
                  ▼
      16-Stage Shift Register
                  │
                  ▼
       16 Parallel Multipliers
                  │
                  ▼
     4-Stage Pipelined Adder Tree
                  │
                  ▼
          Filtered Output
```

---

## Project Structure

```
16tap_fir_project/
│
├── fir_filter.v
├── shift_register.v
├── multiplier_array.v
├── adder_tree.v
├── fir_tb.v
├── coeff.mem
│
├── matlab/
│   ├── fir_design.m
│   ├── coefficients_h.txt
│   └── coeff.mem
│
└── README.md
```

---

## MATLAB Design

The FIR filter was designed using MATLAB.

Steps performed:

- Designed a 16-tap low-pass FIR filter
- Applied a Hamming window
- Generated floating-point coefficients
- Converted coefficients to Q1.15 fixed-point format
- Exported coefficients for Verilog using `coeff.mem`

---

## RTL Modules

### Shift Register

- Stores the latest 16 input samples
- Shifts data every clock cycle

### Multiplier Array

- Performs parallel multiplication of delayed samples with filter coefficients
- Coefficients are loaded from an external memory file using `$readmemh`

### Pipelined Adder Tree

- Four-stage pipelined architecture
- Reduces critical path delay
- Improves timing performance

---

## Simulation

The design was verified using:

- Icarus Verilog
- GTKWave

Simulation includes:

- Functional verification
- Fixed-point arithmetic
- Coefficient loading
- Waveform analysis

---

## Tools Used

- Verilog HDL
- MATLAB
- Icarus Verilog
- GTKWave

---

## Future Improvements

- FPGA implementation
- Parameterizable number of taps
- Transposed FIR architecture
- Symmetric coefficient optimization
- Synthesis and timing analysis

---
