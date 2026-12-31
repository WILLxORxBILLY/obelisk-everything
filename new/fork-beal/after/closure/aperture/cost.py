"""Independent finite census on three freely varying event flags.
Enumerate *programs* by distinct free affine closures, not by a product lower bound.
"""
from itertools import combinations
from pathlib import Path
import sys,json
root=Path(__file__).resolve().parent

def grow(V,a):
    return V|frozenset(a^x for x in V)
def span(gens):
    v=frozenset([0])
    for x in gens:v=grow(v,x)
    return v
def subspaces(V):
    level={frozenset([0])}
    while level:
        yield level
        level={grow(v,a) for v in level for a in V-v}

def cost(b):
    # Bit x of a wire is its value on launch x. 255 is constant one.
    def forms(a):
        return sum(((a&i).bit_count()&1)<<i for i in range(8))
    start=span([255,*map(forms,b)])
    seen=set()
    costs={}
    level={start}
    for s in range(3):
        if not level:break
        for v in level:
            # Normalize output wires to zero on the origin using free complementation.
            # Changes of output basis do not change the record partition.
            zero=frozenset(u for u in v if not u&1)
            for w,sets in enumerate(subspaces(zero)):
                if w>3:break
                for space in sets:
                    bins=set()
                    for i in range(8):
                        z=sum((1<<j) for j in range(8)
                              if all(((q>>j)^(q>>i))&1==0 for q in space))
                        bins.add(z)
                    unions={0}
                    for z in bins:unions|={q|z for q in unions}
                    for u in unions:
                        for width in range(w,4):costs.setdefault((u,width),s)
        seen|=level
        if s<2:
            level={grow(v,x&y) for v in level for x,y in combinations(v,2) if x&y not in v}-seen
    return len(seen),costs
def main():
    spaces=sorted([tuple(sorted(v)) for level in subspaces(frozenset(range(8))) for v in level])
    rows=[]
    total=0
    bins={}
    for b in spaces:
        count,table=cost(b)
        total+=count
        for a in spaces:
            r=len(a).bit_length()-1
            kernel=sum((1<<i) for i in range(8) if all((i&x).bit_count()%2==0 for x in a))
            actual=[table.get((kernel,w)) for w in range(4)]
            theoretical=[max(r-w,0) if set(a)<=set(b) and (not r or w) else None for w in range(4)]
            assert actual==theoretical
            rows.append([a,b,actual])
            bins[str(actual)]=bins.get(str(actual),0)+1
    s=json.dumps(rows,separators=(',',':'))+'\n'
    path=root/'cost.json'
    if '--record' in sys.argv:path.write_text(s)
    assert path.read_text()==s
    print('All three-event row spaces',len(spaces),'pairs',len(rows),'affine program closures',total)
    print('Minimum shared products for widths 0, 1, 2, 3',bins)
    print('PASS',4*len(rows),'obligation, access and width triples')
if __name__=='__main__':main()
