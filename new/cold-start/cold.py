"""Two operational interfaces. All indices refer to current roles."""
from parent import *
T={int(k):list(map(int,v)) for k,v in json.loads(Path('tapes.json').read_text()).items()}
READ={int(k):v for k,v in json.loads(Path('samples.json').read_text()).items()}
def input_table(k,M,x,y):
    R=masked(k,M)
    return (x<<2,y<<2)+tuple((r<<2)|((x>>i)&1)|((y>>i&1)<<1) for i,r in enumerate(R))
def discover(n,turn,read,tape,samples):
    """F18 only. Tap is initially known zero. Reversal is part of cost."""
    used=[];ok=False
    for t,i in enumerate(tape,1):
        used.append((i+2,0));turn(i+2,0)
        if t in samples and read('Search at '+str(t)):
            ok=True;break
    hot=acquire(n,turn,read) if ok else (0,)*n
    for i,j in reversed(used):turn(i,j)
    return cross(hot,reversed(used)),len(used),ok
def permute(M,i,j):
    p=list(range(len(M)));p[i],p[j]=j,i
    return tuple(sum(bit(M,a,b)<<l for l,b in enumerate(p)) for a in p)
def braid(M,i,j):return permute(move(M,i,j),i,j)
def plan(n):
    """Read a row, move its pivot out, then recurse."""
    if n==2:return []
    return [(i,0) for i in range(2,n)]+[(n-1,1)]+plan(n-1)
def decode(n,bits):
    assert len(bits)==math.comb(n,2)
    if n==2:return (bits[0]*2,bits[0])
    # Immediately after moving the new pivot into slot 1, the active subtable
    # equals the post-scan subtable with slot n-1 renamed 1.
    inner=decode(n-1,bits[n-1:])
    p=[0,n-1,*range(2,n-1)]
    H=graph(n,[(p[i],p[j])for i,j in combinations(range(n-1),2) if bit(inner,i,j)])
    for i in reversed(range(2,n)):H=braid(H,0,i)
    R=list(H)
    for j,v in zip([0,*range(2,n)],bits):
        if v:R[j]|=2;R[1]|=1<<j
    return tuple(R)
def run_braid(n,request,read):
    w=plan(n);bits=[read('Initial')]
    for i,j in w:request(i,j);bits.append(read('Probe'))
    answer=decode(n,bits)
    for i,j in reversed(w):request(j,i)
    return answer
def simulate(M,mode,detail=False):
    n=len(M);word=[];G=M;trace=[]
    def request(i,j):
        nonlocal G
        word.append([i,j])
        G=(move if mode=='turn' else braid)(G,i,j)
    def read(label):
        trace.append(dict(step=len(word),label=label,bit=tap(G)))
        return tap(G)
    if mode=='turn':
        assert not tap(M)
        ans,depth,hit=discover(n,request,read,T[n-2],READ[n-2])
        assert ans==visible(M) and hit==(1 in reach(M))
        assert len(word)<=2*depth+8*(math.comb(n,2)+n-3)+2*(n-2)
    else:
        ans=run_braid(n,request,read);depth=len(word)//2;hit=None
        assert ans==M and len(trace)==math.comb(n,2) and depth==len(trace)-1
    assert G==M
    return dict(start=M,answer=ans,depth=depth,hit=hit,steps=len(word),reads=len(trace),
                **(dict(word=word,trace=trace)if detail else {}))
def fixtures():
    D={}
    for key,V in BANKS.items():
        n=len(V);order=[0,1 if n==6 else 3]
        order+= [i for i in range(n)if i not in order]
        F=FORMS[n];P=tuple(V[i]for i in order)
        assert not tap(gram(F,P))
        D[key]=(F,P)
    a=json.loads(Path('data/cert.json').read_text())[-1]
    for key,G in [('Last',input_table(6,*a['witness'][-1])),('Islands',graph(8,[(0,2),(2,3),(3,4),(1,5),(5,6),(6,7)])),
                  ('Path',chain(8,[0,7,6,5,4,3,2,1])),('Cancel',cancel()[0])]:
        D[key]=(G,tuple(1<<i for i in range(len(G))))
    return D
def cancel():
    for M,x,y in product(range(8),range(1,8),range(1,8)):
        H=input_table(3,M,x,y)
        if 1 not in reach(H):continue
        g=x;R=masked(3,M);z=0;seen=set();ok=True
        while (g,z)not in seen:
            seen.add((g,z))
            for i in range(3):
                if g>>i&1:
                    g^=R[i];z^=1<<i
                    if (y&z).bit_count()%2:ok=False
        if ok:return H,(M,x,y),len(seen)
def main():
    print('infinite repeated sweep miss',cancel())
    cases={}
    for key,(F,P) in fixtures().items():
        G=gram(F,P)
        cases[key]={m:simulate(G,m,True) for m in ['turn','braid']}
        print(key,[(m,x['reads'],x['steps'],x['depth'])for m,x in cases[key].items()])
    write('traces',cases)
    for n in range(3,7):
        results=set();maxcost=0
        for r in range(1<<math.comb(n,2)):
            M=masked(n,r)
            if not tap(M):
                s=simulate(M,'turn')
                maxcost=max(maxcost,s['reads'])
            w=simulate(M,'braid',True)
            results.add(tuple(e['bit'] for e in w['trace']))
        assert len(results)==1<<math.comb(n,2)
        print(n,'braid bijection',len(results),'cold composite worst reads on these inputs',maxcost)
if __name__=='__main__':main()
