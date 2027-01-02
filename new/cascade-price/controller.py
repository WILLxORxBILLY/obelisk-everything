"""Compile actual classical lookup and correction at d=3 to issued target turns."""
from machine import *
from price import trits,seeds
from hashlib import sha256
# A commutator conditional on all input matches. Negative numbers name data controls.
def block(row):
    def leaf(i,axis):
        return [v or -i-1 for v in select(row[i]+1,axis)]
    w=leaf(0,3)
    for j in range(1,len(row)):
        v=leaf(j,1)
        w=w+v+w[::-1]+v[::-1]
    def result(y):
        for g in w:y=turn(g if g>0 else row[-1-g]+1,y)
        return y
    if result(1)==3:w=w[::-1]
    assert [result(i)for i in [1,2,3]]==[2,3,1]
    return w
# Evaluate all rows together, using four binary masks per movable grade.
def verify(w,rows,target):
    d={}
    def encode(v):return [sum(((x>>i)&1)<<k for k,x in enumerate(v))for i in range(4)]
    for i in range(len(rows[0])):d[-i-1]=encode([r[i]+1 for r in rows])
    for i in base:d[i]=encode([i]*len(rows))
    x,y,z,t=encode([1]*len(rows))
    for c in w:
        a,b,e,f=d[c]
        h=(a&y)^(b&x)^(b&z)^(e&y)^(e&t)^(f&z)
        x^=a&h;y^=b&h;z^=e&h;t^=f&h
    assert [x,y,z,t]==encode([v+1 for v in target])
    return [len(w),sha256(bytes(c+6 for c in w)).hexdigest()]
def compile_all():
    mats={p:block(p)for p in trits}
    def lookup(f):
        w=[]
        for p,t in zip(trits,f):
            if t:w+=mats[p][::1 if t==1 else -1]
        return verify(w,trits,f)
    # Message j opens a correction for a positive entry of color j, or 1/3 for a negative one.
    pairs=list(product(range(3),repeat=4))
    w=[]
    for i in [1,2]:
        for pat in [(i,1),(i,2,0)]:
            w+=[v if v>0 else -1-[0,i,3][-1-v] for v in block(pat)]
    verdict=[int(m!=0 and ([a,b][m-1]==1 or ([a,b][m-1]==2 and coin==0)))for m,a,b,coin in pairs]
    r=verify(w,pairs,verdict)
    costs=[];rows=[]
    for seed in seeds:
        fs=[[abs(x)for x in seed],[int(x<0)for x in seed]]+[[1 if x==j else 2 if x==-j else 0 for x in seed]for j in [1,2]]
        u=list(map(lookup,fs))
        count=sum(j[0]for j in u)+r[0]
        costs.append(count);rows.append(u)
        for i,j,t in product(range(27),range(27),range(3)):
            x=fs[0][i];y=seed[j]
            assert verdict[pairs.index((x,fs[2][j],fs[3][j],t))]==bool(x and(y==x or(y==-x and t==0)))
    print('Classical seed-specialized F18 addresses',min(costs),max(costs),'including',r[0],'conditional turns. Checks',64*27*27*3)
    emit('control',dict(perSeed=rows,costs=costs,condition=r,schedule=w))
if __name__=='__main__':compile_all()
