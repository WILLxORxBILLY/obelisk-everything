"""Replay Twins, Path and Line6. Independently enumerate labelled starts."""
import importlib.util
from itertools import combinations
from pathlib import Path
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("common", HERE / "../../six/native/replay.py")
common = importlib.util.module_from_spec(spec)
spec.loader.exec_module(common)
common.HERE = HERE
check = common.check


def table(n,edges):
    d = [0]*n
    for i,j in edges:
        d[i] |= 1<<j
        d[j] |= 1<<i
    return d


def connected(d):
    seen = 1
    for _ in d:
        for i,r in enumerate(d):
            if seen & (1<<i):
                seen |= r
    return seen == (1<<len(d))-1


def analyse(d):
    rows = [0]
    charge = [0]
    for i,r in enumerate(d):
        # Append the masks containing the new vertex i. Each incident
        # occupied edge and the new vertex toggle the charge once.
        charge += [q ^ 1 ^ ((v&r).bit_count()%2) for v,q in enumerate(charge)]
        rows += [p ^ r for p in rows]
    queue = [1<<i for i in range(len(d))]
    seen = set(queue)
    # Pair every newly reached mask with every earlier one. The matrix
    # is symmetric and alternating, so this tests every possible gate.
    for i,s in enumerate(queue):
        for t in queue[:i]:
            if (rows[s]&t).bit_count()%2:
                u = s^t
                check(charge[u] and rows[u], "silent or uncharged product")
                if u not in seen:
                    queue.append(u)
                    seen.add(u)
    return rows,charge,seen


def census():
    print("ports | starts | nontrivial radical | missing nonzero | connected | connected missing nonzero | connected missing charged nonzero")
    first = {}
    for n in range(2,7):
        edges = list(combinations(range(n),2))
        counts = [0]*6
        for code in range(1,1<<len(edges)):
            d = table(n,[e for i,e in enumerate(edges) if code>>i & 1])
            rows,q,s = analyse(d)
            linked = connected(d)
            radical = rows.count(0)>1
            missing = set(rows) - {rows[i] for i in s} - {0}
            gap = any(q[i] and p in missing for i,p in enumerate(rows))
            flags = [True,radical,bool(missing),linked,linked and bool(missing),linked and gap]
            for j,flag in enumerate(flags):
                if flag:
                    counts[j] += 1
                    first.setdefault(j,n)
        print(n,*counts)
    check(first=={0:2,1:3,2:4,3:2,4:4,5:6},"first failures")
    # Small controls. An isolated seed can supply a zero row. Two
    # disjoint active components never produce a mixed mask.
    rows,_,s = analyse(table(3,[(0,1)]))
    check(s=={1,2,3,4} and rows[4]==0,"isolated seed")
    rows,_,s = analyse(table(4,[(0,1),(2,3)]))
    check(s=={1,2,3,4,8,12} and len(set(rows))==16,"disjoint pairs")
    print("Isolated third seed supplies zero. Disjoint pairs reach 6 of 15 nonzero rows.")


def verify(t,p,l):
    for name,n,v in [("Twins",3,t),("Path",4,p),("Line6",6,l)]:
        rows,q,s = analyse(table(n,[(i,i+1) for i in range(n-1)]))
        intervals = [((1<<k)-1)<<i for k in range(1,n+1) for i in range(n+1-k)]
        check(set(intervals)==s,"interval closure")
        for mask in s:
            if mask.bit_count()>1:
                key = "".join(c for i,c in enumerate("ABCDEF") if mask>>i & 1)
                answers = [(rows[mask]>>i)&1 for i in range(n)]
                check(v[key]["answers"]==answers,name+" "+key)
        if n==3:
            check(t["R"]["answers"]==[0]*3 and t["BA"]==t["AB"],"radical/order")
            bank = [1,4,2,7,3,6]
            check(t["cParity"]==[u>>2&1 for u in bank],"C parity")
            check(t["made"]==[int(u.bit_count()>1) for u in bank],"made on these rows")
        else:
            bank = list(range(16)) if n==4 else intervals+[21]
            check(common.rows(v,["q"+c for c in "abcdef"[:n]])==
                  [rows[u] for u in bank],"native comparison rows")
            check(common.rows(v,["x"+c for c in "ABCDEF"[:n]])==bank,"inverse")
            check(v["charge"]==[q[u] for u in bank],"charge")
            missing = 5 if n==4 else 21
            check(rows[missing]==(1<<(n-1)) and missing not in s,"missing witness")
        print(name,"masks",len(rows),"rows",len(set(rows)),"reached masks",len(s),
              "reached rows",len({rows[u] for u in s}))
    check(all(t[k]==p[k] for k in "abc") and t["cParity"]==p["d"],"extension")


def main():
    p = common.parser()
    p.description = __doc__
    with TemporaryDirectory() as tmp:
        run = common.Replay(p.parse_args(),tmp)
        verify(*(run.native(name) for name in ["Twins","Path","Line6"]))
        data = (HERE/"BeforeRows.lean").read_bytes()
        print(f"{common.sha(data)}  BeforeRows.lean")
        run.lean("BeforeRows",data,"BeforeRows")
    census()
    print("PASS")


if __name__ == "__main__":
    main()
