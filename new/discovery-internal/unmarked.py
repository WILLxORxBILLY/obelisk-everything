from bare import recover,geometry,census
from world import *
from discover import Core,native
from random import Random
assert D.name=='unmarked'
out=D.parent
c=Core()
for name,ref in [('E',[sum(b*B(a,b) for b in E) for a in E]),('U',[230,217,185,118,110,157,155,103])]:
    ren=list(V);Random(20270102).shuffle(ren)
    maps=[[0]*256 for _ in E]
    for x in V:
        for a,r,m in zip(E,ref,maps):m[ren[x]]=ren[x^(a if (r&x).bit_count()%2 else 0)]
    code,rows,coords,charges=recover(maps)
    assert rows==ref and all(coords[ren[x]]==x for x in V)
    # Every pair's comparison and sum, independently of permuted labels.
    for x in V:
        for y in V:
            assert code[ren[x^y]]==code[ren[x]]^code[ren[y]]
            assert charges[x]^charges[y]^charges[x^y]==(x&code[ren[y]]).bit_count()%2
    bits=[[(z>>j)&1 for z in code] for j in range(8)]
    r=c(name,records=[0]*256,targets=coords,probes=bits)['repair']
    assert r['minimum']==8 and r['sufficient']
    txt='model Motion { case 256 }\nread target = '+str(coords)+'\n'
    for j,col in enumerate(bits):txt+=f'read x{j} = {col}\n'
    for a in range(9):
        txt+=('prove' if a==8 else 'refute')+' covers(['+','.join('x'+str(j) for j in range(8) if j!=a)+'],target)\n'
        if a<8:
            # Even the remaining seven whole maps admit a nonzero translation.
            bycode={v:i for i,v in enumerate(code)}
            tr=[bycode[z^(1<<a)] for z in code]
            assert all(m[tr[x]]==tr[m[x]] for j,m in enumerate(maps) if j!=a for x in V)
    tests=native(name,txt)['judgments']
    print(name,'moved',sum(z.bit_count() for z in code),'repair',r['minimum'],'tests',len(tests),'charged',sum(charges))
    if name=='E':
        assert charges==q
        assert {m.bit_count() for m in hits.values()}=={30}
        sup,frames=geometry(rows,charges)
        print('supports',len(sup),'reader frames',len(frames))
        marked=tuple(sorted(coords[ren[x]] for x in start))
        # The original reader mark is used only for historical identification and BFS numbering.
        with (D/'input').open('w') as f:
            print(*rows,file=f);print(*marked,file=f)
            for g in sup:print(*g,file=f)
        assert (D/'input').read_bytes()==(out/'input').read_bytes()
        census(rows,frames,marked,list(map(int,(out/'live.ids').read_text().split())))
c.close()
