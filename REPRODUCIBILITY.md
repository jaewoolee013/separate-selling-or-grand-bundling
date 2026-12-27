# Reproducing the two upper bounds

Contents: 1 Levels · 2 Current and historical records · 3 Unpack and identify · 4 Required files · 5 Software and hardware · 6 Level 1 · 7 I-U replay · 8 G-U replay · 9 Recorded rerun · 10 Comparing results · 11 Diagnostics · 12 Further checks · 13 Failures · 14 Limits · 15 Complete comparisons · 16 Sample diagnostic

This guide covers the upper-bound checks I-U (independent and identical values, limit 1.57997) and G-U (independent values, limit 2.3395). For the lower bounds see section 2 of `archive/L-Selling-R37/L-Selling-R36/REPLAY.md` in the package.

**Scope of the checks.** Sections 7.1–7.3, 8.1 and 8.2 were exercised on 27 December 2026. In that sample run, the two comparisons involving historical results used rerun tables in place of the archived tables. The record audit with both optional flags was subsequently run on a fresh extraction of the distribution ZIP. The full upper computations in sections 7.4 and 8.3 ran with the exceptions described in section 9. Section 15 gives a separate comparison made after the archive and the rerun records were brought together.

## 1. Three levels

- **Record audit.** Reads stored results. It checks identities, coverage, counts, thresholds and exact sums. It recomputes selected exact quantities but not the numerical integrals.
- **Sample replay.** Recomputes a few rows, rules or rectangles from the input arrays and compares them with stored results. It tests the build and the chosen cases. It proves nothing about other cases.
- **Full replay.** Recomputes all numerical upper endpoints of a bound from the input arrays. The inequality then rests on the new output, the coverage check and the mathematical argument in the paper.

None of the levels verifies the mathematical reductions, the match between implemented and written integrands, or the novelty of the result.

## 2. Current and historical records

| Topic | Use this | Do not substitute |
|---|---|---|
| Paper | `paper/` in the repository | papers inside the package. They are older |
| Instructions | this guide | `README.md` and `REPLAY.md` inside the package. They describe revisions 39 and 36 |
| Record audit | `verify.py` and `checks/` in `L-Selling-R39/` | the older audit scripts inside the archive |
| I-U results | `iid/results.csv` | first-pass values of the eight rows that were later refined. They exceeded the preliminary limit and are kept as failed attempts |
| I-U threshold | 1.57997 | 1.58, the preliminary filter in the C++ drivers |
| I-U block counts | `checks/shape.tsv` | the columns `ne` and `nb` of `iid/index.csv`. They are planning values and differ from the executed counts on 81,269 rows |
| I-U transition total | 697,884,250,785, one evaluation per row | 697,988,399,613 in `iid/summary.json`. That total also counts the first attempts on the eight refined rows |
| G-U vertex results | `vertex/summary.csv` and the matching later run in `r36/vertex/` | upper values in `cert23395/logs/run-vertex.txt`. That older run is used only for its support counts |
| G-U item results | `products/maximum.csv` | intermediate passes with open pairs |
| Rectangle 18706, rule 21 | direct bound below −0.01776, paper Appendix A.5, `checks/direct.py` | the stored subdivision of this pair, which the paper no longer uses. The full replay still produces it because its scripts expect it |

Paths without a prefix are relative to `computation/` inside the archive (`$BASE/computation` below), except `checks/`, which is in `L-Selling-R39/`, and `r36/`, which is in `$BASE`.

**The label "draft L2".** The text field `claim` in `cert.json` reads `REV <= limit * max(SREV,BREV), draft L2, rules with ownK use their own tangent points`. The words "draft L2" are an internal work label from the time the file was made. They are not a verification grade and say nothing about the present state of the proof. The file is left unchanged, with all its numbers, because several programs test its fingerprint. `checks/labels.py` confirms that a copy without the label has identical numerical data.

## 3. Unpack and identify

`selling-computation.zip` is supplied separately as a release asset because one input file alone has 839,109,869 bytes. Check it before unpacking:

```sh
sha256sum selling-computation.zip
```

The result must be `a16eff39ee9d7067dbe00f8f07e4ebbc96b76e55704d0c0661a8aa84d47bd959`.

The package is revision 39 with one change at its top level: an internal note was left out and `L-Selling-R39/SHA256SUMS` was updated. Everything under `archive/` is unchanged.

For a quick look without unpacking, run this from the root of the repository:

