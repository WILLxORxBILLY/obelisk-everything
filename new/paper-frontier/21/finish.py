"""Recover both twists, exhibit exact signed cancellations on the full edges."""
import sys,json,math
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from finalrays import *
axis_ids=[9,10,12,14,19,29,31,32,34,35,36,37,38,39,57,59,64,74,82,93,100,110,111,112,113,115,116,143,148,155,160,168,190,191,192,194,205,213,229,246]
axis0={triangles[i]for i in axis_ids}
bridges=[set(carried(t,u)) for j,(t,u)in enumerate(E) if j not in dead]
def twists(a0,c):
 z,h,s=make0(c)
 assert len(a0)==40 and h>=a0 and h|s==set(triangles)and not h&s
 assert all(b&a0 for b in bridges)
 def eq(a):return parity(2<<act.index(x)for x in a if x in act)
 rows=[eq(a)for a in s|a0]+[1^eq(a)for a in h if g[a]&a0]
 assert len(rows)==240
 p=upper(rows)
 assert len(p)==61 and 0 not in p
 free,=set(range(1,63))-p.keys()
 for v in (0,1):
    x=1|(v<<free)
    for i in sorted(p):x|=((x&p[i]).bit_count()%2)<<i
    assert not any((x&r).bit_count()%2 for r in rows)
    yield {u:(x>>(1+act.index(u)))&1 if u in act else 0 for u in U}
def side_row(j,d,c):
 f=F[j];u,v=[actor(i) for i,s in f[:2]]
 b=1^ss(c[u],c[v])
 a={};p=0
 for k,(i,s)in enumerate(f):
    x=actor(i)
    if s<0:p^=d[x]
    a[i]=s*(-1)**p
    if s>0:p^=d[x]
    if k<2 and s==f[k+2][1]:b^=d[x]^int(bool(c[x]))
 assert not p
 return a,b
def check(d,c,w):
 total=collections.Counter();s=0
 for j,x in w:
    r,b=side_row(j,d,c)
    for k,t in r.items():total[k]+=t*x
    s+=x*b
 assert not any(total.values())and s%2
 print(len(w),len(total),max(abs(x)for j,x in w),s,flush=True)
if __name__=='__main__':
 maps=list(orbit())
 orig=list(tags('s20.log'))
 roots=[tuple(map(int,s.split()[:3]))for s in Path('orbits.log').read_text().splitlines()[:-1]]
 hh=next(k for i,b,k in roots if ''.join(str(orig[i][x])for x in U)==Path('remaining.txt').read_text().splitlines()[28])
 names={maps[hh][i]for i in axis_ids}
 records=json.load(open("relations.json"))
 out=[]
 assert len(records)==8
 for j,b,k in roots:
    if b!=58:continue
    c=orig[j];a0={a for i,a in enumerate(triangles) if maps[k][i]in names}
    for d in twists(a0,c):
        n,bits0,w=records[len(out)]
        assert n==j and bits0=="".join(str(d[x])for x in U)
        assert len(dict(w))==len(w) and all(0<=k<len(F) and type(u)==int and u for k,u in w)
        check(d,c,w)
        out.append([j,''.join(str(d[x])for x in U),w])
 assert len(out)==8
 assert out==records
