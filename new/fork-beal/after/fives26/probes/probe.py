"""Fourteen probes for both axes with an explicitly paid decoder."""
from pathlib import Path
from itertools import product
from collections import Counter
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'native'))
from five import array,run,save,effective,B,rank,path26,ingest,tape,plus
G=(0,5,13,12,14,10)
retract=[0,13,13,0,13,5,5,12,13,14,10,13,12,13,14,10]
def label(c):
    v=retract[c]
    return [int(v in X) for X in ((5,13),(12,13),(5,12,13,14))]
def dot(z,w):return sum(a*b for a,b in zip(z,w))%2
def row(axis,z):
    a,b,c,d,t=map(label,z)
    r=[a[0],b[0],c[0],d[0]]
    x=[a[1],b[1]]
    y=t[:2]
    u=[c[1],d[1]]
    v=[0,0]
    s,w=t[2],0
    if axis:x,y,u,v,s,w=y,x,v,u,w,s
    return r+x+y+u+v+[s,w]
def code(V):return sum(x<<i for i,x in enumerate(V))
def dec(p):
    c,x,y,u,v=p[:4],p[4:6],p[6:8],p[8:10],p[10:12]
    s,t=p[-2:]
    return [(1^t)*dot(c[:2],x)^dot(c[2:],u)^s*y[0]*y[1],
            (1^s)*dot(c[:2],y)^dot(c[2:],v)^t*x[0]*x[1]]
def program(rows):
    lines=['model Probes { case %d }'%len(rows)]
    for i in range(14):
        lines.append('read p%d = '%i+array(v[0][i]for v in rows))
    def g(a,b):
        j=len(lines)-15
        lines.append('read g%d = change(%s,%s)'%(j,a,b))
        return 'g%d'%j
    ans=[]
    for i in range(2):
        a,b,s,t=(4,6,12,13) if not i else (6,4,13,12)
        ar=plus(g('p%d'%j,'p%d'%(a+j)) for j in [0,1])
        tail=plus(g('p%d'%(2+j),'p%d'%(8+2*i+j))for j in [0,1])
        mix=g('p%d'%b,'p%d'%(b+1))
        ans.append(plus([ar,tail,g(ar,'p%d'%t),g(mix,'p%d'%s)]))
    lines+=['read zero = other(p0,p0)']
    for i,v in enumerate(ans):
        lines+=['read y%d = '%i+v,'read goal%d = '%i+array(r[1][i]for r in rows)]
    lines+=['prove force(zero,0,other(y%d,goal%d),0)'%(i,i)for i in range(2)]
    lines+=['prove force(zero,0,y0,"free")','prove force(zero,1,y1,"infeasible")']
    return '\n'.join(lines)+'\n'
def main(exe):
    assert all(label(c)[0]*label(c)[1]==effective(c)for c in range(16))
    masks=[B.get(code(label(c)[j] for c in range(16))) for j in range(3)]
    print('six labels',list(map(label,G)),'full contrast masks',masks)
    assert [retract[i] for i in G]==list(G)
    W={};cases=[set(),set()]
    for axis,z in product(range(2),product(G,repeat=5)):
        p=row(axis,z)
        y=[0,0]
        y[axis]=sum(map(effective,z))%2
        w=code(p)
        cases[axis].add(w)
        assert y==dec(p)
        if w in W:assert W[w][1]==y
        elif not axis:W[w]=[p,y,list(z)+[0]*5]
        else:W[w]=[p,y,[0]*5+list(z)]
    A,D=cases
    assert (len(A),len(D),len(A&D),len(W))==(1280,1280,16,2544)
    assert (rank(A),rank(D),rank(W))==(11,11,14)
    assert A&D==set(range(16))
    print('PASS 15552 axis rows with duplicate origin, image sizes 1280 1280, intersection 16, union 2544')
    print('linear ranks 11 11 14, outputs',sorted(Counter(tuple(v[1])for v in W.values()).items()))
    bad=[]
    for i in range(14):
        a=next(a for a in sorted(W)if (a^1<<i)in W and W[a][1]!=W[a^1<<i][1])
        b=a^1<<i
        bad.append([i,a,b])
        for u in (a,b):
            z=W[u][2]
            assert ingest(path26,tape(z))==z
    print('PASS each deleted probe yields collision on checked spellings',bad)
    rows=[W[k]for k in sorted(W)]
    values,rec=run(exe,'Probes',program(rows))
    assert rec['cost']['checker']==rec['cost']['change']==14
    for i in range(2):assert values['y%d'%i]==[v[1][i]for v in rows]
    save('probes.json',dict(masks=masks,drop=bad,examples={u:W[u]for _,a,b in bad for u in (a,b)},native=rec))
if __name__=='__main__':main(Path(sys.argv[1]).resolve())
