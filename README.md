# Netlist Repository

## Layout

```
netlist-repo/
├── iccad/
│   ├── testcases_40/        test01 … test40
│   └── final_release_100/   test001 … test100
├── iscas85/                 ISCAS'85 (and ISCAS'89) benchmarks
├── itc99/                   ITC'99 "bNN" benchmarks
├── ispd2012/                ISPD 2012 discrete cell sizing contest
├── SOURCES.md               upstream URLs and archive checksums
└── fetch.sh                 re-downloads the full upstream archives
```

### `iccad/`
Contest-provided designs. Each `testNN/` directory holds:
- `testNN.v`: a flat Verilog netlist (module `top`, anonymous names such as `n0, n1, …`)
- `prompt.txt`: the tasks given for that design (e.g. load the design, count gates by type, check whether an output depends on an input, etc.)


### `iscas85/`
The c-series (c17 … c7552) are ISCAS'85 combinational circuits; the `s*` circuits are ISCAS'89 sequential circuits from the same archive.

| Directory | Contents |
|---|---|
| `bench/` | `.bench` gate lists |
| `blif/` | `.blif` (Berkeley logic format) |
| `isc/` | original `.isc` format; `NONREDUN/` has redundancy-removed versions |
| `cir/` | `.CIR` circuit files |
| `EDIF/` | `.edf` interchange format, plus its `library` |
| `Verilog/` | gate-level Verilog for the c-series |
| `Verilog2/` | ISCAS'89 circuits as `_orig`, `_sweep` and `_synth` variants |
| `Verilog3/` | c-series Verilog in a different style |
| `Desc/` | HTML descriptions of individual circuits |

Loose documents: `iscas85.ps`, `iscas89.ps`, `iscas89info.pdf`, `iscas2blif.txt`.

### `itc99/`
The ITC'99 `b01 … b22` designs; primarily RTL.

| Directory | Contents |
|---|---|
| `vhdl/` | original VHDL RTL (the primary source) |
| `bench/`, `Blif/`, `PLA/` | synthesized gate-level versions |

Also present: benchmark documentation (`ITC'99 Benchmark Documentation.htm`) and papers (`00867894.pdf`, `00867895.pdf`, `itsw.bench.pdf`).

### `ispd2012/`
Gate-level sizing benchmarks derived from IWLS 2005 netlists that was then remapped to the contest's Liberty cell library. Each design has two variants: `_fast` (tight clock period) and `_slow` (relaxed clock period).

- Designs: `DMA`, `b19`, `des_perf`, `leon3mp`, `netcard`, `pci_bridge32`, `vga_lcd`, plus `simple` (a 3-cell format example)
- Each design directory contains `NAME.v` (netlist), `NAME.sdc` (timing constraints) and `NAME.spef` (parasitics); `simple` also has `.sizes`
- `lib/contest.lib`: the Liberty library every netlist maps to
- `parser_helpers/`: C++ parser for the formats
- `README`: citation and design lineage

## Not included in git

Redundant upstream material that is excluded:

- `itc99/itc99-poli2/` (per-design Politecnico di Torino variants, 1.4 GB)
- `itc99/*.tar.gz` and `itc99/edif/`
- `iscas85/PLA/` (large truth-table files)

Run `./fetch.sh` to download the complete original archives into `_upstream/`. It verifies each file against the checksums in `SOURCES.md`.

## Large files

The four biggest ISPD netlists (`leon3mp_*`, `netcard_*`, 76–94 MB each) are stored with [Git LFS](https://git-lfs.com). Install it before cloning: `git lfs install`.
