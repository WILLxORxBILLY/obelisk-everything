"""Check exact snapshots, pinned passages, proof provenance and graph links locally."""
from functools import lru_cache
import hashlib,json,re,os,graphlib
os.environ["GIT_NO_LAZY_FETCH"]="1"
assert __debug__
from pathlib import Path
import subprocess as sp,sys
def git(*args):return sp.check_output(['git',*args]).decode()
def refs(p):return {k:v for v,k in map(str.split,Path(p+'.tsv').read_text().splitlines())}
a,b=map(refs,['../../returning/intake/closing','refs'])
T={i:t for i,(k,t) in enumerate(sorted(b.items())) if a.get(k)!=t}
@lru_cache(None)
def files(i):
 k=sorted(b)[i]
 if k in a:return git('diff','--name-only','--no-renames',a[k],b[k]).splitlines()
 return git('show','--pretty=','--name-only',b[k]).splitlines()
@lru_cache(None)
def docs(i):return [p for p in files(i) if p.endswith(".md")]
@lru_cache(None)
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
for row in changes:
    paths=row.pop("paths")
    row["net_path_count"]=len(paths) if paths is not None else None
    row["sorted_paths_sha256"]=hashlib.sha256("\0".join(paths).encode()).hexdigest() if paths is not None else None
check('changes.json',changes)
fresh={c for r in changes for c in r['newly_reachable']}
assert fresh==set(git('rev-list',*b.values(),'--not',*a.values()).splitlines())
print(len(fresh),'commits newly reachable across all heads')
check('commits.json',{c:git('log','-1','--format=%s',c).rstrip() for c in sorted(fresh)})
def h(s):return hashlib.sha256(s.encode()).hexdigest()
url='https://github.com/WILLxORxBILLY/obelisk-everything/blob/'
# Keep an overlay of the canonical register separate from the independently annotated graph.
can=read(42,21)
book=can.splitlines()
assert len(book)==5603
reg=dict(source=url+T[42]+'/'+docs(42)[21],sha256=h(can),
    status="Automated transcription of the canonical registry, preserving reported status. No new proof or replay of the underlying claims.",nodes=[],edges=[])
dag=graphlib.TopologicalSorter()
for i in range(4,len(book),10):
    header,_,row,_,hyp,_,out,_,links=book[i:i+9]
    assert header.startswith('## ') and row.startswith('**') and links.startswith('Depends on ')
    key=header[3:]
    desc,kind,pin=row.split('·',2)
    ds=re.findall(r'\[([^]]+)\]',links)
    assert len(ds)==len(set(ds))
    assert ds or links=='Depends on input.'
    reg['nodes'].append(dict(id=key,name=desc.strip().strip('*'),status=kind.strip(),
        source_record=pin.strip(),assumptions=hyp,statement=out,first=i+1,last=i+9))
    for k in ds:reg['edges'].append(dict(type='declared dependency',**{'from':k,'to':key}))
    dag.add(key,*ds)
