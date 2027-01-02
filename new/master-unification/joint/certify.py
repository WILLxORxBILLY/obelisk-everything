"""Integer and rational checks independent of the interpreter search."""
from collections import Counter
from fractions import Fraction as F
from pathlib import Path
from itertools import product
import sys,json,numpy as np
assert __debug__
p=Path(sys.argv[1]);charts=json.loads((p/'charts.json').read_text())
def hist(ys):return np.bincount(ys,minlength=8)
def encode(rows):return sum(2**i*w for i,w in enumerate(rows))
def span(A):
    R=[0]
    for a in A:
        if a not in R:R+=[x^a for x in R]
    return sorted(R)
def emit(f,o):(p/(f+'.json')).write_text(json.dumps(o,sort_keys=True,separators=(',',':'))+'\n')
def tv(W,t):
    count=np.array([int(sum(t[W==i])) for i in range(8)])
    return F(sum(abs(8*count-sum(count))),16*sum(count))
res={}
for k,z in charts.items():
    spec=json.loads(Path('../selection/data/stock'+k+'.json').read_text())
    a=np.arange(256)
    # Rebuild the two quadratic banks by successive ordered products.
    b=((a[:,None]>>np.arange(8))&1)
    B=(b@np.array(spec['rows']))%2
    q=(b.sum(1)+((b@np.triu(B[1<<np.arange(8)][:,1<<np.arange(8)],1))*b).sum(1))%2
    assert q.tolist()==z['q']
    h,acts,R,path=z['packet']
    T=lambda g,x:x^(int(B[g,x])*g)
    cur=h
    for expect in path:
        for g in acts:cur=T(g,cur)
        assert cur==expect
    assert [B[R,i] for i in path[::2]]==[0,1,0]
    assert all(T(acts[-1],T(acts[-1],i))==i for i in a)
    sets=json.loads(Path('../matching/data/spread.json').read_text())['panels'][k]
    Z=np.zeros((9,256),dtype=int)
    for j,A in enumerate(sets):Z[j,[0]+A]=1
    g=1-2*q
    assert np.array_equal(2*Z.sum(0)-1,g+16*(a==0))
    H=1-2*B
    assert np.array_equal(g@H,16*g)
    # Native membership and all complete four-comparison transcripts.
    Fmat=[]
    for A in sets:
        bas=[]
        for x in A:
            if x not in span(bas):bas.append(x)
        Fmat.extend([(encode(B[bas])==i).astype(int) for i in range(16)])
    panels=np.array(Fmat).reshape(9,16,256)
    assert np.array_equal(panels[:,0],Z)
    # Witness: subtract one null frame and put invariant compensation on odd cases.
    controls=[]
    for absent in range(1,512):
        mask=np.array([(absent>>i)&1 for i in range(9)])
        h=int(sum(mask))
        if h==9:continue
        # epsilon=1/4, denominator 32, coordinates (M,Z) indexed by 2M+Z
        src=np.zeros((256,4),dtype=int)
        src[a,2*q]=24;src[a,2*(1-q)+1]=8
        delta=8*(mask@Z)*(a!=0)-h*q
        diff=delta[:,None]*np.array([-1,1,1,-1])
        law=src+diff
        assert np.min(law)>=0 and np.all(law.sum(1)==32)
        assert np.all(law[:,:2].sum(1)==src[:,:2].sum(1))
        assert np.all(law[:,1::2].sum(1)==8)
        match=np.all((panels@diff)==0,axis=(1,2))
        assert np.array_equal(match,mask==0)
        cm=np.stack([law[q==i].sum(0) for i in [0,1]])
        total=120*h
        assert sum(cm.min(0))==sum(min(total,u-total) for u in [136*24,120*8,120*24,136*8])
        assert int(cm[0,1]+cm[0,2]+cm[1,0]+cm[1,3])==4*total
        controls.append((9-h,int(sum(cm.min(0))),4*total))
    assert len(set(controls))==8
    # Invisible perturbation, saturating the norm of the missing zero coordinate.
    W=np.array(z['W'])
    modes=np.flatnonzero(q)
    assert not np.any(panels@H[modes].T)
    assert np.all(H[modes]@g==-16)
    hazards=[tv(W,2+2*q+H[i]) for i in modes]
    assert max(hazards)>0
    # Exposure of the hidden zero row alone requires full averaging.
    assert np.all(((16*(a==0)+g)@H)[modes]==0)
    # Independent binary designs. Check both the answer and the actual charged query.
    u=B[z['axes'][:4]];v=B[z['axes'][4:]]
    X=u^v^1
    assert np.array_equal((X*v).sum(0)%2,q)
    assert np.all(q[z['C']+z['fixed']]==1)
    read=[]
    for i in range(3):
        y=[]
        for m in range(2):
            op,j=z['adaptive'][2*i+m]
            assert q[op]
            y.append(B[op]^B[z['C'][j]])
        read.append(np.where(X[i],y[1],y[0])^X[i])
    assert np.array_equal(encode(read),W)
    label=encode(list(X)+[v[0]]+read)
    assert sorted(label)==list(a)
    # Simulate every seed. Preserve exactly the signed conjugation label.
    masks=np.array(json.loads(Path('../matching/data/mask.json').read_text()))
    mult=np.zeros((2,256),int)
    for s in range(32):
        out=label^s
        first,last=masks[a^out].T
        assert np.array_equal(a^first^last,out)
        mult[q,out]+=1
    assert (mult[0]==17).all() and (mult[1]==15).all()
    # Verify the weighted witness on the actual address table.
    weights=2*Z.sum(0)-1
    assert np.all(weights*g>=1) and max(weights*g)==17
    print(k,'510 omitted submenus, all 120 invisible signs, 8192 seed paths, selected bias witness',max(hazards))
    res[k]=dict(frame=sets,law=sorted(set(controls)),hazard=str(max(hazards)),hidden=int(modes[hazards.index(max(hazards))]))
    # Same calibrated binary marginals and every singular audit. The joint
    # return flag is fair. Each conditional probability has denominator six.
    hh=H[res[k]['hidden']]
    base=2+2*q
    for sign in [-1,1]:
        dev=sign*hh
        assert np.all((base+dev>=0)&(base+dev<=6))
        assert np.all(panels@dev==0)
        assert int(g@dev)==-16*sign
        assert tv(W,base+dev)==F(4,47)
    # All 270 boundaries: close the initial zero frame under charged turns.
    queue=[tuple([0]+sets[0])];visited=set()
    while queue:
        L=queue.pop()
        if L in visited:continue
        visited.add(L)
        assert sum(q[list(L)])==0
        for j in modes:
            T0=tuple(sorted(x^int(j*B[j,x]) for x in L))
            if T0 not in visited:queue.append(T0)
    assert len(visited)==270
    assert sorted(set(sum(map(list,visited),[])))==list(np.flatnonzero(q==0))
    # Every nonzero retained sign has some skew component.
    for c in range(1,8):
        signs=1-2*((((W&c)[:,None]>>np.arange(3))&1).sum(1)%2)
        assert np.any(H[modes]@signs)
    print(k,'270 full singular frames, chosen charged direction',res[k]['hidden'],'exact costs verified')
