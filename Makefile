IVERILOG ?= iverilog
VVP ?= vvp
BUILD_DIR := build
SIM := $(BUILD_DIR)/mera_stack_tb

.PHONY: all test clean
all: test

$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

$(SIM): rtl/mera_bank_model.sv rtl/mera_stack_model.sv tb/mera_stack_tb.sv | $(BUILD_DIR)
	$(IVERILOG) -g2012 -Wall -s mera_stack_tb -o $(SIM) $^

test: $(SIM)
	$(VVP) $(SIM)

clean:
	rm -rf $(BUILD_DIR)
