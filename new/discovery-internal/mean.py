"""Exact uniform-state mean for the 15 warm templates. No sampling."""
from pathlib import Path
from fractions import Fraction as Q
from struct import unpack_from
import os,json
D=Path(os.environ['OUT'])
image=(D/'packed.bin').read_bytes()
a,b,c=unpack_from('<III',image)
def word(pos):return unpack_from('<I',image,pos)[0]
matrix=[];turns=[];post=[]
for i in range(16):
    row=[0]*15;cost=[]
    def visit(pc,t,h,z):
        u=word(12+a+4*pc);op=u&255;j=u>>8
        if op==0:
            r=image[12+a+b+j*44]
            assert 1<=r<=15 and h==4
            row[r-1]+=1;cost.append((t,z))
        elif op>=32:visit(pc+1,t+1,h,z+(h==4))
        else:
            if j>1:visit(pc+1,t,h,z)
            visit(pc+j,t,h+1,z)
    visit(word(12+4*i),0,0,0)
    assert sum(row)==270
    matrix.append(row)
    turns.append(sum(x for x,y in cost));post.append(sum(y for x,y in cost))
# Independently confirm strong lumpability against all 697 expanded rows.
labels={}
for line in (D/'small.txt').read_text().splitlines():
    f,r=line.split()[:2]
    if f==r:labels[r]=len(set(labels.values()))
    labels[f]=labels[r]
for f,dests in json.loads((D/'matrix.json').read_text()).items():
    row=[0]*15
    for k,v in dests.items():row[labels[k]-1]+=v
    assert matrix[labels[f]]==row
n=15
R=range(n)
M=matrix[1:]
rows=[[Q(M[i][j]-270*(i==j)) for i in R]+[Q(0)] for j in range(n-1)]+[[Q(1)]*(n+1)]
for j in R:
    k=next(k for k in range(j,n) if rows[k][j])
    rows[k],rows[j]=rows[j],rows[k]
    rows[j]=[x/rows[j][j] for x in rows[j]]
    for k in R:
        if j!=k:rows[k]=[x-rows[k][j]*y for x,y in zip(rows[k],rows[j])]
pi=[r[-1] for r in rows]
assert min(pi)>0 and sum(pi)==1 and all(sum(pi[i]*M[i][j] for i in R)==pi[j]*270 for j in R)
# A positive power establishes convergence independent of the initial law.
p=M
for depth in range(1,31):
    if all(min(row)>0 for row in p):break
    p=[[sum(p[i][k]*M[k][j] for k in R) for j in R] for i in R]
else:raise RuntimeError('no positive power proved')
def avg(v):return sum(p*t for p,t in zip(pi,v[1:]))/270
out=dict(counts=matrix,total_turns=turns,total_parking=post,pi=list(map(str,pi)),positive_power=depth,
         mean_turns=str(avg(turns)),mean_parking=str(avg(post)))
(D/'mean.json').write_text(json.dumps(out,indent=1)+'\n')
print(depth,float(avg(turns)),float(avg(post)),len(str(avg(turns))))
