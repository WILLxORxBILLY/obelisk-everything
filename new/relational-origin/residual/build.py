"""Compile the reachable signed graphs, ordinary gate data and offline experiment."""
from carry import *
def model(t):
    u=start(t);a=[u[i]for i in port(t)]
    seen={};q=deque([(u[X],a[-1])])
    def key(x,l):return str(literal(x))+','+str(literal(l))
    while q:
        x,l=q.popleft();id=key(x,l)
        if id in seen:continue
        r=mul(inv(l),x);o=[];k=idx(l[0])
        for i,y in enumerate(a[:4]):
            m,n=dot(l,y),dot(r,y)
            z=mul(x,y) if m^n else x
            v=mul(l,y)if m and not n else l
            o.append([m,n,key(z,v)]);q.append((z,v))
        seen[id]=dict(l=literal(l),r=literal(r),x=literal(x),k=k,p=support(x[0]),o=o,
          into=letters(bridge(a,x,r,k,True)),out=letters(bridge(a,r,x,k)),probes=[dot(l,h)for h in (a[1],a[3])])
    assert len(seen)==60
    return dict(actors=list(map(literal,a)),start=key(u[X],a[-1]),g=seen,slot=port(t)[4])
if __name__=='__main__':
    data={'G':{t:model(t)for t in ROSTER},'H':json.loads(Path('atlas.json').read_text())}
    for t,hist in data['H'].items():
        M=data['G'][t]
        for w,z in hist.items():
            for k,c in enumerate(z['cuts']):
                row=M['g'][str(c['x'])+','+str(c['l'])]
                assert all(row[f]==c[f]for f in ('l','r','x','p','k'))
                if k==0:assert z['pack']==row['into']
                if k==4:assert z['out']==row['out']
    save('../residual.html',Path('index.in').read_text().replace('@DATA@',json.dumps(data,separators=(',',':'))))
