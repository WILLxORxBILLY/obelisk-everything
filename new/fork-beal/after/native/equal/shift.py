"""A matched pair on n=3k signs, with first k variables distinguished."""
from collections import Counter, defaultdict
from itertools import product
from pathlib import Path
import argparse, sys
from tempfile import TemporaryDirectory
sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parents[2]/"native"))
import replay
from replay import check


def source():
    yield "# First two signs a,b are the prefix. Triple order ace and bdf."
    yield "model EqualMass { case [" + ",".join(f'p{i}' for i in range(64)) + "] }"
    for i,z in enumerate("abcdef"):
        yield f"read {z} = [" + ",".join(str(x>>i&1) for x in range(64)) + "]"
    yield "read p = other(a,change(other(a,b),other(a,c)))"
    yield "prove build([a,b,c],[p],1)"
    yield "read low = other(a,other(b,c))"
    yield "read carry = other(low,change(other(low,d),other(low,e)))"
    yield "prove build([low,d,e],[carry],1)"
    yield "read t = change(p,carry)"
    yield "prove build([p,carry],[t],1)"
    yield "read q = change(t,f)"
    yield "prove build([t,f],[q],1)"
    for i,z in enumerate("abcd"):
        yield f"read g{i} = change(q,other({z},e))"
        yield f"prove build([q,{z},e],[g{i}],1)"
    yield "read y4 = other(q,other(g0,other(g1,other(g2,g3))))"
    for i in range(4):
        yield f"read y{i} = other(y4,g{i})"
    yield "read y5 = change(t,other(low,other(d,e)))"
    yield "prove build([t,low,d,e],[y5],1)"
    for name,linear in [('P',['c','d','e','f','other(c,e)','other(d,f)']),
                        ('Q',['e','f','a','b','other(a,e)','other(b,f)'])]:
        for i,z in enumerate(linear):
            yield f"read {name}{i} = other(y{i},{z})"
        for z in "ab":
            yield ("refute" if name=="P" else "prove")+f" covers([{name}0,{name}1,{name}2,{name}3,{name}4,{name}5],{z})"


if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("binary",type=Path)
    p.add_argument("--kernel",type=Path,required=True)
    p.add_argument("--tables",action="store_true")
    p.add_argument("--record",action="store_true")
    args = p.parse_args()
    replay.HERE = HERE
    with TemporaryDirectory() as folder:
        src = ("\n".join(source())+"\n").encode()
        path=HERE/"EqualMass.obl"
        if args.record:
            path.write_bytes(src)
        check(src==path.read_bytes(),path)
        run = replay.Replay(args,folder)
        if args.tables:
            import json
            values=json.loads((HERE/"EqualMass.json").read_bytes())["payload"]["result"]["values"]
        else:
            values=run.native("EqualMass")

    for k in range(2,6):
        n=3*k
        full=(1<<n)-1
        prefix=(1<<k)-1
        left,right=defaultdict(list),defaultdict(list)
        m1,m2=[],[]
        for x in range(1<<n):
            a,b,c = (x>>j & prefix for j in (0,k,2*k))
            y = sum(int((x | 1<<j)==full)<<j for j in range(n))
            u = y ^ (b | c<<k | (b^c)<<(2*k))
            v = y ^ (c | a<<k | (a^c)<<(2*k))
            if k==2:
                for z,w in (("P",u),("Q",v),("y",y)):
                    check(sum(values[z+str(i)][x]<<i for i in range(6)) == w,(x,z,w))
            left[u].append(a)
            right[v].append(a)
            m1.append(u)
            m2.append(v)
        check({r:len(s) for r,s in left.items()}=={r:len(s) for r,s in right.items()},k)
        check(sorted(left[0])==list(range(1<<k)) and all(len(set(s))==1 for s in right.values()),k)
        for i in range(n):
            for x in range(1<<n):
                if x>>i&1:
                    m1[x]^=m1[x^(1<<i)]
                    m2[x]^=m2[x^(1<<i)]
        check(all(m1[x]==m2[x] for x in range(1<<n) if x.bit_count()>=2),k)
        print("k",k,"records",len(left),"equal labelled masses",sorted(Counter(map(len,left.values())).items()),
              "prefix supports at 0",len(set(left[0])),len(set(right[0])))
    print("PASS")
