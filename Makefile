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
		--Wall \
		--Wno-fatal \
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

float:
	mkdir -p $(BUILD_DIR)/float
	mkdir -p $(WAVE_DIR)

	$(VERILATOR) \
		--Wall \
		--Wno-fatal \
		--binary \
		--timing \
		--trace-fst \
		-GN=$(N) \
		-j $(jobs) \
		--top-module float_tb \
		--Mdir $(BUILD_DIR)/float \
		rtl/float_decoder.sv \
		rtl/float_encoder.sv \
		rtl/util/lzc.sv \
		rtl/util/posit_pkg.svh \
		tb/float/float_tb.sv

	$(BUILD_DIR)/float/Vfloat_tb

clean:
	rm -rf $(BUILD_DIR)
	rm -rf $(WAVE_DIR)

