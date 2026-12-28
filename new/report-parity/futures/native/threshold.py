"""Replay Threshold.obl with the six-point runner, then check every
signed crossing in the specified modified Volume table.
"""
from collections import Counter
from importlib.util import module_from_spec, spec_from_file_location
from itertools import combinations,product
import json
from pathlib import Path
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
PRIOR = HERE.parents[1]/"six"/"native"
MAKERS = HERE.parents[1]/"makers"/"native"
spec = spec_from_file_location("signed",PRIOR/"replay_signed.py")
signed = module_from_spec(spec)
spec.loader.exec_module(signed)
common = signed.common
common.HERE = HERE
check, mul, minus, one = common.check,signed.mul,signed.MINUS,signed.ORIGIN


def check_table(run,data):
    (run.work/"Volume.obl").write_bytes((MAKERS/"Volume.obl").read_bytes())
    raw,_ = run.run(run.binary,"run","Volume.obl")
    check(raw==(MAKERS/"Volume.json").read_bytes(),"Volume receipt")
    src = json.loads(raw)["payload"]["result"]["values"]
    edges = {f"{i}{j}":signed.unpack(src[f"e{i}{j}"]) for i,j in combinations(range(6),2)}
    bank = list(edges.values())+[mul(minus,w) for w in edges.values()]
    labels = {w[:2]:e for e,w in edges.items()}
    check(len(labels)==15 and len(set(bank))==30,"edge words")
    def label(w):
        return labels[w[:2]]

    # The output predicate uses the whole three-wire mask. The four-bit
    # projection below is only for checking the independent profile view.
    original,changed = {},{}
    for x,c in product(bank,repeat=2):
        p = mul(x,c)
        active = p!=mul(c,x)
        check(active==(len(set(label(x))&set(label(c)))==1),"activity")
        original[x,c] = p if active else x
        changed[x,c] = mul(minus,p) if active and label(p)=="01" else original[x,c]
    for c in bank:
        check({changed[x,c] for x in bank}==set(bank),"permutation")
    check(sum(original[k]!=v for k,v in changed.items())==32,"eight unsigned products")

    def crossed(table,x,y,a):
        return table[table[x,y],a],table[table[x,a],table[y,a]]

    masks = [int("".join(map(str,bits)),2)
             for bits in zip(*(data[k] for k in ("x1","x2","z1","z2")),strict=True)]
    check(masks==[(x>>1)*4+(z>>1) for x,z,s in edges.values()],"first two wires")
    check(sorted(masks)==list(range(1,16)),"nonzero masks")
    exposed = {e for e in edges if len(set(e)&set("01"))==1}
    check(data["exposed"]==[int(e in exposed) for e in edges],"comparison with 01")
    def watch(w):
        return 0 if label(w) in exposed else w[2]

    failures = Counter()
    for x,y,a in product(bank,repeat=3):
        base_left,base_right = crossed(original,x,y,a)
        check(base_left==base_right,"Volume crossing")
        left,right = crossed(changed,x,y,a)
        check(label(left)==label(right)==label(base_left),"output gap")
        check(watch(left)==watch(right),"immediate view")
        if left!=right:
            failures[label(left)] += 1
            # The third edge of the triangle sends this pair into 01.
            c = edges["".join(sorted(set(label(left))^set("01")))]
            u,v = changed[left,c],changed[right,c]
            check(label(u)==label(v)=="01" and watch(u)!=watch(v),"next view")
    check(failures=={e:160 for e in exposed},"discrepancy counts")
    check(data["fails"]==[int(failures[e]>0) for e in edges],"existential column")
    print("27,000 signed triples. Original Volume agrees throughout.")
    print("Reversed eight ordered active products (32 signed input pairs) with output 01.")
    print("Discrepancies in edge order 01,02,...,45:",[failures[e] for e in edges])
    print("All 1,280 discrepancies are hidden and each reaches 01 in one tailored turn.")

    x,y,a = edges["02"],edges["03"],edges["12"]
    left,right = crossed(changed,x,y,a)
    expected = {f"e{e}":edges[e] for e in ("01","02","03","12","13")}
    expected.update(quiet=one,baseXA=original[x,a],changedXA=changed[x,a],
                    baseRight=crossed(original,x,y,a)[1],left=left,right=right,
                    baseRatio=one,ratio=minus,leftRef=one,rightRef=minus,
                    laterL=changed[left,y],laterR=changed[right,y],
                    laterLRef=minus,laterRRef=one,twiceARef=minus,twiceBRef=one)
    for k,c in [("A",edges["01"]),("B",x)]:
        expected["twice"+k] = changed[changed[a,c],c]
    words = {k:signed.unpack(v) for k,v in data.items() if isinstance(v,dict) and v["kind"]=="word"}
    check(words==expected,"native routed words")
    check(left==edges["13"] and right==mul(minus,left),"sample crossing")
    check(changed[left,y]==mul(minus,edges["01"]) and changed[right,y]==edges["01"],"sample turn")
    print("02,03,12 give +13 and -13. Continuing by 03 gives -01 and +01.")
    counts = {e:sum(changed[changed[w,c],c]!=w for w in bank) for e,c in edges.items()}
    check(all(counts[e]==(12 if e in exposed else 16) for e in edges),"turn squares")
    print("Numbers moved by the squared turns of 01 and 02:",counts["01"],counts["02"])


if __name__=="__main__":
    parser = common.parser()
    parser.description = __doc__
    args = parser.parse_args()
    with TemporaryDirectory() as tmp:
        run = common.Replay(args,tmp)
        check_table(run,run.native("Threshold"))
    print("PASS")
