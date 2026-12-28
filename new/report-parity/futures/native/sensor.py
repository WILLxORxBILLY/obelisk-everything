"""Verify the four routes to 01 on both signs in two concrete tables."""
from importlib.util import module_from_spec, spec_from_file_location
from itertools import combinations
from pathlib import Path
from tempfile import TemporaryDirectory
import json

HERE = Path(__file__).resolve().parent
PRIOR = HERE.parents[1]/"six"/"native"
MAKERS = HERE.parents[1]/"makers"/"native"
spec = spec_from_file_location("signed",PRIOR/"replay_signed.py")
signed = module_from_spec(spec)
spec.loader.exec_module(signed)
common = signed.common
common.HERE = HERE
check, mul, minus, one = common.check,signed.mul,signed.MINUS,signed.ORIGIN


def routes(run,data):
    (run.work/"Volume.obl").write_bytes((MAKERS/"Volume.obl").read_bytes())
    raw,_ = run.run(run.binary,"run","Volume.obl")
    check(raw==(MAKERS/"Volume.json").read_bytes(),"Volume receipt")
    source = json.loads(raw)["payload"]["result"]["values"]
    edges = {f"{i}{j}":signed.unpack(source[f"e{i}{j}"]) for i,j in combinations(range(6),2)}
    labels = {w[:2]:e for e,w in edges.items()}
    check(len(labels)==15,"gap masks")
    words = {k:signed.unpack(v) for k,v in data.items() if isinstance(v,dict) and v["kind"]=="word"}
    check(all(words["e"+e]==edges[e] for e in ("01","02","03","04","12","13","14")),"orientations")
    for edit in (False,True):
        readings = []
        for i,e in enumerate(("01","12","13","14")):
            bits = []
            for sign in (0,1):
                w = mul(minus,edges[e]) if sign else edges[e]
                check(words[("n" if sign else "e")+e]==w,"initial state")
                for j,actor in enumerate(("02","03","04")[:i],1):
                    label = labels[w[:2]]
                    check(label!="01","early arrival")
                    c = edges[actor]
                    p,q = mul(w,c),mul(c,w)
                    active = p!=q
                    check(active==(j==i),"silent prefix")
                    check(words["q"+e+actor[-1]]==(minus if active else one),"order test")
                    if active:
                        w = q if edit and {label,actor}=={"02","12"} else p
                check(labels[w[:2]]=="01","destination")
                if not edit:
                    if i:
                        check(words[("m" if sign else "p")+str(i)]==w,"full word")
                    check(data["minusRead" if sign else "plusRead"][i]==w[2],"observed sign")
                bits.append(w[2])
            expected = int(edit and i==1)
            check(bits==[expected,1-expected],"distinguishable pair")
            readings.append("".join(map(str,bits)))
        print("Distance" if edit else "Volume","arrival bits (+ then -) from 01, 12, 13, 14:",*readings)


if __name__=="__main__":
    parser = common.parser()
    parser.description = __doc__
    args = parser.parse_args()
    with TemporaryDirectory() as tmp:
        run = common.Replay(args,tmp)
        routes(run,run.native("Sensor"))
    print("PASS")