```sh
python3 -B verify_evidence.py /path/to/selling-computation.zip
```

It checks stored numbers and selected rational bounds on error terms. It does not replace the record audit in section 6 and recomputes no integral.

Allow about 1 GB for the unpacked package and the same again for the working copy.

```sh
unzip -q selling-computation.zip
cd L-Selling-R39
```

Two paths must exist relative to the directory in which the ZIP was unpacked.

- `L-Selling-R39/verify.py`
- `L-Selling-R39/archive/L-Selling-R37/L-Selling-R36/computation/`

Set these variables once, from `L-Selling-R39/`. All later commands use them.

```sh
PKG="$PWD"
BASE="$PKG/archive/L-Selling-R37/L-Selling-R36"
WORK="$(mktemp -d)"
cp -R "$BASE/computation" "$WORK/computation"
```

**Work only in the copy under `$WORK`.** The builds create files next to the sources, and the record audit rejects any extra file inside the package. Keep the files of this repository outside `L-Selling-R39/` as well.

Check the list file of the archive first, then everything it lists:

```sh
sha256sum "$PKG/archive/L-Selling-R37/SHA256SUMS"
(cd "$PKG/archive/L-Selling-R37" && sha256sum -c --quiet SHA256SUMS)
```

The first command must print `0c6ad845db7c12982582bb3d259fb351ace9f3dc33bd806b410c9a0ad987a129`. On macOS use `shasum -a 256` in place of `sha256sum`, without `--quiet`. A matching fingerprint shows that a file is the same file. It says nothing about whether its content is correct.

## 4. Required files

### 4.1 Record audit

The audit cannot run on a reduced set. `verify.py` requires every file named in `L-Selling-R39/SHA256SUMS`, and `checks/receipts.py` requires the archived tree to match its own list of 2,496 entries exactly. Both reject extra files. Outside `archive/` the only exceptions are `__pycache__` folders and `.DS_Store`. Inside the archive there are none, so a `.DS_Store` created there by macOS Finder causes a failure.

### 4.2 I-U replay

Relative to `$BASE/computation`:

- Input: `inputs/iid-upper/selected.txt`
- Build: `iid/build.sh`
- Kernels: `iid/{orig26,vec,refine}/{arith,dp,input,price,rank,selftest}.hpp`
- Kernel builds: `iid/{orig26,vec,refine}/build.sh`
- Drivers: `iid/orig26/grouped/driver.cpp`, `iid/{vec,refine}/driver.cpp`
- Replay: `iid/{replay,run,prepare}.py`
- Row index and work lists: `iid/index.csv`, `iid/batch/` (882 files), `iid/retried/F1-0000.txt`
- Reference for comparison: `iid/results.csv`
- Coverage: `govern/verify.py`, `govern/cover.txt.gz`

Three remarks:

- `iid/build.sh` also compiles and self-tests a fourth kernel, `iid/fast/`. The replay never selects it. Keep the folder because the build script stops without it.
- `prepare.py` and `run.py` are imported by `replay.py`. Do not run them directly.
- `selected.val` and `lineage.tsv` in `inputs/iid-upper/` are needed for the record audit only.

### 4.3 G-U replay

Relative to `$BASE/computation`:

- Inputs: `inputs/general-upper/cert23395/out/{cert.json,goals,leaf.bin}`
- Older support counts: `inputs/general-upper/cert23395/logs/run-vertex.txt`
- Vertex scripts: `vertex/{reproduce,build}.sh`, `vertex/{prepare,run,summarize,check_table,check_peaks}.py`
- Vertex programs: `vertex/{table,delayed,solve,challenge}.cpp`, `vertex/{arith,common,constants}.hpp`
- Item scripts: `products/{replay,build}.sh`, `products/{prepare,general_inputs,regions,controls,batch,follow,divide,summarize}.py`
- Item programs: `products/{cost,refine,divide,probes}.cpp`, `products/{arith,basis,panels,geometry,improve}.hpp`
- Pinned logs of two exact checks: `products/{general,regions}.log`
- Joint test: `join.py`, `fuse.py`

### 4.4 Fingerprints of the required inputs

