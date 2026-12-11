# verilog-32bit-timer
# 32-Bit Timer Module (Verilog)

My first RTL module written from scratch in Verilog and simulated in Xilinx Vivado, built while self-studying digital design for YTÜ's TEKNOFEST chip design team.

## Features
- Synchronous 32-bit timer with active-low reset (`rst_n`)
- Programmable prescaler (`TIM_PRE`) and auto-reload limit (`TIM_ARE`)
- Up/down counting (`TIM_MOD`) and overflow/underflow event counter (`TIM_EVN`)
- Independent counter clear (`TIM_CLR`, overrides enable) and event clear (`TIM_EVC`)

## Files
- `berkin_timer.v` — RTL module (`timermodul`)
- `berkintestbench.v` — Vivado behavioral testbench (`simulasyon`)
- `waveform.png` — Simulation waveform (10 ns clock, `TIM_ARE = 10`)

*(Inline comments are kept in their original Turkish.)*

## Simulation
![Vivado Simulation Waveform](waveform.png)
