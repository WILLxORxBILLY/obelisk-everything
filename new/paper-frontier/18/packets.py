"""Exact local dimension certificates, rank of sign recovery and a failed gluing test."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from arena import *
from palettes import pair
TAG=(1,4,7,13,15)
assert all(pair(a,b)for a,b in C(TAG,2))
def examine():
 book=json.load(open('colors.json'))
 q=dict(zip(triangles,map(int,book['global']),strict=True))
 assert max(q.values())==4 and all(q[a]!=q[b]for a in triangles for b in g[a])
 cases=[];example=None;rejected=0
 for i,(t,u)in enumerate(E):
    L=carried(t,u);color=list(map(int,book[str(i)]))
    assert len(L)==len(color) and all(0<=x<(3 if i in J else 4)for x in color)
    adj=gr(L)
    assert all(color[x]!=color[y]for x,b in enumerate(adj)for y in bits(b))
    n=check3(adj)if i not in J else 0
    cases.append([t,u,len(L),sum(x.bit_count()for x in adj)//2,n])
    if not n:continue
    # For the constant five-label assignment the 16 Pauli matrices diagonalize
    # the intertwining equations. A negative return from reorientation uses P^-1.
    requests=[]
    for a in L:
        w=TAG[q[a]]
        if t^u in a:
            reverse=dict(paths[a][t])[i]!=dict(paths[a][u])[i]
            rhs=int(reverse)*dot(w&3,w>>2)
        else:rhs=1
        requests.append((w,rhs))
    possible=[v for v in range(16)if all(pair(v,w)==e for w,e in requests)]
    assert len(possible)<=1
    if not possible:
        rejected+=1
        if example is None:
            for a,b in C(range(len(L)),2):
                if requests[a][0]==requests[b][0] and requests[a][1]!=requests[b][1]:
                    example=[i,L[a],L[b],requests[a],requests[b]];break
 assert all((i in J)==(not row[4])for i,row in enumerate(cases))
 assert all(any(not ({i for i,s in f}-{j})&J for f in F if j in dict(f)) for j in J-dead)
 assert all(not any(i in dead for i,s in paths[a][t])for a,t in X)
 m=rank(sum(1<<i for i,s in f if i not in T)for f in F)
 z=rank(Z[a][t]for a,t in X)
 assert (len(E)-len(T)-len(dead)-m,z)==(62,61)
 assert all(any(t in e and i not in J for i,e in enumerate(E))for t in set(x for e in E for x in e))
 R=[x[4]for x in cases if x[4]]
 print('edges, rigid, nodes, worst',len(E),len(R),sum(R),max(R))
 print('sign kernel, triangle rank, residual',r-len(dead),z,r-len(dead)-z)
 print('unliftable at',rejected,'edges, example',example)
 json.dump(dict(edges=cases,triangles=triangles,pairs=[[i,j]for i,a in enumerate(triangles)for j,b in enumerate(triangles)if i<j and b in g[a]],globalColor=book['global'],clash=example,exception=sorted(J-dead)),open('data.json','w'),separators=(',',':'))
if __name__=='__main__':examine()
