"""Intel Berkeley lab motes, untouched 4-day window 2004-03-19 .. 2004-03-22 -> 10-minute temperature grid.

Source: http://db.csail.mit.edu/labdata/labdata.html (same files as lab/intel_sensor_outage, whose window
ended 2004-03-18 23:50, so these four days were never fitted or scored).
  data.txt.gz    sha256 d99288c8f406ca6604d359ceaa0d8adfffa79e7095061a1e27dc4399f48c7225
  mote_locs.txt  sha256 3865c0263110c24c40e3377690cecaa552e0575cf56cdb9f5f8bd17130b6bf04
Run:  .venv/bin/python lab/intel_port_forecast/prepare.py /tmp/intel_lab_raw lab/intel_port_forecast/grid.npz

Cleaning (declared before any model was run): readings with temperature outside [5, 45] C or voltage
below 2.3 V are dropped; each mote's 10-minute bin is the median of its remaining readings; a bin with no
reading is NaN (never zero). Window: 576 bins from 2004-03-19 00:00 (timestamps as logged).
Mote set (fixed for all folds, chosen from train + validation availability only): a mote with a location
is kept iff it has a reading in at least half of the Day 0-1 bins and at least half of the Day 2 bins.
Dying-mote rule (Will, 2026-11-22, added after dev showed motes 24/37/51 drifting up to 64 C as their voltage
sagged while still passing the rules above): after mote selection, any bin more than 8 C from the median of
all kept motes in that same bin is set to NaN. It uses only same-bin readings and applies to every fold.
Test (Day 3) values are written to the grid but are not read or summarized here.
"""
from __future__ import annotations

import datetime as dt
import gzip
import hashlib
import sys
from pathlib import Path

import numpy as np

BIN_S = 600
T0 = int(dt.datetime(2004, 3, 19, tzinfo=dt.timezone.utc).timestamp())
N_BINS = 576
TRAIN, VAL = slice(0, 288), slice(288, 432)
OUTLIER_C = 8.0
SHA = {"data.txt.gz": "d99288c8f406ca6604d359ceaa0d8adfffa79e7095061a1e27dc4399f48c7225",
       "mote_locs.txt": "3865c0263110c24c40e3377690cecaa552e0575cf56cdb9f5f8bd17130b6bf04"}


def main(raw_dir: str, out: str) -> None:
    raw = Path(raw_dir)
    for name, digest in SHA.items():
        got = hashlib.sha256((raw / name).read_bytes()).hexdigest()
        if got != digest:
            raise SystemExit(f"{name}: sha256 {got} != {digest}")
    locs = {}
    for line in (raw / "mote_locs.txt").read_text().split("\n"):
        p = line.split()
        if len(p) == 3:
            locs[int(p[0])] = (float(p[1]), float(p[2]))
    acc = {}
    with gzip.open(raw / "data.txt.gz", "rt") as f:
        for line in f:
            p = line.split()
            if len(p) < 8:
                continue
            try:
                t = dt.datetime.strptime(p[0] + " " + p[1][:8], "%Y-%m-%d %H:%M:%S")
                mote, temp, volt = int(p[3]), float(p[4]), float(p[7])
            except ValueError:
                continue
            k = (int(t.replace(tzinfo=dt.timezone.utc).timestamp()) - T0) // BIN_S
            if mote not in locs or not 0 <= k < N_BINS or not 5.0 <= temp <= 45.0 or volt < 2.3:
                continue
            acc.setdefault((mote, k), []).append(temp)
    all_motes = sorted({m for m, _ in acc})
    full = np.full((N_BINS, len(all_motes)), np.nan)
    col = {m: j for j, m in enumerate(all_motes)}
    for (m, k), v in acc.items():
        full[k, col[m]] = float(np.median(v))
    keep = [j for j in range(len(all_motes))
            if np.isfinite(full[TRAIN, j]).mean() >= 0.5 and np.isfinite(full[VAL, j]).mean() >= 0.5]
    grid = full[:, keep]
    med = np.nanmedian(np.where(np.isfinite(grid), grid, np.nan), axis=1)
    out_mask = np.abs(grid - med[:, None]) > OUTLIER_C
    n_dev_out = int(out_mask[:VAL.stop].sum())
    grid[out_mask] = np.nan
    motes = np.array([all_motes[j] for j in keep])
    xy = np.array([locs[m] for m in motes])
    np.savez_compressed(out, temp=grid, xy=xy, motes=motes, t0=T0, bin_s=BIN_S)
    print(f"{len(all_motes)} motes with readings; kept {len(motes)}; outlier bins blanked in train+val "
          f"{n_dev_out}; observed fraction "
          f"train {np.isfinite(grid[TRAIN]).mean():.3f}, val {np.isfinite(grid[VAL]).mean():.3f} -> {out}")


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
