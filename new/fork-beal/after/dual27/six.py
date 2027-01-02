"""All six-mask combinations, perturbation controls, and a native five-site prefix."""
from pathlib import Path
import sys
from itertools import product
from collections import Counter
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'fives26'/'probes'))
from probe import label, G, effective, array, run, save, plus

def rank(rows):
    d={}
    for x in rows:
        while x:
            j=x.bit_length()
            if j not in d:
                d[j]=x
                break
            x^=d[j]
    return len(d)

def ranks(k,r,t):
    assert (r&t).bit_count()%2==0
    out=[]
    for m in range(1<<(k+1)):
        out.append(rank([(m&1<<i) ^ (t if m>>k and r>>i&1 else 0) for i in range(k)]))
    return out

for k in range(2,7):
    yes=no=0
    for r,t in product(range(1,1<<k),repeat=2):
        if (r&t).bit_count()%2:continue
        a=ranks(k,r,t)
        p=all(v>=2 for m,v in enumerate(a)if m.bit_count()>1)
        assert a[-1]==k and p==(min(r.bit_count(),t.bit_count())>=2)
        if p:yes+=1
        else:no+=1
    print('k',k,'obstructions',yes,'singleton controls',no)

a=ranks(5,31,15)
print('matrix ranks of all 64 masks',sorted(Counter(a).items()))
assert [i for i,x in enumerate(a)if x==1]==[1,2,4,8,16,32]
assert all(label(z)[0]*label(z)[1]==effective(z) for z in range(16))
def row(z):
    x,y,_=zip(*(label(c)for c in z))
    return tuple(x+y)
cases={row(z):sum(map(effective,z))%2 for z in product(G,repeat=5)}
assert len(cases)==1024
for z in product(G,repeat=5):
    assert cases[row(z)]==sum(map(effective,z))%2
w=sorted(cases)
lines=['model Six { case 1024 }']
for i in range(10):
    lines.append('read b%d = '%i+array(z[i]for z in w))
lines+=['read bigx = '+plus('b%d'%i for i in range(5)),
        'read bigy = '+plus('b%d'%i for i in range(5,9))]
for i in range(5):
    lines.append('read g%d = change(b%d,other(b%d,bigy))'%(i,i,5+i))
lines+=['read g5 = change(bigx,bigy)',
        'read result = '+plus('g%d'%i for i in range(6)),
        'read goal = '+array(cases[z] for z in w),
        'read zero = other(b0,b0)',
        'prove force(zero,0,other(result,goal),0)',
        'prove force(zero,0,result,"free")']
for i in range(6):
    lines+=['read omit%d = other(result,g%d)'%(i,i),
            'prove force(zero,0,other(omit%d,goal),"free")'%i]
V,rec=run(Path(sys.argv[1]).resolve(),'Six','\n'.join(lines)+'\n')
assert rec['cost']['change']==rec['cost']['checker']==6
cols=[sum(x<<j for j,x in enumerate(V['g%d'%i])) for i in range(6)]
assert rank(cols)==6
assert V['result']==[cases[z]for z in w]
assert all(sum(x^y for x,y in zip(V['omit%d'%i],V['goal']))==256 for i in range(6))
print('PASS 7776 labelled inputs, 1024 pair words, 256 errors per deletion')
save('six.json',dict(matrix_ranks=a, native=rec))