| File, relative to `$BASE/computation` | Bytes | SHA-256 |
|---|---|---|
| `inputs/iid-upper/selected.txt` | 839,109,869 | `a2cd5e3ee5828d0dfe77152b6edff47279b12680e15925bc252ad30cdcf87660` |
| `iid/index.csv` | 14,208,215 | `e178fc00ebb0931d2888e8146eef6bd2d971413b8436e8db75c4fd281bdfde4e` |
| `iid/results.csv` | 4,293,782 | `979c4dae8a897ca508de9843c4233fafdfc51a6d473780d28e5362cc5a8c6ea0` |
| `govern/cover.txt.gz` | 926,311 | `ca7060422f7a3a2baad783b6beb400824a81c47cec64645334aebab3a20212ff` |
| `inputs/general-upper/cert23395/out/cert.json` | 1,712,552 | `e93a9ac5af2aa64347917b447dec18234903b6bee4b424860f7516e534c64f7a` |
| `inputs/general-upper/cert23395/out/goals` | 570 | `d7fe507f545290b08eb7cd2b4d5f49c3c08633e9eeb81c9028259469e60d9371` |
| `inputs/general-upper/cert23395/out/leaf.bin` | 11,269,368 | `c6da010e307ea1398a9b140bd2ea4c37eecbd7c34ebe3fd5c6c00a4735aab868` |
| `inputs/general-upper/cert23395/logs/run-vertex.txt` | 3,379 | `e9372e0e328611b512cd7f9fb734e6879235fcd934be64fa6da75b1e42e3f5d3` |

**`selected.txt` and `leaf.bin` must be in the package at exactly these paths.** They are the two large inputs, and source-only copies of the programs usually omit them. Without `selected.txt` no I-U step runs. Without `leaf.bin` neither the item calculation nor `controls.py` runs.

```sh
cd "$WORK/computation"
sha256sum inputs/iid-upper/selected.txt inputs/general-upper/cert23395/out/leaf.bin
```

Files that the G-U scripts generate:

| Generated file | SHA-256 |
|---|---|
| `rules.dat` | `c671d97585c78aeafd40c3ff505868e712d10f408e51a66803db3b1754113adc` |
| `first3.bin` | `fedb0374504f9d3007afe29d7958c91806962fa28e82d6d877bdbd58608fd4be` |
| `delayed.bin` | `54577230d1a5485aa01f09dbe78f8041013f152f7c74073eb712a640c7e1f637` |

Current checker, relative to `L-Selling-R39/`:

| File | SHA-256 |
|---|---|
| `verify.py` | `9c77cc7b0618da08f2c68ece0d0fa26b25f597b43c298bf430b7db403e809ddb` |
| `checks/shape.tsv` | `56c183e1ed72a1e5010b6676ae9696771581d450e1d45d8e5e131b7aab1e943b` |

## 5. Software and hardware

### 5.1 What each tool does

| Tool | Role |
|---|---|
| Python, standard library | exact rational and integer tests, file identity, coverage, scheduling, comparison with the thresholds |
| GNU C++ (`g++`) | compiles the interval arithmetic that produces the numerical upper endpoints |
| MPFR | directed rounding, at 96 bits, for logarithms, the exponential integral and some exponentials. Other exponentials and small arguments use series in directed binary64 arithmetic |
| GMP | integer layer used by MPFR. The sources include `gmp.h`, use only its type `mp_limb_t`, and link with `-lgmp` |
| NumPy, SciPy, mpmath | sample diagnostics inside the G-U scripts. No upper endpoint comes from them |

### 5.2 Versions

| Item | Original run | Rerun of 27 December 2026 |
|---|---|---|
| GNU C++ | 14.2 | 13.3.0 |
| MPFR | 4.2.2 | 4.2.1 |
| GMP | not stated in the notes | 6.3.0 |
| Python | 3.12 | 3.13.18 |
| NumPy, SciPy | not stated in the notes | 2.5.3, 1.18.1 |
| mpmath | not stated in the notes | not installed. 1.3.0 was used for the two later diagnostics |

Both combinations gave the same values wherever they were compared (section 9). Other versions are untested.

- The record audit needs Python 3.10 or later and, according to the revision 39 notes, only the standard library. It runs on macOS and Linux, not Windows. The option `--rebuild-shape` also needs `clang++` or `g++` in C++17 mode.
- The exact checks in `computation/` need Python 3.10 or later.
- The upper-bound programs are compiled in C++20 mode. Compiler release and language mode are different things.
- Both `python3` and `python` must exist and start the same interpreter, because `vertex/reproduce.sh` calls `python`.
- Leave assertions enabled. Do not use `python -O`, `-DNDEBUG` or fast-math, and do not change the rounding mode.
- `iid/*/build.sh` accepts another compiler through `CXX`. The scripts in `vertex/` and `products/` always call `g++`.
- The build links `libmpfr.so.6` by that exact name, so it needs Linux with the 64-bit MPFR 4 ABI. `mpfr.h` is not needed because the source declares the few functions it uses.

