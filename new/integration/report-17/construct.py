"""Check the small whole-lattice carrier without relying on a coloring solver."""
from form17 import *
paid=[0,0,1,2,3,3,4,5,5,6,7,8,8,9,10]

def audit():
    obs=run(L)[1][:,I].tolist()
    # A/B/C: the second-input rays when first symbol is fixed.
    pairs2=[(2549,4731),(2780,5052)]
    pairs3=[(162,223),(2549,4731),(2549,5046),(4731,5046),(2780,5052),(4842,6549)]
    for k,ps in [(2,pairs2),(3,pairs3)]:
        for a,b in ps:
            assert a!=b and obs[a][k:]==obs[b][k:]
    def yz(a):
        x,y,z=O[a,:3]//64
        assert x==-1 and y in (-2,-1,0) and z in (0,1)
        return int(y),int(z)
    assert {tuple(sorted([yz(a)[0],yz(b)[0]])) for a,b in pairs2}=={(-2,-1),(-1,0)}
    def ray(a):
        y,z=yz(a)
        return (y%2,z)
    assert {tuple(sorted((ray(a),ray(b)))) for a,b in pairs3}==set(combinations(product(range(2),repeat=2),2))
    print('Four-ray obstruction at three taps if only two dimensions after two')
    plan=json.loads(gzip.decompress(Path('certificates/carrier.json.gz').read_bytes()))
    assert len(plan)==9
    edges=defaultdict(dict)
    idx=[0]*len(L); widths=[1]; begin=0
    for i,j in zip(paid,paid[1:]):
        nxt=begin+widths[-1]
        if i==j:
            targets=idx
            letters=['advance']*len(idx)
        else:
            letters=[r[i] for r in obs]
            if j==10:targets=list(range(len(idx)))
            else:
                d={(u,y+int(base[I[i]])):c for u,y,c in plan[i]}
                assert len(d)==len(plan[i]) and set(d)==set(zip(idx,letters))
                targets=[d[u,v] for u,v in zip(idx,letters)]
        for u,x,v in zip(idx,letters,targets):
            assert edges[x].setdefault(begin+u,nxt+v)==nxt+v
        begin=nxt
        idx=targets
        widths.append(1+max(idx))
        assert set(idx)==set(range(widths[-1]))
    assert idx==list(range(len(L)))
    n=sum(widths)
    # Close paths separately, with implicit identity elsewhere.
    layer=np.repeat(np.arange(len(widths)),widths)
    for key,row in edges.items():
        assert len(set(row.values()))==len(row)
        for x in set(row)-set(row.values()):
            y=row[x]
            while y in row:y=row[y]
            row[y]=x
        assert set(row)==set(row.values())
        assert all(layer[v]<=layer[u]+1 for u,v in row.items())
    print('Whole-fibre permutations',len(edges),'non-erasure letters. Live dimensions',widths,n)
    lower=json.load(open('../report-16/certificates/service.json'))['suffix']
    assert n==27560
    save('transport',dict(lower=lower,widths=widths,size=n,letters=len(edges),
                          edges=sum(map(len,edges.values())),pairs2=pairs2,pairs3=pairs3))
if __name__=='__main__':audit()