assert len(list(dag.static_order()))==len({n['id'] for n in reg['nodes']})==len(reg['nodes'])==560
check('registry.json',reg)
print('canonical registry',len(reg['nodes']),'records',len(reg['edges']),'declared dependencies')
nodes=[];edges=[];pins=[];prefix='x-head-'
rows="""3 7 2625 2633|observed|Canonical reading of IX|M18 records the perfect-score corollary of IX at root overlap above 7/8. The conclusion holds across compatible devices with two equal pure-tag groups.
2 7 3195 3203|central|Central word|On the specified ten basis inputs in extended E and U the seven-turn word fixes the old axes and e while taking f to f+e. A turn on e repairs its comparison.
11 6 3305 3313|parties|The observed partition|With the fixed ninth actuator and the specified representations, the same exchange gives Σ=0 under a coordinate party split and 32/27 under a reflected second triple.
10 6 3365 3373|counts|Finite coherent counts|Positive integer coherent counts cannot solve a⁴=2b⁴. At total count cap 128 the canonical mixer optimum uses (44,37).
0 6 3395 3403|thirds|Uniform three-mode preparation|In the specified one-particle menu, GM₂ peaks at uniform thirds, which finite binary integer normalizers starting localized cannot attain exactly.
4 16 4105 4113|signed|Signed extension|For K20 with compatible projective data, after the prescribed local checks one binary test per charge decides signed extendibility. Existence of compatible four-dimensional data remains open.
6 6 4985 4993|gauss|Quadratic perturbations|J8 gives 136 positive and 120 negative Gauss sums of magnitude 16 across linear perturbations. Cross terms obstruct 1,278 descent cases beyond odd kernel obstructions.
8 5 5255 5263|ternary|Uniform recursion|For sizes 1 through 4096 the ternary recursion yields rational squared weights 1/k. The check counts 682 doubled sizes and does not certify a coherent normalizer on the apparatus.
5 6 5345 5353|cells|Record orbits|The canonical U25 test records sixteen fixed grades and sixteen orbits of size fifteen when fixing the quaternionic four-space.
9 5 5495 5503|probes|Temporal probe replay|The 109 four-hit return signals at mask 85 require exactly eight fixed or seven adaptive comparison answers under the specified parity probe.
42 21 5545 5553|orbits|Charged graph checks|U30 tests 1,792 cases of charged graph restriction. 152 have high residual rank. This finite check and the all-rank theorem have separate proof obligations.
12 0 12 18|support|F18 support scan|The Beal handoff reports nonvanishing on every m-set for 3≤m≤18. Restricted span families are accounted separately.
13 0 14 17|ell|Ellis recovery|Run 109 ends the Ellis handoff at join, with runs 104 to 109 identified by distinct directories.
14 0 9 12|price|Price interval caveat|The ten-word result for prices 0.115 through 0.15 is reported complete. The 0.11 first pass used five checker versions and is distinct from the clean repeat.
16 0 7 14|lincoln|What lasts|Lincoln identifies round 60 as audited. The checkpoint adds twelve transcript-based inline runs without a new replay.
17 0 8 10|gaussian|One-mode range|The deep pass reports the one-mode bound 0≤GM₂≤log(125/81)/2 via M and M′. Its wider nonnegativity statement refers to a separate Gaussian-state argument.
18 0 16 19|arf|J8 real and quaternionic cells|M20 reports Arf values one and one on the two J8 factors and zero on the whole. M19 separates equal-count turns from the specified unequal normalizations.
19 0 19 23|audit|Framework checkpoint limit|The framework handoff records an eight-line replay of Ellis 109 and distinguishes its own last rechecked Pusey step 670 from the later merge.
20 5 11 19|atlas|Atlas review boundary|The visual atlas handoff reports 895 successful checks at version 37. At the checkpoint version 38 part 2 remained incomplete.
21 1 19 22|lift|Language review warning|An unverified reviewer report says program 57 may fix only relative sign. It distinguishes the square of the bare sum from the square of the normalized lift.
22 0 16 20|turok|Factor-one cases|Turok result BZ reports counts eight and nine products respectively for the two remaining nine-turn comparisons from step 276.
23 0 10 14|writer|Writer custody|Of 4,494 previous records the second deep pass retains 3,841 as exact. Its 1,869 additional records precede the unfinished writing and checking stages.
26 7 5 7|diagonal|Sharing beyond diagonal control|On the specified 48-site two-call route the unrestricted construction saves one product against the optimum diagonal count. The unrestricted optimum remains one of two values.
27 27 15 19|geometry|Conditioned geometric labels|The reported discrepancy 10 E‖q_J−E q_J‖² vanishes for a constant conditional image law even though two fifth-bit histories per live label remain possible.
29 0 5 11|cut|Active cut witness|The 39-call test with 270 late questions bounds k² below by 65536 times 1−(270/128)(1−(2p−1)²) for p≥1/2 in the specified message model.
29 1 5 7|rigid|Minimum active rigidity|Under two stationary channels and a closed active dimension 256 the finite perfect tests through 199 calls identify both button actions up to common basis.
29 5 5 9|wire|Advance-message cost|For fourteen uniform settings and an advance classical message using only the setting and independent prior randomness, perfect simulation needs a binary alphabet with minimum entropy h₂(1/7).
51 8 5 10|penalty|Observation schedule|For the full 2k penalty in the public F18 game at rank 2k+1, 3k+1≤N(k)≤9k+(8+4√2)√k+O(log(k+1)), and N(1)=5.
52 13 3 7|mean|Average turn limits|Under the revised observation budget the handoff leaves an open interval of roughly 2.86718 to 2.90210 for the mean turns. The older warm five-turn cap changes the problem.
55 5 7 9|promotion|Promotion failure|Computing a comparison value and responding to it under a reversible continuation need not supply a grade reproducing its entire old truth table in one F8 comparison.
57 1 3 9|hidden|Hidden return witness|Report 31 excludes every positive contrast pair on the projected histories with its seventh test. A linear fit alone does not supply a positive instrument.
58 20 5 17|exchange|Exchange-sector lower bound|If five qubits suffice under the two-write model, the squared antisymmetric weight η exceeds 0.05915 at supports 8 to 28 and exceeds 0.1984 at support eight.
59 33 11 19|rank|Charged comparisons at residual rank six|For residual polar rank at least six, two distinct grades outside the held subspace with equal held readings and charge can be joined by at most two permitted charged turns. Rank four can split.
59 5 17 20|supply|Supply remains open|The joint frontier identifies source-bound coherent supply as an open task. Its geometry ledger distinguishes V=L2·L3 from D=L2(1−L3).
60 2 49 61|tags|Coherent tag envelope|IX gives the two-pure-program root overlap boundary (n−1+2√(h(1−h)))/n when d=2n and h>1−1/d under exact conditional balance.
60 1 9 19|joint|Perfect-history calibration|Under its exact intercept and fixed charging menu IX uses 47 clean passes and 26 successful tag comparisons, uniquely shortest at false certification below 1/20 in the fixed all-pass menu.
61 7 5 8|hold|Drift and the HOLD experiment|In HOLD opposite initial N delivers complementary future D on the same target stream. The refresh interval changes the drift requirement. This is a proposed device.
62 3 5 9|oriented|Stationary contact limits|The reported three-block exclusion costs ten contacts. The controller using only the stated guarantees costs 42 optimally, leaving the general physical cost between ten and 42.
65 3 5 9|period|Oriented Fibonacci flag|Theorem R reports that the highest line determines the full flag, with derivative rank and sign tests on a dense open.
67 4 3 5|order|Internal precedence|In the connected positive-produce family with no given occurrence bit, an intrinsic strict relation cannot order even a single pair of acts.
68 3 11 23|isometry|Observer 54|In the alternating-form interpretation model the minimum E/U history forcing a constant or an isometric embedding has 35 invocations. The examples include 21 stationary calls.
68 2 17 23|quotient|Constant or merged|For the stated positive support, compatible equivalences with an unknown operation are restrictions of binary cosets. Preserving all hits as changes can use just fifteen symbols.
71 9 3 7|stations|A spectral instability floor|In the mounted signed problem a uniform γ>1 applies at at least sixty of 130 stations. There is a repeatable word of at most fifteen hits with spectral radius above γ.
74 22 3 5|comparison|Incidence correction|Under the local charge comparison with 84 incidences and a message depending only on the basis, one bit suffices and is necessary. At least four individual incidences must change.
76 0 3 11|receipt|Hardware evidence|The S4 alternatives handoff records zero of 2048 physical shots and no pilot verdict. It lists separate execution and attribution requirements.
77 0 5 9|signs|Origin 97|In a spanning nondegenerate charged bank the ordered relation signs form an affine space over the dual of the dependency space.
82 0 3 7|digits|High valuations|For odd n≥9 and r≥7, the passive handoff reports floor(n/2^(r−4)) or one more independent binary directions lifting to full silence modulo 2^r.
84 3 7 11|depth|Full-charge depth|At J8 with the full-charge grade-plus-bit controller, half length eight suffices and is necessary to certify all increments. The bijective battery has 1793 independent equations."""
for row in rows.splitlines():
    place,k,title,s=row.split('|')
    i,j,first,last=map(int,place.split())
    blob=read(i,j)
    assert 1<=first<=last<=len(blob.splitlines()),k
    passage='\n'.join(blob.splitlines()[first-1:last])
    path=docs(i)[j]
    source=url+T[i]+'/'+path+f'#L{first}-L{last}'
    pins.append(dict(key=k,heads=[x for x in sorted(b) if b[x]==T[i] and a.get(x)!=T[i]],commit=T[i],path=path,first=first,last=last,source_sha256=h(blob),passage_sha256=h(passage)))
    status='Selected peer passage. Reported here without independent proof replay.'
    if k in ('lift','writer','ell','audit','atlas','lincoln','receipt','supply','price'):status='Source checkpoint or qualification, not verified independently.'
    nodes.append(dict(id=prefix+k,title=title,statement=s,source=source,status=status))
