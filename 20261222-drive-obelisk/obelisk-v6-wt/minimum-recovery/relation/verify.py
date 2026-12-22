"""Enumerate bare tables and independently build their completions by row XOR."""
from itertools import combinations
from collections import Counter
if not __debug__:
    raise RuntimeError("Run with assertions enabled.")


def make(n,pairs,mask):
    rows=[0]*n
    for i,(a,b) in enumerate(pairs):
        if mask>>i&1:
            rows[a] |= 1<<b
            rows[b] |= 1<<a
    return tuple(rows)


def trace(n,rows):
    # For each probe the residual differences to one of its other
    # entries encode all possible third-party witnesses in that row.
    full=(1<<n)-1
    records=[]
    for t,row in enumerate(rows):
        other=full^(1<<t)
        rec=row^other if row & (other & -other) else row
        records.append(rec)
    return tuple(records)


def audit_raw():
    print("n, tables, external records, fixed points, external-only fixed points, majority exact on every pair")
    for n in range(2,7):
        pairs=list(combinations(range(n),2))
        bits=(1<<len(pairs))-1
        classes={}
        fixed=external=correct=0
        for mask in range(bits+1):
            rows=make(n,pairs,mask)
            key=trace(n,rows)
            if key in classes:
                assert classes[key]^mask == bits
            else:
                classes[key]=mask
            ok=out=good=True
            for a,b in pairs:
                t=rows[a]^rows[b]
                hit=bool(rows[a]>>b&1)
                votes=t & ~((1<<a)|(1<<b))
                ok &= (hit==bool(t))
                out &= (hit==bool(votes))
                good &= (hit==(2*bin(votes).count("1")<n-2))
            fixed+=ok
            external+=out
            correct+=good
            if 0 in rows:
                silent={i for i,x in enumerate(rows) if not x}
                assert silent=={i for i,x in enumerate(key) if not x}
        assert len(classes)*2==bits+1
        assert fixed==[2,5,15,52,203][n-2]
        print(n, bits+1,len(classes),fixed,external,correct,sep=', ')


def completion(rows):
    # Label each reachable response by one expression in original generators.
    rep={0:0}
    for i,r in enumerate(rows):
        for t,v in list(rep.items()):
            rep.setdefault(t^r, v^(1<<i))
    return {t:sum((bin(t&v).count("1")%2)<<j for j,v in enumerate(rep.values()))
            for t in rep}


def audit_complete():
    totals=Counter()
    for n in range(2,6):
        pairs=list(combinations(range(n),2))
        for mask in range(1<<len(pairs)):
            rows=tuple(completion(make(n,pairs,mask)).values())
            size=len(rows)
            key=trace(size,rows)
            assert len(set(rows))==size and key.count(0)==1
            z=key.index(0)
            assert rows[z]==0
            for a,b in combinations(range(size),2):
                remaining=[t for t in range(size) if t!=a and t!=b]
                # Never read the two omitted entries in the decoder.
                match=sum(1 for t in remaining if ((rows[t]>>a)^(rows[t]>>b))&1==0)
                margin=2*match-len(remaining)
                bit=bool(rows[a]>>b&1)
                assert margin==(2 if bit else -2)
                decode=False if z in (a,b) else bool(((key[a]>>z)^(key[a]>>b))&1)
                assert decode==bit
                totals[size,margin]+=1
    print("Completed tables for every labelled graph with 2 through 5 generators, including repeats across graphs")
    print("Profile count, matches minus disagreements, distinct unordered pairs tested")
    for (size,margin),n in sorted(totals.items()):
        print(size,margin,n,sep=', ')
    print("Both decoders succeeded on",sum(totals.values()),"pairs.")


if __name__=='__main__':
    audit_raw()
    audit_complete()
