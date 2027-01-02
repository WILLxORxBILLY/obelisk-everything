"""Run from recorder/history. No archive scripts are executed."""
import subprocess as sp,sys,re,hashlib,json,tempfile,itertools
from collections import Counter
from pathlib import Path
assert __debug__
BINARY=Path(sys.argv[1]).resolve()
def git(*args):
    return sp.check_output(['git',*args],text=True).strip()
def save(f,t):
    if '--write' in sys.argv: Path(f).write_text(t)
    else: assert Path(f).read_text()==t
def refs(f):
    return {r:s for s,r in map(str.split,Path(f).read_text().splitlines())}
prev=refs('../../routed/refs-final.tsv')
prev['refs/heads/research/master-unification-d92abba-7f31']='58d903227bb2f3ca65a8bb55fdc1fba4269ae465'
cur=refs('../refs-in.tsv')
assert prev.keys()==cur.keys()
rows=[];seen=set()
for k in sorted(cur):
    a,b=prev[k],cur[k]
    if a==b: continue
    assert git('merge-base',a,b)==a
    changes=git('diff','--no-renames','--name-only',a,b).splitlines()
    log=git('log','--reverse','--format=%H %s',a+'..'+b).splitlines()
    seen.update(x[:40] for x in log)
    rows.append(dict(ref=k,old=a,new=b,commits=log,paths=len(changes)))
save('delta.json',json.dumps(rows,ensure_ascii=False,indent=1)+'\n')
print(len(cur),'heads',len(rows),'advanced',len(seen),'distinct incoming commits',sum(t['paths'] for t in rows),'net paths counted by head')
def native(name,program,negative=False):
    if negative:
        program=re.sub('^(prove|refute) ',lambda m:'refute ' if m[1]=='prove' else 'prove ',program,flags=re.M)
    with tempfile.TemporaryDirectory() as d:
        f=Path(d)/'audit.obl'
        f.write_text(program)
        def go():
            r=sp.run([BINARY,'run',f],capture_output=True)
            assert r.returncode==(2 if negative else 0),(r.returncode,r.stderr,r.stdout[-400:])
            return r.stdout
        s=go()
        assert s==go()
    res=json.loads(s)['payload']['result']
    jj=res['judgments']
    assert all(q['satisfied']!=negative for q in jj)
    assert jj
    print(name,'reversed' if negative else 'positive',len(jj),'receipt',hashlib.sha256(s).hexdigest())
    return res['values'],jj
def controls(n,p):
    v,j=native(n,p)
    native(n,p,True)
    return v,j
pin='d92abba426b55635cc47e15e88d22c280556e9bf'
dec='1-obl-language/20261222-repo-obelisk-obl-foundations/obl-direction-29580/'
for item in ['Direction','Order']:
    src=sp.check_output(['git','show',pin+':'+dec+item+'.obl']).decode()
    v,j=controls(item,src)
    if item=='Order': assert v['test']==[1,0]
p=Path('../../routed/generated/Panel.obl').read_text().split('read f =')[0]
names=re.findall(r'p(\d+)',p.split('case grades =')[1])
X=list(map(int,names))
assert len(X)==120
acts='[turn(p1),turn(p7)]'
for x in X:
    p+=f'read u{x} = compare(p{x},grades)\n'
    for a in [1,7]:
        p+=f't{a}n{x} = turn(p{a},p{x})\n'
v,_=native('unfold',p+'refute reuse(grades,u2,'+acts+')\n')
def T(a,x):return v[f't{a}n{x}']['coord']
def U(a,x):return v['u'+str(a)][X.index(x)]
def cell(x):return tuple(sorted({x,T(1,x),T(7,x),T(1,T(7,x))}))
orbits=sorted(set(map(cell,X)))
assert len(orbits)==70
assert all(T(a,x)==x^(a*U(a,x)) for a in [1,7] for x in X)
safe=[x for x in X if all(U(x,y)==U(x,T(a,y)) for a in [1,7] for y in X)]
spn={0};base=[]
for x in safe:
    if x not in spn:
        base.append(x)
        spn|={x^a for a in spn}
