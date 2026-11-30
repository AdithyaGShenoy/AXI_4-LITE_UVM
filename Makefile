
VCS      = vcs
SIMV     = ./simv

TOP      = top
PACKAGE  = package.sv

# VCS compile options
VCS_FLAGS = \
	-full64 \
	-sverilog \
	-ntb_opts uvm \
	-timescale=1ns/1ps \
	-debug_access+all \
	-Mupdate \
	-l compile.log

# Coverage
COVERAGE = line+cond+fsm+tgl+branch

# Test list
TESTS = \
	axi_basic_test \
	axi_access_test \
	axi_alignment_test \
	axi_corrupt_test \
	axi_data_test \
	axi_protocol_test \
	axi_ready_delay_test \
	axi_toggle_test \
	axi_error_test


# Compile
compile:
	$(VCS) $(VCS_FLAGS) \
		$(PACKAGE) \
		top.sv \
		-top $(TOP)

# Run one test
run: compile
	@mkdir -p logs coverage
	$(SIMV) \
		+UVM_TESTNAME=$(TEST) \
		-cm $(COVERAGE) \
		-cm_dir coverage/$(TEST).vdb \
		-l logs/$(TEST).log

# Regression

regression: compile
	@mkdir -p logs coverage
	@echo ""
	@echo "============================================================"
	@echo "                 AXI4-LITE REGRESSION"
	@echo "============================================================"
	@echo ""

	@failed=0; \
	for test in $(TESTS); do \
		echo ""; \
		echo "------------------------------------------------------------"; \
		echo " Running $$test"; \
		echo "------------------------------------------------------------"; \
		$(SIMV) \
			+UVM_TESTNAME=$$test \
			-cm $(COVERAGE) \
			-cm_dir coverage/$$test.vdb \
			-l logs/$$test.log; \
		if [ $$? -eq 0 ]; then \
			echo "$$test : PASS"; \
		else \
			echo "$$test : FAIL"; \
			failed=1; \
		fi; \
	done; \
	echo ""; \
	echo "============================================================"; \
	echo "                 REGRESSION COMPLETE"; \
	echo "============================================================"; \
	exit $$failed

# Clean

clean:
	rm -rf simv simv.daidir csrc ucli.key
	rm -rf logs coverage
	rm -f compile.log
	rm -f *.vpd *.fsdb

# Help

help:
	@echo ""
	@echo "Available targets:"
	@echo ""
	@echo "  make compile"
	@echo "      Compile the AXI4-Lite UVM testbench"
	@echo ""
	@echo "  make run TEST=axi_basic_test"
	@echo "      Run one specific test"
	@echo ""
	@echo "  make regression"
	@echo "      Run all tests sequentially"
	@echo ""
	@echo "  make clean"
	@echo "      Remove generated files"
	@echo ""

.PHONY: compile run regression clean help