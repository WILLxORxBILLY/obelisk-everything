from check import *
from fractions import Fraction as Q
from itertools import permutations
def encode(name):
    data,trees,labels=parse(name)
    ps=[p for p in permutations(range(8)) if all(B(E[p[i]],E[p[j]])==B(a,b) for i,a in enumerate(E) for j,b in enumerate(E))]
    rs=list(trees);code=[];entries=[]
    def emit(tree,f):
        if tree is None:
            r,p,_=data[labels[f]]
            code.extend([0,rs.index(r),ps.index(tuple(p))])
        elif tree[0]<0:
            a=-1-tree[0]
            code.extend([1,a,0]);emit(tree[1],moves(f)[a])
        else:
            code.extend([2,tree[0],0]);j=len(code)-1
            if tree[1]:emit(tree[1],f)
            code[j]=len(code)//3;emit(tree[2],f)
    for r in rs:
        entries.append(len(code)//3);emit(trees[r],data[r][2])
    return code,entries,[list(data[r][2]) for r in rs],ps
def nums(x):return ' '.join(map(str,x))
def weights(name):
    lines=(D/name).read_text().splitlines()
    v,a=lines[0].split()
    g=Q(v)*int(a);assert g.denominator==1
    return [0]+[int(r.split()[1]) for r in lines[1:]],int(g),int(a)
code,ent,frames,ps=encode('opt')
other,second,f2,p2=encode('greedy')
assert f2==frames and ps==p2
b,g,s=weights('prices');h,w,t=weights('myopic')
txt=(D/'Joint.lean').read_text()+Path('../discovery-internal/Stream.in').read_text().replace('frames.size == 16','frames.size == 36')+Path('Average.in').read_text()
for k,v in dict(CODE=nums(code),ENTRY=nums(ent),FRAMES=frames,PERMS=','.join('#'+str(list(p)) for p in ps),OTHER=nums(other),SECOND=nums(second),BIAS=b,GAIN=g,SCALE=s,GBIAS=h,GGAIN=w,GSCALE=t,MIN=nums(json.loads((D/'invariant.json').read_bytes())['immediate'])).items():
    txt=txt.replace('@'+k+'@',str(v))
(D/'Average.lean').write_text(txt)
