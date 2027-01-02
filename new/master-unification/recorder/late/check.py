"""Python 3.12 and SymPy. Run in recorder/late."""
import json,subprocess as sp,sys,struct
from pathlib import Path
from collections import Counter
from functools import cache
from itertools import combinations
import sympy as s
assert __debug__
def git(*args):return sp.check_output(['git',*args])
def save(name,v):
    t=json.dumps(v,ensure_ascii=False,indent=1)+'\n'
    if '--write' in sys.argv:Path(name).write_text(t)
    else:assert Path(name).read_text()==t
a,b=[{k:v for v,k in map(str.split,Path('../refs-'+m+'.tsv').read_text().splitlines())} for m in ['in','out']]
assert a.keys()==b.keys() and len(a)==52
ledger=[];seen=set()
for k in sorted(b):
    if a[k]==b[k]:continue
    assert git('merge-base',a[k],b[k]).decode().strip()==a[k]
    log=git('log','--reverse','--format=%H %s',a[k]+'..'+b[k]).decode().splitlines()
    paths=git('diff','--no-renames','--name-only',a[k],b[k]).decode().splitlines()
    ledger.append(dict(ref=k,old=a[k],tip=b[k],commits=log,paths=len(paths)))
    seen.update(z[:40] for z in log)
save('delta.json',ledger)
print(len(ledger),'changed including master',len(seen),'distinct commits',sum(z['paths'] for z in ledger),'net path changes counted by head')
assert len(ledger)==13
pin={h[:8]:h for h in b.values()}
M=json.loads(Path('../data/machine.json').read_text())
J,V,E=M['B'],M['grades'],M['axes']
@cache
def B(x,y):return sum((x&t).bit_count() for i,t in enumerate(J) if y>>i&1)%2
def T(y,x):return x^(y*B(y,x))
def O(x):return min(x,T(1,x),T(7,x),T(1,T(7,x)))
Y=[1,2,10,17,112]
init=tuple(sorted(x^d for x in Y for d in (0,6)))
assert all(B(x,y)==int((x^y)!=6) for x,y in combinations(init,2))
assert Counter(tuple(B(x,y) for y in Y) for x in V if B(x,6))==Counter({tuple((z>>j)&1 for j in range(5)):2 for z in range(32)})
Q=[init];S=set(Q)
for u in Q:
    for t in E:
        w=tuple(sorted(T(t,x) for x in u))
        if w not in S:S.add(w);Q.append(w)
assert len(S)==22680
d=Counter(len(set(map(O,u))) for u in Q)
d0=Counter(len(set(map(O,u))) for u in Q if 1 in u and 7 in u)
print('Finster orbit',len(S),'audit labels',sorted(d.items()),'when 1,7 present',sorted(d0.items()))
assert d=={10:15438,8:6720,6:390,9:60,7:60,5:12} and d0=={6:30}
for cmd in 'ACK':
    counts=Counter(v for i,v in M['programs'][cmd] if v in V and B(v,6))
    print(cmd,'fixed calls that split S under literal CSS substitution',sum(counts.values()),sorted(counts.items()))
p=Counter(E)
for i in range(3):
    q=Counter()
    for x,n in p.items():
        for y,m in p.items():q[T(x,y)]+=n*m
    p=q
print('redraw',len(p),min(p.values()),max(p.values()),sum(p.values()))
assert len(p)==120 and min(p.values())==16128
tour=json.loads(git('show',pin['dafced4b']+':new/entropy-geometric-frontier-20261228/floor48/tour8.json'))
assert sorted(tour)==V and all(B(x,y) for x,y in zip(tour,tour[1:]+tour[:1]))
c=Counter(x^y for x,y in zip(tour,tour[1:]+tour[:1]))
assert c.keys()==set(E+[3,252]) and c[3]+c[252]==8
print('tour added actor uses',c[3],c[252])
for i in range(8):
    a,r,t=[[7,243][i&1],[197,41][(i>>1)&1],[11,209][i>>2]]
    x=T(a,r); assert T(a,x)==r and T(x,t)==[11,209][(i>>2)^int((i&3)==3)]
