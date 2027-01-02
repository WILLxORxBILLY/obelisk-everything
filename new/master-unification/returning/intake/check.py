"""Check exact snapshots, pinned passages, proof provenance and graph links locally."""
import hashlib,json,re
assert __debug__
from pathlib import Path
import subprocess as sp,sys
def git(*args):return sp.check_output(['git',*args]).decode()
def refs(p):return {k:v for v,k in map(str.split,Path(p+'.tsv').read_text().splitlines())}
a,b=map(refs,['../../reset/intake/closing','refs'])
T={i:t for i,(k,t) in enumerate(sorted(b.items())) if a.get(k)!=t}
def files(i):
 k=sorted(b)[i]
 if k in a:return git('diff','--name-only','--no-renames',a[k],b[k]).splitlines()
 return git('show','--pretty=','--name-only',b[k]).splitlines()
def docs(i):return [p for p in files(i) if p.endswith('.md') or (i==41 and p.endswith('simulated.log'))]
def read(i,j):return git('show',T[i]+':'+docs(i)[j])

assert set(a)<=set(b)
assert all(re.fullmatch('[0-9a-f]{40}',x) for x in list(a.values())+list(b.values()))
for x in set(b.values()):assert git('cat-file','-t',x).strip()=='commit'
changes=[]
for i,t in T.items():
    k=sorted(b)[i]
    diff=a[k]+'..'+t if k in a else None
    if diff:sp.check_call(['git','merge-base','--is-ancestor',a[k],t])
    changes.append(dict(newly_reachable=sorted(git('rev-list',t,'--not',*a.values()).splitlines()),head=k,old=a.get(k),new=t,commits=sorted(git('rev-list',diff).splitlines()) if diff else None,
        paths=sorted(x for x in git('diff','--no-renames','--name-only','-z',a[k],t).split('\0') if x) if diff else None,
        subject=git('log','-1','--format=%s',t).strip()))
print(len(b),'heads',len(T),'new or changed',len(b)-len(a),'new refs')
print(len({x for row in changes for x in row['commits'] or []}),'distinct interval commits',sum(len(c['paths'] or []) for c in changes),'net paths counted by changed existing head')
def check(file,data):
    out=json.dumps(data,ensure_ascii=False,indent=1)+'\n'
    if sys.argv[1:]==['--write']:Path(file).write_text(out)
    assert Path(file).read_text()==out
check('changes.json',changes)
fresh={c for r in changes for c in r['newly_reachable']}
assert fresh==set(git('rev-list',*b.values(),'--not',*a.values()).splitlines())
print(len(fresh),'commits newly reachable across all heads')
check('commits.json',{c:git('log','-1','--format=%s',c).rstrip() for c in sorted(fresh)})
def h(s):return hashlib.sha256(s.encode()).hexdigest()
url='https://github.com/WILLxORxBILLY/obelisk-everything/blob/'
nodes=[];edges=[];pins=[];prefix='ix-head-'
for row in """3 2 13 26|net|Joining records|Under the twin exclusion the least incidence pattern has four records, six facts and three independent rings. Minimality of the actual pattern is additional.
7 0 3 11|custody|Earlier snapshot|The 13:39:44 source delta counted 452 unique new commits at 62 heads, with scope limited to Git sources.
9 2 3170 3175|light|Numerical correction|The step 590 finite closed-net scan reports a crossover between 1 and 1.02, retracting the zero-own-count reading of 578.
19 0 9 21|echo|Reachable echo|With a fixed finite hidden unitary, random tracial prefixes of full length support and positive weights, perfect Bell return forces exchange on the reachable sector for every deployment exactly for affine-full intermediate masks.
19 0 13 17|residual|Unobserved unitary|On the reachable sector the exchange conclusion allows arbitrary residual U_K and T twice applies its square.
19 0 23 29|nine|First production|The original eight span an affine hyperplane. Grade 3 produced from grades 1 and 2 completes the nine-setting bank in the reported table.
19 0 31 37|defect|Deficient menu|A missed affine bit gives an entangling modified exchange passing exactly its affine hyperplane even on full-support hidden inputs.
19 0 39 45|sparse|Sparse price|At tracial hidden input, full mask failure is at most 1/(2δ) times sparse mask failure for positive minimal affine error δ. Uniform nine costs 9/2.
19 1 5 20|tracial|Population hypothesis|With tracial hidden population and full private masks, m ε ≥ h(1−h²/256) for h the distance of m from 16Z. Squared normalized Hilbert–Schmidt defect is at most 72ε.
21 0 9 11|origin|Force boundary|Answer force on fixed records need not authenticate or schedule the producing acts.
31 3 9 17|public|Release calendar|For t≥2 a public F18 game with k=2t+1 and 15t+13 reads has an increase of at least twice floor(t/2) in clean deterministic cost between widths 2k+1 and n≥3k+1.
35 0 5 7|pair|Whole change|In the eight-row bank six scalar responses locate a promised pair. Adaptive decision costs 62 and joint identification 63.
39 3 4 9|raw|Core LI|On raw D the common 120 or 86 positive quarters realize signed adjoint identity in E and C in U, with no residual shift.
39 2 4 10|whole|Core LII|In the canonical doubled representation both words implement +I and +P_C as full operators on 256 levels.
39 1 3 7|flat|Core LIII|One known basis ray and k chosen quarters prepare a size 2^k flat prefix in the specified representation for 1≤k≤8. A detector and private entropy require additional hypotheses.
39 0 18 19|rate|Sprint boundary|Applying the Master VIII hidden rate needs the actual replacement and fixed interaction. Phase-only masking of unknown inputs is insufficient.
40 1 7 13|floor|Master VIII input floor|A joint scored input dominating β times a tracial product transfers a dirty score to a clean maximum of at least 1−(1−h_dirty)/β.
40 3 7 15|yield|Master VIII yield|With n single-Kraus binary measurements the best joint half diamond error for m independent bits and tracial return is max(0,1−2^(n−m−8)).
41 0 1 8|sim|Simulation only|The simulation log starts with 2404 text bytes and two samples at counts 1138612 and 2307582. It does not certify physical timing.
44 1 3 9|fusion|Vacuum refinement|Under the common-cell inclusion and the stated geometric input the nine-strand vacuum index is 6 for arbitrary signed constituent braids. Expert review pending.
45 0 3 5|progress|Compulsory movement|Even a compulsory effective turn at the unique eligible address can leave the shared and split resident encounter streams identical.
45 0 9 21|marker|Marker cost|An effective terminal turn from the three local profiles cannot preserve both readings. Among prepared tags the successor supplies the needed extra profile.
50 0 3 7|fan|Sign parity|In the core tree gauge the fifteen square bits of the determinant-one factors sum to one modulo two. The auxiliary connection change does not change physical inputs.
55 0 3 15|lab|Balanced batches|The proposed eight-batch ZX XZ XZ ZX design requires reinitialization and complete histograms. No hardware shots reported.
61 0 5 9|track|Passive staircase|The reported fast normalized deficiency is nondecreasing under prime-power extension. At 3p^a for primes p≥5 the first deficiency vanishes, with order n+1 still open.""".splitlines():
    place,k,title,s=row.split('|')
    i,j,first,last=map(int,place.split())
    blob=read(i,j)
    assert 1<=first<=last<=len(blob.splitlines())
    passage='\n'.join(blob.splitlines()[first-1:last])
    path=docs(i)[j]
    source=url+T[i]+'/'+path+f'#L{first}-L{last}'
    pins.append(dict(key=k,head=sorted(b)[i],commit=T[i],path=path,first=first,last=last,source_sha256=h(blob),passage_sha256=h(passage)))
    status='Peer statement, selected passage. No full independent replay.'
    nodes.append(dict(id=prefix+k,title=title,statement=s,source=source,status=status))
