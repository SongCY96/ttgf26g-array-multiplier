# TTGF26g 3 × 3-bit Array Multiplier

Two 3-bit unsigned operands go in and a 6-bit product comes out. The Tiny Tapeout demo board displays one hexadecimal digit of the product at a time. Change switch IN6 to choose the digit. For 7 × 7, the bus reads `110001` (49 decimal, `0x31`), and the display reads 1 or 3.

[Project documentation, circuit diagram and demo-board test instructions](docs/info.md)

## Simulate

~~~sh
python -m pip install -r test/requirements.txt
make -C test standalone
make -C test
python -m cocotb_tools.check_results test/results.xml
~~~

The standalone Verilog and Cocotb benches each check all 256 switch settings. Open `test/output/standalone.vcd` or `test/tb.fst` in a waveform viewer. [Testbench details](test/README.md)

## Tiny Tapeout configuration

The design uses one 1 × 1 tile and the GF180MCU D PDK. `info.yaml` declares a clock frequency of zero and the top-level port `clk` is unused. LibreLane uses a 50 ns virtual reference for input-to-output timing analysis. The GDS, physical precheck, gate-level simulation and documentation workflows use Tiny Tapeout's `ttgf26g` action tag. Pushes trigger RTL tests, layout and documentation workflows. The official GDS workflow also publishes the submission bundle and layout preview artifacts.

- [Official GF180 Verilog template](https://github.com/TinyTapeout/ttgf-verilog-template/tree/e0d770f2c5683019858465324f6a4c36e94504db)
- [TTGF26g action release](https://github.com/TinyTapeout/tt-gds-action/tree/ttgf26g)
- [Official local hardening guide](https://tinytapeout.com/guides/local-hardening/)
