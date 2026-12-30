"""Exact Chebyshev stability for distinct separating binary settings on four pasts."""
from fractions import Fraction as Q
from itertools import combinations, product
from functools import lru_cache
from pathlib import Path
from csv import DictWriter
import json

G="UVZabcd"  # Z = U xor V. a,b,c,d are singletons 00,01,10,11
masks=(12,10,6,1,2,4,8)
def bit(i,j): return masks[i]>>j&1
def move(j): return [0,3,1,2][j]  # (u,v) -> (v,u xor v)
def pull(i):
    return masks.index(sum(bit(i,move(j))<<j for j in range(4)))
orbit=[(i,pull(i),pull(pull(i))) for i in range(7)]
assert all(pull(v[-1])==v[0] for v in orbit)
rows=tuple(tuple(bit(i,j)-bit(i,3) for j in range(3)) for i in range(7))
def dot(x,y): return sum(a*b for a,b in zip(x,y))
def cross(x,y): return tuple(x[i-2]*y[i-1]-x[i-1]*y[i-2] for i in range(3))
def gates(index): return ''.join(g for i,g in enumerate(G) if index>>i&1)
def write(path,records):
    with open('data/'+path+'.csv','w',newline='') as f:
        out=DictWriter(f,records[0],lineterminator='\n')
        out.writeheader()
        out.writerows(records)

def weights(menu,H,rho):
    return tuple(max([rho**t for i in range(7) if menu>>i&1
                      for t in range(min(H+1,3)) if orbit[i][t]==j]+[Q(0)]) for j in range(7))

def rays(normals):
    return {v for u,w in combinations(normals,2) if any(v:=cross(u,w))}

def support(x): return max(abs(dot(r,x)) for r in rows)

@lru_cache(None)
def optimum(w):
    active=[i for i,t in enumerate(w) if t]
    def test(x): return max(abs(dot(r,x))*a for r,a in zip(rows,w))
    # Rank failure gives a direction with zero cost.
    for x in ((1,0,0),(0,1,0),(0,0,1),*sorted(rays(rows))):
        if not test(x): return None, x
    best=0
    for i,j,k in combinations(active,3):
        u,v,z=rows[i],rows[j],rows[k]
        bc,ca,ab=cross(v,z),cross(z,u),cross(u,v)
        det=dot(u,bc)
        if not det: continue
        for s,t in product((-1,1),repeat=2):
            x=tuple((b/w[i]+s*c/w[j]+t*a/w[k])/det for b,c,a in zip(bc,ca,ab))
            if test(x)>1: continue
            val=support(x)
            if val>best: best,d=val,x
    assert best and test(d)==1
    return best,d

# Aggregate errors across all ticks per gate and all selected gates, in the sum norm.
def total(menu,H,rho):
    w=[sum(rho**t for i in range(7) if menu>>i&1 for t in range(H+1)
           if orbit[i][t%3]==j) for j in range(7)]
    vals=[]
    for x in rays(rows):
        d=sum(abs(dot(r,x))*a for r,a in zip(rows,w))
        if not d: return None
        vals.append(Q(support(x))/d)
    return max(vals)

def generate():
    records=[]
    table={}
    for rho in [Q(1),Q(293,294),Q(3,4),Q(2,3),Q(1,2),Q(1,4),Q(0)]:
        for h in range(3):
            best=[]
            for n in range(1,8):
                costs={}
                for menu in range(1,128):
                    if menu.bit_count()!=n: continue
                    w=weights(menu,h,rho)
                    value,x=optimum(w)
                    agg=total(menu,h,rho)
                    assert (value is None)==(agg is None)
                    witness=(*x,-sum(x))
                    records.append(dict(rho=rho,H=h,menu=gates(menu),size=n,
                                        maximum=value or 'inf',sum=agg or 'inf',
                                        witness=' '.join(map(str,witness))))
                    table[f'{rho}|{h}|{gates(menu)}']=str(value or 'inf')
                    if value: costs[gates(menu)]=(value,agg)
                opt=min(costs,key=lambda m:costs[m][0]) if costs else None
                best.append(str(costs[opt][0])+' '+opt if opt else '-')
            print(rho,h,' | '.join(best))
    write('menus',records)
    Path('data/menu.json').write_text(json.dumps(table,sort_keys=True)+'\n')
    print("menus",len(records))

if __name__=='__main__':generate()
