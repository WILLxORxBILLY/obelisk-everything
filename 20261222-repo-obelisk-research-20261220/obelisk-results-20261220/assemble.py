from catalog import *
def locate(s):
 if s=='WALSH':return next(W.glob('location-completion/obelisk-quadratic-reduction/rank6*/kernel-cover/*/bands/equality59/plane-proof/orbit-proof/affine-pass/phase-audit/final-cut/REPORT.md'))
 return (W/Path(s).expanduser()).resolve()
def lineof(p,needle):
 if not needle:return 1
 return next((i for i,l in enumerate(p.open(),1) if needle in l),1)
anchors={'D56':'**C93.', 'H08':'**C66.', 'H05':'Full `Cone3D(n)` Krylov staircase','D35':'### Moving capacity','D36':'### One extra triple','D42':'### Four to six','H07':'### Fibonacci','D37':'### beta-relations','D29':'## Interaction order','D30':'## Exterior sensing','D27':'## Folding','D24':'| Dual polar space','D26':'LinkedTriangle','D43':'**Claim.','X08':'## 3.', 'D38':'S08','D39':'B11','D40':'Q21','D41':'F28','E01':'36,208','E03':'6,589','X01':'stationary equation'}
anchors.update({'D70':'**Main result','D71':'**Construction','D72':'## The Concentration','D73':'covers(R,q)','D74':'D6, author','H11':'P33–P38','D69':'P33–P38','D64':'## The Sixth Read','D66':'## The Repair Census','D68':'## 2. One exact','D63':'## The Adaptive Sufficiency'})
for line in Path('focus.txt').read_text().splitlines():
 k,st,title,claim,scope,s=line.split('|');p=locate(s)
 add('Selected results',k,title,claim,st,scope,p,657 if k=="H12" else lineof(p,anchors.get(k)))
for (code,p,pdf),line in zip(papers,Path('selected.txt').read_text().splitlines()):
 k,title,claim,scope=line.split('|');assert code==k
 add('Manuscripts',k,title,claim,'Manuscript' if int(k[1:])<10 else 'Companion manuscript',scope,p,lineof(p,r'\begin{abstract}'),pdf if pdf.exists() else p.parent/'VERIFY.sh')
p=W/'session-review-2026-12-13/Review.md'
for m,b,n in split(p.read_text(),r'^### (.+)'):
 add('Cross-session review','CS'+str(n),m[1],b.split('[Proof or')[0].split('\n##')[0],'review','See the original study and conversation links in the review.',p,n)
p=W/'memory-from-composition/Index.html'
for m,b,n in split(p.read_text(),r'^<h2 id="[^"]*">([^<]*Theorem)</h2>'):
 txt=re.sub(r'<math.*?<annotation[^>]*>(.*?)</annotation>.*?</math>',r' \1 ',b,flags=re.S)
 txt=html.unescape(re.sub(r'<[^>]*>',' ',txt))
 add('Memory from composition','MC'+str(n),m[1],norm(txt)[:1300],'source excerpt','Read the local paper for definitions and full argument.',p,n)
p=V/'OPEN.md'
for m,b,n in split(p.read_text(),r'^#{2,3} (.+)'):
 label=next((v for u,v in [('Empirical tests','Early experiments'),('Candidate laws','Candidate laws'),('Questions the invariants','Open questions'),('Argued,','Written arguments'),('Obstructions already','Closed routes')] if m[1].startswith(u)),None)
 if not label:continue
 for mm,bb,l in split(b,r'^- (.+)'):
  s=mm[1]+' '+bb
  add('Research questions','O'+str(n+l-1),clean(s).split('.')[0][:108],s,label,'Source status at the indicated checkpoint. Later work may change it.',p,n+l-1)
for p in sorted((A/'palomar').glob('*/Challenge.lean')):
 sol=p.with_name('Solution.lean');s=sol.read_text()
 for m,b,n in split(p.read_text(),r'^theorem (\w+)(.*)'):
  target=re.search('^theorem '+m[1]+r'\b',s,re.M);assert target,m[1]
  statement=(m[2]+b).split('sorry')[0].strip().removesuffix('by').strip().removesuffix(':=')
  add('Palomar',p.parent.name+'.'+m[1],m[1],statement,'Solution source','Formal target at Challenge.lean line '+str(n)+'. Check the exact hypotheses in the solution.',sol,1+s.count('\n',0,target.start()),p)
for p in sorted((W/'fourth-moment-all-n/overlap-01a283f2/reviews').glob('*.md'))+sorted((W/'em-audit-2026-12-18').glob('**/audit*.md')):
 if 'tmp_' in str(p):continue
 t=p.read_text();add('Referee notes',p.stem,t.splitlines()[0],t[:1600],'review at snapshot','Early verdicts apply only to the file versions reviewed.',p)
for p in [V/'WALL.md',V/'archive/PROVED-archive.md']:
 total=0
 with open('guards-'+p.stem+'.csv','w',encoding='utf-8-sig') as out:
  w=csv.writer(out);w.writerow(['name','line','assumptions','source'])
  for n,l in enumerate(p.open(),1):
   if not l.startswith('- `') or '(axioms:' not in l:continue
   total+=1;name=l.split('`')[1];w.writerow([name,n,l.split('(axioms:')[1].strip(),p])
   if '**takes' in l:add('Guard assumptions','W'+str(n),name,l.split('(axioms:')[1],'conditional','Check the full binder and hypothesis in the registry.',p,n)
  assert total==(16068 if p.name=='WALL.md' else 6751)