print('persistent AND 8 rows PASS')
raw=git('show',pin['b64e85bc']+':new/blueprint-reciprocal32/raw.bin')
assert raw==git('show',pin['d38f48ab']+':new/discovery-marker/machine/raw.bin')
D={k:tuple(x^(k<<48) for x in struct.unpack_from('<8Q',raw,64*k)) for k in range(1024)}
live=[k for k in D if any((x>>48)&1023 for x in D[k])]
assert len(live)==231
def width(keys,mask):
    groups={}
    for k in keys:groups.setdefault(k&mask,set()).add(D[k])
    return max(map(len,groups.values()))
assert [width(X,m) for X in (live,D) for m in [0,1008,243]]==[230,10,7,231,11,8]
print('same raw bytes 231 keys, active multiplicities 230/10/7, all 231/11/8')
# Wick coefficients in a grouped basis versus the determinant on two
# rational skew contractions, one at each sign of a noncommuting W.
def pf(A,T):
    if not T:return 1
    if len(T)%2:return 0
    return sum((-1)**(i+1)*A[T[0],T[i]]*pf(A,T[1:i]+T[i+1:]) for i in range(1,len(T)))
for w in [-1,1]:
    Y0=s.diag(1,2)/4;W=s.Matrix([[0,w],[-w,0]])/4
    G=s.zeros(2).row_join(Y0).col_join((-Y0).row_join(W))
    assert (s.eye(4)+s.I*G).is_positive_definite
    idx=lambda m:[i for i in range(4) if m>>i&1]
    C=s.Matrix(4,4,lambda i,j:pf(G,idx(int(i+4*j))))
    P=s.diag(1,1,0,0);Q=s.eye(4)-P
    K=(P+G).row_join(Q).col_join((-Q).row_join(P-G))
    U=W-Y0.T*Y0
    assert s.trace((C*C.T)**2)==K.det()==(s.eye(2)+U*U.T).det()
    print('Pfaffian norm square = det K = Schur determinant',K.det())

nodes=[];edges=[]
def node(i,h,p,t,d,status='Peer argument, selected sections'):
    h=pin[h];git('rev-parse','--verify',h+':'+p)
    nodes.append(dict(id='end3-'+i,title=t,statement=d,status=status,source='https://github.com/WILLxORxBILLY/obelisk-everything/blob/'+h+'/'+p))
def edge(i,j,k,d):
    edges.append({'from':'end3-'+i,'to':'end3-'+j,'type':k,'claim':d})
