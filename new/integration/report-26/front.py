from routes import *
import random
g=random.Random(2619)
tariffs=[(22,43),(23,39),(24,38),(25,37)]
def configure():
    # Reassign singletons to balance the four length prices at once, preserving pair loads.
    def c(b):
        z=len(b)
        return sum(min(0,sum(min(j,t-4-2*size(i))for i in b)-2*tri(z)+2-(2 if j==25 and z==20 else 0))**2 for j,t in tariffs)
    a=list(map(c,blocks));best=sum(a)
    for step in range(100000):
        if not best:break
        p=g.choice([j for j,x in enumerate(a) if x]);q=g.randrange(28)
        u,v=blocks[p],blocks[q]
        i,l=g.choice(list(u)),g.choice(list(v))
        if i in v or l in u or len(u[i])!=len(v[l]):continue
        def swap(u,v):v[i],u[l]=u.pop(i),v.pop(l)
        swap(u,v)
        b,d=c(u),c(v)
        if b+d<=a[p]+a[q]:
            best+=b+d-a[p]-a[q];a[p],a[q]=b,d
        else:swap(v,u)
    print('balanced',step,best,flush=True)
    assert not best
    tags=[None]*h
    for j,b in enumerate(blocks):
        for e in b.values():
            for w in e.values():tags[w]=j
    assert None not in tags
    return tags
def fit(b,j,t):
    y=sorted(b);z=len(y)
    e=[i for i in y if len(b[i])==1]
    base={i:min(j,t-4-2*size(i))for i in y}
    if j==22:
        v=next(i for i in y if size(i)==9)
        r=[v]+[i for i in y if i!=v and i not in e[:2]]+e[:2]
        # reverse retaining 9 at first on forward and penultimate on return
        r=[v,e[0]]+r[1:-2]+[e[1]]
        return [r,r[:1:-1]+r[:2]]
    def cost(r):
        d={v:base[v]-min(z-1,m+1) for m,v in enumerate(r)}
        a=max(e,key=lambda i:d[i])
        rev=sorted((v for v in r if v!=a),key=d.get)+[a]
        return 50*(len(b[r[-1]])==2)+sum(max(0,min(z-1,m+1)-d[v])**2 for m,v in enumerate(rev)),rev
    for trial in range(16):
        g.shuffle(y);c,rev=cost(y)
        for it in range(2500):
            if not c:return [y,rev]
            u,v=g.sample(range(z),2);y[u],y[v]=y[v],y[u]
            d,r=cost(y)
            if d<=c:c,rev=d,r
            else:y[u],y[v]=y[v],y[u]
    raise ArithmeticError(j,t,z,c,base)
if __name__=='__main__':
    tags=configure()
    tp['labels']=tags
    out={}
    for j,t in tariffs:
        p=[fit(b,j,t)for b in blocks]
        x=audit(p)
        print('endpoint',j,t,x['work'],x['reads'],x['ticks'],flush=True)
        assert x['reads']==j and x['ticks']==t
        out[str(j)]=x
    emit('front',dict(labels=tags,tariffs=out))