assert {x for p in pins for x in p['heads']}=={c['head'] for c in changes}
check('pins.json',pins)
for row in """tags observed instantiation Set h to one and d to sixteen.
tags joint construction Use the envelope to test fresh pairs when the grouping is known.
cut rigid resource Identification needs more assumptions than a lower dimension bound.
rigid tags unresolved Rigidity of a minimal active subsystem does not bound all persistent memory.
geometry tags unresolved Equal conditional image laws do not rule out hidden histories.
hidden tags obstruction Visible linear fits do not supply a positive channel.
quotient isometry unresolved The alternative receiver model changes which stationary equations are required.
order isometry unresolved The 35 calls are performed events.
order hold unresolved The proposed directed mechanical drive must provide activation.
supply parties unresolved The entropy partition does not specify a measurement apparatus.
parties counts resource Mixer geometry and exact count synthesis have different costs.
counts thirds unresolved Both use integer normalizers with different admissible moves.
gaussian thirds unresolved The three-mode preparation has a different state constraint.
gauss arf shared-lemma Linear perturbation changes the quadratic refinement and can alter the Arf class.
arf rank shared-lemma The charged action retains the quadratic sign.
rank orbits instantiation Small ranks need separate graph checks and high ranks have the short path rule.
rank cells unresolved Dropping the charge restriction changes the orbit problem.
lift signs unresolved A relative sign need not calibrate its ambient phase.
signs signed unresolved Lifting a spanning bank does not establish existence of the mounted real charts.
signed stations unresolved Bounded sign checks do not certify a bounded family of transported matrices.
support diagonal unresolved A restricted support scan does not optimize shared products.
digits comparison unresolved Geometric incidence repair and arithmetic visibility are different questions.
depth probes resource A depth bound prices a different object from a probe menu.
mean penalty unresolved Separate action costs from observation counts.
central promotion obstruction A comparator can lose the change of a word under reuse.
oriented hidden unresolved Short protocol exclusions do not implement a general hidden map.
period supply unresolved The oriented period-line result assumes a calibrated variation.
ell audit construction The framework reports replay at the stated Ellis pin.
price audit unresolved The clean repeat must be distinguished from the first mixed run.
turok audit unresolved The two factor-one examples do not decide all sizes.
lincoln writer unresolved Saved inline work and checked statements require different evidence.
atlas writer unresolved A checked frozen version need not be the final saved state.
receipt joint unresolved Actual arrival of detector records is independent of a prospective confidence calculation.
ternary parties unresolved Preparing rational weights does not certify a coherent measurement interface.""".splitlines():
    x,y,t,c=row.split(' ',3)
    edges.append({'from':prefix+x,'to':prefix+y,'type':t,'claim':c})
g=graphlib.TopologicalSorter()
ids={n['id'] for n in nodes}
assert len(ids)==len(nodes)
for e in edges:
    assert e['from'] in ids and e['to'] in ids
    g.add(e['to'],e['from'])
list(g.static_order())
check('graph.json',dict(nodes=nodes,edges=edges))
print(len(pins),'pinned passages for',len(set(T.values())),'distinct new or moved tips',len(nodes),'nodes',len(edges),'links PASS')
