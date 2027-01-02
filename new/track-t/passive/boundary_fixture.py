"""Read all links on a positive sixteen-case family, without projection."""
from boundary import compute, json, np, here
from itertools import product

def build():
    a,x,g=compute(33,8,True)
    den=a['denominator']
    assert den==32768 and a['omit']==[(2,5)] and a['late']==[(35,0),(35,1)]
    assert a['flag']==[[1,0],[0,1]] and a['smith']==[2]
    m=den*512
    sites=g.host.sites
    pos={u:i for i,u in enumerate(sites)}
    def tick(z):
        y=np.zeros_like(z)
        for (u,v),f in g.host.links.items():
            for l,r in ((u,v),(v,u)):
                c=f/g.host.vol[l]
                y[pos[l]]+=(c.numerator*pow(c.denominator,-1,m)%m)*(z[pos[r]]-z[pos[l]])
        return y%m
    def read(z):
        y=np.zeros((33,2),dtype='int64')
        for site,i in pos.items():
            for j in site[1:]:y[j]+=int(132*g.host.vol[site])*z[i]
        return y//2%m
    z=x
    for j in range(36):
        y=read(z)
        expect=np.zeros_like(y)
        if j==2:expect[5]=np.array(a['R'][0])*den
        if j==35:expect[:2]=np.eye(2,dtype='int64')*den
        expect[-1]=-expect.sum(axis=0)
        if j==35:assert np.array_equal(y[:2],expect[:2])
        else:assert np.array_equal(y,expect%m),j
        z=tick(z)
    cases=np.array(list(product(range(4),repeat=2)))
    h=cases@np.array(a['R'][0])
    signals=[(h%2**k).tolist() for k in range(3,8)]
    assert [len(set(t)) for t in signals]==[1,2,4,8,16]
    data=dict(baseline=m,modulus=m,divisor=den,sites=sites,directions=x.tolist(),
              cases=cases.tolist(),residues=signals)
    (here/'boundary_data.json').write_text(json.dumps(data,separators=(',',':'))+'\n')
    lines=['model LateCoordinates { case ['+','.join('c'+str(i) for i in range(16))+'] }']
    def field(name,values):
        lines.append('read '+name+' = ['+','.join(map(str,values))+']')
    field('lateZero',cases[:,0])
    field('lateOne',cases[:,1])
    field('identity',range(16))
    for k,v in enumerate(signals,3):field('early'+str(k),v)
    for k in range(3,7):
        lines.append(f'refute covers([early{k}],early{k+1})')
        lines.append(f'prove covers([early{k+1}],early{k})')
    lines+=['refute covers([early4],lateZero)','prove covers([early5],lateZero)',
            'refute covers([early6],lateOne)','prove covers([early7],identity)',
            'prove covers([lateZero,lateOne],identity)']
    (here/'boundary.obl').write_text('\n'.join(lines)+'\n')
    print('All links checked through order 35. Early partitions 1, 2, 4, 8, 16.')
if __name__=='__main__':build()
