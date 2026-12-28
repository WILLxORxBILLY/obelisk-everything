"""Check the partial maker tables and their two concrete signed realizations.

Run python3 -IB replay_makers.py KERNEL BINARY with Lean 4.36 on PATH.
Use --record only when producing the Makers evidence files.
"""
from collections import Counter
from importlib.util import module_from_spec, spec_from_file_location
from itertools import product
import json
from pathlib import Path
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
PRIOR = HERE.parents[1] / "six" / "native"


def local_module(name):
    spec = spec_from_file_location(name, PRIOR/(name+".py"))
    module = module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


common = local_module("replay")
common.HERE = HERE
signed = local_module("replay_signed")
check = common.check
CYCLE = ("XY","YZ","ZX")
ORDERS = CYCLE + tuple(edge[::-1] for edge in CYCLE)
BITS = (0,1)
ROWS = [((i,e),(j,f)) for i,j in ORDERS for e,f in product(BITS,repeat=2)]
MEANING = {"X":(1,0),"Y":(0,1),"Z":(1,1)}


def solutions():
    # For each unordered edge, begin with *all* pairs of binary truth tables.
    # Local cancellation and reversal are necessary independently on each edge.
    def latin(t):
        return all(t[2*i]!=t[2*i+1] and t[i]!=t[2+i] for i in BITS)
    tables = list(product(BITS,repeat=4))
    paired = [(t,r) for t,r in product(tables,repeat=2)
              if latin(t) and latin(r) and
              all(t[2*e+f]!=r[2*f+e] for e,f in product(BITS,repeat=2))]
    check(len(paired)==2,"local alternatives")
    print("Of 256 ordered pairs of local truth tables, two allow both recoveries and separate reversal.")
    for triple in product(paired,repeat=3):
        by_order = {}
        for edge,(forward,reverse) in zip(CYCLE,triple,strict=True):
            by_order[edge] = forward
            by_order[edge[::-1]] = reverse
        label = "".join(str(by_order[edge][0]) for edge in CYCLE)
        table = {}
        for x,y in ROWS:
            (i,e),(j,f) = x,y
            k, = set("XYZ")-{i,j}
            t = by_order[i+j]
            check(t[2*e+f]==e^f^t[0],"XOR form")
            table[x,y] = (k,t[2*e+f])
        # Check recoverability on the whole domain, including the meaning.
        check(len({(x,value) for (x,y),value in table.items()})==24,"recover right")
        check(len({(y,value) for (x,y),value in table.items()})==24,"recover left")
        check(all(table[x,y]!=table[y,x] for x,y in ROWS),"reversal")
        yield label,table


def columns(solutions_by_label):
    expected = {name:[] for name in
        "a b c d e f active zero u v ef backA backB".split()}
    for prefix in ("q","t"):
        expected.update({prefix+name:[] for name in "Bias Out Reverse Second Back Error".split()})
    for x,y in ROWS:
        (i,e),(j,f) = x,y
        (a,b),(c,d) = MEANING[i],MEANING[j]
        k, = set("XYZ")-{i,j}
        u,v = MEANING[k]
        row = dict(a=a,b=b,c=c,d=d,e=e,f=f,active=1,zero=0,u=u,v=v,ef=e^f,backA=a,backB=b)
        for prefix,label in [("q","000"),("t","001")]:
            table = solutions_by_label[label]
            out = table[x,y]
            back = table[y,out]
            check(out[0]==k and back[0]==i, "third meaning")
            row[prefix+"Bias"] = table[(i,0),(j,0)][1]
            row[prefix+"Out"] = out[1]
            row[prefix+"Reverse"] = table[y,x][1]
            row[prefix+"Second"] = table[(j,0),(k,0)][1]
            row[prefix+"Back"] = back[1]
            row[prefix+"Error"] = int(back!=x)
        for key in expected:
            expected[key].append(row[key])
    return expected


def word_control(run, tables):
    # Compare with real signed words using the checked representatives,
    # including the signs already present in the products qLR and dLR.
    source = (PRIOR/"TwoLifts.obl").read_bytes()
    (run.work/"TwoLifts.obl").write_bytes(source)
    raw,_ = run.run(run.binary,"run","TwoLifts.obl")
    check(raw==(PRIOR/"TwoLifts.json").read_bytes(),"TwoLifts receipt")
    prior = json.loads(raw)["payload"]["result"]["values"]
    for label,names in [("000",("qL","qR","qLR")),("001",("dL","dLR","dR"))]:
        lift = {}
        for i,name in zip("XYZ",names,strict=True):
            lift[i,0] = signed.unpack(prior[name])
            lift[i,1] = signed.mul(signed.MINUS,lift[i,0])
        check(len(set(lift.values()))==6,label)
        for x,y in ROWS:
            out = tables[label][x,y]
            back = tables[label][y,out]
            word = signed.mul(lift[x],lift[y])
            check(word==lift[out], (label,x,y))
            check(signed.mul(lift[y],word)==lift[back],(label,y,out))
        print(label, "matches all 24 products and returns in TwoLifts with X,Y,Z =", *names)


def verify(run,values):
    tables = dict(solutions())
    check(len(tables)==8,"all forward triples")
    expected = columns(tables)
    actual = {k:v for k,v in values.items() if isinstance(v,list)}
    check(expected.keys()==actual.keys(),"native reading names")
    for name,rows in expected.items():
        check(rows==actual[name],name)
    print(len(expected),"native reading columns match the independent 24-row table generator.")
    successes = {label:sum(t[y,t[x,y]]==x for x,y in ROWS) for label,t in tables.items()}
    check(Counter(successes.values())=={8:6,24:2},successes)
    check({s for s,n in successes.items() if n==24}=={"000","111"},successes)
    print("Counts of y*(x*y)=x among 24 inputs:",successes)
    t = tables["001"]
    check(all((t[y,t[x,y]]==x)==(y[0]=="Y") for x,y in ROWS),"001 condition")
    x,y = ("Y",0),("Z",0)
    check(t[x,y]==("X",0) and t[y,t[x,y]]==("Y",1),"witness")
    print("001 succeeds exactly for right meaning Y. Example Y0*Z0=X0 but Z0*X0=Y1.")
    word_control(run,tables)


if __name__=="__main__":
    parser = common.parser()
    parser.description = __doc__
    args = parser.parse_args()
    with TemporaryDirectory() as tmp:
        run = common.Replay(args,tmp)
        verify(run,run.native("Makers"))
    print("PASS")