### 5.3 Processor

- `vertex/build.sh` compiles for `x86-64-v4`. This level requires AVX-512 F, BW, CD, DQ and VL. F and DQ alone are not enough.
- `iid/` and `products/` compile with `-march=native`. Build and run on the same machine.
- Without AVX-512 F, some I-U and item sources compile a fallback that widens each operation. In a small synthetic test its endpoints were valid but slightly larger. The replay scripts then stop at an equality test. Such a run is a separate calculation, not a replay in the sense of this guide.
- A different fingerprint for your executable is expected and is not an error.

## 6. Level 1: record audit

Input: the complete package. Output: text on standard output. Nothing is written into the package. Run from `L-Selling-R39/`.

```sh
cd "$PKG"
python3 -B verify.py --manifest-only
python3 -B verify.py
python3 -B verify.py --faults --rebuild-shape
```

| Step in `verify.py` | Recomputed | Taken from records |
|---|---|---|
| `receipts.py`, `labels.py` | archive fingerprints, binding of 189 earlier rows to a later replay on ARM | values of that replay |
| `iid.py` | coverage logic, row identities, maximum and first maximizing index of every group vector, final threshold, sums of counts | all 2,741,448 final group scores |
| `vertex.py` | all 57 vertex input files, support counts, weights of each recorded maximizer | vertex upper endpoints |
| `products.py`, `direct.py` | rule input, coverage of the item domain, chain of passes for 2,973,861 pairs, exact joint sums, direct bound for one pair | all other item upper endpoints |
| `faults.py` | 30 rejections of altered data at each of three Python optimization levels | |
| `--faults` | one more rejection in the complete item pass and eight in the row reader | |
| `--rebuild-shape` | block and transition counts for all rows, compared with `checks/shape.tsv` | |

Lines beginning with `REJECT` are expected. They show that altered data were refused. The run succeeds only if the exit status is zero and the last line is

```text
PASS R39 records and local analytic certificate. No complete integration replay.
```

This checker belongs to revision 39. It reads the records stored in the package and does not read the rerun in `evidence/`.

## 7. I-U replay

### 7.1 Exact checks

The conclusion needs the coverage proof and the row scores. It also needs both to refer to the same rows. `govern/verify.py` identifies a row by its line number in `selected.txt`. `replay.py` identifies it by its ID in `index.csv`. `audit.py` tests that the two agree.

```sh
cd "$WORK/computation"
python3 -B govern/verify.py inputs/iid-upper/selected.txt govern/cover.txt.gz
python3 -B audit.py
```

Expected endings: `PASS structural only` followed by the counts, including 6,109 trees and 96,334 distinct rows, and `PASS for recorded endpoints only`. `audit.py` also reads the G-U summaries, so it needs the complete `computation/` folder.

### 7.2 Build

```sh
cd "$WORK/computation/iid"
bash build.sh
```

This builds and self-tests four drivers and prints their fingerprints. Each self-test prints `MPFR directed containment 50436 PASS`.

### 7.3 Sample

```sh
python3 -B replay.py ../inputs/iid-upper "$WORK/iid-sample" -j 1 --only 1 1132 43079
```

These three rows use the three kernels that the full replay uses:

| Row | Kernel | Note |
|---|---|---|
| 1 | `orig26/grouped` | grouped evaluation |
| 1132 | `refine` | one of the eight refined rows |
| 43079 | `vec` | row with the largest recorded upper endpoint |

The complete `selected.txt` is needed even for one row, because the script first tests its fingerprint. Expected last line:

```text
passed 3 max 1.5799696203973146 different bounds or winning groups 0
```

### 7.4 Full run

```sh
python3 -B replay.py ../inputs/iid-upper "$WORK/iid" -j 2
```

Expected last line:

```text
passed 101536 max 1.5799696203973146 different bounds or winning groups 0
```

