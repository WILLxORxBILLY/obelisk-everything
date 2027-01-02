"""Independent clean-frame optimization, literal finite checks and controller audit."""
from collections import deque, Counter
from itertools import combinations
from random import Random
import heapq, json
from pathlib import Path
import zero

def parity(a,b):return bin(a&b).count("1")%2
def step(g,t,n):
    return t^g if parity(g,(t>>n)|((t%(1<<n))<<n)) else t

def cost(S):
    span={0}
    even={0}
    for a in S:
        span|={x^a for x in span}
        even|={x^(a|1<<16) for x in even}
    return 0 if len(S)==1 else 2*(len(S)+int((1<<len(S))==len(span)*2==len(even)))

def exact(n=3):
    # Exhaust all actor words by BFS on images of the ordered prepared basis.
    identity=tuple(1<<(i+n) for i in range(n))
    Q=deque([identity])
    dist={identity:0}
    while Q:
        F=Q.popleft()
        for g in range(1,1<<(2*n)):
            G=tuple(step(g,t,n) for t in F)
            if G not in dist:
                dist[G]=dist[F]+1
                Q.append(G)
    clean={tuple(t>>n for t in F):d for F,d in dist.items() if all(not t%(1<<n) for t in F)}
    I=tuple(t>>n for t in identity)
    obs={F:1<<(sum((t&1)<<i for i,t in enumerate(F))-1) for F in clean}
    edges={}
    for F in clean:
        mult=[0]
        for t in F:mult+=[x^t for x in mult]
        # Target G differs by a right change of input basis F^{-1}.
        inv=[mult.index(t) for t in I]
        def price(G):
            h=[0]
            for t in G:h+=[x^t for x in h]
            return clean[tuple(h[i] for i in inv)]
        edges[F]=[(G,price(G)) for G in clean if G!=F]
    best={(I,1):0}
    heap=[(0,I,1)]
    while heap:
        d,F,m=heapq.heappop(heap)
        if d!=best[F,m]:continue
        for G,l in edges[F]:
            t=m|obs[G]
            if best.get((G,t),999)>d+l:
                best[G,t]=d+l
                heapq.heappush(heap,(d+l,G,t))
    for m in range(1,128,2):
        got=min(t for (F,s),t in best.items() if F==I and s&m==m)
        assert got==cost([j+1 for j in range(7) if m>>j&1])
    return [len(dist),len(clean),64]

def verify(p):
    n=p['n']
    b=p['sensor']
    S=set(p['questions'])|{b}
    # Rank from the size of the span on small cases, separate XOR pivot count on large ones.
    def dimension(xs):
        B={}
        for v in xs:
            while v and (v&-v) in B:v^=B[v&-v]
            if v:B[v&-v]=v
        return len(B)
    r=dimension(S)
    odd=dimension((a<<1)^1 for a in S)>r
    expect=0 if len(S)==1 else 2*(len(S)+int(odd and len(S)==r+1))
    if n<=4:assert cost(S)==expect
    assert len(p['ops'])*2==p['turns']==expect
    assert set(p['masks'])==S and p['masks'][0]==p['masks'][-1]==b
    assert len(p['masks'])==len(p['ops'])+1
    I=[1<<(i+n) for i in range(n)]
    F=I
    for a,(u,v) in zip(p['masks'],p['ops']):
        assert all(t%(1<<n)==0 for t in F)
        assert a==sum(parity(b,t>>n)<<i for i,t in enumerate(F))
        assert 0<u<1<<n and 0<v<1<<n
        F=[step(u|(v<<n),step(u,t,n),n) for t in F]
    assert F==I

