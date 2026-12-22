from vintage import *
from earlylook import r as studies
import json
out=[]
def limit(s,n=1450):
 s=clean(s)
 return s if len(s)<=n else s[:n].rsplit(' ',1)[0]+' …'
def at(p,pos):return p.read_text()[:pos].count('\n')+1
def add(g,i,t,s,e,c,p,l=1,b=''):
 assert p.is_file() and (not b or b.is_file()),(p,b)
 assert s.strip() and t.strip(),(i,s,t)
 out.append([g,i,clean(t),clean(s),e,clean(c),str(p),str(l),str(b)])
def section(s,key):
 m=re.search('(?im)^## '+key+r'[^\n]*\n',s)
 if m:return re.split(r'\n## ',s[m.end():])[0].strip()
 return ''
o=B/'obelisk/theory';cp=o/'CURRENT-POSITION.md';position=cp.read_text()
adopt={m[1]:(at(cp,m.start()),m[2]) for m in re.finditer(r'^- \*\*(C-\d{3}), (.+)',position,re.M)}
links={14:7505,15:7494,16:7735,34:10676,33:10705}
z=Path(studies[10567]['path'].split('!')[0])
names=zipfile.ZipFile(z).namelist()
for j,p in enumerate(sorted((o/'conjectures').glob('C-*.md')),1):
 s=p.read_text();i=p.name[:5];assert i==f'C-{j:03}'
 t=s.splitlines()[0].split(i)[1].strip()
 st=re.search('(?m)^status: (.+)',s)[1].strip()
 a=re.search('(?m)^assumptions: (.+)',s)
 text=section(s,'Statement') or section(s,'1\\.') or section(s,'Where it comes')
 c=[];b=''
 if i in adopt:
  b=cp;l,ad=adopt[i];c.append(f'Listed under Adopted results in CURRENT-POSITION line {l}. '+(limit(ad.split('**')[-1],800) if st=='open' else ''))
 if a and a[1]!='[]':c.append('Assumptions · '+limit(a[1].strip('[]'),620))
 for label in ['Known law','Proof status and limits']:
  q=section(s,label)
  if q:c.append(label+' · '+limit(q,690))
 if 'Pointer record.' in s:
  c.append('Pointer only. Consult the cited original for the claim.')
  if j in (1,10,11,12):
   b=Path(studies[7572]['path']);n={1:73,10:259,11:263,12:267}[j]
   c.append(f'Recovered position, line {n} · '+b.read_text().splitlines()[n-1])
  if 2<=j<=9:
   b=Path(studies[7550]['path']);fragment=section(b.read_text(),f'E{j-1}[.]')
   assert fragment
   c.append(f'Recovered E{j-1} · '+limit(fragment,1250))
  if j in [13,18,19,20]:
   b=Path(studies[7550]['path']).parent/{13:'WILL-REMARKS.md',18:'BRIEF.md',19:'deep-pass/BREAKTHROUGH.md',20:'deep-pass-2/BREAKTHROUGH.md'}[j]
   c.append('Recovered October export. See also DEEP-PASS-PLAN.md and the two rounds of critiques.' if j!=13 else 'Source context only. See also the historical position at line 104.')
  if j in [17,21,32]:
   ledger=H/'Documents/Archives/old-home-20261101/oversight/records/closeouts/final-pass-20261015/ledger~CASE'
   assert json.loads(ledger.read_text())['schema']=='final-pass-20261015 ledger v1'
   if j==32:
    b=ledger
    c.append('October 15 ledger recovered under an extensionless backup name. See the physical correspondence entry at line 170650 and the archival decisions at lines 186273 and 186309. These are topic dispositions, not new theorems.')
   else:
    b=Path(studies[7622]['path'])
    c.append('The cited archive member remains unverified. Linked the integrated research instead. See C-032, ledger line '+str(186273 if j==17 else 186309)+'. '+('Section 11 lists retained scope.' if j==17 else 'Line 39 discusses Kant.'))
  if j in [22,23,24]:
   b=H/'Documents/Archives/obelisk-provenance-transcripts/kant-20261012/dialogue/VISIBLE-TURNS.jsonl'
   ln=[59,123,125][j-22];item=json.loads(b.read_text().splitlines()[ln-1])
   assert item['canonical_id']==[143548,145366,145383][j-22] and item['role']=='user'
   c.append(f'Recovered original question, line {ln}. The record asks a scope question and makes no theorem assertion.')
  seals=H/'Desktop/.arkenos/tooling/owner-only/provenance/oversight/ideate'
  if j in [29,30]:
   b=seals/('2026-09-24-computational-models-and-the-3d-map.md' if j==29 else '2026-09-30-surface-generation-and-placement.md')
   if j==29:
    assert hashlib.sha256(b.read_bytes()).hexdigest()=='036ad6b40deca5b5db141a2a2d652ecc0901a351e01255f0eb3404273b2cdeeb'
    c.append('Exact SHA-256 match to the six-lane cutoff record, row 7503.')
   c.append('Recovered discussion · '+limit(section(b.read_text(),'What was decided'),640)+' Open · '+limit(section(b.read_text(),'What is open'),370))
  if j in links:b=Path(studies[links[j]]['path'])
  if j in [25,26,27,28,31]:
   fname=dict(zip([25,26,27,28,31],['2026-09-08-canon-objects-as-theory-of-the-author.md','2026-09-18-obeliscal-semantics-names-and-continuity.md','2026-09-18-obeliscal-semantics.md','2026-09-23-scaffolding-shape.md','2026-10-02-relational-geometry.md']))[j]
   matches=[n for n in names if n.endswith(fname)]
   if matches:
    b=seals/fname
    assert b.read_bytes()==zipfile.ZipFile(z).read(matches[0])
    c.append('Byte-identical to '+z.name+' · '+matches[0])
 assert text and s.find(text)>=0
 add('Original conjectures',i,t,clean(text),'File marked '+st,' '.join(c) or 'Historical status from the original conjecture file.',p,at(p,s.find(text)),b)
