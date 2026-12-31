"""Exact price and fault controls for the two-site contact and its recodings."""
import runpy
from pathlib import Path
R=runpy.run_path(str(Path(__file__).with_name("rig.py")))
globals().update({k:v for k,v in R.items() if not k.startswith('_')})
a=Q(4,147);t=Q(1,294);b=Q(55,64)
def loss(s,r,u,v):
    if not (s and r):return Q(0)
    # Signed means u,v. Independent computation by the mixture second moment.
    L=s*u*u+r*v*v-(s*u+r*v)**2/(s+r)
    assert L==s*r*(u-v)**2/(s+r)
    return L
def frontier():
    laws=[]
    for drift in (0,1):
        fl=[Q(512+drift*((i==0)-(i==1)),150528)for i in range(286)]
        s=fl[0]+fl[269];beta=(fl[0]-fl[269])/s
        dep=sum(fl[:269])-sum(fl[269:])
        assert sum(fl)+a==1 and dep==Q(6,7) and score(Q(0))['residual']==0
        cost=[]
        for n in range(129):
            B=1-Q(n,128)
            values=[Q(0),loss(s,t,beta,0),loss(s,t/2,beta,B),loss(s,t/2,beta,-B)]
            if not drift:assert max(values)==a*B*B/20
            cost.append(values)
        assert (cost[128][1]!=0)==bool(drift)
        laws.append(dict(pos0=fl[0],pos1=fl[1],neg=fl[269],beta=beta,values=cost))
        print('Transfer',drift,'beta',beta,'no site',cost[0][1],'mergers',cost[18][2:])
    return laws
def audit():
    # Actual orientations, conditional on the parent.
    def delta(p,q):
        w=Q(p+q,256)
        g=loss(w,1-w,Q(p-q,p+q),Q(220-p+q,256-p-q))
        assert g==Q((9*p-119*q)**2,4096*(p+q)*(256-p-q))
        return g
    D={(p,q):delta(p,q)for p in range(239)for q in range(19)if 0<p+q<256}
    assert [k for k,v in D.items()if not v]==[(119,9)]
    e=min(t for t in D.values() if t)
    assert e==Q(1,4096*13135)
    cells=[k for k,v in D.items()if v==e]
    assert cells==[(66,5),(172,13)]
    print('Sharp conditional',e,'packet',e/588,'witness',cells)
    # Verify gap inside actual triggered site and an actual realizable address.
    row=expand(grid(18));chosen=[];rest=[]
    for sign,count in [(0,66),(1,5)]:
        indices=[i for i in I if not row[i] and h[i]==sign]
        chosen+=indices[:count];rest+=indices[count:]
    assert len(chosen)==71 and len(rest)==185
    assert not set(chosen).intersection(rest)
    # Direct construction. The chosen words are available by the low eight
    # chronological phase bits plus top bit, or by their nine raw flags.
    flag=[int(i in chosen) for i in I]
    for i in I:
        assert (w[i] in {w[j] for j in chosen})==bool(flag[i])
    return dict(least=e,packet=e/588,words=sorted(w[i]for i in chosen))
def irr():
    # e = (1-sqrt(112/151))/2. Field pair denotes A+B e.
    def timesE(x):return (-Q(39,604)*x[1],x[0]+x[1])
    def pol(i,j):return (18*i-17*j,256*(j-i))
    # Matching both coefficients is exact since 112/151 is nonsquare.
    q={pol(x,y):(x,y)for x in range(18)for y in range(19)}
    sizes=[]
    for x in range(257):
        for y in range(257):
            p=q.get(timesE(pol(x,y)))
            if p and 0<=x-p[0]<=239 and 0<=y-p[1]<=238:
                sizes.append((x,y,p))
    assert sizes==[(0,0,(0,0)),(256,256,(17,18))]
    e=(1-sqrt(112/151))/2
    assert 17<256*e<18
    print('Weighted cell split / exact field',sizes,'probability of setting 18 %.12f'%(256*e-17))
    return dict(splits=sizes,prob18=256*e-17)
def channels():
    # Joint masses are counts divided by twelve in this exact family.
    tested=0
    def compositions(n):return [(i,j,n-i-j) for i in range(n+1)for j in range(n+1-i)]
    for A in compositions(6):
        for B in compositions(6):
            v=[(Q(i+j,12),Q(i-j,i+j))for i,j in zip(A,B) if i+j]
            u=sum(m*abs(y)for m,y in v)
            c=sum(m*y*y for m,y in v)
            assert u*u<=c<=u
            scores=[]
            for mask in range(1,1<<len(v)):
                p,signed=map(sum,zip(*[(m,m*y)for j,(m,y)in enumerate(v)if mask>>j&1]))
                scores.append(loss(2*t,t*p,0,b*signed/p))
            assert max(scores)>=a*b*b*u*u/20
            if u*u==c:assert max(scores)==a*b*b*u*u/20
            if u:
                high=sorted(((abs(y),m)for m,y in v),reverse=True)
                threshold=max(sum(y*m for y,m in high[:j])/(2+sum(m for y,m in high[:j]))for j in range(1,len(high)+1))
                allocation=[t*m*max(0,y/threshold-1)for y,m in high]
                assert sum(allocation)==2*t
                randomized=sum(loss(s,t*m,0,b*y)for s,(y,m)in zip(allocation,high))
                assert randomized==t*b*b*sum(m*y*max(0,y-threshold)for y,m in high)
                assert randomized>=max(scores) and randomized>=a*b*b*c/12
                if c==u*u:assert randomized==a*b*b*u*u/12
            tested+=1
    print('Three-output kernels',tested,'subsets and stochastic recodings pass')
    points=[]
    for j in range(101):
        u=Q(j,100);z=score(b*u)
        points.append(dict(u=u,robust=a*b*b*u*u/20,price=1-density(u),**z))
    return points
if __name__=='__main__':
    save('price',dict(laws=frontier(),gap=audit(),weighted=irr(),kernels=channels()))
    print('PASS')
