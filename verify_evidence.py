"""Check the two upper endpoints from stored records. Python 3.10+, standard library.
Usage: python3 -B verify_evidence.py /path/to/selling-computation.zip
No numerical integration, external programs, or extraction of the input ZIP.
"""
import csv
import gzip
import hashlib
import io
import json
import math
import sys
import zipfile
from fractions import Fraction as F
from pathlib import Path

ARCHIVE = "a16eff39ee9d7067dbe00f8f07e4ebbc96b76e55704d0c0661a8aa84d47bd959"
PREFIX = "L-Selling-R39/archive/L-Selling-R37/L-Selling-R36/computation/"
BASE = Path(__file__).resolve().parent


def need(condition, reason):
    if not condition:
        raise ValueError(reason)


def sha(path):
    h = hashlib.sha256()
    with path.open("rb") as f:
        for block in iter(lambda: f.read(1 << 20), b""):
            h.update(block)
    return h.hexdigest()


def rows(z, name):
    with z.open(PREFIX + name) as f:
        yield from csv.DictReader(io.TextIOWrapper(f, encoding="utf-8", newline=""))


def keyed(data, field="rule"):
    out = {}
    for row in data:
        k = int(row[field])
        need(k not in out, ("duplicate", k))
        out[k] = row
    return out


def binary(s):
    x = float(s)
    need(math.isfinite(x), "nonfinite record")
    return F.from_float(x)


def identical(z):
    target = F("1.57997")
    best, used, count = F(-1), 0, 0
    for i, r in enumerate(rows(z, "iid/results.csv"), 1):
        value, group = binary(r["bound"]), int(r["group"])
        need(int(r["id"]) == i and r["state"] == "OK", ("row", i))
        need(r["used_for_cover"] in ("0", "1"), ("flag", i))
        need(1 <= value <= target and 0 <= group <= 26, ("score", i))
        if value > best:
            best, where = value, (i, group)
        count, used = i, used + int(r["used_for_cover"])
    need((count, used) == (101536, 96334), "row counts")
    need(best == F(3557775296839025, 2251799813685248) and where == (43079, 14), "peak record")
    print(f"I-U  {count:,} stored rows, {used:,} in cover. Peak at row {where[0]}, group {where[1]}.")
    print(f"     Exact peak {best}. Margin to 1.57997 = {float(target - best):.10g}.")


