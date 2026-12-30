"""Verify the factor identities at the interface of the compressed compiler."""
import json,sys,math
from pathlib import Path
from itertools import product,permutations,combinations
from fractions import Fraction as F
from machine import simulate,edges,save,System
def read(x):return json.loads(Path('data',x+'.json').read_text())
D=read('layout');K=D['K'];B=read('menu')
def decode(book):
    a=book['names']
    return {(a[i],t,a[j]):F(x) for i,t,j,x in book['rows']}
D0=decode(B);D1=decode(read('single'))
assert all(D1.get(k)==p for k,p in D0.items() if k[1]!='1')
def pair(x,y,l='0',d=D0):
    if l=='0' and x>y:x,y=y,x
    return d[x,l,y]
def mass(x):
    return (1+pair(x,'Cref'))/2
def cell(x,y,l='0'):
    return (pair(x,y,l)-1+2*mass(x)+2*mass(y))/4
def masks():
    # Independent support test for the existential triangles.
    triangles=D['calendar']['tests']
    allowed=set()
    for a,b,c in product(range(2),repeat=3):
        if any(u!=a and v!=b and len({u,v,c})==3 for u,v in product(range(3),repeat=2)):
            allowed.add((a,b,c))
    assert len(allowed)==6
    seen=0
    for row in product(range(2),repeat=9):
        z=dict(zip(['B','C','nA','nB','M','P','Q','bad','good'],row),T=1,F=0)
        if z['bad']==z['good']:continue
        ok=any(all((z[a],z[b],z[c]) in allowed for a,b,c,*_ in triangles)
               for z in (dict(z,join1=i,join2=j) for i,j in product(range(2),repeat=2)))
        b,c,n,m,q,p,r,h,_=row
        assert ok==bool((not b or n or q) and (not c or m or q) and (p or r)
                          and q==p*r and q*h==0)
        seen+=int(ok)
    for v in (-1,1):
        for name,u in [('T',1),('F',-1),('bad',v),('good',-v)]:
            for flag in (0,1):
                tot=0
                for t,f,z in permutations(range(3)):
                    delta=[1,-1,0];sgn=1 if delta[t]>delta[f] else -1
                    c=t if u==1 else f
                    tot+=sgn*(v if name in ('bad','good') else 1)*(2*int(c==flag)-1)
                assert F(tot,6)==pair('Cref' if name in ('T','F') else 'notEntry','col.'+name+'.'+str(flag))
    print('9 triangles:',seen,'valid projections. Both orientation signs across all palette permutations.')
def slots():
    p={k:F(v) for k,v in D['sizes'].items()}
    assert all(mass(a)==p[a] for a in p) and all(cell(a,b)==0 for a,b in combinations(p,2))
    assert sum(p.values())<F(1,8)
    for i,(a,b) in enumerate(D['slots']):
        assert cell(a,'from')==p[a] and cell(b,'to')==p[b]
        for j in range(5):
            for v in (a,b):assert cell('slot'+str(j),v)==p[v]*(i>>j&1)
    assert pair('from','to','1')==1
    rows=[]
    for i,((L,R,le),(g,s)) in enumerate(zip(D['linear'],D['share'])):
        x='row'+str(i);y='base'+str(g)
        for v in (x,y):
            for k in (0,1):
                assert pair(v,'col.T.'+str(k))==-pair(v,'col.F.'+str(k))
                assert all(pair('col.'+a+'.'+str(k),v,'*')==0 for a in ('P','Q'))
        for v in L+R:
            assert cell(v,x)==p[v]*int(v in L)
            assert cell(v,y)==p[v]*int((v in R)==(s==1))
        l,r=[sum(p[v] for v in side) for side in (L,R)]
        diff=(1-s*pair(x,y))/2
        assert (diff+F(1,2)-mass(x))/2==r
        slack=diff-r-l
        assert slack==(F(len(R),K) if le else F(0))
        rows.append(dict(id=i,plus=len(L),minus=len(R),le=le,base=g,orientation=s,slack=slack))
    save('balances',rows)
    for a in ['U','pinx','piny']:
        h='other.'+a;d='ge.'+a;f='geNext.'+a
        terms={a:1,h:-1,d:-1,f:1}
        get=lambda x,y:cell(x,y,'*') if (x,y)==(a,h) else cell(x,y)
        assert sum(map(mass,terms))+2*sum(get(x,y)*terms[x]*terms[y] for x,y in combinations(terms,2))==0
        assert pair(f,d,'1')==1
    print('Partition, slot intersections, input squares and all',len(rows),'balanced rows verified from emitted cells')
def layers():
    active=set((x,y) for (x,l,y) in D0 if l=='1')
    for level in D['levels']:
        for ab,cd,pre in level:
            tag=pre.split('.')[0];u=pre+'U';v=pre+'V'
            for j,(a,b) in enumerate((ab,cd)):
                active.remove((a,b));w=pre+'W'+str(j)
                assert pair(a,w,'*',D1)==0
                for x,y in ((a,u),(b,v)):
                    k=pre+'k'+str(j)+y[-1]
                    for t in (x,y):
                        assert pair(k,t,'0',D1)==F(1,2)
                        assert pair(t,'ref','0',D1)==pair(t,tag,'0',D1)==0
                    assert pair(k,tag,'0',D1)==(-1)**j*F(1,2)
                    assert pair(k,'ref','0',D1)==-F(1,2)
                    if x==b:
                        assert pair(w,k,'0',D1)==F(1,2)
                        for t in (tag,'ref',x):assert pair(w,t,'0',D1)==0
            active.add((u,v))
    assert active=={(x,y) for (x,l,y) in D1 if l=='1'}
    print('Reverse reconstruction of the six leaves from the single physical comparison passed')
def arithmetic(out):
    S=System().compile()
    d=read('program')
    labels=list(D['sizes'])
    assert S.copies==d['copies'] and d['edges']==edges
    out.write(str(len(labels))+' '+str(len(D['linear']))+'\n')
    for L,R,le in D['linear']:
        out.write(' '.join(map(str,[int(le),len(L),len(R)]+list(map(labels.index,L+R))))+'\n')
    traces={}
    for n in (0,5,6,11,15,21,24):
        run,tr=simulate(n,1500);S.solve(run)
        if n in (0,5,6,11):
            den=max(F(x).denominator for row in run for x in row.values())
            assert den.bit_length()<110
            out.write(f'{n} {len(run)} {den}\n')
            for row in run:
                assert all(den%F(row[x]).denominator==0 for x in labels)
                out.write(' '.join(str(int(den*row[x])) for x in labels)+'\n')
        traces[n]=tr
        for x in labels:
            if x in ('U','pinx','piny'):continue
            a=sum(F(row[x]) for row in run)/len(run)
            assert 1<=2-a<=2
        for L,R,le in D['linear']:
            if not le:continue
            gaps=[sum(row[x] for x in R)-sum(row[x] for x in L) for row in run]
            assert min(gaps)>=0 and max(gaps)<=len(R)
    for n in (1,2,3,4):
        run,tr=simulate(n,50);assert not run
        traces[n]=tr
    save('traces',traces)
    print('Verified seven closed traces, four bounded nonhalting prefixes. No inference of infinite behavior by sampling.')
if __name__=='__main__':
    masks();slots();layers()
    with open(Path(sys.argv[1],'linear.txt'),'w') as out:arithmetic(out)
