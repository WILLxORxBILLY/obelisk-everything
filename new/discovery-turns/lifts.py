from local import *
def lift(s,sel):
    d={a for v in W if s.count(v)==2 for a in [v,v^x]}
    if sel:d.add(x)
    single={v for v in W if s.count(v)==1}
    base=single|d
    U={0,x};free=[]
    for v in sorted(single):
        if v in U:free.append(v)
        else:U|={y^v for y in U}
    index={v:i for i,v in enumerate(free)}
    eq=[]
    for g in I:
        h=g&base
        assert len(h)==4
        if any(a not in single for a in h):continue
        r=next(k for n in (3,4) for k in combinations(h,n) if __import__('functools').reduce(int.__xor__,k) in (0,x))
        mask=sum(1<<index[v] for v in r if v in index)
        b=int(len(span(h))!=16)
        eq.append((mask,b))
    for k in range(1<<len(free)):
        if any((k&m).bit_count()%2!=b for m,b in eq):continue
        z={i for j,i in enumerate(free) if k>>j&1}
        h=(base-z)|{i^x for i in z}
        assert all(len(span(g&h))==16 for g in I)
        yield h
if __name__=='__main__':
    for row in open(sys.argv[2]):
        if not row[0].isdigit():continue
        sel,s,n,w=row.split()
        h=list(lift(bytes.fromhex(s),int(sel)))
        print(s,n,len(h))