assert len(adopt)==55
for j,m in enumerate(re.finditer(r'^(?:\d+\. |- )\*\*((?:#\d+, )?[^*\n]+)\*\* (.+)',position,re.M)):
 if m.start()<position.index('## Retained theory') or m[1].startswith('C-') or not (m[1].startswith('#') or m[0][0].isdigit()):continue
 add('Early position','P'+str(at(cp,m.start())),m[1],m[2],'Retained statement','Use the stated encoding and evidence level.',cp,at(cp,m.start()))
for key in ['Invariant axiom','Stigmergy','The surface —','Internal motion']:
 m=re.search('(?m)^### '+key+'.*',position)
 add('Early position','P'+str(at(cp,m.start())),m[0][4:],limit(position[m.end():].split('\n##')[0]),'Premise or open implication','Authorial position and scope of the model.',cp,at(cp,m.start()))
p=o/'proofs/claim-map.json';q=p.with_name('CLAIM-MAP.md');m=json.loads(p.read_text())
for x in m['claims']:
 k=x['id'];a=re.search('(?m)^## '+re.escape(k)+'(?: |$)',q.read_text())
 add('First claim map','Map-'+k,k.replace('-',' '),x['summary'],'Map · '+x['status'],'Original proof coverage by claim.',q,at(q,a.start()) if a else 1,p)
for k,x in m['added_files'].items():
 if k.startswith('check/'):continue
 a=p.parent/'lean'/k
 add('First formal modules','Module-'+k,k,x['note'] or 'Module listed in the claim map.','Formal source index','Module note from claim-map.json. A file may contain several lemmas.',a,1,p)
p=o/'current-source/CLAIMS.jsonl'
for j,l in enumerate(p.read_text().splitlines(),1):
 x=json.loads(l);add('Early clarifications','Draft-'+x['claim_id'],x['subject'],x['draft_statement'],'Draft · '+x['status'],x['authorship'],p,j)
for k in ['surface-state','interface-closure','finite-accuracy']:
 d=o.parent/'records/runs'/('20261114-'+k);p=d/'STATEMENTS.md';s=p.read_text()
 ms=list(re.finditer(r'(?m)^\*\*([SIF]\d+b?)\b',s))
 for j,m in enumerate(ms):
  chunk=s[m.start()+2:ms[j+1].start() if j+1<len(ms) else len(s)].split('\n## ')[0]
  t,_,v=chunk.partition('**')
  add('Surface and interface',m[1],t,clean(v or t),'Statement with derivation',k+' · Check the model definitions above the statement and the prior-art limits in Heritage.md.',p,at(p,m.start()),d/'DERIVATION.md' if (d/'DERIVATION.md').exists() else '')
def sections(p,g,prefix,e):
 s=p.read_text()
 for j,m in enumerate(re.finditer(r'(?m)^## (.+)',s),1):
  t=m[1].strip();v=s[m.end():].split('\n## ')[0].strip()
  if len(v)<45 or re.match(r'(?i)^(references|sources|replay|files|contents|how to|artifacts|provenance|reproduce|bibliography|commands|further reading|reading list|related files|where to)',t):continue
  add(g,prefix+'-'+str(j),t,limit(v),e,p.stem+' · Section excerpt. Check the full source for assumptions, qualifications and later decisions.',p,at(p,m.start()))
for p in sorted((B/'obelisk-v2/2031').glob('*.md')):
 if p.stem not in ['README','SKILL','use-case-sift','use-case-sift-full']:sections(p,'v2 investigations','V2-'+p.stem,'Research excerpt')