assert base==[1,7,8,19,97,128]
def label(x):return sum(U(a,x)<<i for i,a in enumerate(base))
def cols(l):return '['+','.join(map(str,l))+']'
linear=cols('u'+str(a) for a in base)
p+='read unitcol = '+cols([1]*120)+'\n'
target=[orbits.index(cell(x)) for x in X]
for i in range(7):
    p+=f'read q{i} = '+cols((j>>i)&1 for j in target)+'\n'
goal=cols('q'+str(i) for i in range(7))
p+=f'refute covers({linear},{goal})\n'
_,j=native('affine',p)
w=j[0]['evidence']
i,k=w['collision']
assert w['supplement_labels']==2
assert (X[i],X[k])==(1,7)
print('native least collision',w['collision'],'grades',[X[i],X[k]],'supplement',w['supplement_labels'])
def bit(a,x):return (1-U(1,x))*U(a,x)
candidates=[a for a in X if bit(a,X[i])!=bit(a,X[k]) and all(bit(a,y)==bit(a,T(b,y)) for b in [1,7] for y in X)]
a=candidates[0]
assert a==34
print('safe probes',len(safe),'basis',base,'guarded repairs',len(candidates),'least',a)
p+='read extra = change(other(unitcol,u1),u34)\n'
p+='read shared = other(u34,other(u2,other(u2,change(u1,u34))))\n'
p+='prove force(unitcol,1,other(extra,shared),0)\n'
p+='refute covers('+linear+',extra)\n'
full=['u'+str(a) for a in base]+['extra']
p+=f'prove covers({cols(full)},{goal})\nprove covers({goal},{cols(full)})\n'
p+=f'prove reuse(grades,{cols(full)},{acts})\nprove reversible(grades,{cols(full)},u1,{acts})\n'
p+=f'closed = compile(grades,{cols(full)},{acts})\nprove covers(closed,{goal})\nprove covers({goal},closed)\n'
for dropped in full:
    p+='refute covers('+cols(x for x in full if x!=dropped)+','+goal+')\n'
