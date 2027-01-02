"""Compare initial and final head lists and repeat finite checks. No writes unless --emit."""
import sys, json, subprocess, struct, itertools, hashlib, tempfile, re
from pathlib import Path
assert __debug__
def git(*args):
    return subprocess.check_output(['git',*args])
def read(path):
    return {b:s for s,b in (row.split() for row in Path(path).read_text().splitlines())}
def out(name,data):
    content=json.dumps(data,indent=1,ensure_ascii=False)+'\n'
    if '--emit' in sys.argv:Path(name).write_text(content)
    else:assert Path(name).read_text()==content
a=read('../../refs-in.tsv');b=read('../../refs-out.tsv')
changes=[]
pins={}
assert a.keys()==b.keys()
for branch,s in b.items():
    old=a[branch]
    if old==s:continue
    assert git('merge-base',old,s).decode().strip()==old
    pins[s[:6]]=s
    history=[dict(pin=r.split('\t',1)[0],subject=r.split('\t',1)[1]) for r in git('log','--format=%H%x09%s',old+'..'+s).decode().splitlines()]
    changes.append(dict(branch=branch,old=old,new=s,commits=history,paths=git('diff','--name-status',old,s).decode().splitlines()))
assert len(changes)==6
out('changes.json',changes)
print('Heads',len(b),'changed',len(changes),'newly reachable commits by branch',sum(len(c['commits']) for c in changes),'paths',sum(len(c['paths']) for c in changes))
def blob(pre,path):
    return git('show',pins[pre]+':'+path)
def check_native(pre,path):
    src=blob(pre,path)
    for i in range(2):
        text=src if i==0 else re.sub(rb'(?m)^(prove|refute) ',lambda m:b'prove ' if m[1]==b'refute' else b'refute ',src)
        with tempfile.TemporaryDirectory() as d:
            file=Path(d)/Path(path).name
            file.write_bytes(text)
            proc=subprocess.run([sys.argv[1],'run',file],capture_output=True)
            assert proc.returncode==2*i,(proc.stderr[:300],proc.stdout[:300])
            doc=json.loads(proc.stdout)['payload']
            assert doc['input']['source_sha256']==hashlib.sha256(text).hexdigest()
            js=doc['result']['judgments']
            assert js and all(j['satisfied']==(not i) for j in js)
            print(path,'exit',proc.returncode,'judgments',len(js),'receipt',hashlib.sha256(proc.stdout).hexdigest())
check_native('c145f5','framework-20261223/checks/obl/87m_no_common_next.obl')
check_native('702ab9','new/discovery-free/witness/Readout.obl')
raw=struct.unpack('<8192Q',blob('702ab9','new/discovery-marker/machine/raw.bin'))
d=[[raw[8*i+j]^(i<<48) for j in range(8)] for i in range(1024)]
live=[i for i,r in enumerate(d) if any(r)]
def rank(rows):
    p={}
    for x in rows:
        while x:
            k=x.bit_length()-1
            if k not in p:p[k]=x;break
            x^=p[k]
    return len(p)
def col(f):
    return sum(f(i)<<k for k,i in enumerate(live))
pins10=[col(lambda i:i>>j&1) for j in range(10)]+[(1<<len(live))-1]
allcols=[col(lambda i:d[i][j]>>r&1) for j in range(8) for r in range(64)]
idle=allcols[384:448]
sizes=[rank(t) for t in (pins10,allcols,pins10+idle,pins10+allcols)]
assert len(live)==231 and sizes==[11,53,57,58]
I=[67,76,115,124]
W=sum(1<<live.index(i) for i in I)
assert all((w&W).bit_count()%2==0 for w in pins10+idle)
holes=[divmod(j,64) for j,w in enumerate(allcols) if (w&W).bit_count()%2]
assert holes==[(5,r) for r in [48,49,50,51,58,59,60,61]]
assert [(i,j) for i,j in itertools.combinations(live,2) if d[i]==d[j]]==[(278,284)]
print('Controller',len(live),'ranks',sizes,'parity witness',I,'obstruction',holes)
J=(22,41,73,134,97,146,148,104)
def move(i,x):
    return x^(((J[i]&x).bit_count()%2)<<i)
