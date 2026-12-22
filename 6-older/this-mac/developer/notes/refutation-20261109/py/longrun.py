"""Do the waves that had not ended by 150 windows in sweep-1 ever end? Replays up to 150 of them for 1,500 windows
and records when the ring goes dark, and the firing rate over the last 100 windows. Agent-written 2026-11-09.
Runs the law as it stood before Billy's rulings of 18:08 CST (sweep.build and sweep.clock, law="record"), as
longrun-1 did."""
import json
from multiprocessing import Pool
from sweep import build, clock, episode, dark

def job(r):
    c = r["const"]; seed = r["seed"]
    f = build(c, seed)
    clk = clock(f, c, seed)
    rows, t = episode(f, clk, 0, 1500)
    last = rows[-100:]
    return dict(idx=r["idx"], ended=dark(f, clk), windows=len(rows), moments=f.s,
                rate_last100=sum(sum(x[2]) for x in last) / len(last), beta=c["beta"], G=c["G"])

if __name__ == "__main__":
    R = [json.loads(l) for l in open("../runs/sweep-1.jsonl")]
    pick = [r for r in R if r["ep1"]["reach"] == 4 and not r["ended1"]][:150]
    with Pool(6) as p, open("../runs/longrun-1.jsonl", "w") as fh:
        for rec in p.imap_unordered(job, pick):
            fh.write(json.dumps(rec) + "\n")
