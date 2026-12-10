from itertools import product

import cocotb
from cocotb.triggers import Timer

# Reference glyphs by segment name, with a in bit 0 and decimal point in bit 7.
GLYPHS = (
    "abcdef", "bc", "abdeg", "abcdg", "bcfg", "acdfg", "acdefg", "abc",
    "abcdefg", "abcdfg", "abcefg", "cdefg", "adef", "bcdeg", "adefg", "aefg",
)


@cocotb.test()
async def all_switch_combinations(dut):
    """Check every operand, digit-select and unused-switch combination."""
    dut.ena.value = 1
    dut.clk.value = 0
    dut.rst_n.value = 1
    dut.uio_in.value = 0

    for a, b, select, unused in product(range(8), range(8), range(2), range(2)):
        dut.ui_in.value = a | (b << 3) | (select << 6) | (unused << 7)
        # Also allow unit-delay GF180 gate-level models to settle.
        await Timer(100, unit="ns")
        expected_product = a * b
        digit = (expected_product >> 4) if select else (expected_product & 0xF)
        expected_segments = sum(1 << "abcdefg".index(seg) for seg in GLYPHS[digit])
        context = f"A={a} B={b} IN6={select} IN7={unused}"

        assert dut.uio_out.value == expected_product, (
            f"{context}: expected uio_out={expected_product:#04x}, "
            f"got {dut.uio_out.value}"
        )
        assert dut.uio_oe.value == 0x3F, f"{context}: got uio_oe={dut.uio_oe.value}"
        assert dut.uo_out.value == expected_segments, (
            f"{context}: digit {digit:X} expected uo_out={expected_segments:#04x}, "
            f"got {dut.uo_out.value}"
        )

    dut._log.info("Verified 256 switch combinations (64 operand pairs × 2 IN6 × 2 IN7)")
