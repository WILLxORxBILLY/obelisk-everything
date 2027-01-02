"""Actual n=9 free last line, exact triangular read and native case table."""
import sys,json
from pathlib import Path
from itertools import product
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent))
from arena import H,exact,s

n=9
host=H.Cone3D(n);L,R=exact(host)
N=L.rows
rows=R;blocks=[R]
for i in range(n+4):
    blocks.append(blocks[-1]*L)
    if i<=n:rows=rows.col_join(blocks[-1][:-1,:])
assert rows.shape==(N-1,N)
# Find the line once. Check the proposed rational certificate by multiplication.
DM=rows.to_DM()
kernel=DM.nullspace().to_Matrix()
assert kernel.shape==(1,N)
u=kernel.T
j=next(i for i,v in enumerate(blocks[n+2]*u) if v)
u=u/(blocks[n+2]*u)[j]
assert rows*u==s.zeros(N-1,1)
assert all(M*u==s.zeros(n,1) for M in blocks[:n+2])
W=s.Matrix.hstack(L**2*u,L*u,u)
J=s.Matrix.vstack(*[m[j,:] for m in blocks[n:n+3]])
T=J*W
assert T.is_lower and list(T.diagonal())==[1]*3
C=W*T.inv()
assert J*C==s.eye(3)
scale=1+sum(abs(v) for v in C)
assert s.ones(1,N)*C==s.zeros(1,3)
reads=[];cases=[]
for a,b,c in product([0,1],repeat=3):
    x=C*s.Matrix([a,b,c])
    assert min(s.ones(N,1)+x/scale)>0
    cases.append(x)
    reads.append(list(map(int,J*x))+[a,b,c])
for k in range(n-1,n+3):
    sig={tuple(v for M in blocks[:k+1] for v in M*x) for x in cases}
    assert len(sig)==2**(k-n+1)
fields=['ninth','tenth','eleventh','early','middle','late']
text=['model PassiveNine { case ['+','.join('s'+str(i) for i in range(8))+'] }']
for name,col in zip(fields,zip(*reads)):
    text.append('read '+name+' = ['+','.join(map(str,col))+']')
for j in range(3):
    for i in range(3):
        text.append(('prove' if i<=j else 'refute')+' covers(['+','.join(fields[:j+1])+'],'+fields[3+i]+')')
text+=['prove force([ninth,tenth],0,late,"free")',
       'refute derive([ninth,tenth],other(middle,late))',
       'prove derive([ninth,tenth,eleventh],other(middle,late))']
(here/'line.obl').write_text('\n'.join(text)+'\n')
(here/'line_data.json').write_text(json.dumps(dict(n=n,bin=int(next(i for i,v in enumerate(blocks[n+2]*u) if v)),sites=host.sites,
    u=list(map(str,u)),triangular=[list(map(str,row)) for row in T.tolist()],scale=str(scale),
    dim=N,through_order_10=N-1,through_order_11=N),indent=1)+'\n')
print('n=9 exact line, one rank added at order 11, eight positive preparations')
