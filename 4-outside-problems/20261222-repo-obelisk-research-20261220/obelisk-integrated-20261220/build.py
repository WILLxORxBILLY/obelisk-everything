from common import *
import html
files={r['source']:r for r in read('sources.csv')}
scorekeys=['Novelty','Hardness','Domain','Obelisk','Scoop','Supersession','Wait']
def ranks(p):return {r['code']:r['rank'] for r in read(p/'Matrix.csv')}
first,second=ranks(J),ranks(V)
programs={x['code']:x for x in A}
extra=dict(t.split('|',1)for t in Path('extra.txt').read_text().splitlines())
for a in A:
 k=a['code']
 a['origin']='Final matrix' if a['formulation'] else 'Editorial summary from linked reviews'
 if not a['formulation']:a['formulation']=extra[k]
 if not a['referee finding']:a['referee finding']=a['Novelty reason']+'. '+a['Wait reason']+'.'
 a['first rank']=first.get(k,'—');a['second rank']=second.get(k,'—')
 a['final dossier']=str(F/'Report.md')+'#L'+str(line(F/'Report.md','<a id="p'+k+'">'))
 a['linked results']=' '.join(x[0] for x in N if x[1]==k)
save('Assessment.csv',A)
tagset={(x['collection'],x['id'])for x in selected}
look={int(x['register data row']):x for x in S}
def make(coll,key,title,statement,status,scope,src,ln,other='',group='',program='',action='',wave='',tag='',review='',extra=''):
 src=str(src);other=str(other)
 return dict(collection=coll,id=key,title=title,statement=statement,evidence=status,scope=scope,source=src,line=int(ln),companion=other,section=group,program=program,decision=action,wave=wave,tags=tag,review=review,details=extra)
def correction(k):
 return {'D18':'03 · Retain the restricted orbit and sharp constants. The six-reading count alone has precedents.','D11':'See N21 for the all-length classification.','D71':'N32 adds the exact finite-horizon count.','M08':'N10 gives the minimum alphabet, including the switch point.','M06':extra['S5'],'M03':'Use X11 for the correction to entropy.','M09':'Separate S11 (BR12) from S12 (BR13).','M10':extra['M10'],'M12':'See X16 for the priority correction.','M16':extra['S4'],'M18':'See N34 for the repaired bound and unresolved PPT optimum.','H06':'The free-affine gap is 9–14. Program 16c carries the current question.','D50':'06 · The exact algebraic conclusion remains. Frame the contribution around the restricted temporal access.','MS149':extra['S14'],'MS153':'N11 records the global remainder and its domain.','X01':'X11 supersedes the one-correction count.'}.get(k,'')
def override(s):
 if s['id']=='H06':return '16c'
 if s['id']=='M09':return 'S11 / S12'
 return s['route']
rows=[]
for i,r in enumerate(R,1):
 x=make(*r.values());k=x['id'];c=x['collection']
 if i in look:
  s=look[i];assert k==s['id'] and r['source']==s['file']
  x.update(section='Selections',program=override(s),wave=s['final bucket'],decision=' '.join(z for z in [correction(k),s['current action']] if z),review=str(F/'Selections.csv')+' · '+k,tags=('original 115' if i<=115 else 'recovered 36' if i<=151 else 'review supplement')+(' · shortlist' if s['shortlist']=='True' else ''))
  if k=='X01':
   x['statement']='The corrected cubic cap rejects 233 of 283 saved multiplier lists. After the independent cutoff correction, 240 fail and 43 pass this test. The nine-mode entropy claim remains open. The through-eight-mode statement and projection work survive separately.'
   x['companion']=str(V/'Nine.csv')
  if k=='X01':x['decision']='Withdraw this certificate. Both corrections fail in 240/283 cases. See X11.'
  if k=='M06':x['scope']='Manuscript scope up to q/4. The review extends the range with explicit small exceptions.'
 elif c=='Session excerpts':x.update(section='Sessions',tags='earlier excerpt')
 elif (c,k) in tagset:x.update(section='Candidate flags',tags='provisional',decision='A refutation, retained for provenance.' if k=='Q08' else 'Conditional. Keep the premise.' if k in ('C66','C90') else 'Earlier assessment. No automatic promotion to a current discovery.')
 else:x['section']='Source records'
 if re.search('nine.mode|9.mode|n ?= ?9',x['title']+' '+x['statement'],re.I) and re.search('entropy|233|constant.one|coefficient.one',x['statement']+' '+x['scope'],re.I) and k!='X01':
  x['decision']='X11 · Nine-mode entropy is unconfirmed. Two corrections invalidate 240/283 saved lists. '+x['decision']
 if c=='Manuscript statements':
  m=k.split('.')[0];x['decision']=correction(m) or x['decision'];x['program']=override(S[int(m[1:])-1]) if re.match(r'^M\d\d$',m) else ''
 for prop in ['statement','scope','title']:
  x[prop]=re.sub(r'visualize.*?','[visual reference in source]',x[prop],flags=re.S)
  x[prop]=re.sub('[--]',' ',x[prop])
 if (c,k) in [('Grand synthesis','T128'),('Frontier','L15')]:
  x['scope']='Revised twice. See X11. After both corrections 240 of 283 saved multiplier lists fail.'
 rows.append(x)