- `-j` sets the number of parallel processes. The output folder must not exist beforehand.
- The run writes one text file per work list. Each line contains the file name, parent number, status, maximum, index of the maximum, number of groups, two block counts, tail, slope, number of transitions, four processor times, refinement level and all group scores.
- Each row must pass three tests: the preliminary filter 1.58, the limit 1.57997 on the exact binary fraction, and equality with the maximum and group index in `results.csv`.
- The equality test is stricter than the theorem needs. Section 10 explains how to treat a mismatch.
- The eight refined rows are computed only with the `refine` program. It uses finer height and value grids and forms finite tables one integer at a time. All eight rows were first evaluated by the grouped program. It uses the same table formulas, so only the grids and the implementation change. Each construction gives a valid upper bound by itself. The unsuccessful first pass is not repeated.

## 8. G-U replay

### 8.1 Exact checks

```sh
cd "$WORK/computation"
python3 -B products/general_inputs.py inputs
python3 -B products/regions.py inputs
```

Expected endings: `PASS four altered premises rejected plus H charge sensitivity.` and `range cover PASS, not a check of corner heights`. The item replay does not repeat these two programs. It only tests that their stored logs, `general.log` and `regions.log`, are unchanged. Run them yourself.

### 8.2 Sample: one rule and one rectangle

Rule 50 has the smallest joint margin, and rectangle 31267 gives its largest recorded item bound.

```sh
cd "$WORK/computation"
kit="$PWD/inputs"

mkdir "$WORK/vertex-sample"
cp vertex/*.hpp vertex/*.cpp vertex/*.py vertex/build.sh "$WORK/vertex-sample/"
cd "$WORK/vertex-sample"
bash build.sh delayed table solve
python3 prepare.py "$kit" > prepare.log
./table > table.log
./delayed > delayed.log
./solve work/r50.bin | tail -1

cd "$WORK/computation"
mkdir "$WORK/products-sample"
cp products/*.hpp products/*.cpp products/*.py products/*.sh products/general.log products/regions.log "$WORK/products-sample/"
cd "$WORK/products-sample"
python3 prepare.py "$kit" > prepare.log
sh build.sh cost
./cost "$kit/general-upper/cert23395/out/leaf.bin" 31267 31268 1 .25 > pairs.csv
grep '^31267,50,' pairs.csv
gzip -dc "$BASE/evidence/products/result/c078.csv.gz" | grep '^31267,' | cmp - pairs.csv
```

Expected output:

```text
PASS rule 50 count 1011042 failed 0 upper 2.3394998979551729 goal 2.3394998999999999
56 OK 1 OPEN
31267,50,9.3385241117076854e-08,3
```

- The second line of the output is followed by the processor time.
- `pairs.csv` has 57 lines: rectangle, rule, upper endpoint, method code. The one open pair is rule 57, with first-pass endpoint about 0.00055. Refinement in the full run lowers it to about −0.00060.
- `cmp` prints nothing if all 57 lines agree with the stored first pass.
- The arguments of `cost` are the file, first rectangle, end (excluded), step and mesh rate.

### 8.3 Full run

```sh
set -eu
cd "$WORK/computation"
kit="$PWD/inputs"
out="$WORK/general"
mkdir "$out"
bash vertex/reproduce.sh "$kit" "$out/vertex"
mkdir "$out/products"
cp products/*.hpp products/*.cpp products/*.py products/*.sh products/general.log products/regions.log "$out/products/"
(cd "$out/products" && sh replay.sh "$kit" 2)
python3 join.py "$kit" "$out/vertex" "$out/products"
cp fuse.py "$out/"
(cd "$out" && python3 fuse.py)
```

| Stage | Main input | Main output | Expected line |
|---|---|---|---|
| vertex | `cert.json`, `goals`, `run-vertex.txt` | `work/r??.bin`, `first3.bin`, `delayed.bin`, `logs/r??.log`, `summary.csv` | `PASS all rule counts match, all upper bounds below 2.3394999, reserved 1e-7.` |
| products | `cert.json`, `goals`, `leaf.bin`, the two pinned logs | `rules.dat`, `result/`, `divisions/`, `parts.csv`, `maximum.csv`, `open.csv` | `rectangles 52173 active 57 missing 0 duplicates 0 final pairs 2973861`, and `open 0` on a later line |
| `join.py` | both generated inputs and `cert.json` | text only | `switches and budget PASS` |
| `fuse.py` | new vertex and item results | `budget.csv` | `PASS 57 rules, 52173 rectangles per rule.` at the start of the last line |

