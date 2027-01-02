import itertools
exec(open('/tmp/claude-0/s/503938981348/scratchpad/work/ground/s91/start.py').read().split('for r,joints')[0])
r=5; S={single(r,i,d):f"{'xj'[d-1]}{i+1}" for i in range(r) for d in(1,2)}; S[on(r,range(5))]='J'
goal=(2,2,1,0,0); par={u:None for u in S}; fr=list(S)
while goal not in par:
    nx=[]
    for u in list(par):
        for v in fr:
            if B(u,v):
                w=add(u,v)
                if w not in par: par[w]=(u,v); nx.append(w)
    fr=nx
names=dict(S); out=[]
def go(u):
    if u in names: return names[u]
    a,b=par[u]; x,y=go(a),go(b); n=f"m{len(out)+1}"; names[u]=n; out.append((n,x,y,u)); return n
go(goal); [print(o) for o in out]
