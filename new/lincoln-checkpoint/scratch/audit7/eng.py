# My own engine. A thing carried = its PROFILE (what each start item reads on it, and what y reads on it).
# So "up to equal readings" is built in; the start table may be degenerate, and y may have any readings on the start.
import itertools, sys
class Sys:
    def __init__(s,n,E,Y=None):
        s.n=n; s.adj=[0]*n
        for i,j in E: s.adj[i]|=1<<j; s.adj[j]|=1<<i
        s.Y=list(range(1,2**n)) if Y is None else list(Y)   # y = its readings on the start (bit i = item i is other to y)
    def start(s): return tuple(s.Y)                         # y's copy: start readings = Y, y-reading = 0 (bit n)
    def step(s,st,L):                                       # L<n: item L acts. L==n: y acts
        n=s.n; out=[]
        for y,p in zip(s.Y,st):
            if L<n:
                if p>>L&1: p^=s.adj[L]|((y>>L&1)<<n)
            else:
                if p>>n&1: p^=y
            out.append(p)
        return tuple(out)
    def ask(s,st): return tuple(p>>s.n&1 for p in st)
    def bfs(s,cap=3_000_000):
        st=s.start(); seen={st:None}; fr=[st]; Q={s.ask(st):st}; d=0; dep={s.ask(st):0}
        while fr and len(seen)<cap:
            d+=1; nx=[]
            for u in fr:
                for L in range(s.n+1):
                    v=s.step(u,L)
                    if v not in seen:
                        seen[v]=(u,L); nx.append(v); q=s.ask(v)
                        if q not in Q: Q[q]=v; dep[q]=d
            fr=nx
        s.seen=seen; s.Q=Q; s.dep=dep
        return len(Q), not fr
    def word(s,q):
        v=s.Q[q]; w=[]
        while s.seen[v]: v,L=s.seen[v]; w.append(L)
        return w[::-1]
def rank(rows):
    b=[]
    for v in rows:
        for x in b: v=min(v,v^x)
        if v: b.append(v)
    return len(b)
def comps(n,E):
    c=list(range(n))
    for _ in range(n):
        for i,j in E: c[i]=c[j]=min(c[i],c[j])
    return [[i for i in range(n) if c[i]==k] for k in sorted(set(c))]