f='framework-20261223/closure/'
j='new/joint-acquisition-frontier/'
g='deep-pass-20261222/'
node('ell','e6086dbc',f+'four/README.md','Ellis','Run 89 selects four total directions with link growth and overlap of order L^(4−d) in d spatial dimensions. An upper bound on place starts alone is insufficient.')
node('prim','bd317a78',f+'PRIMITIVE-CLOSURE-AUDIT.md','Primitive closure','Step 370 preserves one even Regge candidate in the scan with flat placements stationary through second order. Stationarity costs an extra premise beyond name invariance.')
node('wick','97ffaa1a',g+'candidates-20270101/THEOREM-1-PROOF.md','Claude grouped Wick proof','For grouped Gaussian parties the normalized fourth realignment moment has determinant numerator det K, with K=[[ΠA+Γ,ΠB],[−ΠB,ΠA−Γ]].','Proof read, two rational controls')
node('cay','e9962953',g+'visual-atlas/GAUSSIAN.md','Claude atlas','Atlas 12 gives an alternative determinant with J=σz⊗ΠA+σx⊗ΠB and grouped parties.','Statement and conventions reviewed')
node('trace','51086c6c',j+'FERMIONIC-DEFECT-STABILITY-20270102.md','Defect stability','For X=0 and P+WᵀW≤I, the trace defect coefficient 1/16 holds generally and 1/4 holds at rank P≤1 or PW=WP.','Peer written proof reviewed')
node('css','51086c6c',j+'PROTECTED-CHARGED-CODE-20270102.md','Protected sign','Canonical CSS lifts of 1 and 7 anticommute on the negative sector of S=X¹, the lift of 6.','Peer written proof reviewed')
node('frame','f44dc72b','new/open-exploration-20261228/finster/resolve26/charged/README.md','Finster frames','Ten grades form five silent pairs with common difference and cross incidence one. The reference orbit has 22,680 banks.','Proof reviewed, orbit regenerated')
node('redraw','51086c6c',j+'CHARGED-REDRAW-DYNAMICS-20270102.md','Redraw','From eight equally counted ports and independent redraws, round three has full support with least mass 63/65536.','Exact integer convolution repeated')
node('tour','dafced4b','new/entropy-geometric-frontier-20261228/floor48/Charge.md','Parity repair','Actors 3 and 252 supplement eight ports in a 120-success tour with two and six respective uses.','Tour replayed')
node('fork','d32ce25d','new/fork-beal/after/dual27/TAIL.md','Fork','A hypothetical seven-product residual circuit first obtains a nonzero answer parity at gate six, by five-gate exclusion and cancellation at the last gate. Seven remains open.')
node('width','d38f48ab','new/discovery-nonlinear/WIDTH.md','Discovery','With six high pins, live multiplicity ten costs four unrestricted extra bits versus 47 extra linear bits.','Multiplicity recomputed, bounds reported')
node('cyc','b64e85bc','new/blueprint-reciprocal32/CYCLIC.md','Blueprint','Under motion and cyclic requests with success, the 1,848 live packets separate. Homogeneous width is 1,840 versus 1,830 added with 13 pins.','Raw data matched, bounds reported')
node('alg','1edb04f8','new/integration/report-29/05-rigidity.md','Integration','Independent sharp input algebra and preserving automorphisms force source cost h(120L)^T for freely prepared inputs with guard L∈{1,2}.')
node('gate','caaa0d3c','new/observable-loop/GATE.md','Observable loop','Three directed contacts via a persistent middle grade add ij to k while restoring the middle bit.','Eight rows replayed')
node('mach','d7e86db2','new/master-unification/recorder/MACHINE.md','Master interim','Two changing charged slots realize 304 oriented command states using a raw grade and marker.','Local proof, see parent replay')
nodes.append(dict(id='end3-sync',title='Protected comparison obstruction',statement='On a frame containing silent mates 1 and 7, invariant audit resolves six labels and precisely the 64 mate-separating charged readers split the CSS sector under literal substitution.',source='README.md',status='Written proof and exhaustive finite control'))
edge('ell','prim','unresolved','Growth and overlap do not furnish the variational premise for stationarity.')
edge('wick','trace','construction','The grouped determinant supplies the Schur functional on the physical subdomain.')
edge('cay','wick','shared-lemma','Transposition preserves the symmetric J determinant while reversing the skew term.')
edge('css','sync','construction','One lifted Pauli summand reverses S precisely for separating readers.')
edge('frame','sync','construction','Common difference six identifies all five separation tests.')
edge('sync','mach','counterexample','A literal substitution fails per-contact sector conservation.')
edge('redraw','tour','resource','Independent draws and prescribed actors charge different schedule resources.')
edge('tour','mach','unresolved','Visiting grades need not create both marker coordinates.')
edge('width','cyc','resource','Identical bytes have different observation requirements under changed continuations.')
edge('alg','mach','unresolved','Correlated internal residents need not implement independent input algebras.')
edge('gate','mach','construction','Both restore an intermediary after comparison-dependent action, under distinct role assignments.')
edge('fork','mach','unresolved','A product count for shared Boolean wires does not count produced F18 contacts.')
save('graph.json',dict(nodes=nodes,edges=edges))
print(len(nodes),'nodes',len(edges),'edges')

table='\n'.join(f"| [{x['title']}]({x['source']}) | {x['statement']} | {x['status']} |" for x in nodes[:-1])
if '--write' in sys.argv:
    pre=Path('README.md').read_text().split('<!-- sources -->')[0]
    Path('README.md').write_text(pre+'<!-- sources -->\n'+table+'\n')
else:
    assert Path('README.md').read_text().endswith('<!-- sources -->\n'+table+'\n')
