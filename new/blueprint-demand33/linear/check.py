"""Deterministic checks. All tables and query plans regenerate from admitted key positions."""
import os
from proof33 import *
from pathlib import Path
import subprocess,sys,hashlib,struct
here=Path(__file__).resolve().parent

def test(K,h,runner,X):
    m=minimum(h);trials=0;length=0;maxlen=0;maxweight=0
    for x in X:
        for lie in range(-1,m):
            count=0
            def ask(mask,offset):
                nonlocal count,maxweight
                assert 0<=mask<1<<(10+h)
                maxweight=max(maxweight,mask.bit_count())
                out=((mask&x).bit_count()%2)^offset^int(count==lie)
                count+=1
                return out
            actual=runner(ask)
            assert actual==x and count<=m,(actual,x,h,lie,count)
            length+=count;maxlen=max(maxlen,count)
            trials+=1
    print('adaptive h/reads/trials/total inquiries/largest queried support',h,maxlen,trials,length,maxweight)
def profile(node):
    if isinstance(node,int):return 0,1
    a,b=profile(node[1]);c,d=profile(node[2]);return max(a,c,node[0].bit_count()),1+b+d

def check():
    raw=(Path(os.environ.get('DEMAND33',here.parent/'generated/derived.bin'))).read_bytes()
    Y=struct.unpack('<8192Q',raw)
    K=[k for k in range(1024) if any(x!=k<<48 for x in Y[8*k:8*k+8])]
    delta={k:tuple(y^(k<<48) for y in Y[k*8:k*8+8]) for k in K}
    G=audit(K)
    assert set(G)==set(range(1,1024))-{x^y for x in K for y in K if delta[x]!=delta[y]}
    print('labels / residual classes / safe increments / first',len(K),len(set(delta.values())),len(G),G[0])
    for h in [0,3]:
        words=[k<<h|l for k in K for l in range(1<<h)]
        M=fixed(K,h);known={}
        assert len(M)==minimum(h,True)
        for x in words:
            output=sum(((x&u).bit_count()%2)<<j for j,u in enumerate(M))
            for bad in [0]+[1<<j for j in range(len(M))]:
                assert output^bad not in known
                known[output^bad]=x
        print('nonadaptive h, masks, transcripts',h,M,len(known))
        # Two lies can invalidate a decoder even on this protected code.
        overlap=None
        for a in range(len(M)):
            for b in range(a):
                y=output^(1<<a)^(1<<b)
                if y in known and known[y]!=x:overlap=(x,a,b,known[y]);break
            if overlap:break
        assert overlap;print('two lies: source, flipped positions, wrong decode',overlap)
    for h,wt in [(0,2),(3,3),(4,None)]:
        tree,f,b=search(K,h,wt)
        degree,nodes=profile(tree)
        print('short h, max support, nodes, failed substates, backtracks',h,degree,nodes,f,b)
        print('decision SHA256',hashlib.sha256(str(tree).encode()).hexdigest())
        if wt:assert degree<=wt
        test(K,h,lambda ask:short_read(K,h,tree,ask),[k<<h|l for k in K for l in range(1<<h)])
    _,d,_=fibers(K);print('mask discrepancy histograms',[sorted(Counter(row).items()) for row in d])
    for q in range(13,25):
        P=plan(K,q);h=(1<<q)//231-q-1
        assert minimum(h)==h+q and minimum(h+1)>h+q+1
        print('q, maximum h, checked prefix splits',q,h,len(P[0]))
        if q in (13,14):
            for l in ([5,h] if q==13 else [h]):
                X=[k<<l|((1<<l)-1 if k&1 else 0) for k in K[::(1 if q==13 else 19)]]
                test(K,l,lambda ask:long_read(l,q,P,ask),X)
    p=subprocess.run(['lean','-DwarningAsError=true','Robust.lean'],cwd=here,capture_output=True,text=True)
    assert not p.returncode and 'sorryAx' not in p.stdout,p.stdout
    print(p.stdout,end='')
if __name__=='__main__':
    if not __debug__:raise RuntimeError('assertions required')
    if '--emit' in sys.argv:check()
    else:
        data=subprocess.check_output([sys.executable,'-B',str(here/'check.py'),'--emit'])
        assert data==(here/'replay.log').read_bytes()
        print('PASS adaptive + nonadaptive affine one-error theorem, finite controls and Lean')
