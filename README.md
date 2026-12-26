# MAC (16 x 16 signed, 32-bit accumulator)

`mac.sv` wraps the existing `multiplier16b` (not included) with an input register
stage, a 32-bit adder and a 32-bit accumulator, following the MAC spec.

| File | Description |
|---|---|
| `mac.sv` | Top module with all spec ports |
| `adder_32b.sv` | 32-bit ripple adder (full adders) with signed-overflow flag |
| `reset_sync.sv` | Async-assert, sync-release reset (2 x `d_ffnbits`) |
| `d_ffnbits.sv` | N-bit D flip-flop, enable, async active-low reset |
| `tb_mac.sv` | Self-checking testbench with a reference model |

All registers use `d_ffnbits`, reset by `rst_ni` through `reset_sync`.

Needs from the multiplier project: `multiplier16b` and `fulladder` (+ the cells it uses).

- Operands and `op_clr_i` are captured by flops enabled by `op_vld_i`.
- `acc_in = clr ? 0 : Y`, `Y <= mul + acc_in` when the pair is valid (`vld_q1`).
- `mac_vld_o` = `op_vld_i` delayed by L = 2 cycles.
- `mac_ovf_o` is sticky: set on the first overflowing addition, reloaded on a clr pair.
- On overflow `Y` wraps modulo 2^32 (spec does not say otherwise).

Simulation: `vcs -sverilog -full64 <multiplier16b files> 00_src/*.sv 01_tb/tb_mac.sv`
