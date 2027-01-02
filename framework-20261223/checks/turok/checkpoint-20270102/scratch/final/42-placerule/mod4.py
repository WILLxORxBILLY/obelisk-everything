"""For each place type, the glue classes whose contribution to n_p is nonzero mod 4, their kinds, and the total mod 4."""
import json, collections
from glue import glue_classes, decode, poly_block, mul
def contrib(blocks,free,k,p):
    cls,fr=decode(int(k),blocks); poly=collections.Counter({0:1})
    for (name,places,pairs),c in zip(blocks,cls): poly=mul(poly,poly_block(name,len(places)//2,c,p in places))
    fset=[free[i] for i in range(len(free)) if fr>>i&1]
    if p in free and p not in fset: return 0,cls,fset
    poly=mul(poly,{len(fset):1}); return poly.get(8,0),cls,fset
if __name__=='__main__':
    codes=[json.loads(l)['basis'] for l in open('fps.jsonl') if json.loads(l)['pattern']=='d4^4 d8^2 d10'][:6]
    for ci,B in enumerate(codes):
        D,w,blocks,free,u,cnt=glue_classes(B)
        names=[b[0] for b in blocks]
        for p in [blocks[0][1][0],blocks[4][1][0],blocks[6][1][0],free[0]]:
            ty=next((b[0] for b in blocks if p in b[1]),'free')
            nz=[]
            for k in u:
                c,cls,fset=contrib(blocks,free,k,p)
                if c%4: nz.append((c%4,tuple(cls),len(fset)))
            kinds=collections.Counter((tuple(x for x,nm in zip(cl,names)),fl,c) for c,cl,fl in nz)
            print('code %d, place in %-4s: classes nonzero mod 4: %d; total mod 4: %d'%(ci,ty,len(nz),sum(c for c,_,_ in nz)%4))
            if ci==0:
                for (cl,fl,c),m in sorted(kinds.items(),key=lambda x:-x[1])[:8]: print('      blocks %s %s, free %d, contrib %d mod 4: %d classes'%(names,cl,fl,c,m))
