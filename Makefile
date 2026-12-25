.PHONY: build compile

build: compile
	cd build && find kernel | cpio -H newc --create | sudo tee /boot/acpi_override.img >/dev/null; cd ../

compile:
	iasl src/ssdt-pwrb.asl && mv src/ssdt-pwrb.aml build/kernel/firmware/acpi/
