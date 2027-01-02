from menu import *
def execute(i,tree,menu):
    f=[(v,0) for v in start]
    path=[];word=[];tr=[];span0=empty
    while tree:
        a=tree[0]
        if a<0:
            assert len(tree)==2
            j=-1-a;v=menu[j]
            f=[(T(v,x),s^(B(v,x)&coc(v,x))) for x,s in f]
            word.append(j)
            tree=tree[1]
        else:
            assert len(tree)==3
            k=[x for x,s in f].index(a)
            x,s=f[k];y=2-A[x][i] if s else A[x][i]
            tr.append((tuple(word),k,x,s))
            if y!=1:span0=grow(span0,x)
            path.append(y)
            tree=tree[1+(y!=1)]
    assert len(span0)==16
    return bytes(path),tuple(word),tr
def run(plans):
    out={}
    for a,tree in plans.items():
        menu=E+([a] if a else [])
        t=len(inspect(menu))+2
        r=[execute(i,tree,menu) for i in range(4320)]
        p,w,tr=zip(*r)
        assert len(set(p))==len(p)
        h=Counter((len(x),len(y),y.count(8)) for x,y in zip(p,w))
        assert max(map(len,w))==t and max(map(len,p))==19 and sum(map(len,p))==49680
        assert sum(k for (b,c,d),k in h.items() if b+c==19+t)==16
        assert len({tuple(x[:18]) for x in p})==4312
        print(a,max(b+c for b,c,d in h),sum(map(len,w)),max(d for b,c,d in h),sum(d*k for (b,c,d),k in h.items()),sum(k for (b,c,d),k in h.items() if d),max(b+c+d for b,c,d in h))
        out[a]=[[*k,n] for k,n in sorted(h.items())]
    save('costs.json',out)
if __name__=='__main__':run({int(k):p for k,p in json.load(open(D/'plans.json')).items()})
