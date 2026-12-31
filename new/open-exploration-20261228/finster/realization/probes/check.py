"""Exact combinatorial and native controls. No use of an optimization oracle."""
from fractions import Fraction as Q
from itertools import combinations,product
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory
import csv,io,sys
if not __debug__:raise RuntimeError("assertions required")
sys.path.insert(0,str(Path('../../frames').resolve()))
from native import check
def put(name,text):
    if '--write' in sys.argv:Path(name).write_text(text)
    if Path(name).read_text()!=text:raise ValueError(name)
def serial(name,data):
    s=io.StringIO()
    csv.writer(s,lineterminator='\n').writerows(data)
    put(name,s.getvalue())

E=list(combinations(range(6),2))
def dis(a,b):return set(a).isdisjoint(b)
def B(a,b):return len(set(a)&set(b))==1
def mask(edge):return ''.join(map(str,edge))
def label(g):return ' '.join(map(mask,g))
P=[(a,b) for a,b in combinations(E,2) if dis(a,b)]
panel=[P[i] for i in [1,11,12,17,19,24,25,30,32,37,38]]
serial('panel.csv',[('left','right')]+[(mask(a),mask(b)) for a,b in panel])
C={(0,1):1,(1,2):-2,(1,5):2,(4,5):-2}
assert all(sum(B(x,a)*B(x,b) for x in E)==4+4*(a==b) for a,b in product(E,repeat=2))
assert all(sum(B(x,a)*B(y,b) for x,y in product(E,repeat=2) if dis(x,y))==24+4*dis(a,b) for a,b in product(E,repeat=2))
G=[];v=[];pairs=[];graphs=[];counts=Counter();classes=Counter()
for g in combinations(E,5):
    d=[sum(i in e for e in g) for i in range(6)]
    w={e:d[e[0]]+d[e[1]]-2-2*(e in g) for e in E}
    assert sum(w.values())==10
    if min(w.values())<0:continue
    assert set(w.values())=={0,2}
    target=tuple(e for e in E if w[e])
    assert all(sum(B(a,x) for x in target)==2+2*(a in g) for a in E)
    u=Q(sum(dis(a,b) for a,b in product(target,repeat=2)),25)
    t={(1,1,1,1,1,5):'star',(1,1,1,1,3,3):'double',(0,2,2,2,2,2):'pentagon'}[tuple(sorted(d))]
    assert u=={'star':0,'double':Q(8,25),'pentagon':Q(2,5)}[t]
    # With degree sequence 113311 the centers must be adjacent.
    if t=='double':assert tuple(i for i in range(6) if d[i]==3) in g
    counts[t]+=1
    classes[(t,d[0])]+=1
    h=sum(a in g and b in g for a,b in panel)
    z=sum(c*((a in g)-(a in target)) for a,c in C.items())
    assert 7*h+z>=(t!='star')
    assert u<=Q(2,5)-Q(2,25)*(d[0]-2) and u<=Q(2,5)
    graphs.append((t,label(g),label(target),u,h,z))
    if t=='star':continue
    G.append(g)
    v.append(tuple((e in g)-(e in target) for e in E))
    pairs.append(sum(1<<k for k,(a,b) in enumerate(P) if a in g and b in g))
serial('graphs.csv',[('type','high','support','disjoint','hits','dual')]+graphs)
assert counts==dict(star=6,double=90,pentagon=72) and len(set(v))==len(v)
print('168 rows from 3003 high sets',sorted(counts.items()))
print('By actor-zero degree',sorted(classes.items()))
print('11 pairs, uncovered rows',sum(not r[4] and r[0]!='star' for r in graphs),'minimum nonstar dual',min(7*r[4]+r[5] for r in graphs if r[0]!='star'))
def moments(s):return [sum(sum(B(a,x) for x in s)**i for a in E) for i in range(1,5)]
assert moments(E[:5])==[40,120,400,1440]
extra=E[:4]+[(1,5)]
assert moments(extra)==[40,120,400,1464]
print('Orders one to four',moments(E[:5]),moments(extra))
# The 3-unit probe parity distinguishes triangles, including comparison with repeated edges.
for x,y,z in product(E,repeat=3):
    odd=sum((B(a,x)+B(a,y)+B(a,z))%2 for a in E)
    assert odd in (0,8)
    if not any(dis(u,b) for u,b in combinations((x,y,z),2)):
        assert (odd==0)==(len(set(x+y+z))==3 and len(set((x,y,z)))==3)
