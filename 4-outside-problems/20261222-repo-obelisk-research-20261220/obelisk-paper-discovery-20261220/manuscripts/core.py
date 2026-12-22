from pathlib import Path
from collections import defaultdict
import csv,re

ROOT=Path('/Users/will')
WORK=ROOT/'Developer/obelisk-v6-wt'
VIZ=ROOT/'.codex/visualizations/2026/12'
PREV=WORK/'obelisk-results-20261220'
rows=list(csv.DictReader((PREV/'register.csv').open(encoding='utf-8-sig')))
typeset={}
for l in (PREV/'typeset.tsv').read_text().splitlines():
 ext, n, h, p=l.split('\t');typeset[p]=h
register=defaultdict(list)
for row in rows:
 register[row['source']].append(row)
 if row['companion']:register[row['companion']].append(row)
tex={i:r for i,r in enumerate(csv.DictReader(open('tex-titles.tsv'),delimiter='\t'),1)}
source_hash={}
for line in (PREV/'typeset.tsv').read_text().splitlines():
 ext, n, h, p=line.split('\t');source_hash[h]=p

results=[]

def best_pdf(p):
 p=Path(p); name=p.stem+'.pdf'; parent=p.parent
 for candidate in (p.with_suffix('.pdf'),parent/'output/pdf'/name,parent.parent/'output/pdf'/name):
  if candidate.is_file():return candidate
 return ''

def evidence(p,line=None,pattern=None):
 p=Path(p)
 if line:return int(line)
 if p.suffix not in ['.pdf','.docx','.odt','.pages']:
  text=p.read_text(encoding='utf-8',errors='replace')
  rx=pattern or r'^#\s+|^@|^\\title|<h1\b'
  if m:=re.search(rx,text,re.M):return text.count('\n',0,m.start())+1
 return 1

def record(title,description,status,scope,source,line=None,companion='',group='local'):
 source=Path(source)
 if not source.is_file():raise FileNotFoundError(source)
 line=evidence(source,line)
 companion=Path(companion) if companion else ''
 if companion and not companion.is_file():raise FileNotFoundError(companion)
 ps=str(source); pc=str(companion) if companion else ''
 ids=sorted({r['id'] for p in (ps,pc) for r in register.get(p,[]) if r['collection']=='Manuscripts'})
 content=f"Earlier manuscript register {' / '.join(ids)}." if ids else ('Earlier register cites this artifact.' if ps in register or pc in register else ('Earlier typeset inventory lists this artifact.' if ps in typeset or pc in typeset else 'Source path newly surfaced in this direct-file pass.'))
 results.append({'id':'','title':title,'statement':description,'status':status,'scope':scope+' '+content,'source':ps,'line':line,'companion':pc,'group':group})
 return results[-1]

m_order={1:31,2:29,3:19,4:41,5:13,6:24,7:25,8:28,9:40,10:32,11:34,12:30,13:33,14:37,15:36,16:39,17:38,18:18}
readable_titles={2:'Abelian-Invisible 4-Cocycles and Borromean Three-Loop Sign Inversion in (3+1)D Q₈ × C₂ Gauge Theory',6:'Odd-Radius Edit Supersaturation and Unique Decoding of Hyperbolic Quadrics over F₂²ᵐ',7:'Carrier-Algebra Memory Undercut, Fusion-Index Locking, and 2d+1 Confinement Horizons in Monitored Quantum Processes',11:'Exact Residual Paulis, Four-Bit Frame Obstruction, and Zero-Residual Clifford Synthesis for the [[20,2,6]] C₄-Helix Code',12:'Non-Vanishing of the n=2 Tripartite Genuine Rényi Multi-Entropy for Pure Fermionic Gaussian States',14:'Complete Resolution of the Conditional Sibson α-Mutual Information Chain-Rule Problem',15:'Constructive G-Crossed Braided Equivalence for Zested Pointed Categories and Exact Cohomological Obstructions',17:'Structural Obstruction Theorems Narrowing UDP/UDA Separations for n-Qubit Pauli Measurement Schemes',18:'Classical Sources Forcing Entangled Conditioning References in Low-Order Sandwiched Rényi Divergence'}
for k,i in m_order.items():
 prior=next(x for x in rows if x['id']==f'M{k:02d}' and x['collection']=='Manuscripts')
 r=tex[i]
 record(readable_titles.get(k,r['title']),prior['statement'],'Packaged manuscript',prior['scope'],prior['source'],int(r['line']),prior['companion'],'Packaged manuscript families')
