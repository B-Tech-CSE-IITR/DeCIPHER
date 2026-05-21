# DeCIPHER

## Clone Repository (Submodules + Large Files)

This repository uses:

- **Git submodules** for dependencies:
  - `llvm/llvm-project`
  - `klee-workspace/klee`
  - `klee-workspace/klee-uclibc`
  - `klee-workspace/stp`
  - `orchestra`
- **Git LFS** for large evaluation datasets:
  - `evaluation_suite/juliet_micro/juliet_v1.3.zip`
  - `evaluation_suite/lava_corpus.tar.xz`

### 1. Install Git + Git LFS

follow instructions for your OS from <https://git-lfs.com/> to install Git LFS, then run:

Verify:

```bash
git lfs version
```

### Note

make sure to add `$HOME/.local/bin` to your `PATH` if not already (e.g. via `.bashrc`):

```bash
export PATH="$HOME/.local/bin:$PATH"
```

---

### 2. Clone the repository

Clone with all submodules:

```bash
git clone --recurse-submodules git@github.com:B-Tech-CSE-IITR/DeCIPHER.git

cd DeCIPHER
```

If already cloned:

```bash
git submodule update --init --recursive
```

---

### 3. Download large files (Git LFS)

Fetch all LFS-managed artifacts:

```bash
git lfs pull
```

Verify:

```bash
git lfs ls-files
```

Expected:

```text
evaluation_suite/juliet_micro/juliet_v1.3.zip
evaluation_suite/lava_corpus.tar.xz
```

---

### 4. Create LLVM-16 worktree

LLVM-16 is intentionally **not committed**.

Create it locally:

```bash
cd llvm/llvm-project

git worktree add ../llvm16 llvmorg-16.0.6

```

Result:

```text
llvm/
├── llvm-project/
└── llvm16/
```

Verify:

```bash
git -C llvm/llvm-project worktree list
```

---

### 5. Verify setup

Check submodules:

```bash
git submodule status
```

Expected modules:

```text
klee-workspace/klee
klee-workspace/klee-uclibc
klee-workspace/stp
llvm/llvm-project
orchestra
```

Check datasets:

```bash
ls evaluation_suite/juliet_micro/juliet_v1.3.zip
ls evaluation_suite/lava_corpus.tar.xz
```

If files appear, clone completed successfully.

## Build & Installation

This document provides a concise, ordered set of steps to build the main components used in this workspace. Follow the steps in order: 1) LLVM, 2) KLEE, 3) rev.ng.

### Prerequisites

Install common system packages (Debian/Ubuntu):

```bash
sudo apt update
sudo apt install -y build-essential cmake ninja-build python3-pip python3 git zlib1g-dev libzstd-dev libxml2-dev libedit-dev libncurses5-dev curl file g++-multilib gcc-multilib libcap-dev libgoogle-perftools-dev libncurses-dev libsqlite3-dev libtcmalloc-minimal4 unzip libz3-dev z3 graphviz shellcheck doxygen
```

Install python dependencies:

```bash
pip3 install -r requirements.txt
```

Adjust package list to your distribution as needed.

### 1. Build LLVM

Build the main LLVM (default branch):

```bash
cd llvm/llvm-project
mkdir -p build && cd build
cmake -S ../llvm -B . -G Ninja -DLLVM_ENABLE_PROJECTS="clang;clang-tools-extra;lld;lldb;mlir;polly;bolt;flang" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$HOME/DeCIPHER/toolchains/llvm-latest
ninja -j$(nproc)
# ninja install
```

Build LLVM 16 (recommended for KLEE in this workspace):

```bash
cd llvm/llvm-project
git worktree add ../llvm16 llvmorg-16.0.6
cd ../llvm16
mkdir -p build && cd build
cmake -S ../llvm -B . -G Ninja -DLLVM_ENABLE_PROJECTS="clang;clang-tools-extra;lld;lldb;mlir;polly;bolt;flang" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$HOME/DeCIPHER/toolchains/llvm-16
ninja -j$(nproc)
# ninja install
```

After building, note the LLVM-16 install/build path (used by KLEE):

Example: `/home/decompiler/DeCIPHER/llvm/llvm16/build`

Install llvm-15 tools (used by evaluation scripts):

```bash
wget https://apt.llvm.org/llvm.sh
chmod +x llvm.sh
sudo ./llvm.sh 15
```

### 2. Build KLEE

Build uClibc for KLEE and KLEE itself. Ensure `clang-16` and `llvm-config-16` from your LLVM-16 build are available on PATH or provide full paths.

