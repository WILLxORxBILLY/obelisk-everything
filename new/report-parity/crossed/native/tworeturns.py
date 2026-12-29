"""Replay two pairs of return tests. Independently permute six sites."""
import importlib.util
from itertools import combinations, permutations
from math import gcd
from pathlib import Path

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("common", HERE / "../../six/native/replay.py")
common = importlib.util.module_from_spec(spec)
spec.loader.exec_module(common)
common.HERE = HERE
check = common.check
SITES = "012345"
EDGES = ["".join(e) for e in combinations(SITES,2)]
POINTS = [1,2,3,4,8,12]  # L,R,L+R,B,C,B+C, from Six.Incidence
LABEL = {i+j:POINTS[int(i)] ^ POINTS[int(j)] for i,j in EDGES}
WORDS = {"w":("02 02 01 23",2), "v":("23 34 45",4),
         "u":("02 02 01 23 34",6), "t":("45",2)}


def run_sites(seq, initial=SITES):
    p = initial
    for i,j in seq:
        p = p.translate(str.maketrans(i+j,j+i))
    return p


def moved(p,e):
    return "".join(sorted(p[int(i)] for i in e))


def expression(start,seq):
    for a in seq:
        start = f"turn(e{a},{start})"
    return start


def verify(v):
    src = (HERE/"TwoReturns.obl").read_text().replace(",\n",",").splitlines()

    def domain(name,rows):
        check("case "+name+" = ["+",".join(rows)+"]" in src,name)

    check(sorted(LABEL.values())==list(range(1,16)), "15 labels")
    domain("edges",["e"+e for e in EDGES])
    for e,n in LABEL.items():
        check(v["e"+e]["coord"]==n,e)
    for name,(actors,k) in WORDS.items():
        seq = actors.split()
        p = run_sites(seq)
        images = [moved(p,e) for e in EDGES]
        check(images[0]=="01" and sorted(images)==EDGES,name)
        check(run_sites(seq*k)==SITES and
              all(run_sites(seq*i)!=SITES for i in range(1,k)), name+" order")
        # u extends the previously evaluated w by one letter, 34.
        prefix,tail = ("w",seq[4:]) if name=="u" else ("e",seq)
        if name=="u":
            check(seq[:4]==WORDS["w"][0].split(),"w prefix")
        for e,image in zip(EDGES,images,strict=True):
            key = name+e
            check(key+" = "+expression(prefix+e,tail) in src,key)
            check(v[key]["coord"]==LABEL[image],key)
        domain(name,[name+e for e in EDGES])
        domain(name+"Goal",["e"+e for e in images])
        domain(name+str(k),[expression(name+e,seq*(k-1)) for e in EDGES])
        print(name,actors,"->",p,"order",k,"images",*images)

    stabilizer = {"".join(p) for p in permutations(SITES) if set(p[:2])==set("01")}
    for tags in ["wv","ut"]:
        a,b = (WORDS[tag][0].split() for tag in tags)
        check(gcd(len(a),len(b))==1 and set(a+b)=={"01","02","23","34","45"},
              "coprime lengths and path 1-0-2-3-4-5")
        seen = {SITES}
        pending = [SITES]
        while pending:
            p = pending.pop()
            for tag in tags:
                nxt = run_sites(WORDS[tag][0].split(),p)
                if nxt not in seen:
                    seen.add(nxt)
                    pending.append(nxt)
        check(seen==stabilizer and len(seen)==48,tags)
        print(*tags,"generate all 48 permutations stabilizing the unordered pair {0,1}.")


def main():
    parser = common.parser()
    parser.description = __doc__
    args = parser.parse_args()
    with common.TemporaryDirectory() as tmp:
        run = common.Replay(args,tmp)
        verify(run.native("TwoReturns"))
    print("PASS")


if __name__ == "__main__":
    main()