record(tex[12]['title'],'An earlier write-up of the small-core bounds, nilpotent holonomy argument and surface constraints. The later manuscript narrows its claims after a review of the nonnegativity step.','Earlier manuscript version','Same family as M05. Keep the versions separate when quoting a theorem statement.',tex[12]['source'],tex[12]['line'],best_pdf(tex[12]['source']),'Packaged manuscript versions')
ship=ROOT/'ArkenOS/obelisk-v7-ship'
p=ship/'bundles/isit2027/parity-wyner-isit.tex'
record('Wyner Common Information of Noisy Parity (ISIT 2027 version)','A conference-length version of the noisy-parity result with its finite binary model and the common-information calculation.','Conference-format manuscript','Same family as M08. The bundle provides evidence of preparation.',p,15,p.with_suffix('.pdf'),'Packaged manuscript versions')

exchange={
'01':'Three profiles for unordered pairs lead to four changes. Compatibility along consecutive observations forces symmetric difference and identifies a binary Pauli commutation form.',
'02':'Exact decoding is equivalent to constancy on each observed fibre. Under independent repetition, a collision projects onto all finite binary target assignments. Relative signs and calibrated tomography give applications.',
'03':'A ternary exchange axiom gives the harmonic exchange closure of three distinct ports. A local exclusion rules out finite returns. The rational projective line gives a model.',
'04':'Two specified rational probes distinguish reduced words of three involutions on the projective line despite agreeing in a coarse four-colour readout. Every single rational probe fails.',
'05':'A product of reciprocal exchanges pairs all ports without fixed points. Positive definite binary forms describe such pairings in the real harmonic model, and a division ring tests the limit of the real theorem.',
'06':'Six linear comparisons select Hermitian two-by-two forms among quadratic readings of eight signed records. Calibration fixes squared overlap. The lower bound applies to the note’s fixed class of comparisons.',
'07':'A scalar anticommutator characterizes sectorwise constancy. The zero case exposes a real multiplicity space, and forgetting the order of hidden symmetries in dimension four selects complex Hermitian observables.',
'08':'A bracket identity characterizes readings of signed integer collections up to scale and offset. It gives quadratic pooling, a complex kernel, and an integer invariant for cancellation.',
'09':'Among additive integral operators respecting two symmetries, two inequalities at a selected label force a least coefficient pattern with two sign-related choices.',
'10':'Acceptance at some uniform refinement scale gives a repetition quotient. Joint agreement at coprime scales instead recovers original equality. The note computes the universal scale for a specified repetition count.',
'11':'Four private vertices are necessary and sufficient for NAND with a fixed reference triangle and guarded Boolean terminals. The manuscript identifies a previously published construction.',
'12':'Preservation of three cyclic quaternion products and the unit forces a purely imaginary conjugation generator. Whole-tick data loses winding, while positive contrast at each dyadic subdivision selects an interpolation.',
'13':'Exact halves of a signed quarter-turn lie in a locally cyclic subgroup whose quotient by squares contains at most two elements. The note distinguishes a first half from a coherent tower of subdivisions.',
'14':'Two integral substitutions give rotations dense in the proper rotation group. Their words cannot halve a designated quarter-turn exactly, and a degree bound limits exact subdivision with finitely many generators.',
'15':'A port-axiom operation on reversible maps induces squaring. Its range must satisfy an additional condition for a tower of halves, equivalent to Pythagorean closure in the ordered-field models studied.',
'16':'A four-element parity quotient determines which residual translations of an integral exchange remain visible. A separate all-scales comparison yields integer and rational coordinates.',
'17':'Three local tests characterize descent of symmetric readings of interaction order at most two. Higher-order readings permit a prime-dependent deformation invisible to finitely many single-input tests.'}
exchange_root=VIZ/'12/01a26b9b-c271-7340-81c4-9c7d6d50e380/Obelisk-Exchange-Papers'
record('Exchange and reconstruction','An edited collection of seventeen standalone research notes on charge, recovery, exchange, measurement, copying, and exact subdivision. See the individual entries below.','Collected research edition','The companion is the complete collection.',exchange_root/'source/00-guide.tex',1,exchange_root/'Exchange-and-Reconstruction.pdf','Monographs and collections')
for i in sorted(range(48,65),key=lambda i:Path(tex[i]['source']).name):
 r=tex[i]; p=exchange_root/'source'/Path(r['source']).name
 record(r['title'],exchange[p.name[:2]],'Written research note','Unsigned standalone note in Exchange and reconstruction. The paper distinguishes its model hypotheses from Obelisk’s base axioms.',p,1,exchange_root/'papers'/p.with_suffix('.pdf').name,'Exchange and reconstruction papers')

