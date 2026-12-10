## How it works

This combinational circuit multiplies two unsigned 3-bit inputs, A and B, and produces a 6-bit result P. The smallest product is 0 and the largest is 49. The bidirectional PMOD carries all six bits at once. Switch IN6 selects one of the two hexadecimal digits for the onboard display. The design requires no clock or reset.

![Array multiplier and display block diagram](array-multiplier.png)

### Array multiplier

Nine AND gates form partial products `pij = A[i] AND B[j]` at binary weight `2^(i+j)`. The first adder row combines the B0 and B1 partial products. The second row adds the B2 partial products at the appropriate weights. Each adder produces a sum at its input weight and a carry at the next higher weight.

- Half adder (HA) — `sum = x XOR y`, `carry = x AND y`.
- Full adder (FA) — `t = x XOR y`, `sum = t XOR cin`, `carry = (x AND y) OR (t AND cin)`.

P0 is `p00`. The remaining bits come from exactly three HAs and three FAs.

| Row | Bit index | Cell | Inputs | Sum | Carry |
| --- | ---: | --- | --- | --- | --- |
| 1 | 1 | HA | p10, p01 | P1 | c2 |
| 1 | 2 | FA | p20, p11, c2 | s2 | c3 |
| 1 | 3 | HA | p21, c3 | s3 | c4 |
| 2 | 2 | HA | p02, s2 | P2 | c3_final |
| 2 | 3 | FA | p12, s3, c3_final | P3 | c4_final |
| 2 | 4 | FA | p22, c4, c4_final | P4 | P5 |

### Pin assignments

| Board pins | Signal |
| --- | --- |
| IN2–IN0 | A[2:0], with IN0 the least significant bit |
| IN5–IN3 | B[2:0], with IN3 the least significant bit |
| IN6 | 0 selects P[3:0]. 1 selects zero-extended P[5:4]. |
| IN7 | Unused |
| OUT0 through OUT6 | Active-high display segments a through g, respectively |
| OUT7 | Decimal point, held low |
| Bidir PMOD pins 1, 2, 3, 4, 7, 8 | UIO0 through UIO5, driven with P0 through P5 |
| Bidir PMOD pins 9, 10 | UIO6 and UIO7, output drivers disabled |
| `clk`, `rst_n` | Unused by the arithmetic |

`uio_out = {2'b00, P}` and `uio_oe = 8'b00111111`. A one in `uio_oe` enables the corresponding ASIC output driver. The demo board schematic shows OUT0–OUT7 connected through jumpers and resistors to A–G and DP on U4. U4's common-cathode pins are grounded, so a logic high lights a segment. The header's pin numbers follow the Digilent PMOD numbering. [Tiny Tapeout demo board schematic and PMOD pinout](https://github.com/TinyTapeout/tt-demo-pcb)

### Product truth table

Each entry is the decimal value of P. The display shows the corresponding hexadecimal digit selected by IN6.

| A / B | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 1 | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
| 2 | 0 | 2 | 4 | 6 | 8 | 10 | 12 | 14 |
| 3 | 0 | 3 | 6 | 9 | 12 | 15 | 18 | 21 |
| 4 | 0 | 4 | 8 | 12 | 16 | 20 | 24 | 28 |
| 5 | 0 | 5 | 10 | 15 | 20 | 25 | 30 | 35 |
| 6 | 0 | 6 | 12 | 18 | 24 | 30 | 36 | 42 |
| 7 | 0 | 7 | 14 | 21 | 28 | 35 | 42 | 49 |

| A × B | P[5:0] | Decimal | Hex | IN6 = 0 | IN6 = 1 |
| --- | --- | ---: | --- | --- | --- |
| 0 × 7 | 000000 | 0 | 00 | 0 | 0 |
| 3 × 5 | 001111 | 15 | 0F | F | 0 |
| 5 × 6 | 011110 | 30 | 1E | E | 1 |
| 7 × 7 | 110001 | 49 | 31 | 1 | 3 |

## How to test

1. Install the fabricated ASIC breakout and power the Tiny Tapeout demo board over USB. In the board selector, choose the fabricated project `tt_um_songcy96_array_multiplier`. Use manual input mode (`ASIC_MANUAL_INPUTS`) so the DIP switches drive the dedicated inputs.
2. Set IN0 through IN5 high. With IN6 low the display should read **1**, with b and c lit. With IN6 high it should read **3**, with a, b, c, d and g lit. The decimal point stays dark. Flipping IN7 leaves the displayed digit unchanged.
3. Read UIO0–UIO5 on the Bidir PMOD with a high-impedance logic analyzer referenced to board ground. Keep the RP2040's corresponding pins in input mode (`uio_oe_pico = 0b00000000`). For 7 × 7, UIO5 through UIO0 read **110001** in both display modes.
4. Try the other example rows and compare against the product table. If a display segment is disconnected, check the board's segment jumpers. [Tiny Tapeout demo board guide](https://tinytapeout.com/guides/get-started-demoboard/)

## External hardware

The demo board's switches and single-digit display are sufficient for visual testing. An external logic analyzer or voltmeter is useful for reading the six output pins.
