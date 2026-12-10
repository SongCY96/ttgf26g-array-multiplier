# Simulation

Use Icarus Verilog and the Python dependencies in `requirements.txt`.

| Command from the repo root | Result |
| --- | --- |
| `make -C test standalone` | Standalone Verilog asserts all expected outputs and writes `test/output/standalone.vcd`. |
| `make -C test` | Cocotb runs the RTL and writes `test/results.xml` and `test/tb.fst`. |
| `python -m cocotb_tools.check_results test/results.xml` | Returns a failing status when the Cocotb results contain failures. |

Both benches exercise all 64 operand pairs, both IN6 states and both IN7 states, and compare all three output buses. `tb.gtkw` groups the key RTL signals for inspection. The VCD and FST also include the adder instance signals.

For gate-level testing, place the powered netlist from the Tiny Tapeout GDS run at `test/gate_level_netlist.v`, set `PDK_ROOT` to the installed GF180 PDK root, and run `make -C test GATES=yes` followed by the XML check. The official workflow supplies both inputs.
