# gpu
# Native C libraries for this ura package: Vulkan, OpenCL, CUDA.

DEPS ?= $(HOME)/.ura/deps
.PHONY: all native check clean help

all: native

help:
	@echo "make         install missing GPU C libraries if they are missing"
	@echo "make check   report os, arch, and whether the libraries are present"
	@echo "make clean   drop native copies in the GPU wrappers"

native:
	-@$(MAKE) -C "$(DEPS)/vulkan@0.0.1" native
	-@$(MAKE) -C "$(DEPS)/opencl@0.0.1" native
	-@$(MAKE) -C "$(DEPS)/cuda@0.0.1" native

check:
	@$(MAKE) -C "$(DEPS)/vulkan@0.0.1" check
	@$(MAKE) -C "$(DEPS)/opencl@0.0.1" check
	@$(MAKE) -C "$(DEPS)/cuda@0.0.1" check

clean:
	@$(MAKE) -C "$(DEPS)/vulkan@0.0.1" clean
	@$(MAKE) -C "$(DEPS)/opencl@0.0.1" clean
	@$(MAKE) -C "$(DEPS)/cuda@0.0.1" clean
