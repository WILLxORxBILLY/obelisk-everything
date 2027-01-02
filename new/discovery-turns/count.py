from lifts import *
groups={}
for row in open('local.log'):
    if not row[0].isdigit():continue
    tag,s,n,_=row.split()
    for h in lift(bytes.fromhex(s),int(tag)):
        singles={v for v in h if v!=x and (v^x) not in h}
        # Enumerate actual changes of lift as an independent multiplicity check.
        images={tuple(sorted(v^(x if B(t,v) else 0) for v in h)) for t in V if not B(x,t)}
        assert len(images)==len(span(singles|{x}))//2
        groups[len(groups)]=(h,len(images)*int(n))
assert len(groups)==549
by=Counter()
seen=set()
for row in open('completions.txt'):
    i,w,a,b,*p=map(int,row.split())
    p=frozenset(p)
    assert len(p)==38 and p not in seen
    seen.add(p)
    assert groups[i]==(p&inside,w)
    assert a==b and a in outside
    assert all(len(g&p)==4+2*(a in g) and len(span(g&p))==16 for g in L)
    assert len({bytes(A[v][j] for v in p) for j in range(4320)})==4320
    assert sum(B(a,v) for v in axes)==64 and sum(B(a,v) for v in p)==8
    by[x in p]+=w
total=sum(by.values())*len(P)//64
assert by[True]*135==total*8 and by[False]*135==total*56
assert sum(by.values())*135==total*64
R=open('orbit.log').readlines()
assert ['orbit '+str(total)+'\n']==[r for r in R if r.startswith('orbit')]
print(len(seen),'normalized completions',dict(by))
print('all 38 panels',total)
for j in [0,1]:
    hist={int(r.split()[1]):int(r.split()[2]) for r in R if r.startswith(str(j)+' ')}
    print(j,'size',sum(hist.values()),'minimum',min(hist),'minimizers',hist[min(hist)])
