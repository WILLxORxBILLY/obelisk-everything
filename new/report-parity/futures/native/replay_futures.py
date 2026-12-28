"""Replay Futures.obl and the Lean bridge with Python 3.10+ and Lean 4.36.
Use python3 -IB replay_futures.py KERNEL BINARY. Only --record writes evidence.
"""
from collections import Counter
from importlib.util import module_from_spec, spec_from_file_location
from itertools import combinations, product
import json
from pathlib import Path
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
PRIOR = HERE.parents[1] / "six" / "native"
MAKERS = HERE.parents[1] / "makers" / "native"
spec = spec_from_file_location("signed", PRIOR/"replay_signed.py")
signed = module_from_spec(spec)
spec.loader.exec_module(signed)
common = signed.common
common.HERE = HERE
check, mul, minus, one = common.check, signed.mul, signed.MINUS, signed.ORIGIN

BANK = [(m>>2,m&3,s) for s in range(2) for m in range(1,16)]
POS = BANK[:15]


def turn(w,c):
    p = mul(w,c)
    return w if p==mul(c,w) else p


def check_source(run, words):
    # Recover the ascending-edge representatives of case 11 by the signed
    # deletion of wire 3. Reversing an edge negates the representative.
    def earlier(name):
        (run.work/(name+".obl")).write_bytes((MAKERS/(name+".obl")).read_bytes())
        raw,_ = run.run(run.binary,"run",name+".obl")
        check(raw==(MAKERS/(name+".json")).read_bytes(),name)
        return json.loads(raw)["payload"]["result"]["values"]
    volume, four = earlier("Volume"),earlier("Four")
    edges = {}
    for i,j in combinations(range(6),2):
        x,z,s = signed.unpack(volume[f"e{i}{j}"])
        mixed = i<3<=j
        check((x&1)==(z&1)==mixed,(i,j))
        u = (x>>1,z>>1,s)
        check(mul(u,u)==(one if mixed else minus),(i,j,"square"))
        edges[i,j],edges[j,i] = u,mul(minus,u)
        key = f"f{i}{j}"
        if key in four:
            check(u==signed.unpack(four[key]),key)
    check(set(edges.values())==set(BANK),"30 signed edges")
    for name,edge in [("axial",(0,1)),("c1",(0,3)),("inputZI",(0,4))]:
        check(words[name]==edges[edge],name)
    for e,f in product(edges,repeat=2):
        active = len(set(e)&set(f))==1
        check((turn(edges[e],edges[f])!=edges[e])==active,(e,f,"activity"))
    print("All 30 signed words match the oriented compact edges of Four and Volume.")
    print("Activity equals one shared endpoint on all 900 ordered pairs.")


def check_code(data,words):
    seq = tuple(words[f"c{i}"] for i in range(1,5))
    check(seq==((2,0,0),(1,0,0),(0,2,1),(0,1,1)),"actor order")
    axial,mixed = words["axial"],words["c1"]
    check([words[k] for k in ("minus","testA","testM","doubleA","doubleM")]
          ==[minus,minus,minus,minus,one],"scalar tests")
    transcripts = []
    for i,w in enumerate(BANK):
        x,z,s = w
        history = [w]
        for c in seq:
            history.append(turn(history[-1],c))
        signs = tuple(t[2] for t in history)
        transcripts.append(signs)
        xx,zz = x>>1,z>>1
        a = turn(w,axial)
        row = dict(x1=xx,x2=x&1,z1=zz,z2=z&1,zero=0,
                   dx1=xx,dx2=x&1,dz1=zz,dz2=z&1,
                   x1next=history[1][0]>>1,x2next=history[2][0]&1,
                   bothZ=zz^(z&1),activeJX=int(w!=a),onceJX=a[2],
                   twiceJX=turn(a,axial)[2],twiceXI=turn(history[1],mixed)[2])
        row.update({f"s{j}":s for j,s in enumerate(signs)})
        for name,v in row.items():
            check(data[name][i]==v,(name,i))
    check(set(transcripts)==set(product(range(2),repeat=5))-{(0,)*5,(1,)*5},"transcript image")
    check(transcripts[0][:4]==transcripts[4][:4],"truncated witness")
    print("The five native sign readings match actual active products on every row.")
    print("All 30 nonconstant five-bit strings occur. +IZ and +IJ give 00110 and 00111.")


def check_turns():
    weights = Counter()
    cycles = Counter()
    allowed = []
    for c in BANK:
        out = [turn(w,c) for w in BANK]
        check(set(out)==set(BANK),("permutation",c))
        inv = mul(c,mul(c,c))
        check(all(turn(t,inv)==w for w,t in zip(BANK,out)),("inverse",c))
        twice = [turn(w,c) for w in out]
        check(all(t==(w if w==u else mul(w,mul(c,c))) for w,u,t in zip(BANK,out,twice)),
              ("square",c))
        cycles[sum(w!=t for w,t in zip(BANK,twice))] += 1
        weight = sum(t[2] for t in out[:15])
        weights[weight] += 1
        if weight in (7,8):
            allowed.append(c)
    check(cycles=={16:12,0:18},cycles)
    print("All 30 actors permute the bank and undo via the inverse word.")
    print("12 internal actors flip exactly 16 states after two turns. 18 mixed actors flip none.")

    # Relative flips are sign independent. Each turn permutes the 15 labels.
    # Thus each flip column in a four-step successful code must have weight
    # 7 or 8, as 15 distinct strings omit exactly one of 16 possible strings.
    check(weights=={0:6,4:18,8:6},weights)
    good = 0
    for seq in product(allowed,repeat=4):
        seen = set()
        for w in POS:
            code = 0
            for c in seq:
                w = turn(w,c)
                code = 2*code+w[2]
            seen.add(code)
        separates = len(seen)==15
        check(separates==(len(set(seq))==4 and sum(c[0]!=0 for c in seq)==2),seq)
        good += int(separates)
    check(good==216,"optimal count")
    print("Flip weights on 15 labels: 6 actors at 0, 18 at 4, 6 at 8.")
    print("Of 6^4 remaining fixed sequences, 216 separate. Each uses two distinct")
    print("positive pure X actors and two distinct negative pure Z actors.")


if __name__=="__main__":
    parser = common.parser()
    parser.description = __doc__
    args = parser.parse_args()
    with TemporaryDirectory() as tmp:
        run = common.Replay(args,tmp)
        data = run.native("Futures")
        words = {k:signed.unpack(v) for k,v in data.items() if isinstance(v,dict) and v["kind"]=="word"}
        check_source(run,words)
        check_code(data,words)
        check_turns()
        source = (HERE/"FuturesRows.lean").read_bytes()
        print(common.sha(source)," FuturesRows.lean")
        run.lean("FuturesRows",source,"FuturesRows")
    print("PASS")
