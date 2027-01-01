"""Read only pinned Git objects. Call from anywhere in a full repository clone."""
from pathlib import Path
from collections import Counter
from subprocess import check_output
import csv, io, re, hashlib, json, zipfile
here=Path(__file__).resolve().parent
main='243185caaf5a09a96cb0eba3c5782907bdcf5c40'
ship='d92abba426b55635cc47e15e88d22c280556e9bf'
idx='a19407727e56bd635b50394c76cbb72261a7b83b'
reg='2a6cc702743860bab1e08c3130c63f59349935b9'
url='https://github.com/WILLxORxBILLY/obelisk-everything/blob/'
root='20261222-repo-obelisk-research-20261220/'
audit=root+'obelisk-audit522/'
fam='20261222-drive-obelisk/obelisk-v6-wt/theorem-audit-2026-12-12/'
launch='new/joint-acquisition-frontier/'
hc='2-core-and-proofs/20261222-repo-obelisk-v7-ship/papers/hc4-walsh-complexity/part-width.tex'
sources={}
def fetch(ref,path):
    data=check_output(['git','show',ref+':'+path])
    sources[path]=dict(source=url+ref+'/'+path,sha256=hashlib.sha256(data).hexdigest(),bytes=len(data))
    return data
def read(p,ref=main): return fetch(ref,p).decode('utf-8-sig')
def table(p):
    return list(csv.DictReader(io.StringIO(read(p)),delimiter='\t' if p.endswith('.tsv') else ','))
def write(n,v):
    (here/n).write_text(json.dumps(v,ensure_ascii=False,indent=1)+'\n',encoding='utf-8')
def link(p,line): return sources[p]['source']+'#L'+str(line)
read(root+'Top-25.md')
index=read(launch+'ALL-HISTORICAL-RESULTS-COMPOSITION-INDEX-20270101.md',idx)
claims=read(launch+'UNPUBLISHED-THEOREM-REGISTER-20261231.md',reg)
R=table(audit+'register.csv')
keys={(x['collection'],x['id']):i for i,x in enumerate(R)}
S=table(audit+'Selections.csv')
M=table(audit+'Matrix.csv')
A=table(audit+'Archive.csv')
F=table(audit+'Folders.csv')
assert len(keys)==len(R)==39923 and (len(S),len(M),len(A),len(F))==(301,64,107,415)
assert len(set(x['id'] for x in R))==39491
assert sum(x['evidence']=='Recorded Lean statement' for x in R)==22819
def selected(x):
    i=keys[x['collection'],x['id']]
    assert x==R[i]
    return dict(register_index=i,**{k:x[k] for k in ('collection','id','title','statement','scope','evidence','program')})
programs={x['code']:{k:x[k] for k in ('rank','title','formulation','referee finding','readiness')} for x in M}
assert len(programs)==64
for i,line in enumerate(index.splitlines(),1):
    if i<144 and line.startswith('- **'):
        programs[line[4:].split(' · ')[0]]['source']=link(launch+'ALL-HISTORICAL-RESULTS-COMPOSITION-INDEX-20270101.md',i)
assert all('source' in p for p in programs.values())
families={}
ans=table(fam+'answers.tsv')
fs=read(fam+'Families.md').splitlines()
for i,line in enumerate(fs):
    if line.startswith('### F'):
        k,title=re.match(r'### (F\d+) · \[(.*?)\]',line).groups()
        status,stmt=fs[i+2].strip('*').split('** — ')
        rows=[int(n) for n in re.findall(r'\d+',fs[i+4])] if fs[i+4].startswith("Answer rows") else []
        assert all(len(ans[r]['sha256'])==64 for r in rows)
        families[k]=dict(title=title,status=status,statement=stmt,answer_indexes=rows,source=link(fam+'Families.md',i+1))
assert len(families)==38
later={}
ls=claims.splitlines()
for i,line in enumerate(ls):
    if line.startswith('## '): section=line[3:]
    if line.startswith('- **C'):
        assert line in index
        k,stmt,src=re.match(r'- \*\*(C\d+)\. (.*?)\*\* \[.*?\]\(([^)]+)\)',line).groups()
        later[k]=dict(section=section,statement=stmt,source=src,evidence=ls[i+1].strip())
