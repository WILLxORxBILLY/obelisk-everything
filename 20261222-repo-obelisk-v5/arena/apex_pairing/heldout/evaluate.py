"""Conditional on decision 1. Calibrate, predict with opaque IDs, then join labels."""
import argparse
import json
from pathlib import Path
import sys

import numpy as np

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
from replay import contrasts, fit, sector
from score import read_directory, synthesize

REG = json.loads((HERE/"registration.json").read_text())
AREAS = ("equal", "integrated")
SIDES = ("E", "I")
ANGLES = np.array([40.,45.,50.])


def fit_pair(x, lower, upper, side):
    model = np.asarray(REG["powers"][side])
    f, g = fit(x, upper, model), fit(x, lower, model)
    delta = float(np.max(abs((upper-lower)/upper)))
    lead_error = float(np.sum(abs(np.asarray(f["first_weight"])*(upper-lower)/abs(upper))))
    valid = (not (f["boundary"] or g["boundary"]) and delta <= REG["max_truncation_change"]
             and abs(f["leading"]) > lead_error and np.sign(f["leading"]) == np.sign(g["leading"]))
    return {"fit":float(f["power"]), "fit_at_9":float(g["power"]), "variation":delta,
            "valid":bool(valid), "fit_rms":float(f["rms"])}


def calibration(directory):
    data = read_directory(directory)
    for area in AREAS:
        for angle in ANGLES:
            for j,side in enumerate(SIDES):
                p = "cone",angle,side,REG["mesh"]
                x = (np.asarray(data[(*p,"equal",0)]["k"])+.5)/REG["mesh"]
                low, high = [synthesize(data,p,area,m)[:,2] for m in REG["orders"]]
                report = fit_pair(x,low,high,side)
                expected = REG["anchors"][area][str(int(angle))][j]
                assert abs(report["fit"]-expected)<1e-10, (area,angle,side,report)
    print("All 12 registration anchors regenerate from the archived training records.")


def simulate(angle, side, specimen):
    n = REG["mesh"]
    rows = []
    for m in range(REG["orders"][-1]+1):
        for area in (AREAS if m else ("equal",)):
            row = sector(n,"cone",angle,side,area,m)
            del row["angle"]
            row["specimen"] = specimen
            rows.append(row)
            print(json.dumps(row),flush=True)
            print(specimen,side,area,m,file=sys.stderr,flush=True)


def opaque(directory):
    groups = {}
    for p in sorted(directory.glob("*.jsonl")):
        for line in p.read_text().splitlines():
            r = json.loads(line)
            assert "angle" not in r
            key = r["specimen"],r["side"],r["area"],r["m"]
            assert key not in groups
            groups[key] = r
    specimens = sorted({r[0] for r in groups})
    assert len(specimens)==2
    assert len(groups)==2*len(SIDES)*(1+len(AREAS)*REG["orders"][-1])
    for specimen in specimens:
        for area in AREAS:
            row = {"specimen":specimen,"area":area}
            for side in SIDES:
                base = groups[specimen,side,"equal",0]
                x = (np.asarray(base["k"])+.5)/REG["mesh"]
                totals = []
                for cutoff in REG["orders"]:
                    probe = np.array(base["probe"])
                    pairs = np.array(base["pairs"])
                    for m in range(1,cutoff+1):
                        r = groups[specimen,side,area,m]
                        assert r["k"]==base["k"]
                        probe += 2*np.asarray(r["probe"])
                        pairs += 2*np.asarray(r["pairs"])
                    totals.append(contrasts(probe,pairs)[:,2])
                row[side] = fit_pair(x,*totals,side)
            yield row


def predict(rows):
    for row in rows:
        anchors = np.array([REG["anchors"][row["area"]][str(int(a))] for a in ANGLES])
        observed = np.array([row[s]["fit"] for s in SIDES])
        answers = {}
        ranges = {}
        for i,s in enumerate(SIDES):
            order = np.argsort(anchors[:,i])
            answers[s] = float(np.interp(observed[i],anchors[order,i],ANGLES[order]))
            ranges[s] = bool(anchors[order[0],i]<observed[i]<anchors[order[-1],i])
        joints = []
        width = REG["fit_half_width"]
        for idx, lo in enumerate(anchors[:-1]):
            vector = (anchors[idx+1]-lo)/width
            w = float(np.clip(((observed-lo)/width @ vector)/(vector @ vector),0,1))
            point = lo+w*(anchors[idx+1]-lo)
            joints.append((float(np.linalg.norm((observed-point)/width)), float(ANGLES[idx]+w*5)))
        residual,answers["joint"] = min(joints)
        ranges["joint"] = bool(ANGLES[0]<answers["joint"]<ANGLES[-1])
        yield {**row,"prediction":answers,"inside_calibration":ranges,"projection_residual":residual}


def score(rows, labels):
    for row in rows:
        area, target = row["area"],labels[row["specimen"]]
        bands = REG["midpoint_bands"][area]
        correct, wrong = (np.asarray(bands[str(target)]),
                          np.asarray(next(v for k,v in bands.items() if float(k)!=target)))
        val = np.asarray([row[s]["fit"] for s in SIDES])
        def within(band):
            return (band[:,0]<=val)&(val<=band[:,1])
        inside, other = within(correct),within(wrong)
        gate = [row[s]["valid"] for s in SIDES]
        errors = {s: row["prediction"][s]-target for s in (*SIDES,"joint")}
        good = {s:row["inside_calibration"][s] and abs(e)<=REG["angle_error_limit"] for s,e in errors.items()}
        passes={s:bool(gate[i] and inside[i] and not other[i] and good[s]) for i,s in enumerate(SIDES)}
        passes["joint"]=bool(all(gate) and all(inside) and not all(other) and good["joint"])
        anchors = {float(a):np.asarray(v) for a,v in REG["anchors"][area].items()}
        rivals = {"slope-blind":(45., np.mean(list(anchors.values()), axis=0))}
        rivals.update({str(a):(a,v) for a,v in anchors.items()})
        rival_scores={}
        for name,(a,v) in rivals.items():
            coverage = abs(val-v)<=REG["fit_half_width"]
            rival_scores[name]=dict(angular_error=a-target,exterior=bool(coverage[0]),
                                    interior=bool(coverage[1]),joint=bool(all(coverage)))
        yield {**row,"target":target,"in_target_band":dict(zip(SIDES,map(bool,inside))),
               "angle_error":errors,"passes":passes,"rivals":rival_scores}


def main():
    p=argparse.ArgumentParser(description=__doc__)
    subs=p.add_subparsers(dest="command",required=True)
    subs.add_parser("calibrate").add_argument("directory",type=Path)
    run=subs.add_parser("simulate")
    run.add_argument("angle",type=float,choices=(42.5,47.5))
    run.add_argument("side", choices=SIDES)
    run.add_argument("specimen")
    subs.add_parser("predict").add_argument("directory",type=Path)
    scored=subs.add_parser("score")
    scored.add_argument("predictions",type=Path)
    scored.add_argument("labels",type=Path)
    opts=p.parse_args()
    if opts.command=="calibrate":
        calibration(opts.directory)
    elif opts.command=="simulate":
        simulate(opts.angle,opts.side,opts.specimen)
    elif opts.command=="predict":
        print(json.dumps(list(predict(opaque(opts.directory))),indent=2))
    else:
        print(json.dumps(list(score(json.loads(opts.predictions.read_text()),
                                    json.loads(opts.labels.read_text()))),indent=2))


if __name__=="__main__":
    main()