sel=[rows[int(s['register data row'])-1]for s in S]
for k,route,status,title,body,scope,src,needle,other in N:
 p=expand(src);a=programs.get(route,{})
 x=make('Integrated updates',k,title,body,status,scope,p,line(p,needle),expand(other),'Selections',route,a.get('action','See the stated scope and linked argument.'),a.get('wave',''),'companion study' if k in ('N28','N29') else 'later synthesis',a.get('final dossier',''))
 if k in ['N28','N29']:x['decision']='Companion result included here for comparison with program 11.'
 if k in ['N22','N23','N24']:x['decision']='Compare the hypotheses of N22, N23 and N24 before applying a return criterion.'
 if k.startswith('H') or k in ['X09','X10','X11','X14']:x['decision']='Preserve this limit when citing the related result.'
 sel.append(x);rows.append(x)
assert len(sel)==211
for a in A:
 k=a['code'];ref=' → '.join([a['first rank'],a['second rank'],a['rank']]);z='    '.join(f'{b} {a[b]}' for b in scorekeys)
 details='\n'.join(b+' '+a[b]+'  ·  '+a[b+' reason'] for b in scorekeys)+'\n'+a['comparisons']
 rows.append(make('Publication programs',k,a['title'],a['formulation'],a['verdict']+' · '+a['readiness'],a['referee finding'],F/'Report.md',line(F/'Report.md','<a id="p'+k+'">'),V/'Audit.md','Programs',k,a['action'],a['wave'],'Rank '+a['rank']+'  ·  '+ref+'  ·  '+a['sources']+' '+a['linked results'],z,details))
for j,l in enumerate(L):
 k=l['id'];m='M'+k[-2:] if k.startswith('MS') and int(k[2:])<=18 else k
 action=(correction(m)+' '+l['current action']).strip()
 if m=='M04':action='The upper bound is 14. See X02. '+action
 p=l['source'];n=int(l['line']);o=l['companion'];review='Library.csv · '+k
 if not Path(p).is_file() and not p.startswith('https:'):
  review='Volume unavailable · '+p+' · '+str(n);p=P/'Catalogue.md';n=line(p,'### '+k+' ·');o=''
 rows.append(make('Library · '+l['collection'],k,l['title'],l['statement'],l['status'],l['scope'],p,n,o,'Library',l['route'],action,l['final bucket'],l['depth'],review))
for s in studies:rows.append(make('Study bank','Bank-'+s['session'],s['title'],s['signal'],'Earlier study review',s['action'],s['study'],1,V/'Sessions62.csv','Study bank',s['route'],tag='62 studies'))
for prefix,folder in [('Second',V),('Closure',C)]:
 for j,x in enumerate(read(folder/'Proofs.csv'),1):
  success=x['Lean exit']=='0'
  p=x['source'];o=p if Path(p).is_file() else ''
  rows.append(make(prefix+' proof receipts',prefix[0]+f'P{j:03d}',x['group']+' · '+x['file'],'Source hash '+x['SHA-256']+' · recorded process exit '+x['Lean exit']+' · axiom check '+x['axioms exit']+' · '+x['theorem entries']+' entries including generated names.','Recorded compile pass' if success else 'Earlier failure',x['first diagnostics'][:425] if x['first diagnostics'] else 'Compare the source hash and exact revision before relying on this receipt.',folder/'Proofs.csv',j+1,o,'Proof receipts',action='Run-level evidence. See N30 and X10 for the historical table recovery.'))
events=[]
labs=['Initial inventory','Recovered work','Consolidated register','Expanded library','First priority audit','Second audit','Adversarial review','B03a formal frontier','Final synthesis','Phone edition']
for file in [root,main]:
 for ln,ts,typ,txt in messages(file):
  if typ!='task_complete' or len(txt)<300:continue
  k=len(events)+1; name=labs[k-1] if k<=len(labs) else 'Later response'
  txt=re.sub(r'<oai-mem-citation>[\s\S]*','',txt)
  txt=re.sub(r':codex-file-citation\{[^}]+\}','',txt)
  txt=re.sub(r':codex-annotation\{[^}]+\}','',txt)
  parts=re.split(r'(?m)^(?=#{1,4} )',txt)
  count=0
  def clean(t):
   t=re.sub(r'\[([^\]]+)\]\([^)]+\)',r'\1',t)
   return t.replace('**','').replace('`','').strip(' \n-')
  for part in parts:
   if not part.strip():continue
   if part.startswith('#'):h,_,b=part.partition('\n');h=clean(h.lstrip('# '))
   else:h=name;b=part
   b=clean(b)
   if not b:continue
   count+=1
   rows.append(make('Thread reports',f'T{k:02d}.{count:02d}',h,b,'Historical response',name+' · Earlier recommendations can be superseded. Use the final program entry for current standing.',file,ln,'','Sessions',tag='thread '+str(k)))
  events.append(dict(turn=k,stage=name,source=str(file),line=ln,utc=ts,sections=count))
save('Thread.csv',events)
print('sessions',events[-1]);print(collections.Counter(x['section']for x in rows))
keys=collections.Counter((r['collection'],r['id']) for r in rows)
assert len(keys)==len(rows)
for x in rows:
 for p in [x['source'],x['companion']]:
  if p and p not in files:print('missing from manifest',p)
 meta=files[x['source']]
 if meta['extent'] and not (1<=x['line']<=int(meta['extent'])):print('range',x['id'],x['line'],meta['extent'],x['source'][-48:])
assert len([x for x in rows if x['section']=='Candidate flags'])==162
save('Selections.csv',sel)
save('register.csv',rows)
save('records.csv',[x for x in rows if x['section']!='Sessions'])
save('session-statements.csv',[x for x in rows if x['section']=='Sessions'])
save('Candidates.csv',[x for x in rows if x['section']=='Candidate flags'])
save('Library.csv',[x for x in rows if x['section']=='Library'])
