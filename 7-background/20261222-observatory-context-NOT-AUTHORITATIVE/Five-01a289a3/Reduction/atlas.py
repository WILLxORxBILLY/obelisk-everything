from pathlib import Path
from native import run,ids
from collections import Counter
import json,csv
m=json.load(open('data/manifest.json'))
families={
'ground':('Otherness and the existence of a third','O013-025 O030-041 J027-030 J047-055 J060-065 P009-017 P031-033 C007-011 X003-004 B013'),
'phase':('Pairing, signs and coherent comparison','O026-047 O049-055 J001-005 J015-022 P001-014 P031-033 C001-034 X003-024 B006-014'),
'join':('One carrier under many requirements','O008-014 O022-031 O039-060 J001-005 J019-022 J038-043 J055-065 P001-015 P026-036 C005-034 X003-038 B001-014'),
'future':('Substitution and permitted futures','O013-019 O024-048 O054-060 J001-005 J019-037 J043-065 P006-033 P036 C001-006 C013-031 X003-017 X025-038 B001-014'),
'past':('A history versus its endpoint','J025-065 O018-025 O030-031 O042-048 P015-033 P036 C007-032 X003-004 X011-014 B001-014'),
'law':('Probability and distinguishability','J001-005 J023-026 J033-037 J043-045 O008-012 O017-022 P018-030 P036 C007-009 C014-016 X003-004 X020-024 B001-014'),
'cost':('Rank, dimension, entropy and precision','J001-005 J019-026 J031-036 J045 J054 J058-065 O008-019 O024-031 O039-047 O055-060 P001-010 P017-019 P026-033 P036 C001-006 C013-031 X003-038 B001-014'),
'access':('Which queries can actually be made','J016-026 J031-048 J055-065 O008-014 O020-031 O039-060 P006-017 P031-033 C005-031 X003-017 X025-038 B003-014'),
'control':('Control, order, reset and reversibility','C001-034 J009-013 J019-065 O013-024 O029-048 P006-019 P026-036 B001-014 X008-014 X025-038'),
'physical':('Physical reconstruction and scale','J001-026 J031-035 J056-065 C001-016 C028-034 P001-005 P012-019 P036 O008-012 O020-022 O040-048 X003-024 B001-014'),
'audit':('Provenance, criticism and retractions','O001-012 O016-017 O037-038 O050-060 J001-005 J009-015 J046 J061 P001-005 P033-036 X001-002 X006-007 X020-024 X029-038 B007-014 C001-004 C025 C030-034')}
def expand(s):
 for it in s.split():
  a=it[0];b=it[1:].split('-')
  for i in range(int(b[0]),int(b[-1])+1):yield a+str(i).zfill(3)
F={k:set(expand(s)) for k,(t,s) in families.items()}
sup={
'J066':['Which old facts can the present still answer?','An autonomous law, a window and a fixed test','Merge histories with common future, then demand a record of activity','The future quotient and window memory are distinct. The sharp timer distinguishes ages still capable of expiry.'],
'B015':['Can the three binary questions share a private carrier?','One conditional table with three preparations','Pair bounds, symmetric optimization, duality and equality cases','Quantum optimum 4.064319 approximately, classical optimum 2 plus square root seven. Flat entropy uses twelve levels.'],
'B016':['What does a present have to preserve?','History, probability and a common machine','Compare exact, statistical and physical recovery','Carry conditional branch weights. Information order, compatibility, dimension and regeneration impose different tests.'],
'P037':['Can deletion leave no accessible record?','Complete relation as state','Compare a surviving pointer with a full collision','A local consequence need not remember which event was erased.'],
'P038':['Can a whole relation erase its own trigger?','Even binary graph and path parity','Matrix squaring with no external record','Beginningless finite histories are recurrent. Infinite histories can merge. See Local for connected and finite-contact cases.'],
'C035':['When does geometry select the exchange twist?','Mixed fields, a contact interval and independent offers','Require every cross-pair to remain exterior','Full exposure selects C76 locally. The guard allowing only interval overlap saves the untwisted model.'],
'O061':['Do implication data suffice to choose the next probe?','Two eight-site worlds with equal implication closure','Distinguish the two mixed orientations','Optimal second questions differ. One extra orientation bit resolves the ambiguity.'],
'X039':['What does sharp COPY force?','Balanced cuts of eleven vertices and all smaller cuts','Fourier integrality, translations and switches','Small excess forces symmetry. Relaxed multiplicity permits switches preserving every histogram. The sharp endpoint remains open.']}
for code,tags in zip(sup,['ground future past cost control audit','join future law cost physical','join future past law cost physical audit','ground past future control','ground past future control physical','phase join control access physical','access cost control join future','phase join access cost audit']):
 for a in tags.split():F[a].add(code)
