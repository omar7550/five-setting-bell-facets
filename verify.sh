#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"
export PYTHONPATH="$PWD/src${PYTHONPATH:+:$PYTHONPATH}"

TMPDIR_VER="$(mktemp -d)"
trap 'rm -rf "$TMPDIR_VER"' EXIT

echo "[1/4] Verifying Table 2 (2,5,3,2) facet transcription, affine ranks, and Cope-Colbeck equivalences..."
python3 scripts/oqp1_t0_verify_facets.py > /dev/null

echo "[2/4] Re-verifying all rational strategies, SOS Gram certificates, and the 5-setting / 4-local construction..."
python3 scripts/oqp1_certify.py --out-dir "$TMPDIR_VER" > /dev/null
python3 - "$TMPDIR_VER" << 'PY'
import json, sys
from pathlib import Path

tmp = Path(sys.argv[1])
def strip_sec(o):
    if isinstance(o, dict):
        return {k: strip_sec(v) for k, v in o.items() if k != "seconds"}
    if isinstance(o, list):
        return [strip_sec(v) for v in o]
    return o

for name in ("t1_results.json", "t2_results.json"):
    ref = strip_sec(json.loads((Path("data/oqp1_facets") / name).read_text()))
    got = strip_sec(json.loads((tmp / name).read_text()))
    assert ref == got, f"Mismatch in {name}"
print("[OK] Phase 1 exact rational certificates and T2 construction match committed results.")
PY

echo "[3/4] Re-verifying exact Q(sqrt(2)) quantum minima and class 3/5 post-processing equivalence..."
python3 scripts/oqp1_exact_certify.py --out-dir "$TMPDIR_VER" > /dev/null
python3 - "$TMPDIR_VER" << 'PY'
import json, sys
from pathlib import Path

tmp = Path(sys.argv[1])
ref = json.loads(Path("data/oqp1_exact/exact_results.json").read_text())
got = json.loads((tmp / "exact_results.json").read_text())
assert ref == got, "Mismatch in exact_results.json"
print("[OK] Phase 2 exact Q(sqrt(2)) minima and class 3/5 equivalence match committed results.")
PY

if python3 -c "import pytest" >/dev/null 2>&1; then
  echo "[4/4] Running pytest suite..."
  python3 -m pytest -q tests/
else
  echo "[4/4] pytest not installed in active python3; core zero-dependency verification above already passed."
fi
