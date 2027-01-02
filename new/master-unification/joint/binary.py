"""Read the minimal extra outcome and search for incompatible shared pair tests."""
from pathlib import Path
exec(Path('../reset/native.py').read_text().split('pin8=')[0])
from fractions import Fraction as F
def col(n,x):return f'read {n} = '+line(map(int,x))+'\n'
# q and the retained low group comparison have full support by the native histograms.
p=np.arange(12)
q=p%2;h=p//2%2;z=p//4
s='model Outcome { case 12 }\n'+col('occurs',q)+col('groupbit',h)+col('one',[1]*12)+col('left',z==0)+col('right',z==1)
s+="""
read endmark = other(one,other(left,right))
read coarse = other(occurs,endmark)
read ready = other(one,coarse)
read gate = change(groupbit,change(left,ready))
prove covers([coarse,left,right],occurs)
prove covers([coarse,left,right],gate)
prove covers([coarse,left,right],groupbit)
"""
# Split only the zero report. Every mask selects a subcell by a local predicate
# depending on the returned symbol and the group comparison, never on charge.
for i in range(64):
    terms=[f'change({a},{b})' for j,a in enumerate(['left','right','endmark']) for k,b in enumerate(['other(one,groupbit)','groupbit']) if i>>(2*j+k)&1]
    expr=functools.reduce(lambda a,b:f'other({a},{b})',terms,'other(one,one)')
    s+=f'read detail{i} = change(ready,{expr})\nprove covers([coarse,detail{i},left,right],gate)\n'
v,j=panel('Outcome',s)
assert [a['satisfied'] for a in j[:3]]==[True,False,False]
def equal(a):return all(sum(a[(q==i)&(h==0)])==sum(a[(q==i)&(h==1)]) for i in [0,1])
choices=[]
for i,t in enumerate(j[3:]):
    a=np.array(v['detail'+str(i)])
    assert not np.any(a*np.array(v['coarse']))
    table=list(zip(v['coarse'],a,z))
    unique=len(set(zip(table,v['gate'])))==len(set(table))
    assert unique==t['satisfied']
    if equal(a) and unique:choices.append(i)
assert choices==[6,9,54,57]
assert np.array_equal((np.array(v['detail6'])*np.array(v['left'])),v['gate'])
print('least coarse gate collision',j[1]['evidence']['collision'],'of 64 splits, calibrated covers',choices)
charts=json.loads((dst/'charts.json').read_text())
for chart in 'EU':
    src=(dst/('Original'+chart+'.obl')).read_text()
    old,twin=panel('Partner'+chart,src.split('read m1 =')[0]+''.join(l+'\n' for l in src.splitlines() if re.match('read m[0-9]+ = compare',l))+'prove covers(m1,m2)\n')
    rows={int(n[1:]):a for n,a in old.items() if n.startswith('m') and n[1:].isdigit()}
    assert len(rows)==120 and not twin[0]['satisfied']
    # Local charge incidence, then fold the replies on the occupied overlap.
    a,c,t=next((a,c,t) for a in sorted(rows) for c in sorted(rows) for t in sorted(rows)
            if rows[a][c] and not rows[t][c] and a!=t)
    def element(i):return ('h' if i.bit_count()>1 else 'p')+str(i)
    st=src.split('read m1 =')[0]
    st+='case hits = ['+','.join(element(i) for i in [c,c,c])+']\n'
    st+=f'read cross = compare({element(a)},hits)\nread anchor = compare({element(t)},hits)\n'
    # X always uses two shares. Z overlaps it twice, only the first site, or only the second.
    st+=col('first',[1,1,0])+col('second',[1,0,1])+col('odd',[0,1,1])
    st+="""
read edge = other(first,second)
read turnbit = change(edge,cross)
read shadow = change(edge,anchor)
read one = [1,1,1]
read miss = other(turnbit,odd)
prove force(one,1,miss,0)
prove force(one,1,shadow,0)
prove covers(shadow,turnbit)
prove derive([turnbit],odd)
"""
    v,j=panel('Overlap'+chart,st)
    assert v['turnbit']==v['odd'] and v['shadow']==[0]*3
    assert [u['satisfied'] for u in j]==[1,1,0,1]
    stock=charts[chart]
    q=np.array(stock['q']);w=np.array(stock['W'])%2
    assert np.array_equal(np.bincount(q+2*w),[68,60,68,60])
    # Exact 4096-dimensional signed permutations, no floating-point matrices.
    basis=[0]
    for i in stock['axes']:basis += [x^i for x in basis]
    def word(i,ij):
        r=basis.index(i);x,y=r%16,r//16
        g=np.arange(4096);u=g.copy();sign=np.ones_like(g)
        for j in ij:
            u^=x<<(4*j)
            sign*=np.array([(-1)**((n&y).bit_count()) for n in ((u>>(4*j))%16)])
        return (u,sign)
    def mul(A,B):
        x,u=A;y,v=B
        return x[y],v*u[y]
    def compare(A,B,phase=1):
        return np.array_equal(A[0],B[0]) and np.array_equal(A[1],phase*B[1])
    def comm(A,B,phase=1):assert compare(mul(A,B),mul(B,A),phase)
    X=word(a,[0,1]);Z=word(c,[1,2]);T=word(t,[0,1])
    comm(X,Z,-1);comm(X,T);comm(T,Z);comm(X,word(c,[0,1]))
    def trace(A):return (A[1]*(A[0]==np.arange(4096))).sum()
    for U in (X,Z,T):
        assert trace(mul(U,U))==4096 and trace(U)==0
        for i in range(1,256):
            if i.bit_count()==1:comm(U,word(i,[0,1,2]))
    assert trace(mul(T,X))==trace(mul(T,Z))==0
    print(chart,'pair axes and private sector',a,c,t,'4096 signed entries each, overlap collision',j[2]['evidence']['collision'])
    # A rational circle family. E is the actual joint error, V is TV on the
    # group distribution. Each three-share state has common marginal I/4096.
    for d in range(2,20):
        C,S=F(d*d-1,d*d+1),F(2*d,d*d+1)
        assert C*C+S*S==1
        for lam in [F(1),F(1,2)]:
            error=lam*(1-C)/2
            r=[(1+lam*S*(-1)**int(j))/2 for j in w]
            joint=[sum(t for t,k in zip(r,w) if k==j)/256 for j in (0,1)]
            p=sum(joint);pv=sum(abs(t-p/2) for t in joint)/2
            assert p==F(1,2) and 4*pv**2==error*(lam-error)
            if d==10:print('meter error',lam/2,'decoder error',error,'accept',p,'conditional distance',pv/p)
# Tight classical example on the native 17/15 groups.
for i in range(1,65):
    n=17*i*2
    N=256*256
    p=F(120*256+n,N)
    masses=[F(15*256+(j==0)*n,N) for j in range(8)]
    assert sum(masses)==p and sum(abs(t-p/8) for t in masses)/2==F(7,8)*F(n,N)
print('64 exact classical equality cases')
print('binary judgments',sum(a[0] for n,a in receipts.items() if not n.endswith('-opposite')))
save('binary-receipts',receipts)