print('All 3375 ordered triples checked for parity.')
# Outside column makes an interval cut, and its parity is its pairing with the radical.
rad=21
intervals=[(1<<b)-(1<<a) for a,b in E]
totals=set()
for a in range(32):
    cut=[(a&mask).bit_count()%2 for mask in intervals]
    wt=(rad&a).bit_count()%2
    assert sum(cut) in ({5,9} if wt else {0,8})
    totals.add((wt,sum(cut)))
possible=sorted({sum(t for w,t in p) for p in product(totals,repeat=3) if any(w for w,t in p)})
assert 24 not in possible
print('Ellis necessary total set',possible)
vertices=(0,1,2,7,11,15)
def B4(i,j):return sum((i>>k&1)*(j>>(k^1)&1) for k in range(4))%2
def profile(a):return vertices[a[0]]^vertices[a[1]]
assert all(B(a,b)==B4(profile(a),profile(b)) for a,b in product(E,repeat=2))
# Before and after a turn at a fixed reader, then restore. Native syntax uses vectorized calls.
hdr=Path('../../frames/Stars.obl').read_text().split('case y =')[0].split('\n',1)[1].replace('model Frames','model Contact')
actor=[];reader=[];target=[];answers=[]
for a,b in product(E,repeat=2):
    actor.append('x'+str(profile(a)))
    target.append('x'+str(profile(b)))
    reader.append('x'+str(next(profile(d) for d in E if B(a,d))))
    answers.append(int(B(a,b)))
code=hdr
def vec(name,values):
    return 'case '+name+' = ['+','.join(values)+']\n'
code+=vec('target',target)
code+=vec('step',['turn('+a+','+b+')' for a,b in zip(actor,target)])
code+=vec('restored',['other(turn('+a+',turn('+a+','+b+')),'+b+')' for a,b in zip(actor,target)])
code+='read zero = '+str([0]*225)+'\n'
rows={}
for k in (1,2,4,8):
    rows[k]=[B4(k,profile(a))*B(a,b) for a,b in product(E,repeat=2)]
    code+=f'read wanted{k} = '+str(rows[k])+'\n'
    code+=f'read first{k} = compare(x{k},target)\nread second{k} = compare(x{k},step)\n'
    code+=f'read test{k} = other(first{k},second{k})\nread delta{k} = compare(x{k},restored)\n'
    code+=f'read err{k} = other(test{k},wanted{k})\nprove force(zero,0,err{k},0)\nprove force(zero,0,delta{k},0)\n'
put('Contact.obl',code)
with TemporaryDirectory() as tmp:
    result=check(Path('Contact.obl'),Path(tmp))
    for k,row in rows.items():assert result[f'test{k}']==row and result[f'delta{k}']==[0]*225
    assert list(map(max,zip(*rows.values())))==answers
print('225 actor and target pairs, fixed reader and restoration.')
# A relation on two or three rows gives a counterpopulation unless the panel hits its clause.
index={z:i for i,z in enumerate(v)}
C2=[pairs[i]|pairs[j] for i,a in enumerate(v) if (j:=index[tuple(-x for x in a)])>i]
C3=[]
for i,j in combinations(range(len(v)),2):
    k=index.get(tuple(-a-b for a,b in zip(v[i],v[j])),-1)
    if k>j:C3.append(pairs[i]|pairs[j]|pairs[k])
assert (len(C2),len(C3))==(81,420)
T=[sum((1<<k) for k,m in enumerate(C2) if m>>i&1) for i in range(45)]
assert all(z.bit_count()==16 for z in T)
def bits(n):
    while n:
        r=n&-n
        yield r.bit_length()-1
        n^=r
stat=Counter()
def visit(p,S,left,h):
    if not S:
        if not h:
            stat['saturated']+=1
            assert any(not (p&m) for m in C3)
            return
        stat['short']+=1
        J=left
    else:
        if S.bit_count()>16*h:return
        J=left
        j=46
        for k in bits(S):
            a=C2[k]&left
            if not a:return
            if (u:=a.bit_count())<j:J=a;j=u
        if h<=5 and S.bit_count()>h*max((S&t).bit_count() for i,t in enumerate(T) if left>>i&1):return
    for i in bits(J):
        left^=1<<i
        visit(p|(1<<i),S&~T[i],left,h-1)
visit(1,((1<<len(C2))-1)^T[0],(1<<45)-2,9)
assert stat['saturated']==27952
print('Panel lower bound passed:',len(C2),'pair obligations,',len(C3),'triple obligations,',stat['saturated'],'size-ten panels surviving pairs, none surviving triples.')
