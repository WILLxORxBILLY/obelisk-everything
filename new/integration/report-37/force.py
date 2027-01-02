"""Run the relative orientation repair on actual fourth-copy addresses."""
from bridge import save,run,write,Counter
from split import first,components
import json
def col(t):return '['+','.join(map(str,t))+']'
s=first();d=components()
p=json.load(open('data/proof-26-20.json'))['row']
nodes=[(i,j) for i in range(9) for j in range(9)]
sig=sorted(set(s))
assert len(sig)==6
def code(i):return sig.index(s[i])
def u(i):return int(i//3!=i%3)
def o(i):return int(i//3>i%3)
records=[6*code(i)+code(j)for i,j in nodes]
tags=[int(d[i,j]!=d[min(i,3*(i%3)+i//3),min(j,3*(j%3)+j//3)]) for i,j in nodes]
target=[int(d[i,j])for i,j in nodes]
assert len(set(target))==len(set(map(p.__getitem__,target)))==27
def consistent(k,v):
    seen={}
    for j,(a,b) in enumerate(zip(k,v)):
        c,r=seen.setdefault(a,(b,j))
        if b!=c:return [r,j]
w=consistent(records,tags)
assert w==[10,12] and not consistent(list(zip(records,tags)),target)
sizes=Counter(len({t for a,t in zip(records,target) if a==j}) for j in range(36))
assert sizes=={1:27,2:9}
src=['model TwoPairs { case 81 }']
for k,l in [('shadow',records),('joint',target),('tag',tags),('one',[1]*81)]+[(n+str(j),[f(x[j])for x in nodes])for j in range(2)for n,f in [('live',u),('flip',o)]]:
    src.append('read '+k+' = '+col(l))
for j in range(6):src+=['read s'+str(j)+' = '+col((k>>j)&1 for k in records)]
src+=['refute covers([shadow],joint)','refute covers([shadow],tag)','prove covers([shadow,tag],joint)',
      'refute derive([s0,s1,s2,s3,s4,s5],tag)','prove derive([live0,live1,flip0,flip1],tag)',
      'read parity = other(flip0,flip1)','read repair = other(parity,change(parity,other(live0,live1)))',
      'read wrong = other(tag,repair)','prove force(one,1,wrong,0)',
      'refute force(shadow,7,tag,0)','refute force(shadow,7,tag,1)',
      'prove force(shadow,0,tag,0)','prove covers([shadow,repair],joint)']
txt='\n'.join(src)+'\n';save('TwoPairs.obl',txt)
out,info=run('TwoPairs',txt,True)
write('force',dict(control=info,nodes=nodes,records=records,tags=tags,target=target,twins=w,prices=[str(p[i])for i in target]))
print('least twins',w,[(target[i],tags[i])for i in w])
