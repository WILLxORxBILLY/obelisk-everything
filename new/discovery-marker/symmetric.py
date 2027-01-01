"""Obtain the sign from transport before consulting any archive codes or outputs."""
from itertools import permutations
from pathlib import Path
import sys,json
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'discovery-self'))
from transport import model
def orbit(W,root):
    P={w[:i] for w in W for i in range(len(w)+1)}
    group=[u+(4,) for u in permutations(range(4)) if {u[j] for j in root}==root]
    def rep(w):return min(tuple(u[j] for j in w) for u in group)
    terminals=sorted({rep(w) for w in W})
    assert all(W[rep(w)]==W[w] for w in W)
    target=sum(W[w]<<j for j,w in enumerate(terminals))
    opts=[]
    for A in [root,set(range(4))-root,set(range(4)),set()]:
        def comp(w):
            while w and w[-1] in A:w=w[:-1]
            return rep(w)
        blocks={}
        for w in P:blocks.setdefault(comp(w),set()).add(w)
        # The correction may not consult a terminal row. Silence and denial hold.
        usable=sorted(k for k,v in blocks.items() if not v.intersection(W))
        d={0:(0,1,[])};trials=0;columns=[]
        for k in usable:
            v=sum((sum(a in A and comp(w[:i])==k for i,a in enumerate(w))%2)<<j for j,w in enumerate(terminals))
            columns.append(v)
            if not v:continue
            for z,(price,count,seen) in list(d.items()):
                trials+=1
                r=price+len(blocks[k])
                if z^v not in d or r<d[z^v][0]:d[z^v]=(r,count,seen+[k])
                elif r==d[z^v][0]:
                    _,h,b=d[z^v];d[z^v]=(r,h+count,b)
        entry=dict(roles=sorted(A),components=len(blocks),allowed=len(usable),syndromes=len(d),
                   trials=trials,columns=columns)
        if target in d:
            r,h,seen=d[target]
            Q=sorted(w for k in seen for w in blocks[k])
            entry.update(support=r,ties=h,read=Q,generators=seen)
        opts.append(entry)
    win,=[e for e in opts if 'support' in e]
    assert win['ties']==1
    Q=set(win['read']);A=set(win['roles'])
    for w in W:
        z=0
        for j,a in enumerate(w):
            if a in A:
                assert (w[:j] in Q)==(w[:j+1] in Q)
                z^=w[:j] in Q
        assert z==W[w]
    return dict(root=sorted(root),proofs=opts,roles=sorted(A),read=sorted(Q))
def main():
    data={m:orbit(dict((tuple(w),v) for w,v in W),{i for i in range(4) if m>>i&1})
          for m,W in model()['cases']}
    for m,f in data.items():
        for p in permutations(range(4)):
            z=data[sum(1<<p[j] for j in f['root'])]
            a=p+(4,)
            assert sorted(tuple(a[i] for i in w) for w in f['read'])==z['read']
            assert sorted(p[j] for j in f['roles'])==z['roles']
    print(json.dumps(data,separators=(',',':'),sort_keys=True))
if __name__=='__main__':main()
