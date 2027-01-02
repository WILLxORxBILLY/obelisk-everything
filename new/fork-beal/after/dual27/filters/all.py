"""All 8,001 independent output pairs, for each displayed operand template."""
from pathlib import Path
import sys,json
sys.path.insert(0,str(Path(__file__).resolve().parent))
from test import *
def run(G):
    n=len(G);N=4**n
    R=range(1,128)
    score={z:hard(G,z)for z in R}
    pairs=list(itertools.combinations(R,2))
    V=[(a,b)for a,b in pairs if min(score[z][min(q,z^q)]for z,q in ((a,b),(b,a)))>=5]
    L=[len(pairs),len(V)]
    U={z:allsurvive(G,z) for z in set(sum((list(p) for p in V),[]))}
    V=[(a,b)for a,b in V if U[a][b]>>(N-1) and U[b][a]>>(N-1)]
    L.append(len(V))
    FF=facebits(n);g=[Q[0]for Q in FF]
    t=[(b[0]|b[j])^parity(g,f)for b,ab in zip(FF,G)for j,f in enumerate(ab,1)]
    def ranks(z,q):
        s=U[z][q]
        base=[s]+[s&x for x in t]
        if len(basis(base))<12:return False
        base.append(s&parity(g,z))
        return len(basis(base+[s&x for x in g]))>=len(basis(base))+6
    V=[(a,b)for a,b in V if ranks(a,b) and ranks(b,a)]
    L.append(len(V));print('pair counts through initial ranks',L,flush=True)
    def more(z,q):
        a=refine(G,z,q,U[z][q],True,True)
        return all(w>=12 and v>=6 and o for _,w,v,o in a['widths'])
    V=[(a,b)for a,b in V if more(a,b) and more(b,a)]
    L.append(len(V));print('after fixed point',len(V),V[:5],flush=True)
    return dict(gates=G,counts=L,survivors=V)
if __name__=='__main__':
    x=[run(a['gates'])for a in json.loads(Path('sieve.json').read_text())]
    s=json.dumps(x,indent=1)+'\n'
    f=Path('pairs.json')
    if '--write'in sys.argv:f.write_text(s)
    assert f.read_text()==s