assert {p['head'] for p in pins}=={c['head'] for c in changes}
check('pins.json',pins)
for k,t,s in [
 ('spectator','Perfect exchange with permanent memory','In the exact echo normal form, operations outside K cannot mix a residual of dimension at least two, even conditionally on visible histories.'),
 ('delay','A terminal label costs one round','With a fresh m-bit sensor label retained for exactly one round and controlled residual words, exact joint replacement needs and attains 1+ceil(8/m) rounds for 1≤m≤4.')]:
    nodes.append(dict(id=prefix+k,title=t,statement=s,status='Written corollary and finite checks',source='RESIDUAL.md'))
for row in """nine echo instantiation A full affine basis meets the exact mask criterion.
defect echo obstruction Each missing affine direction admits a deployment violating universal exchange.
defect sparse construction The hyperplane example attains the sparse failure multiplier.
sparse tracial implication Bound full failure before applying the tracial estimate.
echo residual implication Restrict the recovered tensor decomposition to the unused factor.
residual spectator obstruction Local visible operations commute with the free residual unitary.
spectator delay construction Paid feedback on the residual breaks this locality restriction.
raw whole unresolved Adjoint data alone leave a phase. Core LII evaluates the full matrices separately.
whole flat construction The canonical common representation supplies the setting for the preparation.
flat floor unresolved A pure flat preparation still needs a justified mechanism giving a spectral floor.
floor rate unresolved A successful scored input does not guarantee all subsequent replacements.
yield delay resource Making the mask independent of the terminal carrier changes the binary read tariff.
lab rate unresolved A balanced schedule alone does not establish a conditional reset.
marker progress construction The extra tag permits compulsory movement under a prescribed installation.
progress origin obstruction Even actual movement does not establish source identity.
pair progress unresolved Reading joint inputs requires access beyond identical served streams.
public delay unresolved A released label can change a reset guarantee. Its effect depends on timing and the cut.
custody origin unresolved Git provenance alone cannot certify an occurrence in a physical run.
net light unresolved Three independent rings do not specify the coupling in the finite scan.
fan whole unresolved A loop sign in the auxiliary connection does not calibrate the canonical operator phase.
fusion echo unresolved The represented common-cell inclusion is independent of a Bell exchange score.
sim lab unresolved Simulated timing supplies no hardware shots.
track pair unresolved Rational rank and adaptive binary decision are different contracts.""".splitlines():
    x,y,k,s=row.split(' ',3)
    edges.append({'from':prefix+x,'to':prefix+y,'type':k,'claim':s})
import graphlib
g=graphlib.TopologicalSorter()
ids={n['id'] for n in nodes}
assert len(ids)==len(nodes)
for e in edges:
    assert e['from'] in ids and e['to'] in ids
    g.add(e['to'],e['from'])
list(g.static_order())
check('graph.json',dict(nodes=nodes,edges=edges))
print(len(pins),'pinned passages for',len(set(T.values())),'distinct new or moved tips',len(nodes),'nodes',len(edges),'links PASS')
