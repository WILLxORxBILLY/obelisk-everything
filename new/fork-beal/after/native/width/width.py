"""Width boundary and fixed-table CNF checks for a 16-case address face."""
import argparse
import sys
from itertools import product
from math import factorial
from pathlib import Path
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
sys.dont_write_bytecode = True
sys.path.insert(0, str(HERE.parents[2]/"native"))
import replay
from replay import check

rows = list(product(range(2), repeat=4))


def readings(x):
    a, b, c, d = x
    i = a ^ (b & c)
    j = b ^ (i & d)
    u = c ^ (i & j)
    v = d ^ (j & u)
    return 2*i+j, 2*u+v


def indicator(names, r):
    signs = [z if int(i) else f"other(one,{z})"
             for z, i in zip(names, format(r, f'0{len(names)}b'), strict=True)]
    value = signs.pop()
    while signs:
        value = f"change({signs.pop()},{value})"
    return value


def source():
    yield "# Only a,b,c,d vary. The fixed CNF chart is checked in width.py."
    yield "model Widest { case [" + ",".join(f"p{i}" for i in range(16)) + "] }"
    for j, name in enumerate("abcd"):
        yield f"read {name} = [" + ",".join(str(x[j]) for x in rows) + "]"
    yield "read one = [" + ",".join("1" for x in rows) + "]"
    for h, x, y, z in ("iabc", "jbid", "ucij", "vdju"):
        yield f"read {h} = other({x},change({y},{z}))"
        yield f"prove build([{x},{y},{z}],[{h}],1)"
    for name, letters in (("w","ij"), ("r","uv"), ("p","abc")):
        for r in range(2**len(letters)):
            yield f"read {name}{r} = " + indicator(letters, r)
    for r,y in product(range(4),repeat=2):
        yield f'prove force(r{r},1,w{y},"free")'
    for r in range(8):
        present = {readings(x)[0] for x in rows[2*r:2*r+2]}
        absent = min(set(range(4))-present)
        yield f"prove force(p{r},1,w{absent},0)"


def verify(columns):
    # Prefix i,j, four suffix signs and a free suffix coordinate.
    guards = [[(j,(readings(p)[0] >> (1-j)) & 1)] +
              [(2+i,1-bit) for i,bit in enumerate(p)] for p in rows for j in range(2)]
    groups = [[] for _ in range(4)]
    for t,x in enumerate(rows):
        clauses = [[(2+j,b)] for j,b in enumerate(x)] + guards
        models = [z for z in product(range(2),repeat=7)
                  if all(any(z[i]==b for i,b in clause) for clause in clauses)]
        y,r = readings(x)
        check(models == [(y//2,y%2,*x,last) for last in range(2)], x)
        for name,number,count in (("w",y,4),("r",r,4),("p",t//2,8)):
            check([columns[name+str(i)][t] for i in range(count)] ==
                  [int(i==number) for i in range(count)], (name,t))
        groups[r].append(y)
    check(all(sorted(g)==list(range(4)) for g in groups),groups)
    print("16 promised formulas with two extensions each. Answers by attained label",groups)
    bad = sum(len(set(v)) < 4 for v in product(range(4), repeat=4))
    check(bad == 4**4 - factorial(4),bad)
    print("Fixed four-group partition. Bad colorings per group",bad,"total",bad**4)
    print("Free projection of three signs. All",4**16,"colorings fail by size")
    for n,k,w,s in ((12,2,4,28),(18,2,16,25),(20,2,18,69)):
        q = 2**k
        L = ((1<<n) - (1<<w)*(q-1))//q
        def passes(t):
            B = t*(2*n+t+1)+(n+t+1)*w
            if n==12:
                return (1<<(B+k*(1<<w)))*(q-1)**(1<<n) < q**(1<<n)
            return ((q**q-factorial(q))**L << B) < (q**q)**L
        check(passes(s) and not passes(s+1),(n,s))
        print("n k w",n,k,w,"last s passing this sufficient test",s)
    print("PASS")


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("binary",type=Path)
    parser.add_argument("--kernel",type=Path,required=True)
    parser.add_argument("--record",action="store_true")
    args = parser.parse_args()
    replay.HERE = HERE
    path = HERE/"Widest.obl"
    data = ("\n".join(source())+"\n").encode()
    if args.record:
        path.write_bytes(data)
    check(data==path.read_bytes(),path)
    with TemporaryDirectory() as work:
        verify(replay.Replay(args,work).native("Widest"))