def q(x):
    return (x.bit_count()+sum((J[i]&x&((1<<i)-1)).bit_count() for i in range(8) if x>>i&1))%2
# Direct propagation on endpoints, with no use of the source's direction encoding.
remaining=set(itertools.combinations(range(256),2))
orbits=[]
while remaining:
    r=remaining.pop()
    orbit=[r]
    for x,y in orbit:
        for i in range(8):
            z=tuple(sorted([move(i,x),move(i,y)]))
            if z in remaining:
                remaining.remove(z); orbit.append(z)
    directions={x^y for x,y in orbit}
    bit=q(r[0]^r[1])
    assert directions=={x for x in range(1,256) if q(x)==bit}
    active=tuple(i for i in range(8) if any(tuple(sorted([move(i,x),move(i,y)]))!=(x,y) for x,y in orbit))
    assert len(active)==8
    orbits.append((bit,len(orbit),set(itertools.chain.from_iterable(orbit))))
assert sorted(len_ for _,len_,_ in orbits)==[120,135,3360,3780,4320,4725,7560,8640]
assert all((0 in support)==(length<=135) for _,length,support in orbits)
front={}
for count in range(1,9):
    for subset in itertools.combinations(orbits,count):
        if len({v for v,_,_ in subset})<2:continue
        P=sum(n for _,n,_ in subset); D=len(set.union(*(s for _,_,s in subset)))
        front.setdefault((P,D),[]).append(count)
ans={k:front[k] for k in sorted(front) if not any((x<k[0] or y<k[1]) and x<=k[0] and y<=k[1] for x,y in front)}
print('All feasible unions',sum(map(len,front.values())),'undominated (pairs,sectors): numbers of safe tags',ans)
assert ans=={(255,256):[2],(3900,121):[2],(7140,120):[2]}
graph={'nodes':[],'edges':[]}
def node(key,title,statement,pre,path,lines,status):
    data=blob(pre,path)
    lo,hi=lines
    assert 1<=lo<=hi<=len(data.splitlines()),(path,len(data.splitlines()))
    src='https://github.com/WILLxORxBILLY/obelisk-everything/blob/'+pins[pre]+'/'+path+'#L'+str(lo)+'-L'+str(hi)
    graph['nodes'].append(dict(id='late-'+key,title=title,statement=statement,status=status,source=src))
    return dict(commit=pins[pre],path=path,sha256=hashlib.sha256(data).hexdigest(),span=lines)
def edge(a,b,t,detail):
    graph['edges'].append({'from':a,'to':b,'type':t,'claim':detail})
