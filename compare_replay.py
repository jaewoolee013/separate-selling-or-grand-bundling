"""Rebuild the fingerprints of the final stored numerical results.

Run with a path to the extracted L-Selling-R39 folder. Optionally supply
--iid-dir and/or --product-dir to check outputs of a new replay. This script
reads only records and performs no integration. Verify archive integrity first.
"""
import argparse
import csv
import gzip
import hashlib
import json
import math
import struct
from collections import Counter
from pathlib import Path

IID_SHA = "12937708e9e869f46d6f992ad795002973656869947f65c3176ec76091c7b0dc"
ITEM_SHA = "45f8a88087c5b1ea84523d5818f504e20c49c6cf2029344cd636b24e22065566"


def need(ok, why):
    if not ok:
        raise ValueError(why)


def numerical_row(i, values, data):
    need(1 <= i <= 101536 and i not in data, ("row", i))
    need(len(values) in (15, 27) and all(map(math.isfinite, values)), ("groups", i))
    data[i] = struct.pack(">IB", i, len(values)) + struct.pack(f">{len(values)}d", *values)


def iid(folder, replay=False):
    data = {}
    if replay:
        for f in sorted(folder.glob("*.txt")):
            with f.open() as lines:
                for line in lines:
                    x = line.split()
                    need(x[2] == "OK", f.name)
                    numerical_row(int(Path(x[0]).stem), list(map(float, x[16:])), data)
    else:
        for f in sorted((folder / "credit").glob("*.jsonl")):
            with f.open() as lines:
                for line in lines:
                    x = json.loads(line)
                    need(x["state"] == "OK", f.name)
                    numerical_row(x["id"], x["all"], data)
        waiting = set()
        for stage in ("finished", "retried"):
            for f in sorted((folder / stage).glob("*.txt")):
                with f.open() as lines:
                    next(lines)
                    for line in lines:
                        x = line.split()
                        i = int(x[0])
                        if stage == "retried":
                            waiting.remove(i)
                        if x[3] == "OPEN":
                            need(stage == "finished" and i not in waiting, i)
                            waiting.add(i)
                            continue
                        need(x[3] == "OK", i)
                        numerical_row(i, list(map(float, x[17:])), data)
        need(not waiting, "incomplete retries")
    need(len(data) == 101536, "missing rows")
    h = hashlib.sha256()
    for i in sorted(data):
        h.update(data[i])
    n = sum((len(x) - 5) // 8 for x in data.values())
    print("I-U", "new" if replay else "archived", len(data), n, h.hexdigest())
    need(n == 2741448 and h.hexdigest() == IID_SHA, "group vector mismatch")


def items(folder, active, replay=False):
    h = hashlib.sha256()
    seen = bytearray(52173 * 64)
    stages = Counter()
    batches = ["pilot"] + [f"c{i:03}" for i in range(131)]
    files = set()
    for batch in batches:
        current = {}
        for s in range(9):
            path = folder / (("" if not s else f"r{s}") + batch + ".csv.gz")
            if s and not path.is_file():
                break
            files.add(path.name)
            with gzip.open(path, "rt") as f:
                for a, b, v, k in csv.reader(f):
                    n, r, value, code = int(a), int(b), float(v), int(k)
                    need(r in active and 0 <= n < 52173 and math.isfinite(value), (n, r))
                    need(code in range(8), "method")
                    previous = current.get((n, r))
                    if s:
                        need(previous and previous[0] > 1e-7 and previous[2] == s - 1, "retry")
                    else:
                        need(previous is None, "duplicate")
                    current[n, r] = value, code, s
        for (n, r), (value, code, s) in sorted(current.items()):
            need(value <= 1e-7 and not seen[64*n+r], ("duplicate or open", n, r))
            seen[64*n+r] = 1
            stages[s] += 1
            h.update(struct.pack("<IIdII", n, r, value, code, s))
    need(files == {p.name for p in folder.glob("*.csv.gz")}, "unexpected file")
    need(len(active) == 57 and sum(seen) == 2973861, "missing item checks")
    print("G-U", "new" if replay else "archived", sum(seen), dict(stages), h.hexdigest())
    need(h.hexdigest() == ITEM_SHA, "item output mismatch")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("root", type=Path)
    parser.add_argument("--iid-dir", type=Path)
    parser.add_argument("--product-dir", type=Path)
    args = parser.parse_args()
    base = args.root / "archive/L-Selling-R37/L-Selling-R36"
    with (base / "computation/budget.csv").open() as f:
        active = {int(r["rule"]) for r in csv.DictReader(f)}
    iid(base / "evidence/iid")
    items(base / "evidence/products/result", active)
    if args.iid_dir:
        iid(args.iid_dir, True)
    if args.product_dir:
        items(args.product_dir, active, True)
    print("PASS normalized output fingerprints. Rounding or platform differences require separate review.")