```bash
cd klee-workspace/klee-uclibc
./configure --with-cc clang-16 --with-llvm-config llvm-config-16
make -j$(nproc)

cd ../../klee
mkdir -p build && cd build
cmake .. \
  -DLLVM_DIR=/home/decompiler/DeCIPHER/llvm/llvm16/build/lib/cmake/llvm \
  -DLLVMCC=/home/decompiler/DeCIPHER/llvm/llvm16/build/bin/clang \
  -DLLVMCXX=/home/decompiler/DeCIPHER/llvm/llvm16/build/bin/clang++ \
  -DENABLE_SOLVER_Z3=ON \
  -DENABLE_SOLVER_STP=OFF \
  -DENABLE_POSIX_RUNTIME=ON \
  -DENABLE_TCMALLOC=OFF \
  -DKLEE_UCLIBC_PATH=/home/decompiler/DeCIPHER/klee-workspace/klee-uclibc
make -j$(nproc)
```

Adjust paths above if your LLVM-16 build location differs.

### 3. rev.ng (install or build)

Option A (recommended) — Install precompiled rev.ng distributable (quick):

```bash
curl -L -s https://rev.ng/downloads/revng-distributable/master/install.sh | bash
```

After installation, ensure the `revng` binaries are on your `PATH`.

Option B — Build rev.ng from source via `orchestra` (recommended for development):

```bash
cd orchestra
pip3 install --force-reinstall https://github.com/revng/revng-orchestra/archive/master.zip
orc clone revng
```

Create `orchestra/.orchestra/config/user_options.yml` with the following content (example):

```yaml
#@data/values
---
remote_base_urls:
  - origin: "https://github.com/revng"

binary_archives:
  - origin: "https://rev.ng/gitlab/revng/binary-archives.git"

build_from_source:
  - revng
```

Select revng version to build

```bash
cd orchestra/source/revng
git checkout 5f5877c
```

Then update and install:

```bash
orc update
orc install revng
orc shell
```

In this case you dont need to worry about `revng` being on your `PATH` as the `orc shell` will set it up for you.

### Notes

- Follow the steps in order: LLVM → KLEE → rev.ng.
- Update paths in commands to match your local workspace if different.
- If you want, I can run build checks or adapt this README to include more debugging tips.

## Analysis

### Analysis prong A: Symbolic execution with KLEE and rev.ng (`revng-testing`)

Use `revng-testing/run.py` as the main entrypoint.

Quick start:

```bash
cd revng-testing
python3 run.py
```

Run one test file:

```bash
cd revng-testing
python3 run.py --test tests/1_Our_TestCases/1_ALU-Operations/integral.c
```

Run a test group/folder:

```bash
cd revng-testing
python3 run.py --test tests/1_Our_TestCases/2_Memory-Access
```

Useful options:

```bash
# parallel workers
python3 run.py -j 8

# verbose output
python3 run.py -v

# dry-run (show steps only)
python3 run.py --dry-run

# write outputs to a custom folder
python3 run.py -o ./output-custom

# clean generated artifacts
python3 run.py --clean
```

Where results are stored:

- Per-test artifacts and logs: `revng-testing/output/<category>/<test_name>/`
- Latest batch summary report: `revng-testing/output/report-latest.md`
- Timestamped reports: `revng-testing/output/reports/report-YYYYMMDD-HHMMSS.md`

### Analysis prong B: Evaluation Suite (`evaluation_suite`)

This is the Tier-1 CWE evaluation pipeline driven by:

- `extract_comprehensive.py` (build corpus)
- `run_comprehensive_eval.py` (run full analysis and produce report)

#### 1) Build the comprehensive Juliet corpus

`extract_comprehensive.py` reads `evaluation_suite/juliet_micro/juliet_v1.3.zip`, selects up to 10 deterministic testcases per configured CWE, and writes them to `evaluation_suite/juliet_comprehensive/`.

```bash
cd evaluation_suite
python3 extract_comprehensive.py
```

Expected output structure:

- `evaluation_suite/juliet_comprehensive/CWE415/` ... `CWE476/`
- `evaluation_suite/juliet_comprehensive/testcasesupport/`

If extraction fails with missing zip, ensure this file exists:

- `evaluation_suite/juliet_micro/juliet_v1.3.zip`

#### 2) Run the comprehensive evaluation

`run_comprehensive_eval.py` runs per testcase:

1. Compile baseline IR + binary (clang-15)
2. Lift binary with revng (`cleanup-ir`)
3. Translate revng stubs (`translate_stubs.py`)
4. Analyze baseline vs translated artifacts (SVF / taint / spatial depending on CWE)
5. Aggregate into a master markdown report

Full run:

