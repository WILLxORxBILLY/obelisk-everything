"""Build upper prefix slots from actual schedule inspection. All tests are post hoc."""
import sys,json
from pathlib import Path
from functools import lru_cache
root=Path(__file__).resolve().parent
sys.path.insert(0,str(root))
from ports import fixture,audit
sys.path.insert(0,str(root.parent/'replace'))
from examples import Bank

def trial(k):
    N=k*k
    h=2*((N-k-2)//2)
    b=h-4
    D=32*(h+1)
    work=[]
    schedule=fixture(b,'star')
    maxd=0
    while (3**maxd)*(2*D)>4**maxd:maxd+=1

    @lru_cache(None)
    def slots(p):
        l=h-len(p)
        size=1<<l
        base=sum((x=='1')<<i for i,x in enumerate(p[:b]))
        basis=[1<<j for j in range(len(p),b)]
        # Four trailing guard coordinates must be zero.
        nodes=0
        if '1' in p[b:]:
            lo=unc=0
        else:
            for d in range(maxd+1):
                data=audit(schedule,d,(base,basis))
                nodes+=data['nodes']
                lo=data['closed']
                unc=data['unresolved']
                if 2*D*unc<=size:break
        est=(2*D*lo+size-1)//(2*size)
        u=min(size,size*(est+2*l+1)//D) if l else lo
        work.append(dict(p=p,nodes=nodes,unresolved=str(unc),size=str(size),found=str(lo),estimate=est,slots=str(u)))
        return u
    p=''
    assert slots('')<=1<<(h-2)
    path=[]
    for _ in range(h):
        l,r=slots(p+'0'),slots(p+'1')
        assert l+r<=slots(p)
        new='0' if l<1<<(h-len(p)-1) else '1'
        path.append([p,str(slots(p)),str(l),str(r),new])
        p+=new
        assert slots(p)<1<<(h-len(p))
    assert slots(p)==0
    # Literal G1 plant. The guard and star are a sufficient overcover.
    bank=Bank(N)
    g=bank.gate
    en=N+1
    for i in range(1,b):en=g(en,g(g(0,i)))
    for i in [*range(1,b-k+1),*range(b,N)]:en=g(en,g(i))
    # One suffix word for each exception. The active support has 2^(k-1)+1 marks.
    cases=[(list(map(int,p+'0'*(N-h))),0),([0]*N,1),([0]*(N-1)+[1],0)]
    rec=bank.encode(en,cases)
    # Replace constant payload with the actual colour. Ordinary enable in
    # this first encoding is the failure predicate, not the G1 source.
    sys.path.insert(0,str(root.parent/'pure'))
    from boundary import serialize
    plant=serialize(bank,en,[int(p+'0'*(N-h),2),0,1],lambda i:int(i==0))
    # Audit the approximation using the closed form only after decoding.
    E=2**(k-1)+1
    assert E<2**k
    for row in work:
        v=row['p']
        count=0 if '1' in v[b:] else (2**(b-1)+1 if not v else
            2**max(0,b-len(v)) if v[0]=='0' else int('1' not in v[1:b]))
        assert int(row['found'])<=count<=int(row['found'])+int(row['unresolved'])
        assert abs(count*D-row['estimate']*int(row['size']))<=int(row['size'])
        assert count<=int(row['slots'])
    print('k,h,D,leaks,root slots,first free,nodes,H,L',k,h,D,E,slots(''),p,
          sum(t['nodes'] for t in work),plant['H'],plant['L'])
    return dict(k=k,h=h,D=D,leaks=E,plant=plant,work=work,path=path,chosen=p,
                maxd=maxd,turns=len(schedule.code),slots=len(schedule.base))
data=[trial(k) for k in (4,5,6,8)]
s=json.dumps(data,separators=(',',':'))+'\n'
p=root/'capacity.json'
if '--write' in sys.argv:p.write_text(s)
assert p.read_text()==s
print('PASS',len(s),'bytes')