pdfrows=list(csv.DictReader((l.replace('\x00','') for l in open('pdf-heads.tsv')),delimiter='\t'))
pdf_by_title={}
for r in pdfrows:
 if '/.codex/visualizations/' in r['source'] or '/obelisk-v6-wt/' in r['source']:
  p=Path(r['source'])
  if '/as-reviewed/' not in str(p) and '/replay' not in str(p):pdf_by_title.setdefault(r['metadata_title'],p)
for ln in open('notes.tsv',encoding='utf8'):
 i,status,statement,hint=ln.rstrip('\n').split('\t');i=int(i);r=tex[i];p=Path(r['source']);c=WORK/hint if hint and (WORK/hint).is_file() else best_pdf(p) or pdf_by_title.get(r['title'],'')
 scope='Article title comes from the typeset heading or PDF metadata.'
 if i in (72,78,87):scope+=' The manuscript and later revisions should travel with their proof and referee notes.'
 if 111<=i<=120:scope+=' Part of the linked fermionic-memory series.'
 if 73<=i<=99 and 'forcing' in p.parts:scope+=' Standalone document in the sequence of forcing studies.'
 category='Monographs and collections' if i in (66,67,68) else ('Clifford entropy and Majorana memory' if i in (69,71,72,75,77,78,79,81,82,83,86,87,105) or 111<=i<=120 else 'Otherness, recovery and wave-function notes')
 record(r['title'].replace('Obelisk | ','').replace('The wave function | ','The wave function · '),statement,status,scope,p,r['line'],c,category)

for line in open('supplement.tsv',encoding='utf8') if Path('supplement.tsv').exists() else ():
 title,status,where,stmt,scope,loc,companion=line.rstrip('\n').split('\t');p=ROOT/loc;q=ROOT/companion if companion else ''
 record(title,stmt,status,scope,p,None,q,where)

for i,r in enumerate(results,1):r['id']=f'MS{i:03d}'
with open('findings.csv','w',encoding='utf-8',newline='') as f:
 keys=('id','title','statement','status','scope','source','line','companion');w=csv.DictWriter(f,fieldnames=keys,extrasaction='ignore');w.writeheader();w.writerows(results)

from collections import Counter
import hashlib

def digest(p):
 out=hashlib.sha256()
 with open(p,'rb') as f:
  for b in iter(lambda:f.read(1024*1024),b''):out.update(b)
 return out.hexdigest()

def link(label,path,line=0):
 add=f':{line}' if line and Path(path).suffix not in ('.pdf','.docx','.rtf') else ''
 return f'[{label}](<{path}{add}>)'

