"""One fixed contact list opening all seven comparisons on both original banks."""
from gate import *
from network import pairs,edges
E=pairs(8)
roots=[sum(1<<j for j,(x,y)in enumerate(E)if B[g[x]][g[y]])for g in ROSTER.values()]
line=[e for e in E if e[1]-e[0]==1]
mask=sum(1<<E.index(a)for a in line)
menu=line+[(y,x)for x,y in line]
def bit(i,j):return 1<<E.index(tuple(sorted((i,j))))
def act(g,i,j):
    if not g&bit(i,j):return g
    return g^sum(bit(j,k) for k in range(8) if k!=i and k!=j and g&bit(i,k))
def shortest(init):
    q=deque([init]);seen={init:()}
    while q:
        x=q.popleft()
        if all(a&mask==mask for a in x):return seen[x],len(seen)
        for p in menu:
            y=tuple(act(a,*p)for a in x)
            if y not in seen:seen[y]=seen[x]+(p,);q.append(y)
        assert len(seen)<3000000
if __name__=='__main__':
    for z in [[roots[0]],[roots[1]],roots]:
        w,n=shortest(tuple(z));print('initial',z,'steps',len(w),'path',w,'visited',n,flush=True)
def deploy(t,g,w):
    z=ports(J,names(8),ROSTER[t]);p=names(8);v=p[:];sign=[None]*8
    S=list(zip(ROSTER[t],SIG));origin=S.copy()
    def put(e):return emit(z,e)
    signs=[put(f'word("{spell(x)}")')for x in ROSTER[t]]
    states=[];bits=[];expected=[];err=[]
    def frame(g,step):
        assert all(dot(S[i],S[j])==bool(g&bit(i,j))for i,j in E)
        states.append(dict(g=g,cmd=step,values=list(map(literal,S))))
    frame(g,None)
    for k,(i,j) in enumerate(w+w[::-1]):
        h=dot(S[i],S[j]);bits.append(put(f'compare({v[i]},{v[j]})'));expected.append(h)
        v[j]=put(f'turn({v[i]},{v[j]})')
        if h:
            S[j]=mul(S[j],S[i],k>=len(w))
            for _ in range(3 if k>=len(w) else 1):signs[j]=put(f'enact({signs[j]},{signs[i]})')
        g=act(g,i,j);frame(g,[i,j,h])
        if k+1==len(w):
            assert g&mask==mask
            for a,b in line:bits.append(put(f'compare({v[a]},{v[b]})'));expected.append(1)
    for x in range(8):
        for y in p:err.append(put(f'other(compare({v[x]},{y}),compare({p[x]},{y}))'))
        err.append(put(f'enact({signs[x]},"sign")'))
    assert origin==S
    z+=['read hits = '+vec(bits),'read need = '+vec(expected),'read diff = '+vec(err),
        'prove force(other(hits,hits),0,other(hits,need),0)','prove force(other(diff,diff),0,diff,0)']
    out=run(z,'Line'+t)
    assert out['hits']==expected and not any(out['diff'])
    print(t,'hits on six offers',expected[:len(w)],'all seven live on the same line, returned all signs')
    return states
if __name__=='__main__':
    save('line.json',json.dumps({t:deploy(t,g,w) for t,g in zip(ROSTER,roots)},separators=(',',':'))+'\n')
