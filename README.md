# HaxSoC

[![CI](https://img.shields.io/github/actions/workflow/status/Haxrox/HaxSoC/ci.yml?style=flat-square&logo=githubactions&logoColor=white&label=CI)](https://github.com/Haxrox/HaxSoC/actions/workflows/ci.yml)
[![License](https://img.shields.io/github/license/Haxrox/HaxSoC?style=flat-square&color=f59e0b)](https://github.com/Haxrox/HaxSoC/blob/main/LICENSE)
![RISC-V](https://img.shields.io/badge/Core-CV32E40X-0284c7?style=flat-square&logo=riscv&logoColor=white)
![UVM](https://img.shields.io/badge/Verification-UVM-059669?style=flat-square)
![Verilator](https://img.shields.io/badge/Verilator-v5.054-4f46e5?style=flat-square)
![Last Commit](https://img.shields.io/github/last-commit/Haxrox/HaxSoC?style=flat-square&logo=git&logoColor=white)

A SystemVerilog RISC-V SoC built around the OpenHW Group [CV32E40X](https://github.com/openhwfoundation/cv32e40x) core, with a UVM verification environment targeting Verilator.

## Repository Structure

```text
HaxSoC/
├── .github/workflows/           # GitHub Actions CI (lint, build, UVM run, CI Gate)
├── external/
│   ├── cv32e40x/                # CV32E40X RISC-V core RTL
│   ├── core-v-verif/            # OpenHW verification collateral
│   └── uvm/                     # Verilator-compatible UVM library (chipsalliance/uvm-verilator)
├── filelists/                   # Verilator filelists, defines, and waivers (.f, .vlt)
├── src/
│   ├── rtl/                     # SoC RTL (hax_soc.sv)
│   └── verif/
│       ├── env/                 # UVM environment, bind interfaces, and agents (clk, hax_log)
│       ├── sequences/           # SoC UVM sequences
│       ├── tb/                  # Top-level testbench (hax_soc_tb.sv)
│       └── tests/               # UVM tests
└── Makefile                     # Lint, build, run, and clean targets
```

## Getting Started

### Prerequisites
- **Verilator** (CI uses `v5.054`; optionally set `VERILATOR_ROOT`)
- **GNU Make**
- **g++ / gcc** (and optionally `ccache`)
- **z3** (for UVM constraint solving in Verilator)

### Clone with Submodules
```bash
git clone --recursive https://github.com/Haxrox/HaxSoC.git
cd HaxSoC
```
If already cloned without `--recursive`:
```bash
git submodule update --init --recursive
```

## Build, Lint & Run

The `Makefile` drives Verilator linting, elaboration/compilation, and UVM simulation runs. Run `make help` to see all options and discovered targets.

### Common Commands

- **Lint RTL or UVM testbench:**
  ```bash
  make lint TOP_MODULE=hax_soc TYPE=RTL
  make lint TOP_MODULE=hax_soc TYPE=UVM
  ```

- **Elaborate RTL or build simulation binary:**
  ```bash
  make build TOP_MODULE=hax_soc TYPE=RTL
  make build TOP_MODULE=hax_soc TYPE=UVM
  ```

- **Run a UVM test:**
  ```bash
  make run TOP_MODULE=hax_soc TYPE=UVM TEST=hax_soc_base_test
  ```
  Available tests in `src/verif/tests/`:
  - `hax_soc_base_test`
  - `clk_agent_test`
  - `clk_agent_exploration_test`

- **Clean outputs and logs:**
  ```bash
  make clean TOP_MODULE=hax_soc TYPE=UVM
  ```

### Makefile Options
| Variable | Default | Description |
| :--- | :--- | :--- |
| `TOP_MODULE` | *(required)* | Target module name (e.g., `hax_soc`). |
| `TYPE` | `RTL` | Flow type: `RTL` (elaborate/lint), `TB`, or `UVM`. |
| `TEST` | *(empty)* | UVM test name passed as `+UVM_TESTNAME=<name>` when `TYPE=UVM`. |
| `DUMP` | `1` | Enable FST waveform dumping (`--trace-fst` and `+DUMP`). |
| `PLUSARGS` | `+UVM_NO_RELNOTES` | Additional runtime plusargs passed to the simulation binary. |
| `NPROC` | `$(nproc)` | Parallel build jobs for Verilator (`-j` / `--build-jobs`). |

Outputs are written to `output/<TOP_MODULE>/<TYPE>/` (including `hax_soc_tb.fst` when `DUMP=1`), and logs are written to `logs/<TOP_MODULE>/<TYPE>/`.

## Verification Components

- **Clock Agent (`clk_agent`)**: See [src/verif/env/agents/clk/README.md](src/verif/env/agents/clk/README.md) for architecture, interface/SVA details, sequences, and usage.

## CI Pipeline

The [CI workflow](.github/workflows/ci.yml) runs on pull requests and pushes to `main` (and `workflow_dispatch`):
1. **setup-verilator**: Prepares/caches Verilator `v5.054`.
2. **lint**: Runs `make lint` for `hax_soc` (`RTL` and `UVM`).
3. **build**: Runs `make build` for `hax_soc` (`RTL` and `UVM`).
4. **run**: Runs `make run` (`TYPE=UVM`) across `hax_soc_base_test`, `clk_agent_test`, and `clk_agent_exploration_test`.
5. **CI Gate**: Aggregates job results.

## License

This project is licensed under the MIT License — see [LICENSE](LICENSE) for details.