- **Both `join.py` and `fuse.py` are needed.** `fuse.py` matches the two results by rule number only. It accepts data in which two rules have exchanged names consistently. `join.py` tests that both programs received the same rational rules. The inequality follows only if both succeed.
- `fuse.py` adds the two bounds for the same rule and replaces a negative item bound by zero.
- The item replay requires its first 7,467 pair results to be byte-identical to the stored ones. It stops with `pilot` otherwise, even if every new endpoint satisfies the bound.
- The scripts need NumPy, SciPy and mpmath for diagnostics and stop without them (section 11).
- The compiler warns about a missing return statement when it builds `refine`, `probes` and `divide`. The function concerned, `first_stage_cli` in `cost.cpp`, is the command line of `cost`, and the other three programs only include that file.

## 9. Recorded rerun of 27 December 2026

One rerun of both upper bounds from the input files, performed after revision 40 of the paper. Tables and logs are in `evidence/`.

**Machine.** Ubuntu 24.04.5 on x86-64, virtual machine with 4 processors of an Intel Xeon at 2.10 GHz with all the AVX-512 features named above, 16 GB of memory. Versions are in section 5.2.

| Part | Done | Failed | Compared with stored values |
|---|---:|---:|---|
| I-U rows | 101,536 | 0 | upper endpoint and group index equal in every row |
| I-U coverage | 1 run | 0 | 6,109 trees, 96,334 distinct rows |
| G-U vertex rules | 57 | 0 | counts and upper endpoints equal in every rule |
| G-U pairs | 2,973,861 | 0 | the pilot batch was compared first. The full final-output fingerprint was matched later, as described in section 15 |
| `join.py`, `fuse.py` | 2 | 0 | smallest margin at the same rule and rectangle as in the paper |

| Quantity | Recorded upper endpoint | Limit |
|---|---|---|
| I-U, row 43079, group index 14 | 1.5799696203973146 | 1.57997 |
| G-U vertex, rule 17 | 2.3394998991930929 | 2.3394999 |
| G-U item, rule 57, rectangle 49271 | 9.739510948996923 × 10⁻⁸ | 10⁻⁷ |
| G-U joint, rule 50, rectangle 31267 | 2.3395 minus 8.659586 × 10⁻⁹ | 2.3395 |

Of the pairs, 2,954,649 passed at the first stage, 19,211 at the second and one after subdivision. The recorded maximum for rule 21 is at rectangle 32891.

| Part | Wall time | Processor time | Processes |
|---|---|---|---|
| I-U build | 21 s | 21 s | 1 |
| I-U rows | 18 min 15 s | 36 min 30 s | 2 |
| G-U vertex | 2 min 31 s | 3 min 54 s | 2 |
| G-U pairs, with build | 9 min 21 s | 16 min 38 s | 2 |

The parts overlapped, and everything together took about 21 minutes. The coverage check used about 150 MB of memory and a vertex process 22 MB. Memory of the other programs was not recorded. The samples in sections 7 and 8 took about 90 seconds on one core.

**Deviations from the instructions.**

1. `mpmath` was not installed on that machine. The item script `replay.sh` therefore stopped at `controls.py`, before any item result. It was restarted in a new folder without this one line. **All item results come from that shortened script.** The omitted program tests samples and supplies no number to the bound.
2. `vertex/reproduce.sh` finished the calculation, the summary, `challenge` and `check_table.py`, and then stopped at its last command, `check_peaks.py`, for the same reason.
3. `gmp.h` was missing. A one-line header defining `mp_limb_t` as a 64-bit unsigned integer replaced it. The library itself was the system's GMP.
4. `selected.txt` was assembled from the source files of its rows. All 101,536 row fingerprints and the fingerprint of the whole file agreed with section 4.4.

**Diagnostics completed afterwards.** The two omitted programs, `controls.py` and `check_peaks.py`, were run separately and unchanged on the same day with the official `mpmath` 1.3.0 wheel and Python 3.13.18. They used the `samples.txt` and the rule logs of the rerun. `first3.bin` and `delayed.bin` were generated again and had the fingerprints in section 4.4. Both programs passed.

- `controls.py`: 404 sample intervals and 230 kernel comparisons. The printed count "violations for twice the deletion credit 127" is a control. Doubling the credit on purpose must break the inequality in some samples.
- `check_peaks.py`: 57 rules. The recorded endpoint exceeds the direct value by between 7.1 × 10⁻¹⁴ and 3.8 × 10⁻¹³.

