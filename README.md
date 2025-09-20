# Parameterized-FIR-Filter  

Hi friends 😉!!  

This is my project regarding the working of a **Parameterized FIR (Finite Impulse Response) Filter**.  
- The design implements an FIR filter with configurable parameters such as input width (ranging from 4-bit to 6-bit unsigned inputs) and 4 to 8 number of taps.  
- The datapath is built using the following fundamental components:  
  - **Braun Multiplier** – for efficient unsigned multiplication.  
  - **Ripple Carry Adder (RCA)** – for addition of partial sums.  
  - **D Flip-Flops (DFFs)** – for storing intermediate values and implementing delay elements in the FIR structure.  
- The filter structure supports **unsigned input data** only and demonstrates how a hardware FIR filter can be constructed from basic building blocks.  

This implementation is a simple yet powerful way to understand FIR filter design using custom arithmetic units and sequential logic elements.  

---

## Key Features  
- Parameterized design (works for 4-bit to 6-bit inputs).  
- Uses **Modular design** with distinct functional units.  
- Implements FIR functionality using **structural modeling** of:  
  - Braun multipliers  
  - Ripple carry adders  
  - D flip-flops  

---

## Project Figures  

![Top Level FIR Filter](./images/top.JPG)  
*Fig 1: Top-level schematic of the Parameterized FIR Filter.*  

![Ripple Carry Adder](./images/ripple.JPG)  
*Fig 2: Ripple Carry Adder structure used in the FIR filter.*  

![Braun Multiplier](./images/braun_mul.JPG)  
*Fig 3: Braun Multiplier used for multiplication in the FIR filter.*  

![Simulation](./images/simulation.JPG)  
*Fig 3: Final Simulation the FIR filter.*  
---

## Applications  
- Digital Signal Processing (DSP) basics.  
- Hardware-based filtering in communication systems.   

---

Thank you!! 🤜🤛  
