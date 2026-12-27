# MAC (16 x 16 signed, 32-bit accumulator)

`mac.sv` wraps `multiplier16b` (in `00_src/mul`) with an input register
stage, a 32-bit Brent-Kung adder and a 32-bit accumulator, following the MAC spec.

| File | Description |
|---|---|
| `mac.sv` | Top module with all spec ports |
| `brentkung_32b.sv` | 32-bit Brent-Kung adder with carry-out and signed-overflow flag (in `00_src/mul`) |
| `d_ffnbits.sv` | N-bit D flip-flop, enable, async active-low reset |
| `tb_mac.sv` | Self-checking testbench with a reference model |

All registers use `d_ffnbits`, reset directly by `rst_ni` (async, active low; its release is assumed synchronous to `clk_i` by the environment, as the spec describes the port).

Everything the MAC needs is in this repo: `00_src/mul` (multiplier, Brent-Kung adders, cells) and `00_src/mac`.

- Operands and `op_clr_i` are captured by flops enabled by `op_vld_i`.
- `acc_in = clr ? 0 : Y`, `Y <= mul + acc_in` when the pair is valid (`vld_q1`).
- `mac_vld_o` = `op_vld_i` delayed by L = 2 cycles.
- `mac_ovf_o` is sticky: set on the first overflowing addition, reloaded on a clr pair.
- On overflow `Y` wraps modulo 2^32 (spec does not say otherwise).

Simulation: VCS