# USRP B210 FPGA firmware

Vivado project and source for the Kintex-7 B210 clone identified by UHD as `Custom_SDR_B210` (`type=b200,product=B210`). It targets the `xc7k325tffg676-2` FPGA. Confirm your board matches the [hardware schematic](https://github.com/holozip/usrp-spectrum-analyser/blob/master/docs/hardware-schematic/USRP_B210.pdf) and pinout before loading an image.

This firmware adds FPGA-assisted Fast Lock retuning, AD9361 calibration polling, optional unified receive gain-table loading, and receive detector readout. It is designed for the receive-only [USRP spectrum analyser](https://github.com/holozip/usrp-spectrum-analyser).

## Build and probe

Install GNU Make, Bash, Python 3, GNU coreutils, `flock`, and Vivado 2026.x with the Kintex-7 device files and a valid license. Builds have been verified with Vivado 2026.1. Set `VIVADO=/path/to/vivado` if the launcher is outside your `PATH`.

```sh
JOBS=8 make build
uhd_usrp_probe --args "type=b200,fpga=$PWD/build/firmware/usrp_b210_fpga.bin"
```

The build stages the project under `build/firmware/project/` and writes a raw UHD image after bitstream generation and timing closure. A failed build leaves the last successful image available. Check that UHD initializes the radio and passes both register loopback tests before using the image.

- Build logs and implementation reports are under `build/firmware/`.
- After a routing failure, run `make diagnose` before rebuilding. It analyses the saved checkpoint and writes reports under `build/firmware/route-diagnostics/`.
- Test a rebuilt sweep image with `--fpga-band-sweep build/firmware/usrp_b210_fpga.bin`. `sudo make install` installs it as `/usr/local/share/uhd/images/usrp_b210_fpga.bin`.
- The tested retune image is `resources/firmware/usrp_b210_retune.bin`; verify it with `cd resources/firmware && sha256sum --check SHA256SUMS`.

See [build details and measured validation](docs/build.md). Generated builds and local benchmark runners belong under the ignored `build/` directory.

## Licensing

The project includes Ettus Research UHD FPGA source. Most RTL is provided under LGPL-3.0-or-later; the unified gain-table ROM is GPL-3.0-or-later. See [LICENSE-LGPL-3.0](LICENSE-LGPL-3.0) and [LICENSE-GPL-3.0](LICENSE-GPL-3.0), and individual source headers.
