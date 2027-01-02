"""Collapse the remaining search by the intrinsic lifted link signs."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from finalrays import *
def code(c):
 z=bytes(parity(c[x]for x in a)for a in triangles)
 assert 0 not in z
 return z
if __name__=='__main__':
 rows=list(tags('s20.log'));vs=list(orbit())
 u={};seen=[]
 for i,c in enumerate(rows):
    z=code(c)
    # anti signs are unchanged by permuting the three nonidentity tags
    if z not in u:
        seen.append(i)
        for k,m in enumerate(vs):
            t=bytes(z[j]for j in m)
            for p in permutations([1,2,3]):u[t.translate(bytes.maketrans(bytes([1,2,3]),bytes(p)))]=(i,k,p)
    print(i,*u[z])
 print(len(seen),seen)
