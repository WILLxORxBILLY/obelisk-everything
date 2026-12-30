"""Exact profile effects via a fixed successful start, including continual reversible widths."""
from collections import Counter,defaultdict
from fractions import Fraction as Q
from math import factorial,lcm
from pathlib import Path
import json,sys
def save(key,d):
    p=Path('certificates/'+key+'.json')
    s=json.dumps(d,sort_keys=True,separators=(',',':'))+'\n'
    if '--write' in sys.argv:p.write_text(s)
    assert s==p.read_text(),key
def B(x,y):
    return ((((x&0x55)<<1)|((x&0xaa)>>1))&y).bit_count()%2

def karp(graph,weights):
    n=len(graph)
    den=lcm(*(v.denominator for v in weights))
    A=[[(i,int(w*den)) for i,w in row] for row in graph]
    dist=[[0]*n]
    for _ in range(n):
        d=dist[-1]
        dist.append([max(d[i]+w for i,w in row) for row in A])
    val=max(min(Q(dist[n][v]-dist[k][v],(n-k)*den) for k in range(n)) for v in range(n))
    audit(graph,val)
    return val

def audit(graph,val):
    n=len(graph)
    den=lcm(val.denominator,*(w.denominator for row in graph for i,w in row))
    edges=[[(i,int((w-val)*den)) for i,w in row] for row in graph]
    h=[0]*n
    for _ in range(n-1):h=[max([h[v]]+[h[i]+w for i,w in row]) for v,row in enumerate(edges)]
    tight=[[i for i,w in row if h[i]+w==h[v]] for v,row in enumerate(edges)]
    assert all(h[i]+w<=h[v] for v,row in enumerate(edges) for i,w in row)
    active=set(range(n))
    for _ in range(n):active={v for v in active if active.intersection(tight[v])}
    assert active and val>0
    return val

