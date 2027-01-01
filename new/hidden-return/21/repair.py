"""Twenty-eight worlds per stock. No fault or one sign error in any of 13 roles."""
from resident import *
from native import spelling,vec
recipes={'E':[[0,6,3,7,4],[0,1,7,2,5],[1,4,5,6,7,8],[2,3,7,6,5,8]],
         'U':[[1,2,4,5,8],[0,4,7,6,2],[0,3,7,1,2,5],[0,4,1,6,3,8]]}
def extend(V,k):
    for path in recipes[k]:
        s=V[path[0]]
        for j in path[1:]:
            assert hit(s,V[j])
            s=mul(s,V[j])
        V.append(s)
    return V
def moves(V):
    return [next(i for i in range(8)if hit(V[i],a))for a in V]
def rows(V):
    masks={lin([a[0]for a in V[:8]],i):i for i in range(256)}
    return [masks[v]for v,s in V[8:]]
def syndrome(V,A):
    def read(i,r):
        return sign(W(*(V[j]for j in range(8)if 1<<j&r),V[i+8]))
    return sum(read(i,r)<<i for i,r in enumerate(A))
def verify(k):
    paths=[resident(k,i)+resident(k,63^94^i)for i in [63,94]]
    lookup={};cases=[]
    for m in range(256):
        for d,path in enumerate(paths):
            V=prepare(k,m);p,u,*_=setup[k]['order']
            V.append(mul(V[p],V[u]));start=V.copy()
            run(V,path);extend(V,k)
            if d==m==0:
                A=rows(V);offset=syndrome(V,A);repair=moves(V)
                assert len(set(v for v,s in V))==13
            assert rows(V)==A
            for fault in range(-1,13):
                W0=V.copy()
                if fault>=0:W0[fault]=mul(W0[fault],g(0,1))
                a=syndrome(W0,A)^offset
                if m==0:
                    assert a not in lookup
                    lookup[a]=(d,fault)
                    cases.append([d,fault,a])
                direction,j=lookup[a]
                assert (direction,j)==(d,fault)
                if j>=0:run(W0,[(repair[j],j,0)]*2)
                assert W0==V
                for z in reversed(recipes[k]):
                    for i in reversed(z[2:]):run(W0,[(i,len(W0)-1,1)])
                    assert W0.pop()==mul(W0[z[0]],W0[z[1]])
                run(W0,rev(paths[direction]))
                assert W0==start
    assert len(lookup)==28
    print(k,'masks',A,'offset',offset,'order',cases[14][2],'repairs',repair)
    return dict(rows=A,offset=offset,cases=cases,repair=repair,recipes=recipes[k],grades=[a[0]for a in V])
def native(k,obj):
    # Direct signed control, including the actual two-turn correction on all worlds.
    lines=['model Recovery'+k+' { case 4 }']
    def let(s):
        n='w'+str(len(lines));lines.append(n+' = '+s);return n
    def prod(*vs):return let('enact('+','.join(vs)+')')
    def prodlist(v):
        return reduce(prod,v)
    def turn(V,path):
        for a,j,d in path:
            if hit(V[a][0],V[j][0]):
                op=V[a][1]
                V[j]=step([x for x,w in V],(a,j,d)),prod(V[j][1],prod(op,'"inv"')if d else op)
    src=setup[k]
    V=[(g(x),let('word("'+spelling(x)+'")'))for x in src['initial']]
    turn(V,[(a,j,0)for a,j in src['steps']])
    p,u,*_=src['order']
    def pair(V,i,j):return mul(V[i][0],V[j][0]),prod(V[i][1],V[j][1])
    V.append(pair(V,p,u));banks=[]
    for z in [63,94]:
        h=V.copy();turn(h,resident(k,z)+resident(k,63^94^z))
        for path in recipes[k]:
            h.append(pair(h,*path[:2]));turn(h,[(i,len(h)-1,0)for i in path[2:]])
        banks.append([w for x,w in h])
    vals=[];expected=[];reset=[]
    for d,j,a in obj['cases']:
        h=banks[d].copy()
        if j>=0:h[j]=prod(h[j],banks[d][0],banks[d][0])
        for i,r in enumerate(obj['rows']):
            v=prodlist([h[t]for t in range(8)if 1<<t&r]+[h[i+8]])
            vals.append(prod(v,'"sign"'));expected.append((a^obj['offset'])>>i&1)
        if j>=0:
            actor=h[obj['repair'][j]];h[j]=prod(h[j],actor,actor)
            reset.append(prod(prod(prod(banks[d][j],'"inv"'),h[j]),'"sign"'))
    n=len(vals);lines+=['read allcases = '+vec([1]*n),'read syndrome = '+vec(vals),'read repair = '+vec(reset+[reset[0]]*(n-len(reset))),
        'prove force(allcases,1,other(syndrome,'+vec(expected)+'),0)','prove force(allcases,1,repair,0)']
    Path('native/Recovery'+k+'.obl').write_text('\n'.join(lines)+'\n')
if __name__=='__main__':
    obj={k:verify(k)for k in 'EU'}
    dump('repair',obj)
    for k,v in obj.items():native(k,v)
