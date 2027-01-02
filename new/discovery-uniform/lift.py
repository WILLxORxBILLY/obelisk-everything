from relation import *
from compact import space,pack,evalnet
import os,json
def load(Y):
    D,shift,b=extract(Y)
    movement=[[r[j]^r[b] for j in range(8)] for r in D]
    inv=[]
    for x,R in enumerate(D):
        for a,y in enumerate(R):
            z=x^(y>>shift&1023)
            if z==x:t=a
            else:t,=[j for j,w in enumerate(D[z]) if (z^(w>>shift&1023))==x]
            inv.append(z*8+t)
    assert all(inv[i]==i or inv[inv[i]]==i for i in range(len(inv)))
    dh=[(j^v)&7 for j,v in enumerate(inv)]
    V=[pack(x>>j&1 for r in movement for x in r) for j in range(64)]
    inc=space(V)
    W=[inc(pack(x>>j&1 for x in dh)) for j in range(3)]
    print('request xor from motion',W)
    return inv,W
from history import native,H,dump,column
from discover import Net,Span
def extend(g,W,swapped):
    n=Net(13)
    n.nodes=list(g['nodes'])
    n.index={tuple(t):i+15 for i,t in enumerate(n.nodes)}
    n.roots=g['roots'].copy()
    for j,L in enumerate(W):
        n.roots.append(n.parity([(2 if swapped else 12)+j]+[n.op('other',n.roots[i],(i-43 if swapped else i-46) if 48<=i<58 else 0) for i in L]))
    n.roots+=n.roots[48:58]
    return n.result()
def select(Y):
    D,s,b=extract(Y)
    g=json.loads(Path('banks/full.json').read_text())
    n=Net(13);v=list(range(12))
    for op,a,c in g['nodes']:v.append(n.op(op,v[a],v[c]))
    base=[v[j] for j in g['roots'][64*b:64*b+64]]
    out=[[j] for j in base]
    cmd=[1]
    for j in range(12,15):
        hi=[n.op('change',x,j) for x in cmd]
        cmd=[n.op('other',x,y) for x,y in zip(cmd,hi)]+hi
    for k in range(8):
        B=Span();V=[];signals=[]
        z=[pack((r[k]^r[b])>>j&1 for r in D) for j in range(64)]
        for j,t in enumerate(z):
            if B.add(t):
                V.append(t)
                signals.append(n.op('change',cmd[k],n.op('other',base[j],v[g['roots'][64*k+j]])))
        f=space(V)
        for j,u in enumerate(z):out[j].extend(signals[i] for i in f(u))
    n.roots=[n.parity(w+([i-46] if 48<=i<58 else [])) for i,w in enumerate(out)]
    return n.result()
def check(g,expected,tag,nat=False,peer=False,mask=None):
    m=g['k'];N=1<<m
    xs=[pack((x>>i)&1 for x in range(N)) for i in range(m)]
    if m==13 and not peer:xs=xs[3:]+xs[:3]
    val=evalnet(g,N,xs)
    assert len(expected)==len(g['roots'])
    for i,x in zip(g['roots'],expected):
        assert (val[i]^x)&(mask if mask!=None else (1<<N)-1)==0,(tag,i)
    print(tag,len(expected),g['ands'],len(g['nodes'])-g['ands'],flush=True)
    if nat:
        L=[H,'read v0 = '+column(0,N),'read v1 = '+column((1<<N)-1,N)]
        for i,x in enumerate(xs,2):L.append(f'read v{i} = '+column(x,N))
        for i,(op,a,b) in enumerate(g['nodes'],m+2):L.append(f'v{i} = {op}(v{a},v{b})')
        if mask!=None:L.append('read admitted = '+column(mask,N))
        for j,(i,x) in enumerate(zip(g['roots'],expected)):
            L.append(f'miss{j} = other(v{i},'+column(x,N)+')')
            L.append('prove force('+('admitted,1' if mask!=None else 'v0,0')+f',miss{j},0)')
        native(tag,'\n'.join(L)+'\n')
if __name__=='__main__':
    Y=read(os.environ['F']);inv,W=load(Y);D,s,b=extract(Y)
    target=[pack(y>>j&1 for y in Y) for j in range(64)]+[pack(y>>j&1 for y in inv) for j in range(13)]
    peer=json.loads(Path(os.environ['PEER']).read_text())
    check(dict(k=13,nodes=peer['gates'],roots=peer['outputs'],ands=sum(op=='change' for op,a,b in peer['gates'])),target,'Peer',peer=True)
    T=[pack(r[a]>>j&1 for r in D) for a in range(8) for j in range(64)]
    for tag in ['live','full']:
        g=json.loads(Path('banks/'+tag+'.json').read_text())
        check(g,T,tag+'Bank',True,mask=pack(bool(any(r)) for r in D) if tag=='live' else None)
    for name,g in [('shared',select(Y)),('small',json.loads(Path('../discovery-free/low/small1/net.json').read_text()))]:
        h=extend(g,W,name=='small')
        check(h,target,name,name=='small',peer=name=='small')
        dump(name+'.json',h)
