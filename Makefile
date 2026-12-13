.PHONY: build diagnose install

build:
	./scripts/build-firmware.sh build

diagnose:
	./scripts/build-firmware.sh diagnose

install:
	./scripts/build-firmware.sh install