extras={
'O062':['Can an unmarked population tell which seeds generated it?','Positive thirds and minimal generating sets','Exchange, deletion and a complete rank-eight census','2,701 shapes and 786,036,917,376 named minimum generating sets. The two-shape count is a restricted promise.','ground join past access cost'],
'O063':['Does a basis force a selectable recoverable omission?','Dual basis in a quadratic space','Exchange distance, equivariance and an invariant panel','Both unrestricted conjectures fail. The two-exchange theorem has an explicit matching exception.','ground phase access cost control'],
'O064':['Can transported references distinguish their own origin?','Joint stabilizers and two-sheet paths','Omission orbits, holonomy, panels and extremal sizes','Readout depends on attachment and naming. Relative paths can exchange mates while a common transport preserves ambiguity.','ground join access phase control cost'],
'C036':['Can interior and exterior crossings force the twist?','Registered scalar junction routes','Distinguish support, cancellation and coherent period','Both bulks compose. C76 has periods 2, 4, 8 in the three tests.','ground phase control join physical'],
'C037':['Do boundary routes generate the whole crossing?','Scalar junctions with central sign fixing sites','Generation by copies of the routes','Complete generation in this operation class selects C76. Test the allowed operations again at C038.','ground phase join access'],
'C038':['What changes when separable splitting is admitted?','Matrix units on the crossing','Construct the untwisted single-site summand','Generation now holds in both bulks. The one-site coherent fold separates them.','ground phase join control physical'],
'C039':['Can the fields erase relative order coherently?','Microscopic write operations and partner menus','Pulse length and vacancy quotient','Eight writes suffice and are necessary in the specified circuit. Paired vacancy and future partners ask different questions.','ground phase join control future cost physical'],
'P039':['Does a finite connected configuration force reversibility?','Arbitrarily deep past and deterministic update','Shrinking graphs and temporal-rank separation','Finite snapshots can merge. Finite temporal rank on a separating family suffices for inversion.','ground past control future cost'],
'P040':['Can recursive comparison supply the finite-rank premise?','Pair adjacent letters and emit the first when different','Right inverses of every depth and transient delays','Every nonconstant real observable has infinite temporal rank in the unrestricted model.','ground past law future control'],
'P041':['How do pending distinctions and discarded decisions compose?','Recursive scanner with tail and independent first-event bits','Explicit preparation in each prediction fibre','Every depth d admits 6^d combinations above one tail. The pending record alone has 3^d values.','ground past law future control cost join']}
extras.update({
'O065':['What does inconsistency force?','Two paths with conflicting signs','Compare their endpoints','Relative distinction follows under sign transport. Arbitrary reductions can erase it.','ground phase access'],
'O066':['Is composition preservation needed?','Full binary quadratic populations in dimension at least six','Positive self-maps','Rigidity coincides with inconsistency in this family.','ground control'],
'O067':['Does definability force a site?','Rigid seven-site graph','Test the missing third','Definability survives absence of a representative.','ground access'],
'O068':['What exists without a new site?','Hubs and pentagon','Define the exchange and classify realizations','Intrinsic exchange. No fully invariant choice among the 8685 specified stable rigid realizations.','ground control cost'],
'O069':['Must the exchange happen?','Same structure under two occurrence predicates','Compare empty and graph extensions','One bit for the binary target. Structural premises cannot distinguish the extensions.','ground law access'],
'O070':['Reconstruct the whole session','Source request','Archive boundary','Distinguish incompatible action, representation and occurrence.','audit ground access'],
'C040':['Does the halfway return enter composition?','Coherent histories','Compare their phases','Relative phase under the stated boundary equations.','ground phase control join'],
'C041':['Can the phase be used?','Four weighted inputs','Sector preservation and Kraus positivity','Score at most two thirds under the restriction. Full relative control attains one.','phase control access cost physical'],
'C042':['Reconstruct CLOCK','Reader audit','Compare sources','Two controls jointly erase algebra-level provenance. A marked crossing or fold repairs it.','audit phase control access']})
for code,v in extras.items():
 sup[code]=v[:4]
 for key in v[4].split():F[key].add(code)