assert len(later)==137
members={}
for path in sorted(set(x['source'].split('/'+ship+'/')[-1] for x in later.values() if '/'+ship+'/' in x['source'] and x['source'].endswith(('main.tex','.zip')))):
    data=fetch(ship,path)
    if path.endswith('.zip'):
        z=zipfile.ZipFile(io.BytesIO(data))
        for name in z.namelist():
            if name.endswith('_DOSSIER.md'):
                members[name]=hashlib.sha256(z.read(name)).hexdigest()
assert len(members)==10
for path in [fam+'Composition.md',fam+'Gravity.md',root+'frontier-closure-20261220/S1.md',root+'frontier-closure-20261220/Quantum.md',root+'b03a-frontier-20261220/Report.md',root+'programs/S2.md',root+'programs/S10.md']:read(path)
read(hc,ship)
write('checkpoint.json',dict(
    warning='Historical transcriptions and index links only. Read README for review depth. Indices count parsed data rows from zero, excluding header.',
    sources=sources,wave8_members=members,
    register=dict(keys=len(keys),distinct_bare_ids=39491,recorded_Lean=22819,collections=Counter(x['collection'] for x in R)),
    archive_screens=len(A),folder_screens=len(F),selected=[selected(x) for x in S],programs=programs,families=families,candidates=later))
print('register, selections, programs, families, candidate claims:',len(R),len(S),len(M),len(families),len(later))
nodes=[]; edges=[]
def add(k,title,statement,status,source):
    nodes.append(dict(id='hist-'+k,title=title,statement=statement,status=status,source=source))
for k in 'F01 F02 F04 F05 F06 F08 B03a B03b B03c S1 S2 S10 11 02 16 01 D10'.split():
    p=programs[k]
    stmt=p['formulation']
    if k=='B03a': stmt=stmt.split(' For intrinsic five')[0]
    add(k,p['title'],stmt,'Historical matrix · '+p['readiness']+' at source',p['source'])
for k,stmt in {
    'B03d':'For k≥3, a permutation acting as a logical Singer cycle and inverse transpose on a binary stabilizer code forces ≥n entries in a returned indexed generating list. No latency claim.',
    'S5':'For q=2^m≥16 the reported minimum line count among sets of (q+2)(q−1)/2+1 nonzero points at distance ≥2k−1 from every compatible hyperbolic quadric is kq(q+2)/8−k(k−1) for 1≤k≤q/2.',
    'S6':'The one-particle Slater W state gives Z₂=1/9 and three purities 5/9, hence ratio 81/125 in the party-grouped tensor convention. The numerical contraction predates this application.',
    'M10':'The full 24-cell preparation threshold 1/2 is reported as prior art. At fixed visibility <1 a small constant Hermitian perturbation orthogonal to the four measured Paulis and identity defeats lift uniqueness.',
    'S4':'An identical-copy Bell overlap differs from the conjugate-copy formula. The latter has weight 2^(−n) at the zero label for every pure state, inconsistent with a homogeneous quadratic constrained to equal 1.',
    '16c':'For Boolean directed 4-cycle parity, X02 supplies a 14-AND upper bound, improving the manuscript’s 15. The lower bound remains 9 in this edition.',
    'S8':'For each finite positive order other than 1 the reported Sibson increment divided by divergence to the Markov reference is unbounded. A minimization permitting that reference inherits failure.',
    'S12':'For BSC(1/5) public flags and all delayed weight-two shifts on eight even bits, a tilted product basis attains 16/25 with no retained quantum output. The affine-flat ceiling uses a narrower writer class.',
}.items():
    add(k,programs[k]['title'],stmt,'Historical matrix · scoped or corrected',programs[k]['source'])
for k in 'F01 F06 F09 F22 F26 F27 F32'.split():
    row=families[k]
    add('dec12-'+k,row['title'],row['statement'],'Dec12 · '+row['status'],row['source'])
for k in 'C001 C003 C005 C007 C012 C017 C023 C027 C029 C033 C035 C036 C037 C041 C048 C086 C132 C133 C136 C137'.split():
    row=later[k]
    caveat={'C001':'Prior result flagged by M10','C003':'Disputed for noisy visibility, see M10','C017':'Copy convention correction needed, see S4','C023':'Equality proof corrections required, see S2','C033':'Earlier upper bound, see 16c'}
    add(k,k+' · '+row['section'],row['statement'],caveat.get(k,'Source claim · audit pending'),row['source'])