**No integration was repeated for this.** The item results still come from the script without the `controls.py` line. The rerun contains no uninterrupted pass of the complete `reproduce.sh` and `replay.sh`. The diagnostics test samples and do not prove a bound.

**What this rerun shows.** The stored I-U and vertex values were reproduced exactly on another machine, with another compiler release and another MPFR version. The rerun used the same source, so it cannot detect an error in that source, in the reductions, or in MPFR.

## 10. Comparing results

1. **Same arithmetic path.** With a compiler and libraries from section 5.2 and AVX-512, stored upper endpoints should be reproduced exactly.
2. **Different endpoint, still below the limit.** This does not refute the bound, and it is not a successful replay either. Find the cause before you rely on the result. Do not edit the stored reference to silence the test.
3. **Endpoint above the limit.** The calculation does not establish the inequality for that case. This differs from a counterexample, because an upper endpoint may be too loose.
4. **Which case is largest.** Upper endpoints do not rank the true values, and the programs differ in sharpness. A statement such as "row 43079 is largest" refers to recorded upper endpoints. The same holds for rules 17, 21, 50 and 57 and their rectangles. Proving a unique maximizer would need lower bounds for that case above the upper bounds of all others. The programs do not attempt this.
5. **Comparing files.** I-U logs contain temporary paths and processor times, so do not compare them byte by byte. Compare the fields listed in section 7.4 except the file path and the four times.

## 11. Diagnostics

These programs supply no number to the final inequalities. The replay scripts nevertheless call them, so a missing library stops a run.

| Program | Needs | Purpose | Result on 27 December 2026 |
|---|---|---|---|
| `vertex/check_table.py` | NumPy, SciPy | compares table values with ordinary quadrature at selected points | passed within the rerun: 28 comparisons with SciPy 1.18.1. Not repeated later |
| `vertex/challenge.cpp` | as `solve` | altered weights, threshold and band costs must be noticed | passed within the rerun |
| `vertex/check_peaks.py` | mpmath | evaluates each recorded maximizer directly with 40 digits | not completed in the rerun. Passed in a separate later run with mpmath 1.3.0: 57 rules |
| `products/controls.py` with `probes` | mpmath | compares sample integrands with 90-digit values | not completed in the rerun. Passed in a separate later run with mpmath 1.3.0: 404 samples, 230 kernel comparisons |

To run the last two alone after the full run of section 8.3 has reached them:

```sh
(cd "$out/products" && python3 controls.py "$kit" < samples.txt)
(cd "$out/vertex" && python3 check_peaks.py "$kit")
```

`controls.py` needs `samples.txt`, written by `probes`. `check_peaks.py` needs `first3.bin`, `delayed.bin` and `logs/`.

The archive also contains comparisons that no replay script calls, in `$BASE/checks/`. Most of them need python-flint, and `spot.py` and `isolate.py` also need macOS on ARM. The recorded environment was Python 3.9.6 with python-flint 0.6.0. They test selected cases by other methods and do not replace a full replay.

## 12. Further checks and the constants they concern

AI systems with access to the paper and source made the following checks on 27 December 2026. They are neither blind nor human reviews, and none of them recomputed the full arithmetic.

| Subject | What was done | What was not covered |
|---|---|---|
| I-U formulas and programs | formulas derived again, tables and maximization compared with a separate double-precision program on synthetic inputs, 37 altered source versions tested | no actual input row was evaluated |
| G-U rule data | exact check of the 57 rules, their constants, bands and support counts, `rules.dat` rebuilt with separate code | item integrals and the 52,173 rectangles |
| G-U scripts | missing, duplicate and exchanged records tested with invented scores | actual result logs |
| Analytic estimates | second-derivative constants, tail bounds, series remainders and their signs derived again | the MPFR code path, the reduced-argument exponential series, and accumulated rounding in the Bernstein step |

No check found an error that breaks either final inequality. Two constants deserve attention if the programs are reused with other data:

