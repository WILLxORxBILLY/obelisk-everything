"""Re-derive the collision demands. Check both sides without an optimizer."""
import sys,os
from pathlib import Path
sys.path[:0]=[os.getcwd(),str(Path('../../closure21').resolve())]
from source import *
from native import array,run,save
def tag(P,x):
    return 1+(1-2*P[x] if x in P else 0)
bank=list(map(dict,sorted(states)))
def column(x):return bytes(tag(P,x) for P in bank)
def classes(xs):
    b={}
    for j,t in enumerate(zip(*(column(x)for x in sorted(xs)))):
        b.setdefault(t,[]).append(j)
    return list(b.values())
L=[set(t)for t in tests]
V=sorted(paths)
assert all(not q(x)for x in V)
# Check all pulled-back signs. Query after the actor sequence in reverse order.
sched={}
for x,w in paths.items():
    v=w[0];e=0
    for a in w[1:]:
        if B(a,v):v=T(a,v);e^=C[a][v]
    assert v==x
    sched[x]=[w[0],list(reversed(w[1:])),e]
    # Replay each complete chart permutation on the signed fibres by a single step.
for a in E:
    for P in states:
        Q=dict(move(a,P))
        for x,s in P:
            v=T(a,x)
            assert Q[v]==s^(C[a][x] if B(a,x)else 0)
horizon=[]
for d in range(5):
    W={x for x in V if len(paths[x])<=d+1}
    groups=classes(W);hist=Counter(len(t&W)for t in L)
    horizon.append([len(W),len(groups),max(map(len,groups)),min(hist),[hist[i]for i in range(9)]])
assert [r[:4]for r in horizon]==[[10,101,1920,0],[34,2545,272,0],[85,4296,2,0],[129,4320,1,6],[135,4320,1,8]]
print('rows',len(bank),'demands',len(tests),'horizons',horizon)
plans=json.load(open('plans.json'))
assert [r['distance']for r in plans]==list(range(1,9))
proof=[]
for d,plan in enumerate(plans,1):
    P=set(plan['selected']);assert P<=set(A) and len(P)==len(plan['selected'])
    W=H|P;cover=[len(t&W) for t in L]
    assert min(cover)==d
    # Integer lower bound with clipping for the one-purchase-per-column rule.
    z=plan['scale'];dual=plan['dual']
    assert all(type(i)==type(w)==int and w>0 and 0<=i<len(L)for i,w in dual)
    bound=sum(w*(d-len(L[i]&H))for i,w in dual)
    turns=sum(len(paths[x])-1 for x in P)
    for x in A:
        cost=1 if d<=6 else len(paths[x])-1
        bound-=max(0,sum(w for i,w in dual if x in L[i])-z*cost)
    if d<=6:
        assert bound>z*(len(P)-1) and turns==3*len(P)
    else:
        assert bound>z*(turns-1) and len(P)==(41 if d==7 else 50)
    assert max(len(paths[x])-1 for x in P)==(3 if d<=6 else 4)
    proof.append([d,len(P),turns,bound,z,Counter(cover)])
    print('d, added, turns, scaled bound, denominator',*proof[-1][:5])
assert sum(len(paths[x])-1 for x in H)==126
# Every pair of mutually silent distinct points occurs together in a test.
edges={tuple(sorted(v)) for t in tests for v in combinations(t,2)}
assert edges=={(x,y)for x,y in combinations(V,2)if not B(x,y)}
# Any two omitted axes in a demand are an adversarial erasure for distance seven.
late={x for x in A if len(paths[x])==5}
assert any(t<=late for t in map(set,edges))
assert len(late)==6
# Additional panel restricted to the actual unresolved fibres.
rows=[g for g in classes(H)if len(g)>1]
assert len(rows)==24 and all(len(g)==2 for g in rows)
ids=sum(rows,[])
missing=[t for t in L if not t&H]
assert len(missing)==3
assert all(any({x for x in V if tag(bank[i],x)!=tag(bank[j],x)}==t for i,j in rows)for t in missing)
def exposed(x):return [tag(bank[j],x) for j in ids]
old=[j//2 for j in range(len(ids))]
a,b=plans[0]['selected']
lines=['model Repair { case 48 }','read old = '+array(old),'read target = '+array(ids),
       'read first = '+array(exposed(a)),'read second = '+array(exposed(b)),
       'refute covers(old,target)','prove covers([old,first,second],target)',
       'refute covers([old,first],target)',
       'refute covers([old,second],target)','read pick = '+array([j%2 for j in range(48)]),
       'prove force(old,0,pick,"free")','prove force([old,first,second],0,pick,0)']
split=["d"+str(k)for k in range(7)]
for j,k in enumerate(split):lines.append("read "+k+" = "+array([y>>j&1 for y in (old if j<5 else [int(t==2)<<(j)for t in exposed(a if j==5 else b)])]))
lines.append("prove derive("+array(split)+",pick)")
for x in A:
    lines+=['read a'+str(x)+' = '+array(exposed(x)),f'refute covers([old,a{x}],target)']
vals,r=run(Path(sys.argv[1]),'Repair','\n'.join(lines)+'\n')
# The common three-turn method for a pair of readings on one identical preparation.
common=[]
for acts in product(E,repeat=3):
    W=G
    for a in reversed(acts):W=[T(a,x)for x in W]
    if all(t.intersection(W) for t in missing):common.append([acts,W])
assert common
print('shared 3-turn plans',len(common),'first',common[0])
save('verified.json',dict(H=sorted(H),axes=V,paths=sched,rows=rows,demands=tests,proof=proof,
                          missed=[sorted(t)for t in missing],common=common,horizon=horizon,native=r))

# Pull back all 135 grade tests with native F18. Eight independent evaluations
# determine a grade by the nonsingular alternating pairing.
from native import plus
ports=['p'+str(a)for a in E]
matrix=[[B(a,b) for b in E]for a in E]
text=['model Routes {',' port '+array(ports),' compare = '+str(matrix),' case 8','}',
      'case originals = '+array(ports),'read unit = '+array([1]*8)]
for x,(g,path,e)in sorted(sched.items()):
    def raw(v):return plus('p'+str(a)for a in E if v&a)
    v=raw(g)
    for a in reversed(path):v='turn(p'+str(a)+','+v+')'
    text.extend([f'read pulled{x} = compare({v},originals)',
                 f'read direct{x} = compare({raw(x)},originals)',
                 f'prove force(unit,1,other(pulled{x},direct{x}),0)'])
vals,r=run(Path(sys.argv[1]),'Routes','\n'.join(text)+'\n')
for x in V:assert vals[f'pulled{x}']==[B(x,a)for a in E]
assert r['cost']['turn']==282
save('routes.json',r)
