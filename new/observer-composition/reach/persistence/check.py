"""Independent saturation of the live encounter restrictions. Python 3.10+, stdlib."""
from collections import defaultdict, Counter
from math import factorial
from pathlib import Path
import json,sys

R=range(8)
base=(22,41,73,134,97,146,148,104)
def B(x,y):
    return sum((z & y).bit_count() for k,z in enumerate(base) if x>>k&1)%2
def gram(g):
    return tuple(sum(B(x,y)<<j for j,y in enumerate(g)) for x in g)
E=gram([1<<k for k in R])
U=gram([14,13,11,7,16,32,64,128])
assert E==base
def edges(M):
    return [(i,j) for i in R for j in R if M[i]>>j&1]
def act(M,e):
    i,j=e
    assert M[i]>>j&1
    # XOR the actor into the recipient, on both columns and rows.
    tmp=[v^(((v>>i)&1)<<j) for v in M]
    tmp[j]^=tmp[i]
    return tuple(tmp)
def signature(M):
    # This filter only prunes. Exact isomorphism is still required.
    w=(1,)*8
    seq=[]
    for _ in range(5):
        w=tuple(sum(w[k] for k in R if v>>k&1) for v in M)
        seq.append(w)
    return list(zip(*seq))
def match(A,F,B,G):
    candidates=[[v for v in R if G[v]==F[u]] for u in R]
    order=sorted(R,key=lambda u:len(candidates[u]))
    p=[None]*8
    def go(d):
        if d==8:
            yield tuple(p)
            return
        i=order[d]
        for j in candidates[i]:
            if j in p:continue
            if any(((A[i]>>k)^(B[j]>>p[k]))&1 for k in order[:d]):continue
            p[i]=j
            yield from go(d+1)
            p[i]=None
    yield from go(0)
def move(p,e):
    return p[e[0]],p[e[1]]
def orbit():
    V=[];F=[];seen=defaultdict(list);steps=[];auts=[]
    def lookup(M):
        f=signature(M);key=tuple(sorted(f))
        for n in seen[key]:
            p=next(match(M,f,V[n],F[n]),None)
            if p is not None:return n,p
        seen[key].append(len(V));V.append(M);F.append(f)
        return len(V)-1,tuple(R)
    assert lookup(E)[0]==0
    for k,M in enumerate(V):
        auts.append(list(match(M,F[k],M,F[k])))
        steps.append({e:lookup(act(M,e)) for e in edges(M)})
    assert len(V)==len(steps)==1242
    u,p=lookup(U)
    assert len(V)==1242 and u==590
    # When the archived ordering is available, cross-check all rows independently.
    old=Path(__file__).resolve().parents[2]/'interlock/evidence/metric.json'
    if old.exists():assert V==list(map(tuple,json.loads(old.read_text())['grams']))
    return V,steps,auts,u,p
V,steps,auts,u,p=orbit()
# One variable per isomorphism class of a graph with a distinguished directed hit.
named=[];name=[];size=[]
for n,M in enumerate(V):
    row={}
    for e in steps[n]:
        if e not in row:
            cls=len(named);named.append((n,e))
            edge_orbit={move(a,e) for a in auts[n]}
            size.append(len(edge_orbit))
            for f in edge_orbit:
                assert f not in row
                row[f]=cls
    name.append(row)