p=B/'obelisk-v2/SESSION-REVIEW-2026-11-21.md';s=p.read_text()
for j,l in enumerate(s.splitlines(),1):
 if s.index('## What the runs actually settled')<s.index(l) <s.index('## Which sessions') and l.startswith('| ') and not l.startswith('| Question'):
  t,v=l.strip('|').split(' | ',1);add('v2 tests','Review-'+str(j),t,v,'Experiment review','21 November. Conclusions are scoped to each test.',p,j)
for name in ['selection-dynamics','theory-weave-and-seams','cycles-blankets-babbling','audit-substrate-and-tags','audit-numbers-and-grounding']:
 p=B/'obelisk-v4/context/03-research'/(name+'.md');sections(p,'v4 investigations','V4-'+name,'Research excerpt')
for j,t,f,st,a,c,p in sources3():
 v=block(p).strip();v=v.split('\n',1)[-1].strip() if v.startswith('# ') else v
 add('v3 theory',f'V3-{j:03}',t,limit(v,1950),'v3 · '+st,a+' · '+f+' · '+(c if c!='—' else 'Index status. Verify the scope in the document.'),p,at(p,p.read_text().find(v)),T/'INDEX.md')
p=T/'DEAD_ENDS.md'
for j,l in enumerate(p.read_text().splitlines(),1):
 if l.startswith('| `'):
  parts=l.strip('|').split(' | ')
  add('v3 ceilings','Ceiling-'+str(j),parts[0].strip(' `'),parts[1],'Registry limit',' · '.join(parts[2:]),p,j)
p=F/'WALL.md';stale=[]
for j,m in enumerate(re.finditer(r'^\| \[`(.*?)`\]\((.*?)#L(\d+)\) \| (.*?) \| (.*?) \| `(.*?)` \|',p.read_text(),re.M),1):
 t,path,l,layer,n,h=m.groups();q=F/path;lines=q.read_text().splitlines();l=int(l)
 if t.split(".")[-1] not in lines[l-1]:
  fixed=[i for i,line in enumerate(lines,1) if re.search(r'\b(?:theorem|lemma)\s+'+re.escape(t)+r'(?:\s|$)',line)]
  if len(fixed)==1:l=fixed[0]
  else:stale.append(t);q=p;l=at(p,m.start());lines=q.read_text().splitlines()
 v='\n'.join(lines[l-1:l+11]).split(':=')[0] if q!=p else m[0]
 add('v5 Wall',f'Wall-{j:03}',t,v,'Wall · Lean',layer+' · '+n+' source declarations · archived statement hash prefix '+h+'. No rebuild.',q,l,p)
for p in sorted((B/'obelisk-v2/sources').glob('*.md')):
 sections(p,'v2 source studies','Study-'+p.stem,'Source study excerpt')
sections(F/'reviews/research-frontiers/three-lane-closeout.md','v5 closeout','Lanes','Closeout excerpt')
for k,fn in zip(['082','060','059'],['20261123-sharp-onset-audit.md','20261124-eta3-three-mode-certificate.md','20261124-eta3-four-mode-equality-audit.md']):
 p=T.parent/'reviews'/fn
 add('v3 audit','Audit-'+k,fn[:-3],limit(block(p),2000),'Archived audit','Check the dependencies accepted by the auditor.',p,1,Path(next(x[6] for x in out if x[1]=='V3-'+k)))
p=D/'obelisk-target/general-theory/NOVELTY.md';s=p.read_text()
later={x[1]:x for x in csv.reader(open('records.csv',encoding='utf-8-sig')) if x[0]=='Theory'}
for m in re.finditer(r'^\| (C\d+b?[^|]*?) \| (.+) \| (.+) \|$',s,re.M):
 key=m[1].split()[0];k=key.rstrip('b');x=later[k]
 add('December priority review','Tier-'+key,x[2] if key!='C63b' else 'The twisted example only',m[2],'Theory · '+x[4],'10 Dec · '+m[1]+' · Nearest work per historical review · '+m[3]+' · Compare '+k+' at line '+x[7]+'.',p,at(p,m.start()),Path(x[6]))
for j,m in enumerate(re.finditer(r'^- \*\*(.+?)\*\*[:,]? (.+(?:\n  .+)*)',s,re.M),1):
 add('December extensions','Ext-'+str(j),m[1],m[2],'Extension · archived status','Read the proof qualification for each part separately.',p,at(p,m.start()))