p=W/'prior-art-2026-12-11/Candidates.md'
for n,l in enumerate(p.read_text().splitlines(),1):
 m=re.search(r'^\| \[(C\d+[a-z]?)\].*?\) \| (.*) \|',l)
 if m:add('Early literature ledger',m[1],'Earlier scope of '+m[1],m[2],'reported search','Check later classifications in Theory and the December register. Some entries became JOIN.',p,n)
p=W/'pair-memory/Theorems.md'
for m,b,n in split(p.read_text(),r'^\*\*\[(The .*?)\]\((.*?)\)\*\*'):
 add('Pair memory','PM'+str(n),m[1],b.split('\n##')[0],'named result','Check the exact realization assumptions. See X05 and X06.',p,n)
p=W/'order-rank/Index.html'
for m,b,n in split(p.read_text(),r'^<h2 id="[^"]*">([^<]*Theorem)</h2>'):
 txt=re.sub(r'<math.*?<annotation[^>]*>(.*?)</annotation>.*?</math>',r' \1 ',b,flags=re.S)
 txt=html.unescape(re.sub(r'<[^>]*>',' ',txt))
 add('Erasing order','ER'+str(n),m[1],norm(txt)[:1250],'named result','See the linked manuscript for the complete argument and assumptions.',p,n)
for letter in 'CDKPRTS':
 p=W/('Grand-Synthesis-01a28995/'+letter+'.tsv')
 for n,l in enumerate(p.read_text().splitlines(),1):
  x=l.split('\t');assert len(x)==5,x
  add('Six session studies','GS-'+x[0],x[1]+' · '+x[2],x[4],x[3],'The status is the original study label. Some summaries include both a result and a further question.',p,n,p.with_suffix('.md') if p.with_suffix('.md').exists() else p.parent/'Synthesis.md')
for r in R:
 if r[0]=='Eight-day audit' and r[3] in ['None','']:r[3]=r[2]
 if r[0]=='Referee notes' and 'nine-mode' in (r[2]+r[3]).lower():r[5]='See X01 for the later entropy certificate correction. '+r[5]
 if r[0]=='Research questions' and r[4]=='Candidate laws':r[5]='An earlier modeling choice from v1–v3. Check the exact hypotheses in the cited module.'
 if r[1]=='D53':r[5]='Conditional on the rank-16 equality model in D61. '+r[5]
 if r[1]=='D61':r[8]=str(Path(r[6]).parent/'README.md')
 if r[1]=='X01':r[8]=str(Path(r[6]).parent/'frontier.log')
 if r[1]=='X02':r[8]=str(Path(r[6]).parent/'HC4Fourteen.lean')
 if r[1]=='X03':r[8]=str(Path(r[6]).parent/'complete.log')
 if r[1]=='D57':r[8]=str(Path(r[6]).parent.parent.parent/'research-map.md')
 if r[1]=='D32':r[8]=str(W/'gravity-identity/README.md')
 if r[1]=='D38':r[8]=str(W/'tonight-theorems/Theorems.csv')
 if r[1]=='D21':r[8]=str(W/'synthesis-01a288e6/output/pdf/Obelisk.pdf')
 if r[1]=='D23':r[8]=str(W/'joint-record-memory/shared-cut/output/pdf/shared-cut.pdf')
 if (r[0]=='Grand synthesis' and r[1]=='T128') or (r[0]=='Frontier' and 'nine modes' in r[3] and 'constant-one' in r[3]):
  r[4]='superseded · see X01';r[5]='Later correction invalidates 233/283 certificates. '+r[5]
 if r[0]=='December register' and r[1] in ['Q13','Q14','Q08','C66']:r[5]='See D23, H02 and H08 for status. '+r[5]
 if r[0]=='Theory' and r[1] in ['C66','C90']:r[4]='NEW · conditional'
 if r[0]=='Theory' and r[1]=='C105':r[4]='NEW · summary tag'
 if r[0]=='Manuscript statements' and r[1].startswith('M04.'):r[5]='The later HC4 upper bound is 14. See X02. '+r[5]
 if r[0]=='Palomar' and r[2]=='hc4_upper':r[5]='Later result X02 gives 14. '+r[5]
 if r[0]=='Frontier' and len(r[4])>85:print('check',r[1],r[4][:90])
 if r[0]=='Study reviews' and not r[5]:r[5]='See linked review.'
lead=[r for r in R if r[0] in ('Selected results','Manuscripts')]
lead.sort(key=lambda r:('MDXHE'.index(r[1][0]),r[1]))
assert len(lead)==115
R=lead+[r for r in R if r not in lead]
save('records.csv',R,keys);save('highlights.csv',lead,keys)
cand=[r for r in R if (r[0]=='December register' and r[4].startswith('candidate')) or (r[0]=='Theory' and r[4].startswith('NEW'))]
save('historical-candidates.csv',cand,keys)
print(collections.Counter(r[0] for r in R),len(cand),len(R))
assert len(cand)==162
pp=W/'full-scale-audit-2026-12-19/MASTER_COLD_VERIFIED_LEDGER.tsv'
log=tab(pp);matches=[]
full={json.loads(l)['sha256'] for l in (pp.parent/'full_pass_results.jsonl').open()}
for k,t,pdf in papers[9:]:
 for p in sorted((t.parent/'lean').glob('*.lean')):
  h=digest(p);m=next((a for a in log if a['sha256_12']==h[:12]),None)
  matches.append([k,p,h,m['compile_status']+(' · full hash' if h in full else ' · prefix only') if m else 'no matching hash',m['vacuity_findings'] if m else '',m['rel_path'] if m else ''])
print(collections.Counter(a[3] for a in matches))
save('audit-match.csv',matches,'id file sha256 prior_status_and_match vacuity_flags prior_path')
