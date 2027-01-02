"""Construct the kinetic blind direction on actual counted reads, from ten cases."""
from pathlib import Path
import csv,json,sys
import numpy as np
from source import B,E,O,turn,V
S=[24,205,242,132,96,144,72,88,152,219]
def word(x):return sum(((x&i).bit_count()%2)<<j for j,i in enumerate(S))
code=[word(x) for x in V]
even=[x for x in V if x and x not in O]
def cov(x):return sum(B[i][x]*i for i in E)
assert len(set(code))==256 and len(set(map(cov,V)))==256
assert all(c.bit_count()%4==2*(x in O)for x,c in enumerate(code))
assert all((c&d).bit_count()%2==B[x][y] for y,d in enumerate(code)for x,c in enumerate(code))
slots=[list(map(cov,V)).index(i)for i in S]
assert set(slots)<=set(even)
charts=[tuple(sorted(slots))];ids={charts[0]:0};dist=[0]
for h,s in enumerate(charts):
    for a in E:
        t=tuple(sorted(turn(a,x)for x in s))
        if t not in ids:ids[t]=len(charts);charts.append(t);dist.append(dist[h]+1)
assert len(ids)==12096
A=np.array(B,dtype=np.int64)
X=np.array(charts)
half=1-2*A[X[:,0,None],X]
half[:,0]=-1
assert (half.sum(1)==0).all() and (A[X[:,:,None],X[:,None,:]]+np.eye(10,dtype=int)==(half[:,:,None]==half[:,None,:])).all()
H=np.zeros((len(charts),256),np.int64)
H[np.arange(len(charts))[:,None],X]=1
L=H[:,even].copy()
H[np.arange(len(charts))[:,None],X]=half
D=H[:,even].copy()
W=L@A[np.ix_(even,O)]
assert np.all(((W==2)|(W==6)))and ((W==2).sum(1)==20).all()
C=A[np.ix_(even,even)]
I=np.eye(len(C),dtype=np.int64)
R=36*I-9*C+4
T=1-2*A[np.ix_(even,O)]
assert (T@T.T==128*I-8*(1-2*C)).all() and not (T.T@R).any()
assert (L.T@L==832*I+64-8*C).all() and (D.T@D==960*I-64+120*C).all()
assert (R@R==108*R).all() and R.trace()==50*108
assert not (D@R).any()
def orbit(x):
    path={x:[]};queue=[x]
    for v in queue:
        for a in E:
            y=turn(a,v)
            if y not in path:path[y]=[a]+path[v];queue.append(y)
    return path,queue
paths,odd=orbit(1);paths2,ev=orbit(6)
assert sorted(odd)==O and sorted(ev)==even
def sep():
    table=[];worst=[0,0]
    for depth in range(max(map(len,paths.values()))+1):
        ix=[O.index(y)for y in odd if len(paths[y])<=depth]
        _,index,inv=np.unique(np.packbits(W[:,ix]==2,axis=1),axis=0,return_index=True,return_inverse=True)
        inv=inv.ravel()
        table.append([depth,len(ix),len(index)])
        if len(index)==12096:break
        i=next(j for j,k in enumerate(inv)if index[k]!=j)
        worst=[i,int(index[inv[i]])]
    assert table[-1][-1]==12096
    a,b=worst
    goal=next(i for i in odd if W[a,O.index(i)]!=W[b,O.index(i)])
    return table,[charts[a],charts[b],paths[goal]]
def trades():
    # Two totally singular four-spaces glued along a common plane of vector dimension three.
    def extend(U,conditions):
        return next(i for i in even if i not in U and all(not B[i][x]for x in conditions))
    U={0};g=6
    for _ in range(3):
        i=extend(U|{x^g for x in U},U|{g})
        U|={x^i for x in U}
    h=next(i for i in even if B[i][g] and all(not B[i][x]for x in U))
    Y,Z=([x^v for x in sorted(U)]for v in [g,h])
    assert len(set(Y+Z))==16 and set(Y+Z)<=set(even)
    t=np.array([(x in Y)-(x in Z)for x in even])
    assert not (T.T@t).any() and (C@t==-8*t).all()
    # A signed integer mixture of complete ten-slot charts with the same failure.
    weights=L@t
    assert (weights@L==896*t).all() and (weights@W==0).all()
    ww=weights.clip(min=0)
    hist=dict(zip(*[z.tolist() for z in np.unique(weights,return_counts=True)]))
    probe=1-2*A[6,even]
    assert int(probe@t)==16
    B0=np.array([[B[1][x],B[1][turn(2,x)],B[1][turn(4,turn(2,x))]]for x in Y+Z])
    assert (B0[:8,0]==B0[:8,2]).all() and (B0[8:,0]!=B0[8:,2]).all()
    assert all((B0[:8,j,None]==np.arange(2)).sum(0).tolist()==[4,4] for j in [0,2])
    for i in E:
        a=turn(i,1)
        assert a^1 in O+[0]
        for p in [0,1]:
            for q in [0,1]:
                assert sum(t[j]for j,x in enumerate(even)if B[1][x]==p and B[a][x]==q)==0
    # complete paid basis, exact modular elimination with a nonzero minor
    piv={};basis=[];history=[]
    for y in ev:
        row=R[even.index(y)]%1009
        for i,r in piv.items():row=(row-row[i]*r)%1009
        if np.any(row):
            j=int(np.flatnonzero(row)[0]);piv[j]=row*pow(int(row[j]),-1,1009)%1009
            basis.append([y,paths2[y]])
        if not history or history[-1][0]!=len(paths2[y]):history.append([len(paths2[y]),0])
        history[-1][1]=len(piv)
    assert len(basis)==50
    for y,path in basis:
        for a in path:y=turn(a,y)
        assert y==6
    return dict(trade=[Y,Z],tape=B0.tolist(),hist=hist,bill=int(ww.sum()),basis=basis,rank=history)
if __name__=='__main__':
    depth,witness=sep();res=trades()
    res.update(seed=S,slots=slots,code=code,shell=np.bincount(dist).tolist(),depth=depth,witness=witness)
    Path('data/cells.json').write_text(json.dumps(res,sort_keys=True,separators=(',',':'))+'\n')
    print('Charts / anchor radius / number of targets / forced classes',depth,witness)
    print('Smallest invisible trade',res['trade'],'whole-chart lift',res['hist'],'mass',res['bill'])
    print('Independent two-time repairs',res['rank'])