def floor(x, denominator):
    return F(x * denominator // 1, denominator)


def amplitude(box):
    # Rounding convention of the certificate. Bound exp(alpha) by a positive tail.
    _, h, x, _ = map(F, box)
    grid = map(F, ".1251 .1408 .1486 .1564 .1642 .1720 .1876 .2501 .5001 1".split())
    m = next(p for p in grid if p >= min(1, h + F(".00008")))
    if m > F(".1876"):
        return F(4)
    n = max(F(0), x - F(".002"))
    alpha = floor(max(0, min(F(".32"), (n - m) * (1 - m) / (F("3.88") * (1 - n)))), 25)
    e = sum(alpha ** j / math.factorial(j) for j in range(25))
    e += alpha ** 25 / (math.factorial(24) * (25 - alpha))
    return floor(4 / e, 10**6)


def general(z):
    cert = json.loads(z.read(PREFIX + "inputs/general-upper/cert23395/out/cert.json"))
    need(len(cert["boxes"]) == 64 and F(cert["limit"]) == F("2.3395"), "certificate")
    a = {i: amplitude(r["box"]) for i, r in enumerate(cert["boxes"]) if r["rho"] is not None}
    need(len(a) == 57 and min(a.values()) > 0 and max(a.values()) == 4, "amplitude")
    need(sum(x == 4 for x in a.values()) == 18, "amplitude ties")
    # For z>=40, (1+z) exp(-z) decreases. Use a rational lower bound on exp(40).
    exp40 = sum(F(40 ** j, math.factorial(j)) for j in range(160))
    need(41 * max(a.values()) / exp40 < min(F("7.1e-16"), F(float("7.1e-16"))), "tail cap")
    vertex = keyed(rows(z, "vertex/summary.csv"))
    item = keyed(rows(z, "products/maximum.csv"))
    budget = keyed(rows(z, "budget.csv"))
    need(a.keys() == vertex.keys() == item.keys() == budget.keys(), "active sets")
    nv = nr = 0
    slack = {}
    for i in a:
        v, d, b = vertex[i], item[i], budget[i]
        nv += int(v["total"])
        nr += int(d["count"])
        need(int(v["total"]) == sum(int(v[k]) for k in ("single", "pair", "triple")), ("support", i))
        need(int(d["count"]) == 52173 and 0 <= int(d["leaf"]) < 52173, ("item count", i))
        x, y = binary(v["upper"]), binary(d["upper"])
        need(x == binary(b["vertex_upper"]) and y == binary(b["fee_upper"]), ("inputs", i))
        need(int(d["leaf"]) == int(b["fee_leaf"]), ("location", i))
        exact = x + max(F(0), y)
        need(exact == F(int(b["joint_num"]), int(b["joint_den"])), ("sum", i))
        slack[i] = F("2.3395") - exact
        need(slack[i] >= 0 and y <= F("1e-7") and x <= F("2.3394999"), ("budget", i))
    need((nv, nr) == (46120266, 2973861) and min(slack, key=slack.get) == 50, "totals")
    print(f"G-U  {len(a)} active rules. Sum of counts: {nv:,} vertices and {nr:,} pairs.")
    print(f"     Smallest recorded margin to 2.3395 = {float(min(slack.values())):.10g}, rule 50.")
    print("     A <= 4 on this input. All 18 ties and the z >= 40 tail allowance checked.")



def uniform_constants():
    # Compare exact rational bounds against the actual binary64 literals.
    def exp_lower(x, n):
        return sum(F(x**j, math.factorial(j)) for j in range(n + 1))

    # Piecewise Taylor/series allowances. The tests concern the displayed
    # remainder inequalities, not the correctness of a compiler or of MPFR.
    for p, d in [(F(0.0001), 3), (F(0.01), 7)]:
        need(p**(d + 1) / ((d + 2) * (1 - p)) < F(2.1e-17), ("avgD", d))
    need(F(1, (2**14) * math.factorial(15)) < F(5e-17), "avgA")
    need(F(1, (256**9) * 9) < F(3e-23), "E1 anchor remainder")
    e40 = exp_lower(40, 159)
    need(1 / e40 < F(4.3e-18) and 1 / (40 * e40) < F(1.1e-19), "exponential tail")
    need(1 / (42 * exp_lower(42, 159)) < F("1e-18"), "E1 at 42")
    need(exp_lower(60, 5) / exp_lower(60, 159) < F(1e-19), "weighted tail")
    need(164 / e40 < F(7.1e-16), "valid cap at four")
    # A=4.1 is an unsafe replacement even though some other estimates allow it.
    e40_upper = e40 + F(40**160, math.factorial(160)) / (1 - F(40, 161))
    need(F("4.1") * 41 / e40_upper > F(7.1e-16), "negative control for the cap")
    need(1 + F(1, 111) < F(1.02), "degree 13 exponential")
    r = F(".251")
    need(1 + F(29, 31) * r**2 / (1 - r**2) < F(16, 15), "atanh tail")
    # Positive parts of the second derivative at 3+sqrt(3) and 6, for A<=4.
    lo, hi = F("1.73205"), F("1.73206")
    need(lo*lo < 3 < hi*hi, "sqrt(3)")
    need(4 * (3+hi)**2 * hi / exp_lower(3+lo, 50) < F("1.5"), "curvature t")
    need(4 * 6**4 * 3 / exp_lower(6, 60) < 40, "curvature v")
    print("     Series and curvature checks passed. Control A=4.1 exceeds the tail allowance.")



def compare_evidence(z, folder):
    """Compare the replay tables with the archive. Ignore machine-dependent log hashes."""
    groups = 0
    with gzip.open(folder / "identical/endpoints.csv.gz", "rt", newline="") as f:
        records = zip(rows(z, "iid/results.csv"), rows(z, "iid/index.csv"),
                      csv.DictReader(f), strict=True)
        for i, (old, index, new) in enumerate(records, 1):
            n = int(new["groups"])
            need(i == int(old["id"]) == int(new["row"]) == int(index["id"]), ("id", i))
            need(n == int(index["groups"]) and n in (15, 27), ("groups", i))
            need(int(new["refined"]) == int(old["fine"]), ("level", i))
            need(int(new["group"]) == int(old["group"]) in range(n), ("winner", i))
            need(binary(old["bound"]) == binary(new["upper"]), ("endpoint", i))
            groups += n
    need(groups == 2741448, "group count")
    for source, target in (("budget.csv", "budget.csv"), ("products/maximum.csv", "item-maximum.csv")):
        need(z.read(PREFIX + source) == (folder / "general" / target).read_bytes(), target)
    with (folder / "general/vertex-summary.csv").open(newline="") as f:
        fresh = keyed(csv.DictReader(f))
    old = keyed(rows(z, "vertex/summary.csv"))
    need(fresh.keys() == old.keys(), "vertex IDs")
    for k, row in fresh.items():
        for name in ("single", "pair", "triple", "total", "upper", "hits m=8,16,..."):
            need(row[name] == old[k][name], ("vertex replay", k, name))
    print("     Replay tables agree with the archive for 101,536 rows and 57 rules.")


def main(path):
    need(sha(path) == ARCHIVE, "wrong ZIP or incomplete download")
    with zipfile.ZipFile(path) as z:
        need(len(z.namelist()) == len(set(z.namelist())) == 2527, "ZIP entries")
        identical(z)
        general(z)
        compare_evidence(z, BASE / "evidence")
        uniform_constants()
    print("PASS for the recorded comparisons. See REPRODUCIBILITY.md for the full replay.")


if __name__ == "__main__":
    main(Path(sys.argv[1]) if len(sys.argv) > 1 else BASE / "selling-computation.zip")