v,j=controls('Audit',p)
save('Audit.obl',p)
assert len(set(v['closed']['class_of']))==70
C=[label(x)+64*v['extra'][i] for i,x in enumerate(X)]
assert all((C[i]==C[k])==(target[i]==target[k]) for i in range(120) for k in range(120))
diff=Counter(x^y for x,y in itertools.combinations(sorted(set(C)),2))
assert len(diff)==127
print('linear labels',len(set(map(label,X))),'orbit labels',len(set(C)),'orbit sizes',sorted(Counter(map(len,orbits)).items()))
print('all XOR differences',len(diff),'multiplicity distribution',sorted(Counter(diff.values()).items()))
print('lost pairs among 120 by grade multiplicity',sum(len(o)*(len(o)-1)//2 for o in orbits))

# Difference geometry and comparison counts independent of the program labels.
def raw(a,x):
    return sum(((x&row).bit_count() if a>>i&1 else 0) for i,row in enumerate([22,41,73,134,97,146,148,104]))%2
assert all(U(a,x)==raw(a,x) for a,x in itertools.product(X,repeat=2))
assert all(raw(a,b)==raw(b,a) for a,b in itertools.product(X,repeat=2))
assert all(sum(raw(x,z)*raw(y,z) for z in X)==[24,28][raw(x,y)] for x,y in itertools.combinations(X,2))
assert all(sum(raw(a,x) for x in X)==56 for a in X)
# Each and every raw direction that can be left invisible to an arbitrary decoder.
differences={x^y for x,y in itertools.combinations(X,2) if cell(x)!=cell(y)}
assert set(range(256))-differences=={0,1,7}
print('raw differences invisible without orbit ambiguity',sorted(set(range(256))-differences))
print('28/24 common neighbours, 56 hits, all 7140 unordered pairs verified')
# Reproduce the audit theorem on every size of an independent silent roster
# inside the fixed four-dimensional totally isotropic space on this fixture.
for r in range(1,5):
    actors=[]
    for a in X:
        if any(raw(a,b) for b in actors):continue
        sums={0}
        for b in actors:sums|={x^b for x in sums}
        if a not in sums:actors.append(a)
        if len(actors)==r:break
    assert len(actors)==r
    dual=[next(i for i in range(256) if [raw(i,a) for a in actors]==[int(j==k) for j in range(r)]) for k in range(r-1)]
    def orb(x):
        z={x}
        for a in actors:
            if raw(a,x):z|={y^a for y in z}
        return min(z)
    def obs(x,k):
        return tuple(raw(w,x) for w in range(256) if not any(raw(w,b) for b in actors))+tuple((1-raw(a,x))*raw(p,x) for a,p in zip(actors[:k],dual))
    M=len(set(map(orb,X)))
    assert 2*M==3**r*2**(8-2*r)-2**(4-r)
    sizes=[]
    for k in range(r):
        D={}
        for x in X:D.setdefault(obs(x,k),set()).add(orb(x))
        size=max(map(len,D.values()));sizes.append(size)
        assert size==2**(r-k-1)
    print('actors',actors,'orbits',M,'ambiguities',sizes)


refs={s[:9]:s for s in [pin,*cur.values()]}
sources='https://github.com/WILLxORxBILLY/obelisk-everything/blob/'
nodes=[];edges=[]
def node(n,t,q,src=None,status='Written theorem, component checks'):
    if src:
        short,p=src.split(':')
        sha=refs[short]
        assert git('rev-parse',sha+':'+p)
        src=sources+sha+'/'+p
    nodes.append(dict(id='hist3-'+n,title=t,statement=q,status=status,source=src or 'HISTORY.md'))
def edge(x,y,t,q):
    edges.append({'from':x,'to':'hist3-'+y,'type':t,'claim':q})
node('dec','The December order test','A named positive pair distinguishes two orders by comparing their action on one named probe. The fused grade is equal.','d92abba42:'+dec+'Order.obl','Original native test and reversals')
node('grade','Optimal invariant audit','For r independent mutually silent odd actors in nondegenerate even dimension n≥4, the least maximum number of orbits per invariant label with k shared ANDs is 2^max(r−1−k,0).')
node('probe','Raw comparison price','Recovering the orbit on the complete odd bank requires n−1 fixed linear probes even for arbitrary decoding. Dual guards and the charge equation attain it.')
node('seven','Seventy labels','On the eight ports for actors 1,7, the best invariant linear panel sees 54 of 70 classes. Adding (1+h₁)B(34,x) gives all 70 and shares the loaded sign product.','', 'Written proof and native replay')
node('entropy','Orbit counting','Every one of 127 nonzero differences occurs among the seven-bit labels. Under uniform odd-grade counts H(X|audit)=14/15 bits.')
node('erase','Broader command obstruction','All odd actors together act transitively on J8. Only a constant grade tag survives their full movement graph.')
node('pn','Asymptotic pair test','Separating P from NP is equivalent to an NP language differing on every pair of a sequence eventually invisible to each fixed P machine.','d92abba42:3-studies/obl-language/fundamental-9d56c052/lean/StandardComplexity.lean','Declaration and proof passage read')
node('shift','Fourteen readings','On one two-fives layout each output parity requires all fourteen linear coordinates after recombination. Last-gate cancellation therefore excludes seven products on that layout.','50d438997:new/fork-beal/after/fives26/probes/README.md','Proof passages read')
node('mixed','Mixed marginal defect','Assuming paper 03’s determinant and X=W=0, the logarithmic GM₂ defect is at least one fourth of the Frobenius norm of P−P².','6b658af3c:deep-pass-20261222/candidates-20270101/CROSS-FAMILY.md','Scalar inequality independently checked, determinant conditional')
node('pauli','Pauli converse','For the rank-eight chart and stated field and lift hypotheses including nonzero four-grade sum, equality of the two conjugations implies constant cross comparison.','8ad5dc682:framework-20261223/checks/turok/joint-pauli/Pauli.lean','Signature and instantiation read')
node('atlas','End of round','Mixing gives convergence at complete rounds. Unrestricted ordering inside rounds need not converge.','2f54241cf:deep-pass-20261222/visual-atlas/RESULTS.md','Revision compared')
node('time','Real frequencies','In the stated linear net model the real-beat condition carries the one-versus-all conclusion through its converse.','bc7803c13:framework-20261223/closure/PRIMITIVE-CLOSURE-AUDIT.md','Audit passage read')
nodes.append(dict(id='hist3-trace',title='Sharp commuting trace bound',statement='For X=0 and PW=WP, the paper 03 Schur log functional is at least tr(P−P²)/4, sharp. Identification with GM₂ assumes the determinant formula.',source='Marginal.md',status='Written argument and exact symbolic controls'))
edge('hist3-mixed','trace','construction','Use spectral skew blocks and test both endpoints of the allowed frequency interval.')
import sympy as sy
p,z,x=sy.symbols('p z x')
d=2*z-z*p-p**3
f=2*d-(1-p)*(2*(z+p*p)**2+p*d)
assert sy.expand(z*(z+2*p+p**2)-(z+p**2)**2-p*d)==0
assert sy.expand(sy.diff(f,z,z)+4*(1-p))==0
assert sy.expand(f.subs(z,1)-(1-p)**2*(p+1)*(p*p+2))==0
assert sy.expand(f.subs(z,1+(1-p)**2)-2*p*(1-p)**2*(3*p**2-3*p+4))==0
assert sy.simplify(sy.diff(sy.log(1+x)/2-x/(2+x),x)-x**2/(2*(1+x)*(2+x)**2))==0
assert sy.diff(sy.log((1+p)/(1+p*p))/2,p).subs(p,1)==-sy.Rational(1,4)
print("Schur scalar pair identity, concavity, endpoints, logarithm and sharpness PASS")
edge('advance-event','grade','instantiation','Apply the permanent tag edge criterion to all actor turns.')
edge('force','grade','construction','Distinguish exactly those pairs in different K-action orbits.')
edge('hist3-dec','seven','counterexample','On mutually silent actors the ordered grade products instead agree.')
edge('hist3-grade','seven','instantiation','Set n=8 and r=2.')
edge('hist3-probe','seven','instantiation','Use six invariant probes and one dual probe.')
edge('loadprice','seven','resource','Reuse j together with the two raw comparisons.')
edge('hist3-seven','entropy','implication','Count orbit multiplicities and pair reports separately.')
edge('hist-dec12-F06','entropy','instantiation','Assign seven-bit names to the complete graph on 70 orbits.')
edge('hist3-seven','erase','counterexample','Enlarge the allowed command list before checking invariance.')
edge('hist-F05','pn','shared-lemma','Asymptotic exhaustion is needed for the standard sequence characterization.')
edge('hist3-pn','probe','resource','The structured fixed-probe rank test is in P and cannot itself furnish the sequence.')
edge('hist3-shift','probe','shared-lemma','Both exclude linear observations by a forbidden difference in the kernel.')
edge('hist-C007','mixed','implication','Use the determinant identity as a premise and specialize both marginals.')
edge('hist3-pauli','seven','unresolved','A lift in a supplied field does not enact the grade audit.')
edge('late-round','atlas','instantiation','The revised endpoint convention is explicit.')
edge('hist3-atlas','entropy','resource','Equal-count averaging is a chosen bank convention, not a free temporal limit.')
edge('hist3-time','entropy','unresolved','The grade count supplies no frequency law for a physical detector.')
ids={n['id'] for n in nodes+json.loads(Path('../../routed/graph.json').read_text())['nodes']}
assert all(e['from'] in ids and e['to'] in ids for e in edges)
save('graph.json',json.dumps(dict(nodes=nodes,edges=edges),indent=1,ensure_ascii=False)+'\n')
print(len(nodes),'statements',len(edges),'typed links')
print('PASS')