- **Tail of the highest-point correction.** For *z* = *v*/*t* ≥ 40, `products/panels.hpp` replaces *A*(1+*z*)e^(−*z*) by 7.1 × 10⁻¹⁶. This function decreases in *z*, so the replacement is valid for *A* ≤ 4 because 4 · 41 · e^(−40) < 7.1 × 10⁻¹⁶. All 57 rules satisfy *A* ≤ 4, with equality for 18 of them. `join.py` tests the inequality with the largest *A* in the data. A larger *A* would need a new check.
- **Averaged exponential integral.** For the smallest arguments the series error allowance is 2.1 × 10⁻¹⁷ and the proved remainder is at most 2.0003 × 10⁻¹⁷. The margin is small but sufficient. `join.py` tests it exactly.

The comment on line 112 of the six copies of `arith.hpp` states a ratio bound of 1/4. At the binary64 value nearest −0.4 the ratio is slightly larger. The paper uses 0.251 and shows that the coded factor 16/15 is still sufficient. The comment is wrong, and the coded constant is unaffected.

## 13. Failures

| Message or symptom | Meaning | Action |
|---|---|---|
| `Missing archive/L-Selling-R37` | archive not in place | section 3 |
| `revision files`, `complete manifest` | missing or extra file | restore a clean copy, remove build products and `.DS_Store` |
| `input digest`, `leaf.bin`, `cert` | wrong or damaged input | restore the file and test its fingerprint |
| `No module named 'mpmath'` | diagnostic library missing. This is not a failed bound | install mpmath, or run the shortened script and report the omission |
| illegal instruction | processor lacks required AVX-512 features | section 5.3 |
| `gmp.h: No such file` | GMP development header missing | install it |
| `cannot find -l:libmpfr.so.6` | MPFR 4 library not found by that name | install MPFR 4 for 64-bit Linux |
| `reference mismatch`, `pilot` | endpoint differs from the stored value | section 10, item 2 |
| `unresolved`, `uniform endpoint`, `OPEN` in a final result | limit not established | section 10, item 3 |
| `python: command not found` | only `python3` exists | provide `python` for the same interpreter |

## 14. Limits

- A full replay repeats the original programs. It is not an independent implementation and can repeat an error in their design.
- The rerun of 27 December 2026 is one run on one machine.
- No replay checks that the implemented integrands are the ones in the paper. That comparison was made by reading and by the tests in section 12.
- Human review of the complete argument is outstanding.

## 15. Comparing the complete output records

From the repository root, pass the extracted archive directory to the comparison program.

```sh
python3 -B compare_replay.py /path/to/L-Selling-R39
```

The program reconstructs the two fingerprints below from the archived records. To compare your own outputs, append `--iid-dir PATH` for the directory created by the full I-U replay and `--product-dir PATH` for `products/result` from the G-U run. Both options are independent. The program includes no CPU times or temporary paths in the comparisons.

| Comparison | SHA-256 of normalized records |
|---|---|
| I-U final group scores | `12937708e9e869f46d6f992ad795002973656869947f65c3176ec76091c7b0dc` |
| G-U final item records | `45f8a88087c5b1ea84523d5818f504e20c49c6cf2029344cd636b24e22065566` |

For I-U, the 897 raw rerun logs were checked against their individual digests. All 101,536 final vectors were compared with archived vectors using binary64 bit patterns. The 2,741,448 scores agreed. There were 88 rows with ties among group scores. In ascending row order, each record contains the row ID as a four-byte unsigned integer, a one-byte group count, then the binary64 scores in group order, all big-endian. Eight superseded attempts are excluded. The compressed raw log archive had SHA-256 `2dabca1b7f2839af5f5a134b04d3d535cc523ea71d43bbc579f5b4c683095af0`.

For G-U, the comparison uses the digest computed from the rerun output and a separate reconstruction from archived batches. Process the pilot first, then batches c000 through c130. Within each batch retain the final calculation for each pair, sorted by rectangle and rule. Each record is a little-endian tuple of two unsigned 32-bit IDs, one binary64 bound and two unsigned 32-bit integers for method and stage. The 57 vertex upper endpoints and the per-rule item and budget tables were also compared directly. Vertex logs include machine-dependent timing and their individual hashes differ.

The two fingerprints refer to historical arithmetic, including the final split for rectangle 18706 in rule 21. The current argument replaces that split by the direct estimate in Appendix A.5. Equality of output records cannot rule out an error shared by the source programs and the mathematical reduction.

## 16. A short diagnostic from the stored samples

After section 3, set `REPO` to the absolute path of this repository. The working directory matters because the script identifies companion files relative to it. This quick test was repeated during packaging with mpmath 1.3.0.

```sh
(cd "$BASE/computation/products" && python3 -B controls.py ../inputs < "$REPO/evidence/general/samples.txt")
```

The 127 violations in the last output line are the expected result of deliberately doubling a credit. They concern the altered formula. The original comparison passes.
