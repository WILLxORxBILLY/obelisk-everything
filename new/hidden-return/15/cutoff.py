"""Specialize the transfer identity only at poles or rank drops of twisted incidence."""
from transfer import *
from math import gcd

def exceptions(labels,E):
    info=test_map(labels,E)
    if info['status']=='no factor':return dict(status='open',test=info)
    defects=[]
    for H in components(E):
        d={H[0]:0}
        Q=[H[0]]
        for a in Q:
            for b in E[a]:
                if b in H and b not in d:
                    d[b]=d[a]+1
                    Q.append(b)
        assert len(d)==len(H)
        order=gcd(*(d[a]+1-d[b] for a in H for b in E[a] if b in d))
        assert 1<=order<=len(H)
        defects.append(order)
    # Coefficients are generated internally by rational elimination, never parsed from the input.
    poles=set()
    for s in info.get('coefficients',[]):
        den=S.Poly(S.fraction(S.cancel(S.sympify(s)))[1],z,domain='QQ')
        for i in range(1,2*den.degree()**2+1):
            if den.rem(S.Poly(S.cyclotomic_poly(i,z),z,domain='QQ')).is_zero:poles.add(i)
    q=lcm(2,*defects,*poles)
    return dict(status='bounded',test=info,componentPeriods=defects,poleOrders=sorted(poles),q=q,Wdivides=12*q)

def decision(x,h=1,compile=False):
    row=unpack(x)
    if all(row[j] is None for j in (2,7,9)):
        a=dict(status='bounded',q=2,Wdivides=24)
    else:
        M,G=forced(x,h)
        if not G:return dict(status='no',reason='empty local support')
        a=exceptions(M,G)
    if compile and a['status']=='bounded':
        v=cap(x,a['q'])
        assert v['status'] in ('yes','no')
        a['flow']=v
        a['status']=v['status']
    return a

def tests():
    x=read('phase')
    d={k:decision(x[k],compile=True) for k in ['tile','impossible']}
    assert d['tile']['q']==2 and d['tile']['status']=='yes' and d['impossible']['status']=='no'
    d['blank']=decision([0]+[None]*9,compile=True)
    assert d['blank']['status']=='yes'
    d['open']=decision([0]*10)
    assert d['open']['status']=='open'
    # A deterministic 5-cycle is silent generically. All modes can occur at rank drops.
    d['five']=exceptions(dict(enumerate(T[:5])),{i:[(i+1)%5] for i in range(5)})
    assert d['five']['q']==10
    save('cutoff',d)
    print('Incidence periods and poles: tile q=2, negative neighbor, blank, open graph and 5-cycle')
if __name__=='__main__':
    if len(sys.argv)==1:tests()
    else:print(json.dumps(decision(json.loads(sys.argv[1]),int(sys.argv[2]),'--solve' in sys.argv),default=str))
