# Tang Nano 20K onboard oscillator: 27 MHz (2026-12-29, Tcl comment syntax)
create_clock -name Clock -period 37.037037 -waveform {0 18.518519} [get_ports {Clock}]

# SDRAM clock is the inverted system clock, with 18.519 ns half-cycle paths.
# Do NOT false-path these paths: physical timing closure is required.
create_generated_clock -name SDRAMClock -source [get_ports {Clock}] -divide_by 1 -invert [get_ports {O_sdram_clk}]
set_output_delay -clock [get_clocks {SDRAMClock}] -max 2.0 [get_ports {O_sdram_addr[*] O_sdram_ba[*] O_sdram_ras_n O_sdram_cas_n O_sdram_wen_n O_sdram_dqm[*] O_sdram_cke O_sdram_cs_n IO_sdram_dq[*]}]
set_output_delay -clock [get_clocks {SDRAMClock}] -min -1.0 [get_ports {O_sdram_addr[*] O_sdram_ba[*] O_sdram_ras_n O_sdram_cas_n O_sdram_wen_n O_sdram_dqm[*] O_sdram_cke O_sdram_cs_n IO_sdram_dq[*]}]
set_input_delay -clock [get_clocks {SDRAMClock}] -max 6.0 [get_ports {IO_sdram_dq[*]}]
set_input_delay -clock [get_clocks {SDRAMClock}] -min 1.0 [get_ports {IO_sdram_dq[*]}]