add('C034','Quadratic panel width','For binary quadratic polar rank 2h, J(w)=h−floor((w−1)/2) for 1≤w<2h. Zero gates at and above 2h+ε, where ε detects a nonconstant radical. At w=2h≥1 with ε=1 one gate is needed.','Written scalar proof inspected',link(hc,'12-L225'))
add('masks','Paired X/Z mask span','Covering masks of rank h on t sites with every independent X/Z choice generate grades C × F₂ᵗ with h hyperbolic pairs, t−h central directions and sharp carrier 2^t.','Dec12 written proof inspected',link(fam+'Composition.md',1))
def edge(a,b,t,c): edges.append(dict(zip(('from','to','type','claim'),('hist-'+a,'hist-'+b,t,c))))
for a,b,t,c in [
('dec12-F01','F02','instantiation','On a full linear domain the kernel of all pulled-back questions gives the future classes.'),
('dec12-F06','F01','shared lemma','XOR closure permits quotienting out a missing nonzero direction.'),
('F01','F02','instantiation','For all differences on the detector quotient, add the zero class to the nonzero reports.'),
('F05','F06','shared lemma','Both eventual quantifiers use finite panels and countable exhaustion. The prefix version also needs layer search.'),
('F08','C034','resource tradeoff','Both charge shared ANDs. Injection on a union and decoding one quadratic on the full cube impose different fibre constraints.'),
('F04','C132','shared lemma','A binary output has conditional variance p(1−p). Entropy conversion additionally needs a specified law.'),
('C133','F01','instantiation','Full independent target bits realize every nonzero binary difference, and also zero.'),
('11','D10','instantiation','Commutative simple summands have dimension one so the reversible recursion sums final multiplicities.'),
('dec12-F26','masks','instantiation','All independent X/Z choices give one binary pairing per independent mask.'),
('dec12-F27','masks','resource tradeoff','The same completed mask span may have different shortest installed XOR lengths.'),
('masks','C034','instantiation','The orientation polynomial p·b has polar rank 2h. Joint decoder extension in MaskSigns.md.'),
('dec12-F22','C086','unresolved bridge','A central fourth root does not choose a common orientation across independently prepared systems.'),
('C005','C086','shared lemma','Pauli corrections are symplectic characters after the signed realization is specified.'),
('C136','C137','counterexample','The local Pauli cut restriction cannot be extended to arbitrary CPTP maps on the promised code.'),
('C029','02','instantiation','The 27-variable example realizes the 4 versus 8 gap.'),
('C001','M10','shared lemma','Threshold overlaps earlier work. The eight-state construction is a separate claim.'),
('M10','C003','counterexample','Fixed noisy visibility leaves unobserved constant perturbations.'),
('S4','C017','counterexample','The conjugate-copy definition invalidates the c=1 witness. The intended target uses identical copies.'),
('S6','C007','instantiation','One particle gives a Gaussian nonzero example without the general determinant theorem.'),
('S8','C012','implication','Check each feasible class contains the Markov reference before applying the common bound.'),
('C023','S2','instantiation','The cubed-affinity ratio is (3/16)/(25/144)=27/25. The all-optimizer claim needs its own proof.'),
('01','C027','implication','The exact optimizing alphabet gives the upper bound even in the interior linear regime.'),
('16c','C033','construction','The later 14-gate circuit strengthens only the HC4 upper endpoint.'),
('S5','C041','instantiation','For q≥16 restricting the half-range claim to k≤q/4 gives the old numerical law.'),
('S12','C048','resource tradeoff','Dropping the flat-affine restriction removes any need for quantum output for the stated benchmark.'),
('C035','C036','construction','The same twist is tested on proper subgroups.'),
('C036','C037','counterexample','Restriction tests do not fix the three-loop sign.'),
('B03a','B03b','unresolved bridge','A bound for W≥2d does not give a growing-distance converse with W fixed.'),
('B03b','B03c','unresolved bridge','The k≥7 length law does not establish the k=3 CSS orbit classification.'),
('B03a','B03d','resource tradeoff','Full GL contains a Singer cycle. Return of an indexed generating list is an additional demand.'),
('S1','11','resource tradeoff','A discarded purifying input reduces output-generation rank without implementing a reversible reader.'),
('dec12-F09','dec12-F32','unresolved bridge','Phase retrieval up to sign does not calibrate the linear tidal and volume measurements.'),
]: edge(a,b,t,c)
assert all(e[k] in {x['id'] for x in nodes} for k in ('from','to') for e in edges)
write('graph.json',dict(nodes=nodes,edges=edges))
print('curated nodes, edges:',len(nodes),len(edges))