srcs=[
 node('register','Selection depends on the state model','Under the stated start symmetries, no single ready act is fixed. After [1,2] the stabilizer is trivial and all 13 ready acts are fixed. Symmetry alone fixes no continuation bill.','c145f5','framework-20261223/no-names/README.md',(5,20),'Argument read and seven native tests replayed'),
 node('round','Within-round observations','For mixing families the round-end shares approach equality. Under a fixed-depth cut-shape ranking with free order inside ties, any prescribed share vector can occur as a subsequential limit within rounds.','4812f4','deep-pass-20261222/visual-atlas/RESULTS.md',(221,274),'Theorem 5 statement and proof plus Theorem 7 read, Mathlib project not rebuilt'),
 node('ring','Odd ring order sign','For the cycle of n pairwise-neighbour anticommuting hits, a nonzero even-weight initial hit vector gives two lawful orders up to commuting exchanges. The two products differ by (−1)^n.','4812f4','deep-pass-20261222/visual-atlas/RESULTS.md',(327,365),'Theorem 12 and Proposition 13 read'),
 node('projection','Two class axes under saturation','When the k-site axis has exactly k projected wire directions modulo free readings, the n-product compressed calculation must satisfy ℓ ≤ 2(n−k). At k=ℓ=5 a seven-product alternative must instead have ranks 6 and 6.','a7e2b9','new/fork-beal/after/fives26/saturated/README.md',(5,54),'Written argument read, complete unrestricted lower bound open'),
 node('cut','Four-key linear obstruction','On the 231 active keys, full delta rank is 53. Free pins lower the auxiliary feature minimum to 47. The idle-plus-pin span is one direction short, witnessed by keys 67,76,115,124.','702ab9','new/discovery-free/WITNESS.md',(3,11),'Raw ranks and parity recomputed, native 512 readouts replayed'),
 node('cost','New circuit points','The revised controller uses 181 products and 989 XORs. The 179-product version needs 1,101 XORs in this implementation. Direct feature decoding has a different cost model.','702ab9','new/discovery-free/README.md',(3,17),'Source constructions and host timing reports, no rerun of optimizer or host benchmarks'),
 node('hidden','Arithmetic condition on attainment','The hidden-return forecast study reduces finite rational classical and quantum attainment to membership of m in a class of uniformly exponentially decaying rational prefix sums along a fixed Fibonacci address. Actual membership is open.','292eea','new/hidden-return/26/EXTRACTION.md',(1,38),'Statement, selected necessity and sufficiency arguments read, inherited extremal hypotheses unaudited'),
 node('rigid','Single covariant reference','At the historical rank-eight form, original-basis covariance of a single support pair per direction forces all 256 sectors, even allowing direction-independent affine shifts per actor.','bef1b7','new/joint-acquisition-frontier/AFFINE-REFERENCE-RIGIDITY-20270102.md',(3,19),'Proof read and linear singleton price checked'),
 node('relations','Multiple covariant references','Translation-only support has undominated (pair count, sector count) choices (255,256), (3900,121), (7140,120) under the eight given covariance permutations.','bef1b7','new/joint-acquisition-frontier/COVARIANT-RELATION-PARETO-20270102.md',(3,36),'Independent orbit closure and all 225 feasible unions checked')
]
edge('advance-gram','late-register','unresolved','A compatible abstract action does not specify a productive equivariant selector.')
edge('late-register','late-round','resource','Fixing rounds still leaves the within-round observation order and clock to specify.')
edge('late-ring','advance-event','unresolved','An algebraic order sign does not by itself implement the signed transition with protected tags.')
edge('advance-bank','late-projection','resource','The projected lower bound rules out improvements under saturation of either axis only.')
edge('advance-controller','late-cost','construction','Retain circuit scope and revise the advertised XOR construction from 997 to 989.')
edge('advance-rank','late-cut','resource','The direct 47-feature quotient no longer requires the earlier product interface.')
edge('late-cut','late-cost','unresolved','Linear feature count cannot decide the minimum scalar product count.')
edge('advance-gram','late-hidden','unresolved','Finite pure history Gram feasibility does not establish rational stochastic or CPTP attainment for an infinite forecast language.')
edge('advance-cover','late-rigid','counterexample','The original eight covariances remove unconstrained sign selection at rank eight.')
edge('late-rigid','late-relations','resource','Let each direction retain multiple pairs, still requiring covariance of the entire relation.')
edge('late-relations','advance-event','unresolved','Translation-only support costs do not price the enlarged sharp covariance service or certify a safe leaked pair identity.')
available={n['id'] for n in json.loads(Path('../graph.json').read_text())['nodes']+graph['nodes']}
assert all(e['from'] in available and e['to'] in available for e in graph['edges'])
out('sources.json',srcs); out('graph.json',graph)
print(len(graph['nodes']),'new statements',len(graph['edges']),'links including the earlier branch graph. PASS')
