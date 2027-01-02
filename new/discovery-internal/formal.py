from check import *
from itertools import permutations
data,trees,labels=parse('small')
ps=[p for p in permutations(range(8)) if all(B(E[p[i]],E[p[j]])==B(a,b) for i,a in enumerate(E) for j,b in enumerate(E))]
rs=list(trees);code=[];entries=[]
def emit(tree,f):
    if tree is None:
        r,p,_=data[labels[f]]
        code.extend([0,rs.index(r),ps.index(tuple(p))])
    elif tree[0]<0:
        a=-1-tree[0]
        code.extend([1,a,0])
        emit(tree[1],moves(f)[a])
    else:
        code.extend([2,tree[0],0]);j=len(code)-1
        if tree[1]:emit(tree[1],f)
        code[j]=len(code)//3
        emit(tree[2],f)
for r in rs:
    entries.append(len(code)//3);emit(trees[r],data[r][2])
text=(D/'Joint.lean').read_text()+Path('Stream.in').read_text()
for k,v in dict(CODE=' '.join(map(str,code)),ENTRY=' '.join(map(str,entries)),FRAMES=[list(data[r][2]) for r in rs],PERMS=','.join('#'+str(list(p)) for p in ps)).items():
    text=text.replace('@'+k+'@',str(v))
(D/'Stream.lean').write_text(text)