p=D/'obelisk-v6-wt/prior-art-2026-12-11/Candidates.md';s=p.read_text()
for m in re.finditer(r'^\*\*([AR]\d+) · \[(.+?)\]\((.+?)#L(\d+)\)\*\* *\n(.+)',s,re.M):
 if m.start()>=s.index('## Nineteen'):continue
 b=Path(m[3])
 add('December archive searches','Search-'+m[1],m[2],re.split(r'\[(?:Search|targeted comparison)',m[5])[0].removesuffix('The '),'Archived search','11 Dec · '+('Three refinements share one search.' if m[1][0]=='R' else 'One of nine historical search results.')+' Original transcript line '+m[4]+'.',p,at(p,m.start()),b if b.is_file() else '')
assert len(set((x[0],x[1]) for x in out))==len(out)
assert not stale and len([x for x in out if x[0]=='v5 Wall'])==336
assert {x[1] for x in out if x[4]=='File marked open' and x[1] in adopt}=={'C-089','C-091','C-095'}
assert Counter(x[4] for x in out if x[0]=='Original conjectures')=={'File marked proved':52,'File marked open':43}
for j,t,f,st,a,c,p in sources3():
 assert st in p.read_text().split('---')[1],(j,st)
assert len([x for x in out if x[0]=='v3 theory'])==139

print('stale',len(stale),stale[:4])
p=F/'OPEN.md'
for j,l in enumerate(p.read_text().splitlines(),1):
 if 57<=j<=64:
  t,v,_=l.strip('|').split(' | ',2)
  add('v5 comparisons','Compare-'+str(j),t,v,'Finite comparison','Source table links certificates and comparison files.',p,j)
p=F/'.arkenos/research/missed/MISSED.md';s=p.read_text()
for m in re.finditer(r'^### (.+?) · (RESULT(?: \(null\))?|LOOP|MISATTRIB|WRONG|MISATTRIB-risk) · (.+)',s,re.M):
 v=s[m.end():].split('\n### ')[0].split('\n## ')[0]
 a=[l[2:] for l in v.splitlines() if l.startswith(('- Record status:','- **Re-status 7 Dec:'))]
 add('v5 retrospective',m[1],m[3],limit(' '.join(a) or m[3]),'Retrospective · '+m[2],'Audit notes. Read subsequent rulings and the red-team limits at the start.',p,at(p,m.start()))
october=Path(studies[7550]['path']).parent
p=october/'HYPOTHESES.md'
for j in range(1,6):
 s=p.read_text();m=re.search(f'(?m)^## HY{j}\\. (.+)',s)
 add('October hypotheses','HY'+str(j),m[1],section(s,f'HY{j}[.]'),'Draft hypothesis','11 October. Test and falsification conditions from the draft. No adoption implied.',p,at(p,m.start()))
for num,folder in enumerate(['deep-pass','deep-pass-2'],1):
 d=october/folder
 for p in sorted((d/'W3').glob('*.md')):
  q=d/'W4'/(p.stem+'-attack.md')
  s=p.read_text();v=q.read_text();c=re.search(r'(?im)^.*?verdict.{1,160}',v)
  raw=section(s,'0[.]') or section(s,'1[.]') or s.split('---')[-1]
  add('October dossiers','Oct'+str(num)+'-'+p.stem,s.splitlines()[0].strip('# '),limit(raw,1100),'Proposed · critique attached',limit(v[c.start():] if c else v,750),p,1,q)
 q=d/'BREAKTHROUGH.md';s=q.read_text()
 add('October syntheses','Pass-'+str(num),s.splitlines()[0].strip('# '),limit(s.split('## ',2)[1],1950),'Proposed synthesis','Read the revised arguments after the individual critiques. Added assumptions belong to the proposed model.',q)
ideate=Path(studies[7505]['path']).parent
for code,filename,num,tag in [('P','PROOF',17,'Proof family · historical scope'),('Q','CONJECTURE',10,'Conjecture family'),('M','MODEL',31,'Model clause')]:
 p=ideate/(filename+'.md');s=p.read_text()
 for j in range(1,num+1):
  k=code+str(j);m=re.search('(?m)^## '+k+r'\b(.*)',s);v=s[m.end():].split('\n## ')[0].strip()
  t=m[1].strip(' —') or v.splitlines()[0].lstrip('*').split('**')[0].strip()[:115]
  add('Early '+filename.lower(),'Early-'+k,t or k,limit(v,2000),tag,'Edition 2 · '+limit(s[:s.find('\n## ')],480)+' Read the amendments, including replaced premises, before reusing any argument.',p,at(p,m.start()),ideate/'README.md')
assert len(out)==1279
print(len(out))
print(Counter(x[0] for x in out));print(Counter(x[4] for x in out if x[0] in ['Original conjectures','v3 theory']))
with open('heritage.csv','w',encoding='utf-8-sig',newline='') as f:
 w=csv.writer(f);w.writerow('collection id title statement evidence scope source line companion'.split());w.writerows(out)