# Independent affine sign-sum census. All 417199 subspaces of the 8-space
# are handled via echelon bases. At fixed dimension verify every possible
# restricted rank, including singular radicals.
def spaces(n,h):
    for J in __import__('itertools').combinations(range(n),h):
        piv=set(J)
        pairs=[(i,v) for i,j in enumerate(J) for v in range(j+1,n) if v not in piv]
        # small dense batches, an input address names the characters by standard bits
        a=np.arange(1<<len(pairs))[:,None]
        rows=np.broadcast_to(1<<np.array(J,dtype=int),(len(a),h)).copy()
        for ii,(i,v) in enumerate(pairs):rows[:,i]|=((a[:,0]>>ii)&1)<<v
        yield rows
census={}
def vtwo(n):
    n=int(abs(n))
    return (n&-n).bit_length()-1
for h in range(9):
    N=1<<h
    for basis in spaces(8,h):
        loc=np.arange(N)
        grid=np.zeros((len(basis),N),dtype=int)
        for i in range(h):grid^=basis[:,i,None]*((loc>>i)&1)
        sig=1-2*q[grid]
        stride=1
        while stride<N:
            u=sig.reshape(len(sig),-1,2,stride)
            f=u[:,:,0,:].copy();v=u[:,:,1,:].copy()
            u[:,:,0,:]=f+v;u[:,:,1,:]=f-v;stride*=2
        # The affine fibres of B(basis, b) have size 256/N, and signed
        # excess (16/N)*sig. Count their common binary divisibility.
        for (peak,zero),n in Counter(zip(np.max(abs(sig),axis=1),np.count_nonzero(sig==0,axis=1))).items():
            t=h-vtwo(peak);rad=h-2*t
            assert 0<=t<=4 and 0<=rad<=4-t and zero==N-(1<<(2*t))
            assert 16*int(peak)%N==0
            assert (16*int(peak)//N)%(1<<max(0,4-h+t))==0
            paid=8-t+int(t>0 and rad==0)
            # At the bound the required retained signs use 2r+1 fixed
            # directions in this space, taking a radical last if needed.
            r=8-paid
            assert r==0 or (2*r+1<=h and t>=r)
            key=(h,t,rad,paid)
            census[key]=census.get(key,0)+n
print('echelon subspaces',sum(census.values()),sorted(census.items()))
assert sum(census.values())==417199
for m in range(2,9):
    a=np.arange(1<<(2*m));d=1<<m
    u=a%d;v=a//d;Q=np.array([int(x).bit_count()%2 for x in u&v])
    x=u^v^(d-1);y=(v>>1)^(x&~v)
    for r in range(1,m):
        G=1<<r;w=y%G
        for i in (0,1):
            assert all(np.bincount(w[Q==i])==(d*d+(-1)**i*d)//(2*G))
        assert len(set(zip(x,v%2,v>>(r+1),w)))==d*d
        assert len(set(zip(x%G,w)))==G**2
print('all 28 retention prices m=2..8 and conditional group sizes PASS')
emit('controls',dict(banks=res,census=[[*k,v] for k,v in sorted(census.items())]))