d=[];old={r['id']:r for r in csv.DictReader(open('../Derivations/Turns.tsv'),delimiter='\t')}
for k,s in m['threads'].items():
 ts=json.load(open('data/'+k+'.json'))
 for i,t in enumerate(ts,1):
  code=k+str(i).zfill(3);fields=['question','record','test','result']
  x={f:old[code][f] for f in fields} if code in old else dict(zip(fields,sup[code]))
  if code=='O060':x['result']='Adaptive depth 4. A message before one literal needs 3 symbols, reverse order 4. Weighted choices and the full spectrum are resolved.'
  if code=='C034':x['result']='Scalar junctions, rebracketing and exchange transport checked. Fixed exchange detects a square. Free rephasing changes the observation.'
  if code=='O059':x['result']='Panel bit 1, common bits 2, local literal probes 2–3 and common literal probes 4. Later developments in O060.'
  if code=='C033':x['result']='Six C4 intersections and twisted exchange squares. Equal object multiplicities leave coherence open at this stage. See C034.'
  d.append(dict(id=code,**x,topics=[a for a in F if code in F[a]],time=t[0]['time'],status=s['runs'][t[-1]['turn']],bodies=len(t)))
assert all(x['topics'] for x in d)
n=len(d);titles={k:v[0] for k,v in families.items()}
masks=[sum(1<<i for i,k in enumerate(F) if k in r['topics']) for r in d]
# Observation is membership in declared mathematical questions. Audit is retained too.
succ=[i+1 if i+1<n and d[i+1]['id'][0]==r['id'][0] else i for i,r in enumerate(d)]
rev=[int(r['id']=='X038') for r in d]
q=[ids(list(zip(masks,rev)))]
while True:
 p=ids([(q[-1][i],q[-1][s]) for i,s in enumerate(succ)])
 if p==q[-1]:break
 q.append(p)
v,w=run('pass',[('finite',dict(records=list(map(list,zip(masks,rev))),actions=[succ],targets=q[-1])),('apply',dict(program=dict(ref=0,path=['memory','actions',0]),ids=dict(ref=0,path=['memory','ids'])))])
assert v['memory']['ids']==q[-1] and w['outputs']==[q[-1][s] for s in succ]
steps=[]
for i,x in enumerate(d):
 same=[j for j in range(n) if q[0][i]==q[0][j]];candidates=[j for j in same if q[-1][i]!=q[-1][j]]
 depth=next(a for a,Q in enumerate(q) if all(Q[i]!=Q[j] for j in candidates))
 x['depth']=depth;x['class']=q[-1][i];x['present']=q[0][i];x['same']=len(same)
 x['witness']=next((d[j]['id'] for j in candidates if q[depth-1][j]==q[depth-1][i]),'')
 steps.append(('finite',dict(records=[0]*len(same),targets=[int(q[-1][j]==q[-1][i]) for j in same],probes=[[q[depth][j] for j in same]])))
for i in range(0,n,48):
 name='pass-'+str(i);res=run(name,steps[i:i+48])
 for j,r in enumerate(res):
  x=d[i+j];assert r['repair']['minimum']==int(x['depth']>0)
  x['receipt']=name;x['step']=j
print(n,sum(x['bodies'] for x in d),sum(len(s['runs']) for s in m['threads'].values()),[max(z)+1 for z in q],Counter(x['depth'] for x in d))
print('mergers',[[r['id'] for r in d if r['class']==i] for i in set(q[-1]) if q[-1].count(i)>1])
Path('data/ledger.json').write_text(json.dumps(dict(titles=titles,rows=d),ensure_ascii=False))
with open('Turns.tsv','w') as f:
 w=csv.DictWriter(f,fieldnames=d[0].keys(),delimiter='\t');w.writeheader();w.writerows(d)