def run(N,L):
    n=1<<N
    hit=[[a for a in range(1,n) if B(y,a)] for y in range(n)]
    sub=[(0,)]
    idx={sub[0]:0}
    joins=[]
    while len(joins)<len(sub):
        W=sub[len(joins)]
        row=[]
        for a in range(n):
            R=W if a in W else tuple(sorted(W+tuple(a^w for w in W)))
            j=idx.get(R)
            if j is None:
                j=len(sub);sub.append(R);idx[R]=j
            row.append(j)
        joins.append(row)
    group=defaultdict(list)
    states=[(0,1)]; group[0].append(0)
    for j,W in enumerate(sub[1:],1):
        for w in W:
            y=1^w
            if any(B(y,a) for a in W) and any(B(1,a) for a in W):
                group[j].append(len(states));states.append((j,y))
    ix={z:i for i,z in enumerate(states)}
    r=[len(sub[j]).bit_length()-1 for j,y in states]
    # Every command to (W,y) has the same previous endpoint y+a, hence
    # a single possible equal-rank source. Keep different letters separate.
    trans=[defaultdict(list) for _ in states]
    for i,(j,y) in enumerate(states):
        for a in hit[y]:
            u=ix[joins[j][a],a^y]
            trans[u][a].append(i)
    graph=[[tuple(z) for z in row.values()] for row in trans]
    del trans
    rates={0:Q(0)}
    rates_by_rank=defaultdict(Counter)
    dual=None
    for j,vertices in group.items():
        if j==0:continue
        rank=r[vertices[0]]
        ip={v:k for k,v in enumerate(vertices)}
        weights=set();arcs=[]
        for v in vertices:
            alist=[]
            for pr in graph[v]:
                interior=[i for i in pr if i in ip]
                assert len(interior)==1
                assert all(r[i]==rank-1 for i in pr if i not in ip)
                price=sum((rates[states[i][0]] for i in pr if i not in ip),Q(0))
                alist.append((ip[interior[0]],price));weights.add(price)
            assert len(alist)==1<<(rank-1)
            arcs.append(alist)
        rates[j]=Q(1) if rank==1 else karp(arcs,weights)
        rates_by_rank[rank][str(rates[j])]+=len(vertices)
        if rank==N:
            dual=[[[u,str(w)] for u,w in row] for row in arcs]
    assert all(rates[j]>0 for j in group if j)
    def globalize(s,k):
        v=s*(n-1)
        assert v%(1<<(N-k))==0
        return v//(1<<(N-k))
    # Build an independent two-layer graph of parity-sensitive edge prices.
    # A totally silent sector has one possible phase at each endpoint.
    silent={j:all(not B(x,y) for x in sub[j] for y in sub[j]) for j in group}
    for j,vertices in group.items():
        if j==0:continue
        rank=r[vertices[0]]
        if rank==1:continue
        nodes=[(v,h) for v in vertices for h in range(2) if not silent[j] or h==B(1,states[v][1])]
        ip={key:k for k,key in enumerate(nodes)}
        arcs=[]
        for v,h2 in nodes:
            h=h2^1
            alist=[]
            for pr in graph[v]:
                price=Q(0)
                for i in pr:
                    l,y=states[i]
                    if l==j:prev=ip[i,h]
                    elif not silent[l]:price+=rates[l]/2
                    elif h==B(1,y):price+=rates[l]
                alist.append((prev,price))
            arcs.append(alist)
        audit(arcs,rates[j] if silent[j] else rates[j]/2)
    print(N,'phase double covers and all tight cycles certified')
    asym=[]
    for k in range(1,N+1):
        lead=Counter()
        for q,num in rates_by_rank[k].items():lead[q]=globalize(num,k)
        total=sum(Q(q)*count for q,count in lead.items())/(2*factorial(k))
        asym.append(dict(rank=k,classes=dict(lead),leading=str(total)))
    dated=1
    w=c=birth=[1]+[0]*(len(states)-1)
    layers=[]
    for t in range(1,L+1):
        w=[sum(w[i] for p in row for i in p) for row in graph]
        nxt=c.copy()
        for v,row in enumerate(graph):
            best=c[v]
            for pred in row:
                if len(pred)==1:best=max(best,c[pred[0]])
                else:best=max(best,sum(c[i] for i in pred))
            nxt[v]=best
        c=nxt
        birth=[max((sum(birth[i] for i in p) for p in row),default=0) for row in graph]
        named=defaultdict(Counter)
        for i,k in enumerate(r):
            if birth[i]:named[k][birth[i]]+=1
        extra=sum(m*globalize(z,k) for k,a in named.items() for m,z in a.items())
        dated+=extra
        assert sum(w)==(n//2)**t
        counts=defaultdict(Counter);slots=defaultdict(Counter)
        for i,k in enumerate(r):
            if w[i]:counts[k][w[i]]+=1
            if c[i] and k:slots[k][c[i]]+=1
        profile=[];size=1;total=0
        for k in range(1,N+1):
            if k not in slots:continue
            h={v:globalize(s,k) for v,s in counts[k].items()}
            a={v:globalize(s,k) for v,s in slots[k].items()}
            size+=sum(k0*v for k0,v in a.items())
            occ=sum(k0*v for k0,v in h.items());total+=occ
            profile.append(dict(rank=k,counts=h,slots=a,words=occ))
        endpoint={}
        for y in range(1,n):
            k='same' if y==1 else ('hit' if B(1,y) else 'silent')
            b=w[ix[len(sub)-1,y]]
            assert endpoint.setdefault(k,b)==b
        assert total==sum(row['words'] for row in profile)
        formula=1
        for j in range(1,N):formula*=max(0,2**t-2**j)
        assert sum(endpoint[k]*(1 if k=='same' else n//2 if k=='hit' else n//2-2) for k in endpoint)==formula
        layers.append(dict(t=t,by_rank=profile,words=total,width=size,dated=dated,layer=extra,dated_peak=max(birth),private=max(max(birth),layers[-1]["private"] if layers else 1),endpoints=endpoint))
    print('rank',N,'fixed-start states',len(states),'effects including identity',1+sum(sum(x['classes'].values()) for x in asym))
    print('asymptotic',asym[-1], 'rank',N)
    for t in ([3,4,8] if N<6 else [8,10]):
        print(t,{k:v for k,v in layers[t-1].items() if k!='by_rank'})
    return dict(N=N,subspaces=len(sub),states=len(states),layers=layers,asymptotic=asym,arcs=dual)
if __name__=='__main__':
    for N,T in [(2,16),(4,24),(6,12)]:save('rank'+str(N),run(N,T))
