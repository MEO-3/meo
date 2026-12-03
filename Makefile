# Release packaging for the MEO 3 gateway. Being redesigned: for now it only
# builds the edge release binary. Sibling repos are expected next to this one.

VERSION  := $(shell cat VERSION)
ARCH     ?= $(shell uname -m | sed 's/^x86_64$$/amd64/; s/^aarch64$$/arm64/')
EDGE_DIR ?= ../meo-edge

.PHONY: help build clean

help:
	@echo "MEO 3 gateway packaging (version $(VERSION), arch $(ARCH))"
	@echo ""
	@echo "  make build   Build the meo-edge release binary for ARCH (amd64 or arm64)"
	@echo "  make clean   Remove build output"

build:
	$(MAKE) -C $(EDGE_DIR) build-$(ARCH)

clean:
	rm -rf build
