VERILATOR := verilator

BUILD_DIR := sim/build
WAVE_DIR := sim/waves

.PHONY: lzc clean

N ?= 32
jobs ?= $(shell nproc)

lzc:
	mkdir -p $(BUILD_DIR)/lzc
	mkdir -p $(WAVE_DIR)

	$(VERILATOR) \
		--binary \
		--timing \
		--trace-fst \
		-GN=$(N) \
		-j $(jobs) \
		--top-module lzc_tb \
		--Mdir $(BUILD_DIR)/lzc \
		rtl/lzc.sv \
		tb/lzc/lzc_tb.sv

	$(BUILD_DIR)/lzc/Vlzc_tb

clean:
	rm -rf $(BUILD_DIR)
	rm -rf $(WAVE_DIR)