def panels():
    tally=Counter()
    for m in range(1,1<<15):
        S=[i+1 for i in range(15) if m>>i&1]
        p=zero.compile_tour(4,S[0],S)
        verify(p)
        tally[p['construction'][0][0] if p['construction'] else 'singleton']+=1
    # Independent rank-four exception test for the induction.
    U=set(range(1,16))
    H=[{x for x in U if not parity(x,y)} for y in U]
    small=0
    for j in range(9,16):
        for S in combinations(U,j):
            S=set(S)
            assert any(len(S&h)>=6 for h in H) or any(not S&h&g for h,g in combinations(H,2))
            small+=1
    rng=Random(1243)
    for n in range(5,25):
        for _ in range(40):
            S=rng.sample(range(1,1<<n),rng.randint(1,min((1<<n)-1,4*n)))
            verify(zero.compile_tour(n,S[0],S))
            verify(zero.compile_tour(n,1,S[:1]+S))
    return dict(four=tally,rank4_dense=small,larger=1600)

def controls():
    # Use only published masks and actors. Infer all candidate effects and answers
    # by the integer product sensor, without the patch or effect tables.
    def read(b,t):
        D=1
        for i,p in enumerate([3,5,11,13,19,29]):
            if (t>>(6+i))&1:D*=p
        return int(pow(D,156,313)!=1 if b==2 else D%8 in (3,5))
    A=[1,2,4,8,16,32,27,45,14,48]
    words={s:sum(parity(a,s)<<j for j,a in enumerate(A)) for s in range(64)}
    decode={w^e:s for s,w in words.items() for e in [0]+[1<<j for j in range(10)]}
    results=[]
    for p,meta in zip(json.loads(Path('carry.json').read_text()),json.loads(Path('sensor-only.json').read_text())):
        b=p['sensor']
        ops=[g for u,v in p['ops'] for g in (u,u|(v<<6))]
        probe=meta['shifts']
        q=len(ops)//2
        halt=len(ops)+len(probe)
        calls=q+len(probe)+1
        def tag(d):
            z=d
            bits=[read(b,z)]
            for v in probe:
                z=step(v<<6,z,6)
                bits.append(read(b,z))
            return sum(x<<j for j,x in enumerate(bits)),z>>6
        E={}
        for j,g in enumerate(ops):
            patch=0
            for l in range(j+1,len(ops)):
                g=step(ops[l],g,6)
                if l%2 and l+1<len(ops):patch|=read(b,g)<<A.index(p['masks'][l//2+1])
            d=g%64
            label,c=tag(d)
            assert label and label.bit_count()>=2 and len(probe)+1-label.bit_count()>=2
            assert meta['tags'][str(label)]==j//2
            E.setdefault(label,[]).append((g^(c<<6),patch))
        assert len(E)==q
        count=active=0
        for s in range(64):
            for event in range(-1,halt+calls):
                count+=1
                t=s<<6
                answers={}
                for j,g in enumerate(ops):
                    if j%2==0:answers[p['masks'][j//2]]=read(b,t)^(event==halt+j//2)
                    if event!=j:t=step(g,t,6)
                seen=[read(b,t)^(event==halt+q)]
                for j,v in enumerate(probe):
                    if event!=len(ops)+j:t=step(v<<6,t,6)
                    seen.append(read(b,t)^(event==halt+q+j+1))
                label=sum((x^seen[0])<<i for i,x in enumerate(seen))
                raw=sum(answers[a]<<i for i,a in enumerate(A))
                if label in E:
                    active+=1
                    a=p['masks'][meta['tags'][str(label)]]
                    split=(a^b)|((b&-b)<<6)
                    measured=read(b,step(split,t,6))
                    # Predicted response for each candidate based on the saved answer.
                    (repair,patch),=[(g,w) for g,w in E[label] if read(b,step(split,g,6))^answers[a]==measured]
                    t=step(repair,t,6)
                    raw^=patch
                assert t==s<<6 and decode[raw]==s
        assert active==meta['counts']['repair']
        results.append([count,active])
    return results

if __name__=='__main__':
    print(json.dumps(dict(optimal=exact(),compiler=panels(),controller=controls()),indent=2))
