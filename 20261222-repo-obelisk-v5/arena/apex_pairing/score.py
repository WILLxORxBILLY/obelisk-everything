"""Score the frozen two-power fit and refinement/truncation gates."""
import argparse
import csv
import itertools
import json
from pathlib import Path
import sys

import numpy as np

from replay import POWERS, contrasts, fit

NAMES = ("I", "II", "I-II")
SIZES = (512, 1024, 2048)


def read_directory(directory):
    rows = {}
    for path in sorted(directory.glob("*.jsonl")):
        for line in path.read_text().splitlines():
            row = json.loads(line)
            key = tuple(row[k] for k in ("kind","angle","side","n","area","m"))
            if key in rows:
                raise ValueError(f"duplicate row: {key}")
            rows[key] = row
    return rows


def synthesize(rows, prefix, area, maximum, exclude_probe_m=None):
    probe, pairs = 0., 0.
    for m in range(maximum+1):
        row = rows[(*prefix, area if m else "equal", m)]
        weight = 1 if m == 0 else 2
        if m != exclude_probe_m:
            probe += weight*np.array(row["probe"])
        pairs += weight*np.array(row["pairs"])
    return contrasts(probe,pairs)


def outputs(rows, cut=5, sizes=SIZES):
    for kind,angle,side in POWERS:
        areas = ("equal","integrated") if kind == "cone" else ("equal",)
        maximum = 0 if kind == "flat" else cut
        for n,area in itertools.product(sizes,areas):
            prefix = kind,angle,side,n
            x = (np.asarray(rows[(*prefix,"equal",0)]["k"])+.5)/n
            data = synthesize(rows,prefix,area,maximum)
            previous = synthesize(rows,prefix,area,max(maximum-1,0))
            yield kind,angle,side,n,area,x,data,previous
            if kind == "cone" and side == "E":
                other = kind,angle,"I",n
                both = data + synthesize(rows,other,area,cut)
                before = previous + synthesize(rows,other,area,cut-1)
                yield kind,angle,"both",n,area,x,both,before


def summarize(rows, cut=5, sizes=SIZES):
    for kind,angle,side,n,area,x,data,previous in outputs(rows,cut,sizes):
        exponents = POWERS[kind,angle,side if side != "both" else "E"]
        for i,name in enumerate(NAMES):
            y,last = data[:,i],previous[:,i]
            f,g = fit(x,y,exponents),fit(x,last,exponents)
            if f is None or g is None:
                yield dict(kind=kind,angle=angle,side=side,n=n,area=area,contrast=name,
                           expected=exponents[0],power=float("nan"),previous=float("nan"),
                           truncation_change=float("inf"),lead=0.,lead_shift=float("inf"),
                           signed_min=np.min(y),signed_max=np.max(y),rms=float("nan"),
                           stable=False,boundary=False)
                continue
            change = np.max(abs(y-last)/abs(y))
            uncertainty = np.sum(abs(np.asarray(f["first_weight"])*(y-last)/abs(y)))
            stable = (not (f["boundary"] or g["boundary"]) and change<.02
                      and abs(f["leading"])>uncertainty
                      and np.sign(f["leading"])==np.sign(g["leading"]))
            yield dict(kind=kind,angle=angle,side=side,n=n,area=area,contrast=name,
                       expected=exponents[0],power=f["power"],previous=g["power"],
                       truncation_change=change,lead=f["leading"],lead_shift=uncertainty,
                       signed_min=np.min(y),signed_max=np.max(y),rms=f["rms"],
                       stable=bool(stable),boundary=bool(f["boundary"]))


def comparisons(summary):
    table = {(r["kind"],r["angle"],r["side"],r["area"],r["n"]):r
             for r in summary if r["contrast"]=="I-II"}
    def bound(r):
        coarse = table[(r["kind"],r["angle"],r["side"],r["area"],1024)]
        return abs(r["power"]-coarse["power"])+abs(r["power"]-r["previous"])
    for side in ("E","I","both"):
        for area in ("equal","integrated"):
            anchor = table["cone",45,side,area,2048]
            controls = [table["cone",a,side,area,2048] for a in (40,50)]
            controls += [table["cyl",45,"E","equal",2048]]
            controls += [table["flat",45,s,"equal",2048] for s in ("E","I")]
            for rival in controls:
                difference = abs(anchor["power"]-rival["power"])
                tolerance = bound(anchor)+bound(rival)
                yield dict(side=side,area=area,rival=[rival[k] for k in ("kind","angle","side")],
                           difference=difference,tolerance=tolerance,
                           passes=bool(anchor["stable"] and rival["stable"] and difference>tolerance))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("directory", type=Path)
    parser.add_argument("--comparisons", action="store_true")
    parser.add_argument("--cut", type=int, default=5)
    parser.add_argument("--size", type=int, action="append")
    args = parser.parse_args()
    rows = list(summarize(read_directory(args.directory), args.cut, args.size or SIZES))
    if args.comparisons:
        print(json.dumps(list(comparisons(rows)),indent=2))
    else:
        writer = csv.DictWriter(sys.stdout,fieldnames=list(rows[0]))
        writer.writeheader()
        writer.writerows(rows)


if __name__ == "__main__":
    main()