N=len(named)
weight=[factorial(8)//len(a) for a in auts]
assert sum(weight)==31671671 and sum(size)==33486
seeds=[name[0][0,1],name[u][move(p,(0,1))],name[u][move(p,(0,7))]]
assert [size[s] for s in seeds]==[24,32,8]
print("ambient shapes",len(V),"sum of degrees",sum(size),"pointed orbits",N)
print("E, U ordinary, U matching seeds",seeds)
# A and B both being possible impose C. Unary clauses use A=B.
# For each possible first hit we can use just its orbit representative, then
# every possible second arrow at that table. All frame changes are transported.
kinds="DSCXI"
rules=[ [[] for _ in kinds] for _ in named ]
for x,(n,(i,j)) in enumerate(named):
    m,q=steps[n][i,j]
    rules[x][3].append((x,name[n][j,i]))
    rules[x][4].append((x,name[m][q[i],q[j]]))
    for (a,b),y in name[n].items():
        if j in (a,b):continue
        k=1 if a==i else 2 if b==i else 0
        z=name[m][q[a],q[b]]
        rules[x][k].append((y,z))
        if x!=y:rules[y][k].append((x,z))
def close(seed,mask,stop=None):
    q=sorted(set(seed));level=[-1]*N
    for a in q:level[a]=0
    use=[i for i,s in enumerate(kinds) if s in mask]
    for a in q:
        if a==stop:break
        for i in use:
            for b,c in rules[a][i]:
                if level[c]<0 and level[b]>=0 and level[b]<=level[a]:
                    level[c]=level[a]+1
                    q.append(c)
    return q,level
def verify(q,mask,level=None):
    # Check closure against the full raw arrows, including non-representatives.
    # Also check that all positive facts in the least model are operationally reached.
    S=set(q)
    # Independently certify shortest proof heights by simultaneous equations
    # on every physical offer, with +infinity encoded by the out-of-range N.
    heights=[N]*N;heights[q[0]]=0
    vis={named[q[0]][0]};work=list(vis)
    for n in work:
        for e,x in name[n].items():
            if x not in S:continue
            i,j=e
            m,r=steps[n][e]
            if m not in vis:vis.add(m);work.append(m)
            if level is not None:
                assert level[x]>=0
                if 'I' in mask:
                    z=name[m][move(r,e)]
                    heights[z]=min(heights[z],1+level[x])
                if 'X' in mask:
                    z=name[n][j,i]
                    heights[z]=min(heights[z],1+level[x])
            if 'I' in mask:assert name[m][move(r,e)] in S
            if 'X' in mask:assert name[n][j,i] in S
            for f,y in name[n].items():
                if y not in S or j in f:continue
                kind='S' if i==f[0] else 'C' if i==f[1] else 'D'
                if kind in mask:
                    z=name[m][move(r,f)]
                    assert z in S
                    if level is not None:
                        heights[z]=min(heights[z],1+max(level[x],level[y]))
    if level is not None:
        assert heights==[h if h>=0 else N for h in level]
    enabled={named[x][0] for x in S}
    assert enabled<=vis
    return [len(S),sum(size[a] for a in S),len(enabled),len(vis),
            sum(weight[named[a][0]]*size[a] for a in S)]

def depth_rows(level):
    assert max(level)<=12
    return [''.join('f' if (i,j) not in row else 'e' if level[row[i,j]]<0 else format(level[row[i,j]],'x')
                    for i in R for j in R)for row in name]
def measure(mask,seed):
    q,l=close([seed],mask)
    result=verify(q,mask,l)
    return q,l,result
def matching_census(facts):
    # Traverse actual, ordered grades, independently of chart saturation.
    initial=(14,13,11,7,16,32,64,128)
    cells={named[x][0]for x in facts}
    q=[initial];seen={initial};mult=Counter();unchanged=0;count=0
    for g in q:
        M=gram(g)
        n,r=next((n,r)for n in sorted(cells)
                 for r in match(M,signature(M),V[n],signature(V[n])))
        mult[M]+=1
        for i,j in edges(M):
            if name[n][r[i],r[j]] in facts:
                count+=1
                h=g[:j]+(g[i]^g[j],)+g[j+1:]
                assert h!=g
                if M==act(M,(i,j)):unchanged+=1
                if h not in seen:q.append(h);seen.add(h)
    assert len(set(mult.values()))==1
    return len(q),len(mult),count,unchanged
def certificate():
    expected={'DSI':[13711,19196,1232,1232,458563392],
              'DC':[12499,17201,1110,1111,429180024],
              'DXI':[501,1050,42,42,17539200]}
    minimal=['DSC','DCI','DSX','DCX']
    maximal=['DSI','DC','DXI','SCXI']
    print('seed rules pointed sum-of-degrees enabled reached ordered-incidences depth')
    # Monotonicity reduces the 32 cases to the two antichains.
    for s in range(32):
        cur={k for j,k in enumerate(kinds)if s>>j&1}
        assert sum([any(set(a)<=cur for a in minimal),any(cur<=set(a) for a in maximal)])==1
    J={}
    for k,seed in enumerate(seeds[:2]):
        bank='EU'[k]
        for mask in minimal+maximal:
            q,l,out=measure(mask,seed)
            print(bank,mask,*out,max(l))
            if mask in minimal:
                assert out==[25203,33486,1242,1242,819601272]
            elif mask=='SCXI':
                assert out==([6,32,3,3,181440] if k==0 else [42,110,14,14,604800])
            else:
                assert out==expected[mask]
            if mask=='DSC':
                J[bank]=depth_rows(l)
                c=Counter(l);print(bank,'synchronous layers',*[c[t]for t in range(1+max(l))])
                assert max(l)==12-k
            if mask in maximal:
                if max(l)<=12:
                    J[bank+'-'+mask]=depth_rows(l)
                if mask=='DSI':
                    # Presence alone, since full integer depths require more than one hex digit.
                    J[bank+'-DSI']=depth_rows([min(x,0) for x in l])
                if mask in ('DSI','DXI'):
                    q0,_=close([seed],mask[:2] if mask=='DSI' else 'D')
                    assert set(q0)==set(q)
                if mask=='DC':
                    enabled={named[x][0]for x in q}
                    terminal={steps[n][e][0]for n,e in map(named.__getitem__,q)}-enabled
                    assert terminal=={1157}
    # Four independent matching pairs. Characterize both reversible policies on U.
    def matched(M,i,j):
        return M[i]==(1<<j) or M[j]==(1<<i) or M[i]|(1<<i)==M[j]|(1<<j)
    q0,l0=close([seeds[-1]],'DSC')
    q1,l1=close([seeds[-1]],'DSCI')
    q2,l2=close([seeds[-1]],'DSCXI')
    assert set(q0)<set(q1)<set(q2)
    inside={named[x][0] for x in q2}
    for q,l,mask,sz in [(q0,l0,'DSC',[6,24,5,6,68040]),(q1,l1,'DSCI',[12,36,6,6,136080]),
                        (q2,l2,'DSCXI',[18,48,6,6,204120])]:
        out=verify(q,mask,l);assert out==sz;print('V',mask,*out,max(l))
        J['V-'+mask]=depth_rows(l)
    print('matching shapes',*sorted(inside))
    for i,q in enumerate([q1,q2]):
        out=matching_census(q)
        assert out==[(81,81,432,0),(1296,81,10368,3456)][i]
        print('matching rosters tables hits invisible',*out)
    for n in sorted(inside):
        M=V[n]
        for (i,j),x in name[n].items():
            assert (x in q2)==matched(M,i,j)
            assert (x in q1)==(x in q2 and M[i]!=(1<<j))
            assert (x in q0)==(x in q1 and M[j]!=(1<<i))
    # One extra feasible arrow at any of the six matched shapes.
    # Either the previously excluded leaf direction spreads everywhere, or
    # a cross-pair arrow reaches the ordinary opening, hence the full service.
    cases=Counter()
    for x,(n,e) in enumerate(named):
        if n not in inside or x in q1:continue
        q,l=close(q1+[x],'DSCI',stop=seeds[1])
        if x in q2:
            assert set(q)==set(q2)
            cases['leaf']+=1
        else:
            assert 0<=l[seeds[1]]<=4
            cases['cross']+=1
    print('optional leaf orbits',cases['leaf'],'cross orbits',cases['cross'])
    # In the absence of I it is possible to allow some cross-pair hits later.
    ext=name[1157][1,2]
    q,l=close(q0+[ext],'DSC')
    assert seeds[1] not in q and len(q)==14
    print('no inverse, late cross-pair example',*verify(q,'DSC'))
    return J
if __name__=='__main__':
    assert __debug__
    payload=json.dumps(certificate(),sort_keys=True,separators=(',',':'))+'\n'
    target=Path(__file__).with_name('depth.json')
    if '--record' in sys.argv:target.write_text(payload)
    assert target.read_text()==payload
    print('All exact implications and graphical depths checked.')
