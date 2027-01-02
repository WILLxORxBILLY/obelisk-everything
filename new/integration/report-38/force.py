"""Install exactly the 64 logical addresses. Discover the minimum F8 comparison repair."""
from frame import W,inc,charge
from bridge import save,run,write,Counter,combinations
X=range(64)
charges=[charge(v)for v in W]
a=[u%2 for u in charges];c=[u//2 for u in charges]
identity=[int(i==0)for i in X]
target=[((i>>1&1)+2*(i>>3&1))if charges[i]==0 else 0 for i in X]
def twin(s,t):
    return next(([i,j]for i,j in combinations(X,2)if s[i]==s[j]and t[i]!=t[j]),None)
z=twin(charges,identity);assert z==[0,2]
probes=[[inc(v,w)for v in W]for w in W]
assert len(set(map(tuple,probes)))==64
assert all(twin(list(zip(charges,row)),identity)for row in probes)
pairs=[]
sizes=Counter()
for i,j in combinations(X,2):
    record=list(zip(charges,probes[i],probes[j]))
    if not twin(record,identity):
        assert not twin(record,target)
        sizes[len(set(record))]+=1
        pairs.append([i,j])
assert len(pairs)==768
b,d=[[i>>s&1 for i in X] for s in [1,3]]
p,q=[probes.index(row)for row in (b,d)]
assert sorted((p,q))in pairs
def col(seq):return '['+','.join(map(str,seq))+']'
lines=['model Leakage { case 64 }']
for k,l in [('qa',a),('qb',c),('first',b),('second',d),('both',charges),('origin',identity),('tag',target),('one',[1]*64)]:
    lines.append('read '+k+' = '+col(l))
lines+=['refute covers([qa,qb],origin)','refute covers([qa,qb,first],origin)',
        'refute covers([qa,qb,second],origin)','prove covers([qa,qb,first,second],tag)',
        'refute derive([qa,qb],origin)','prove derive([qa,qb,first,second,one],origin)',
        'refute force(both,0,origin,1)','refute force(both,0,origin,0)',
        'prove force(both,2,origin,0)',
        'read lft = change(other(qa,one),other(qb,one))',
        'read rgt = change(other(first,one),other(second,one))',
        'read repaired = change(lft,rgt)','read err = other(repaired,origin)',
        'prove force(one,1,err,0)','prove covers([repaired],origin)']
txt='\n'.join(lines)+'\n'
save('Leakage.obl',txt)
out,info=run('Leakage',txt,True)
write('force',dict(twins=z,probes=probes,picked=[p,q],tag=target,sizes=sizes,pairs=pairs,native=info))
print('force',z,p,q,sizes)
