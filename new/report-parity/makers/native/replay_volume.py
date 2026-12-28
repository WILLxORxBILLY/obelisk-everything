"""Replay Volume.obl using the SixGaps runner. Independently check all words
as signed permutations of the eight real computational basis vectors.

Run python3 -IB replay_volume.py KERNEL BINARY with Lean 4.36 on PATH.
Use --record only when producing the Volume evidence files.
"""
from functools import reduce
from importlib.util import module_from_spec, spec_from_file_location
from itertools import combinations, permutations, product
import json
from pathlib import Path
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
PRIOR = HERE.parents[1] / "six" / "native"
spec = spec_from_file_location("common", PRIOR/"replay.py")
common = module_from_spec(spec)
spec.loader.exec_module(common)
common.HERE = HERE
check = common.check

# Signed, one-based images of the standard basis vectors, in binary order.
I = tuple(range(1,9))


def neg(u):
    return tuple(-v for v in u)


def mul(u,v):
    return tuple(u[i-1] if i > 0 else -u[-i-1] for i in v)


def decode(w):
    check(w["kind"]=="word" and w["phase"] in (0,2) and w["phase"]==2*w["sign"],w)
    check(len(w["x"])==len(w["z"])==3,w)
    x,z = int(w["x"],2), int(w["z"],2)
    return tuple((-1)**(w["sign"]+(z&b).bit_count()) * ((b^x)+1) for b in range(8))


def verify(run, data):
    vertices = list(range(6))
    edges = list(combinations(vertices,2))
    star = [I] + [decode(data[f"e0{i}"]) for i in range(1,6)]
    expected = {"omega":reduce(mul,star),"swapped":reduce(mul,[star[2],star[1],*star[3:]]),
                "lastJ":(2,-1,4,-3,6,-5,8,-7)}
    omega = expected["omega"]
    check(omega==expected["lastJ"] and expected["swapped"]==neg(omega),"signed volume")
    expected.update(reference=I,changeOrder=neg(I),volumeSquare=mul(omega,omega))
    check(expected["volumeSquare"]==neg(I),"volume square")
    for p in permutations(vertices[1:]):
        inversions = sum(a>b for a,b in combinations(p,2))
        check(reduce(mul,(star[i] for i in p))==(neg(omega) if inversions%2 else omega),p)
    print("All 120 star orders yield the sign of the permutation times IIJ.")
    for i in vertices[1:]:
        check(mul(omega,star[i])==mul(star[i],omega),i)
        expected[f"commute{i}"] = I
    for i,j in combinations(vertices[1:],2):
        check(mul(star[i],star[j])==neg(mul(star[j],star[i])),(i,j))
        expected[f"order{i}{j}"] = neg(I)
    lifts = {}
    for i,j in edges:
        ij = f"{i}{j}"
        u = mul(I if i==0 else neg(star[i]),star[j])
        lifts[i,j],lifts[j,i] = u,neg(u)
        v = mul(omega,u)
        expected["e"+ij],expected["comp"+ij] = u,v
        expected["edgeSquare"+ij],expected["compSquare"+ij] = mul(u,u),mul(v,v)
        check(mul(u,u)==neg(I) and mul(v,v)==I,ij)
    actual = {k:decode(v) for k,v in data.items() if isinstance(v,dict)}
    check(actual==expected,"full word comparison")
    scalars = {"s"+k:int(v==neg(I)) for k,v in expected.items() if v in (I,neg(I))}
    check(len(scalars)==48 and data=={**{k:data[k] for k in expected},**scalars,"test":[0]},
          "scalar readings")
    print(len(actual),"word values and 48 scalar sign readings agree with signed permutations.")
    for i,j,k in permutations(vertices,3):
        check(mul(lifts[i,j],lifts[j,k])==lifts[i,k],(i,j,k))
    for a,b in combinations(edges,2):
        u,v = lifts[a],lifts[b]
        check(mul(u,v)==(neg(mul(v,u)) if set(a)&set(b) else mul(v,u)),(a,b))
    print("All 120 directed triangles compose. On all 105 distinct edge pairs,")
    print("the sign of order is negative exactly at one shared endpoint.")
    group = {reduce(mul,(star[i] for i in s),I) for n in range(6)
             for s in combinations(vertices[1:],n)}
    group |= {neg(g) for g in group}
    check(len(group)==64 and all(mul(x,y) in group for x,y in product(group,repeat=2)),"closure")
    center = {x for x in group if all(mul(x,y)==mul(y,x) for y in group)}
    check(center=={I,neg(I),omega,neg(omega)},"center")
    check(group==center | {mul(c,lifts[a]) for c in center for a in edges},"cosets")
    print("64 generated words. Center = {I,-I,omega,-omega}. 15 other cosets of four words.")
    # Relate the actual unsigned words to the two-wire section at each gap.
    (run.work/"TwoLifts.obl").write_bytes((PRIOR/"TwoLifts.obl").read_bytes())
    raw,_ = run.run(run.binary,"run","TwoLifts.obl")
    check(raw==(PRIOR/"TwoLifts.json").read_bytes(),"TwoLifts receipt")
    prior = json.loads(raw)["payload"]["result"]["values"]
    codes = [3,2,1,4,8,12]  # LR,R,L,B,C,BC with L as the low bit
    check(set(codes)=={i for i in range(16) if common.Q(i)},"six names")
    gaps = [codes[i]^codes[j] for i,j in edges]
    check(sorted(gaps)==list(range(1,16)),"15 gaps")
    for (i,j),gap in zip(edges,gaps,strict=True):
        name = "q"+"".join(c for k,c in enumerate("LRBC") if gap>>k&1)
        for pre in ("e","comp"):
            w = data[f"{pre}{i}{j}"]
            check(all(w[key][:2]==prior[name][key] for key in ("x","z")),(pre,i,j,name))
            check(w["x"][2]==w["z"][2]==str(common.Q(gap)^int(pre=="e")), (pre,i,j))
    print("Both lifts project to the TwoLifts unsigned q word at each gap of LR,R,L,B,C,BC.")
    print("The edge has third wire J exactly when Q(gap)=0. Its complement has the other wire.")


if __name__=="__main__":
    parser = common.parser()
    parser.description = __doc__
    args = parser.parse_args()
    with TemporaryDirectory() as tmp:
        run = common.Replay(args,tmp)
        verify(run,run.native("Volume"))
    print("PASS")