```bash
cd evaluation_suite
python3 run_comprehensive_eval.py
```

Useful run modes:

```bash
# compile + lift + translate only (skip analyzers)
python3 run_comprehensive_eval.py --dry-run

# run only selected CWEs
python3 run_comprehensive_eval.py --only CWE401 CWE78

# debug small sample: 2 tests per CWE
python3 run_comprehensive_eval.py --limit 2

# reuse existing build/lift artifacts
python3 run_comprehensive_eval.py --skip-build --skip-lift

# force regeneration of selected stages
python3 run_comprehensive_eval.py --force-build --force-lift --force-translate
```

#### 3) Where outputs and logs are written

- Artifacts per testcase: `evaluation_suite/results/vuln_analysis/comprehensive/<CWE>/<test>/`
- Analyzer logs: `evaluation_suite/results/vuln_analysis/logs/comprehensive/<CWE>/`
- Final report: `evaluation_suite/results/vuln_analysis/DeCHIPHER_COMPREHENSIVE_CWE_REPORT.md`

#### 4) Tooling assumptions

The script expects these tools/paths to be available:

- `/usr/bin/clang-15`, `/usr/bin/clang++-15`, `/usr/bin/llvm-link-15`
- `revng` on `PATH`
- LLVM-16 tools from this workspace (used by script):
  - `llvm/llvm16/build/bin/llvm-as-16`
  - `llvm/llvm16/build/bin/llvm-dis-16`
- SVF installs in:
  - `evaluation_suite/svf-install/`
  - `evaluation_suite/svf-install-llvm16/`

#### 5) LAVA-M vulnerability evaluation

The LAVA-M path is separate from the Juliet corpus path above. It uses the
injected GNU coreutils targets under `evaluation_suite/lava_corpus/LAVA-M/` and
the driver in `run_vuln_eval.py`.

Run the one-time Makefile patcher first so the injected targets can build on a
modern toolchain and emit LLVM IR alongside the native binary:

```bash
cd evaluation_suite
./patch_lava_makefiles.sh
```

Then build the target you want to evaluate inside its patched tree. The script
supports the four LAVA-M programs: `base64`, `md5sum`, `uniq`, and `who`.

Example:

```bash
cd evaluation_suite/lava_corpus/LAVA-M/base64/coreutils-8.24-lava-safe
./build_with_ir.sh
```

After the injected binary exists, run the evaluator from `evaluation_suite/`:

```bash
cd evaluation_suite
python3 run_vuln_eval.py base64
```

Useful options:

```bash
# reuse a cached lifted IR
python3 run_vuln_eval.py base64 --skip-lift

# skip one of the SVF passes when debugging
python3 run_vuln_eval.py base64 --skip-svf-baseline
python3 run_vuln_eval.py base64 --skip-svf-lifted

# force all phases to rerun
python3 run_vuln_eval.py base64 --force

# write artifacts into a custom work directory
python3 run_vuln_eval.py base64 --work-dir ./results/vuln_analysis/base64-debug
```

Where LAVA-M results are written:

- Work directory: `evaluation_suite/results/vuln_analysis/<target>/`
- Baseline SVF log: `evaluation_suite/results/vuln_analysis/logs/lava_m/<target>_baseline_svf.log`
- Lifted SVF log: `evaluation_suite/results/vuln_analysis/logs/lava_m/<target>_lifted_svf.log`
- Summary report: `evaluation_suite/results/vuln_analysis/reports/LAVA_EVALUATION_REPORT.md`

How to check the result:

1. Read the console summary for baseline bug count, lifted bug count, and retention rate.
2. Open the per-target logs in `evaluation_suite/results/vuln_analysis/logs/lava_m/` if a phase fails.
3. Open `evaluation_suite/results/vuln_analysis/reports/LAVA_EVALUATION_REPORT.md` to compare targets side by side.

### Other useful scripts in `evaluation_suite`

- `run_juliet_eval.py`: focused CWE-401 micro-eval (small fixed Juliet subset).
- `run_taint_eval.py`: focused CWE-78 taint-eval; combines `taint_tracer.py` + SVF leak checks.
- `run_vuln_eval.py <target>`: LAVA-M target pipeline (lift/translate/SVF/report) for one program.
- `run_unified_eval.py`: combined multi-CWE run (401/78/134/121) with a unified final report.
- `taint_tracer.py`: IR call-graph based source-to-sink reachability checker (supports `--json`).
- `spatial_checker.py`: spatial-structure visibility checker used as negative-control metric (supports `--json`).
- `translate_stubs.py`: revng lifted IR stub translator to libc-like names/signatures.
