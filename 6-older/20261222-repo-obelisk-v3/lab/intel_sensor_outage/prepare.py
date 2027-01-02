"""Intel Berkeley Research Lab 54-mote data -> 10-minute temperature grid (kept outside git).

Source: http://db.csail.mit.edu/labdata/labdata.html (files served over https).
  data.txt.gz    sha256 d99288c8f406ca6604d359ceaa0d8adfffa79e7095061a1e27dc4399f48c7225
  mote_locs.txt  sha256 3865c0263110c24c40e3377690cecaa552e0575cf56cdb9f5f8bd17130b6bf04
Run:  .venv/bin/python lab/intel_sensor_outage/prepare.py /tmp/intel_lab_raw /tmp/intel_lab_work/grid.npz

Cleaning (declared before any model was run): readings with temperature outside [5, 45] C or
voltage below 2.3 V are dropped; each mote's 10-minute bin is the median of its remaining readings;
a bin with no reading is missing (NaN). Window: 2004-02-28 00:00 through 2004-03-18 23:50 (days 0-19,
timestamps as logged). Motes without a location or without any reading are dropped.
"""
from __future__ import annotations

import datetime as dt
import gzip
import hashlib
import sys
from pathlib import Path

import numpy as np

BIN_S = 600
T0 = int(dt.datetime(2004, 2, 28, tzinfo=dt.timezone.utc).timestamp())
N_DAYS = 20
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
    n_bins = N_DAYS * 86400 // BIN_S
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
            if mote not in locs or not 0 <= k < n_bins or not 5.0 <= temp <= 45.0 or volt < 2.3:
                continue
            acc.setdefault((mote, k), []).append(temp)
    motes = sorted({m for m, _ in acc})
    grid = np.full((n_bins, len(motes)), np.nan)
    col = {m: j for j, m in enumerate(motes)}
    for (m, k), v in acc.items():
        grid[k, col[m]] = float(np.median(v))
    xy = np.array([locs[m] for m in motes])
    np.savez(out, temp=grid, xy=xy, motes=np.array(motes), t0=T0, bin_s=BIN_S)
    print(f"{len(motes)} motes, {n_bins} bins, observed fraction {np.isfinite(grid).mean():.3f} -> {out}")


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
