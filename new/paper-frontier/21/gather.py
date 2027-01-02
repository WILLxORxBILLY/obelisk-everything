"""Construct the silent cyclic factor on an actual word, independent of the lower search."""
from rotate import G,r,W,check,run
import json
def shift(w,i):return w[i:]+w[:i]
def touches(a,b):return a==b or (G[a]>>b)&1
def normalize(w):
    order=[9,3,8,0,5,10]
    def price(w):return [len(w)]+[w.count(i) for i in order]
    def change(w):
        for a in order[::-1]:
            for i,x in enumerate(w):
                if x!=a:continue
                v=shift(w,i);j=v.index(a,1)
                m=v[1:j];tail=v[j+1:]
                R=[i for i,x in enumerate(m) if touches(a,x)]
                if not R:return m+tail
                if len(R)==1:
                    k=R[0];b=m[k]
                    if a!=9 and b==order[order.index(a)-1]:continue
                    return m[:k]+[b,a,b]+m[k+1:]+tail
                if a==10 and 5 not in m:
                    t=[x for x in m if x in [2,7]]
                    u=[x for x in m if x not in [2,7]]
                    while True:
                        s=t[:]
                        for l in range(len(t)-1):
                            if t[l]==t[l+1]:t=t[:l]+t[l+2:];break
                        if s!=t:continue
                        if len(t)<4:break
                        t=t[2:4][::-1]+t[4:]
                    if len(t)==1:t=t+[a]+t
                    elif len(t)==2:t=[t[1],a,t[0],t[1]]
                    return u+t+tail
        return w
    while True:
        v=change(w)
        if w==v:return v
        assert price(v)<price(w)
        check(G,r,v)
        w=v
def gather(w):
    w=normalize(w)
    n=len(w)
    def interval(w):
        J=[i for i,x in enumerate(w) if x==9]
        for p in range(4,9):
            if not any(w[j]==6 for j in range(J[1],J[4])):return
            left=[i for i in range(1,J[p+1]) if w[i] in [1,4,6]]
            assert len(left)>=p+2
            layers=[J[1:p+1]]
            for a in [3,8,0]:
                b=layers[-1]
                layers.append([i for i in range(b[0],b[-1]) if w[i]==a] if b else [])
                assert len(layers[-1])<=max(0,len(b)-1)
            if not layers[-1] and p<8:continue
            assert len(layers[-1])<=1
            selected=set(left+sum(layers,[]))
            prev=set()
            for i in reversed(range(n)):
                if i not in selected and any(j>i and touches(w[i],w[j]) for j in prev|selected):prev.add(i)
            inds=sorted(prev)+sorted(selected)+sorted(set(range(n))-prev-selected)
            pos={j:i for i,j in enumerate(inds)}
            assert all(pos[i]<pos[j] for j in range(n) for i in range(j) if touches(w[i],w[j]))
            out=shift([w[i] for i in inds],len(prev));check(G,r,out)
            assert len(selected)>=16
            for j in [2,5,7,10]:assert not run(G,1<<j,out[:len(selected)])[2]
            return dict(original=w,layers=[left]+layers,chosen=sorted(selected),prefix=len(selected),out=out)
    return next(d for i,x in enumerate(w) if x==9 and (d:=interval(shift(w,i))))
if __name__=='__main__':print(json.dumps(gather(W),separators=(',',':')))