comparison=[]
for r in results:
 p, c=r['source'],r['companion']
 ps=[x for x in (p,c) if x]
 known=[x for x in ps if x in register or x in typeset]
 dh=digest(p); old=source_hash.get(dh,'')
 overlap='prior manuscript item' if any(x['collection']=='Manuscripts' for y in ps for x in register.get(y,[])) else 'prior register path' if any(x in register for x in ps) else 'prior typeset path' if known else 'prior typeset byte match' if old else 'no path or typeset-byte match'
 comparison.append((r['id'],overlap,dh,' | '.join(known or ([old] if old else []))))
 assert int(r['line'])>0
 if Path(p).suffix in ('.md','.tex','.txt','.json'):
  assert r['line']<=len(Path(p).read_text(errors='replace').splitlines()),p
with open('comparison.csv','w',encoding='utf-8',newline='') as f:
 w=csv.writer(f);w.writerow(('id','comparison','source_sha256','matched_previous_paths'));w.writerows(comparison)
counts=Counter(a[1] for a in comparison)
groups=defaultdict(list)
for r in results:groups[r['group']].append(r)
status=Counter(r['status'] for r in results)
with open('report.md','w',encoding='utf-8') as f:
 f.write('# Obelisk written research on the internal disk\n\n')
 f.write(f'This pass identifies **{len(results)} written works and substantial editions**. The total includes eighteen previously registered manuscript families, seventeen unsigned papers in *Exchange and reconstruction*, independently typeset notes, research monographs, and drafts. A substantial revised or conference edition can have its own entry. Exact replicas and alternate builds count once.\n\n')
 f.write('The earlier paper table supplies eighteen short labels. The earlier typeset inventory already touches additional works. The names here identify the actual written documents, including ones stored under custom TeX title macros, generic PDFs, Word exports, plain text manuscripts and serialized submission drafts. [Paper and draft entries](findings.csv) · [Comparison with the earlier register](comparison.csv) · [Discovery trace](scan-trace.md)\n\n')
 f.write('## Comparison with the previous sources\n\n')
 for label,n in counts.items():f.write(f'- {n} entries with {label}.\n')
 f.write('\nPath and byte comparisons establish provenance. A new path can contain a familiar result or a new edition of an existing work. The inventory identifies work that was written and the status visible in the material. It does not establish its mathematical correctness or publication priority.\n\n')
 f.write('## Discovery notes\n\nThe internal recovery collection contains the September–October three-layer manuscript, with identical bytes in the ideate and record research snapshots, and a separate RTF conjecture. Downloads contains the November technical report *Obelisk: a Symbiotic Classical Interface*, an independent Word exposition *Where can quantum information disappear?*, and findings under generic export names. Hidden visualization workspaces contain the seventeen *Exchange and reconstruction* papers, the *Otherness and reconstruction* collection, and several technical families whose source titles are set using PDF metadata. Distinct reviewed revisions and the shorter ISIT version have explicit entries.\n\n')
 f.write('The table of TeX variants groups exact title markers and records every observed matching path and SHA-256. It also preserves outside references and test-template signals as audit evidence. For example, *Achieving the limits of automorphism gates* is a cited work in the CSS study, whereas the Obelisk finding has its own JSON draft. The Sibson variational-representation source copies are separate from local submissions on its equality conditions and its conditional chain rule. [TeX title candidates](tex-titles.tsv) · [TeX paths and editions](tex-versions.tsv)\n')
 for group,items in groups.items():
  f.write(f'\n## {group} ({len(items)})\n\n')
  for r in items:
   p=link('Source',r['source'],r['line']);c=' · '+link('Companion',r['companion']) if r['companion'] else ''
   f.write(f'- **{r["id"]} · {r["title"]}**. {r["status"]}. {r["statement"]} {r["scope"]} {p}{c}\n')
print(f'{len(results)} verified rows, {sum(bool(r["companion"]) for r in results)} companions, {len({r["source"] for r in results})} distinct cited source paths, {dict(counts)}')
