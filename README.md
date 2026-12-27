# Separate Selling or Grand Bundling for One Additive Buyer

**Research design and project coordination by Jaewoo Lee** · Working paper · 27 December 2026

[Read the paper](paper/paper.pdf) · [Typst source](paper/main.typ) · [Reproduce the calculations](REPRODUCIBILITY.md) · [Inspect the evidence](evidence/README.md)

This repository contains a paper on simple pricing and the material for checking its computations. One seller faces one additive buyer whose item values are independent and nonnegative. The paper compares the revenue *R* of an optimal randomized mechanism with *M* = max(*S*, *B*), where *S* is the revenue of separate prices and *B* that of a single bundle price.

| Value laws | Bounds on the worst-case ratio *R*/*M* | Finite checks |
|---|---|---|
| independent and identical | 1.383 < <i>C</i><sub>iid</sub> ≤ 1.57997 | I-L (lower), I-U (upper) |
| independent | 2.207 < <i>C</i><sub>ind</sub> ≤ 2.3395 | G-L (lower), G-U (upper) |

**Research draft.** These are proposed computer-assisted bounds. The exact worst-case ratios remain open. The argument has not received peer review, full expert verification or formal verification.

Jaewoo Lee selected the research goals and coordinated the work. ChatGPT and Claude developed proof arguments, wrote and ran numerical programs, checked selected arguments and prepared the manuscript and supporting materials. The paper describes the extent and limitations of the checks.

## What is where

| Path | Contents |
|---|---|
| `paper/paper.pdf`, `paper/main.typ` | current paper and its Typst source |
| `REPRODUCIBILITY.md` | files, versions, commands and expected output |
| `evidence/` | result tables and logs of the complete rerun of both upper bounds on 27 December 2026 |
| `verify_evidence.py` | comparison of archived results and rerun tables. It recomputes no integral |
| `compare_replay.py` | deeper comparison of all recorded score vectors and final rule–rectangle pairs |
| `selling-computation.zip` | separate computation archive supplied as a release asset, outside the source tree |

The ZIP unpacks to the folder `L-Selling-R39/`. It is a **historical package**. One internal note was left out of its top level and the top-level file list was updated. The archive with all programs, inputs and results is unchanged. The package contains an older paper and older instructions, which describe their own revisions. Historical “private” labels and superseded text in this package refer to those earlier drafts. For the current text use `paper/` and the guide in this repository.

## Check the computations

Expected SHA-256 for the 199,456,622-byte computation archive

```text
a16eff39ee9d7067dbe00f8f07e4ebbc96b76e55704d0c0661a8aa84d47bd959
```

| Level | What you run | What it establishes | What it leaves open |
|---|---|---|---|
| Quick look | `verify_evidence.py` | the ZIP, rerun tables and selected analytical constants | everything that levels 1 to 3 add |
| 1. Record audit | `verify.py` | file identity, coverage, counts, exact budgets, stored group scores, one direct bound | nearly all upper endpoints are read from stored records |
| 2. Sample replay | selected rows, rules and rectangles | your build reproduces the selected endpoints | everything outside the sample |
| 3. Full replay | every row, rule and rectangle | all upper endpoints are computed again from the inputs | the mathematical reductions, and the match between code and paper |

Check the root SHA256SUMS file with `sha256sum -c SHA256SUMS` on Linux or `shasum -a 256 -c SHA256SUMS` on macOS. Then run the quick check from the repository root with Python 3.10 or later. It compares the archive with the supplied rerun tables and checks the numerical thresholds and selected constants.

```sh
python3 -B verify_evidence.py /path/to/selling-computation.zip
```

For level 1, use macOS or Linux and Python 3.10 or later.

```sh
unzip -q selling-computation.zip
cd L-Selling-R39
python3 -B verify.py --manifest-only
python3 -B verify.py
```

The command with `--manifest-only` only compares files. The last command ends with

```text
PASS R39 records and local analytic certificate. No complete integration replay.
```

Keep the extracted `L-Selling-R39/` unchanged. The checker rejects any change. Levels 2 and 3 need x86-64 Linux with AVX-512. The sample took about 90 seconds on one core and the full replay about 21 minutes on four. See [REPRODUCIBILITY.md](REPRODUCIBILITY.md).

## Result of the rerun

Both upper-bound computations were run again from their inputs with unchanged numerical source, on another machine and with another compiler release.

| Check | Completed | Largest or tightest value | Limit |
|---|---|---|---|
| I-U | 101,536 of 101,536 rows, 2,741,448 group scores | largest upper endpoint 1.5799696203973146, row 43079, group index 14 | 1.57997 |
| I-U coverage | 6,109 trees, 96,334 distinct rows | structural test passed | |
| G-U | 57 rules, 46,120,266 vertex terms, 2,973,861 rule-rectangle pairs | smallest joint margin 8.6596 × 10⁻⁹, rule 50 | 2.3395 |

All 101,536 row endpoints and all 57 vertex endpoints agree with the archived values. The rerun also reproduced all 2,741,448 individual group scores. The fingerprint of the 2,973,861 final item records matches the archive, including rectangle and rule IDs, binary64 values, method codes and refinement levels. See the [per-rule results](evidence/general/budget.csv) and [comparison procedure](REPRODUCIBILITY.md#15-comparing-the-complete-output-records).

The rerun machine lacked the library `mpmath`, so the item calculation was run without one diagnostic step. The original programs for that step and for a second diagnostic were run separately afterwards with `mpmath` 1.3.0, and both passed. The rerun used a compatibility header for the GMP limb type. No full integration was repeated for the diagnostics. Diagnostics test samples and do not prove a bound.

A rerun of the same source does not detect an error shared by both runs, such as a wrong reduction or a wrongly coded formula.

## How to read the results

- **A bound is not a ranking.** The programs return upper endpoints. Row 43079 and rule 50 are extreme among *recorded endpoints*. This does not locate the largest true value or show that it is unique.
- **Two thresholds appear in I-U.** The C++ drivers use 1.58 as a preliminary filter. The claim uses 1.57997, tested on exact binary fractions.
- **Counts are not independent trials.** They describe coverage and arithmetic work.
- **The words "draft L2" in one input file** are an old internal work label. They are not a verification grade. Section 2 of the guide explains why the file is left unchanged.

## Building the paper

The distributed PDF was built from `paper/main.typ` with the Python package `typst` 0.15.2 and its embedded fonts. From the repository root, use the following command in an environment with that package installed.

```sh
python3 -c "import typst; typst.compile('paper/main.typ', output='paper/rebuilt.pdf', timestamp=1798329600)"
```

## Terms

No licence has been chosen for the text, code or data, and this file grants none. This repository makes no claim of priority.
