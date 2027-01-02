from pathlib import Path
import json,sys
from collections import Counter
from itertools import product
sys.path.insert(0,'../floor48')
from charge import B,q,turn,M,J,V,I
assert __debug__
def arr(v):return '['+','.join(map(str,v))+']'
def read(k,v):return 'read '+k+' = '+arr(v)
def echo(k,v):return 'case '+k+' = '+arr(v)
def g(x):return 'g'+str(x)
def emit(k,L):
 Path(k+'.obl').write_text('\n'.join(L)+'\n')
 print(k,sum(x.startswith(('prove','refute'))for x in L))
def span(bs):
 S={0}
 for v in bs:S|={x^v for x in S}
 return sorted(S)
A=span([1,2,6,33]);C=span([9,18,97,134])
assert all(not B(a,c) for a in A for c in C) and len({a^c for a in A for c in C})==256
local={a^c for a in A for c in C if not q(a) and not q(c)}
hidden={a^c:[a,c] for a in A for c in C if q(a) and q(c)}
assert len(local)==36 and len(hidden)==100 and all(not q(x) for x in hidden)
settings=[167,136,13,184,53,138,128,42,113,229]
see=[[x for x in hidden if turn(a,x) in local] for a in settings]
assert set().union(*map(set,see))==set(hidden) and all(len(x)==16 for x in see)
witness={};m=Counter()
for a,b in product(sorted(hidden),repeat=2):
 d=a^b;witness.setdefault(d,(a,b));m[d]+=1
 assert B(a,b)==q(d)
assert len(m)==256
print('Hidden pairs',Counter(m.values()),'minimum',min(m.values()))
cert=[]
for d in V[1:]:
 if q(d):continue
 x=next(x for x in M if x^d in M)
 y=x^d
 z=[10*(B(x,i)+B(y,i))+40*((i==x)+(i==y))-10 for i in M]
 assert any(z) and not sum(z) and all(v*B(d,i)==0 for v,i in zip(z,M))
 assert all(sum(v for v,i in zip(z,M) if B(i,j))==8*w for j,w in zip(M,z))
 cert.append([d,x,y])
print('Singular witnesses with sign + on the entire perturbation support',len(cert))
Path('hidden.json').write_text(json.dumps(dict(A=A,C=C,hidden=hidden,settings=settings,see=see,pairs=[witness[i] for i in V],mult=[m[i] for i in V],charge=list(map(q,V)),cert=cert,J=J),separators=(',',':'))+'\n')
head=Path('../gate/native/Nine.obl').read_text().splitlines()[1:5]
assert json.loads(head[2].split('=')[1])==[[B(i,j)for j in I] for i in I]
head=[head[0].replace('Nine','Closure'),*head[1:]]
L=head+[g(x)+' = p'+str(i)for i,x in enumerate(I)]
S=set(I)
for n in [20,68,120]:
 old=sorted(S)
 for u,v in product(old,repeat=2):
  if B(u,v) and u^v not in S:
   S.add(u^v);L.append(f'g{u^v} = produce(g{u},g{v})')
 assert len(S)==n
for x in hidden:
 a,b=hidden[x]
 L.append(f'g{x} = other(g{a},g{b})')
L+=[echo('fused',[f'other(g{a},g{b})' for a,b in (witness[x]for x in V)]),
    read('label',list(map(q,V)))]
for i,x in enumerate(I):
 L+=[f'read s{i} = compare(p{i},fused)',read(f't{i}',[B(x,u)for u in V])]
L+=['read zero = other(s0,s0)']
for i in range(8):L+=[f'prove force(zero,0,other(s{i},t{i}),0)']
ids=arr('s'+str(i)for i in range(8));op=arr('turn(p'+str(i)+')'for i in range(8))
L+=['prove perp('+ids+')','refute perp('+ids[:-4]+'])','prove derive('+ids+',label)',
 'prove force(zero,0,label,"free")','refute covers(zero,label)',
 'prove compile(fused,s0,'+op+',256)','refute reuse(fused,s0,'+op+')','prove reuse(fused,'+ids+','+op+')','prove reversible(fused,'+ids+',s0,'+op+')']
emit('Closure',L)
# The gate is addressed using actual charge comparisons. Check the 120 service transfers.
z=json.load(open('live.json'));lap=z['lap'];tour=[x[0]for x in lap]
L=Path('../floor48/Tour.obl').read_text().splitlines()[:259]
L[0]=L[0].replace('Tour','Receiver')
L+=[echo('site',map(g,tour)),echo('actor',[g(x[1])for x in lap]),echo('after',[f'turn(g{a},g{x})'for x,a,*_ in lap])]
L+=['read before = compare(g255,site)','read delta = compare(g255,actor)','read target = compare(g255,after)',
    read('six',[int(v[4]==6)for v in lap]),
    read('scan',[next(s[4][0]for s in z['steps'] if s[0]==i)//3 for i in range(120)]),
    'read zero = other(before,before)','prove force(zero,0,other(scan,before),0)',
    'prove force(zero,0,other(six,delta),1)','prove force(zero,0,other(other(scan,delta),target),0)',
    'refute covers(scan,target)','refute covers(delta,target)','prove derive([scan,delta],target)',
    'refute reuse(site,before,[turn(g1)])','prove force(zero,1,scan,"infeasible")']
emit('Receiver',L)
# Complete transcript, including unobserved phase and the high-only mistake.
steps=z['steps'];a=[s[4][0]for s in steps];roles=[s[-1][-1][1]for s in steps]
L=['model Guard { case 384 }',*[read('b'+str(j),[(x>>j)&1 for x in a])for j in range(3)],
 read('once',[int(len(s[-1])-s[9]-10==1) for s in steps])]
for j in range(6):
 L.append(read('h'+str(j),[int(k==j)for k in roles]))
L+=['read zero = other(h0,h0)','prove covers([h1,h2,h3,h4,h5],[b0,b1,b2])',
 'refute covers([h1,h2,h3,h4],[b0,b1,b2])','prove force(h0,1,b1,1)',
 'prove derive([h1,h2,h3,h4,h5],h0)','prove force(h0,0,h2,"free")',
 'refute covers(once,[b0,b1,b2])','prove covers([h0,h1,h2,h3,h4,h5],[b0,b1,b2])','refute perp([h1,h2,h3,h4,h5])']
emit('Guard',L)
