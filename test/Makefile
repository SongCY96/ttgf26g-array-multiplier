# Makefile
# See https://docs.cocotb.org/en/stable/quickstart.html for more info

# defaults
.DEFAULT_GOAL := sim
SIM ?= icarus
FST ?= -fst # Use more efficient FST format
TOPLEVEL_LANG ?= verilog
TEST_DIR := $(CURDIR)
SRC_DIR := $(TEST_DIR)/../src
PROJECT_SOURCES = project.v half_adder.v full_adder.v array_multiplier.v hex7seg.v

ifneq ($(GATES),yes)

# RTL simulation:
SIM_BUILD				= sim_build/rtl
VERILOG_SOURCES += $(addprefix $(SRC_DIR)/,$(PROJECT_SOURCES))

else

# Gate level simulation:
SIM_BUILD				= sim_build/gl
COMPILE_ARGS    += -DGL_TEST
COMPILE_ARGS    += -DFUNCTIONAL
COMPILE_ARGS    += -DUSE_POWER_PINS
COMPILE_ARGS    += -DSIM
COMPILE_ARGS    += -DUNIT_DELAY=\#1
VERILOG_SOURCES += $(PDK_ROOT)/gf180mcuD/libs.ref/gf180mcu_fd_sc_mcu7t5v0/verilog/primitives.v
VERILOG_SOURCES += $(PDK_ROOT)/gf180mcuD/libs.ref/gf180mcu_fd_sc_mcu7t5v0/verilog/gf180mcu_fd_sc_mcu7t5v0.v

# this gets copied in by the GDS action workflow
VERILOG_SOURCES += $(TEST_DIR)/gate_level_netlist.v

endif

# Allow sharing configuration between design and testbench via `include`:
COMPILE_ARGS 		+= -I$(SRC_DIR)

# Include the testbench sources:
VERILOG_SOURCES += $(TEST_DIR)/tb.v
TOPLEVEL = tb

# List test modules to run, separated by commas and without the .py suffix:
COCOTB_TEST_MODULES = test

.PHONY: standalone
standalone:
	mkdir -p output
	iverilog -g2012 -s tb_standalone -o output/standalone.vvp \
		$(addprefix $(SRC_DIR)/,$(PROJECT_SOURCES)) tb_standalone.v
	vvp output/standalone.vvp
	rm output/standalone.vvp

# include cocotb's make rules to take care of the simulator setup
ifneq ($(MAKECMDGOALS),standalone)
include $(shell cocotb-config --makefiles)/Makefile.sim
endif
