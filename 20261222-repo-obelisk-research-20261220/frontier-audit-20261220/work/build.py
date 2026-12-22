from pathlib import Path as P
import re,csv,json,os
import ledger
read=lambda p:P(p).read_text()
s=read('work/score').splitlines()
T=dict(A='AHEAD-OF-CURVE',S='SOTA-NEW',J='HIGH-VALUE JOIN',L='INCREMENTAL',K='KNOWN/COLLISION',I='INCOMPLETE/BROKEN')
R=dict(C='Needs Audit Closure',G='Upper/Lower Gap',B='Broken Extension',R='Ready')
d={}
for line,why in zip(s[::2],s[1::2]):
 id,title,t,scores,status,bucket,action,fields,ids=line.split('|')
 if id=='S2':fields='NPT M12'
 if id in ['S11','S12']:fields='Cube Forks'
 if id=='S12':
  action='Publish the writer restriction and classical optima · Quantum'
  why=why.replace('A variable noise parameter and low-dimensional synthesis are natural immediate extensions','The unconstrained optimum already needs only the report, and the restricted program invites a variable-noise solution').replace('Include the exact 16/25 comparison and allow one short attempt at the three-qubit optimum','Add the zero-memory construction and solve a crossover interval or change the observable menu')
 if id=='S11':why=why.replace('The vector quantity has a theta interpretation, the doubled-cube separation on full shells survives','The normalized theta stays positive while the normalized commutation index vanishes, beyond a bare ratio')
 if id=='16':title+=' · X01 fails'
 if id=='S4':t='K'
 if id=='S14':fields='CSS Extra'
 a=list(map(int,scores.split()));r=why.split('|')
 assert len(a)==len(r)==7
 d[id]=[title,T[t],a,R[status],bucket,action,fields.split(),ids.split(),r]
ids=read('work/order').split()
assert set(d)==set(ids) and len(ids)==len(d)
ref={r['local id']:r['link'] for r in ledger.r}
for x in ledger.p:ref[x['id']]=x['source'] if x['source'].startswith('https://') else P(x['source']).absolute().as_uri()
for x in ledger.csvread('BranchChecks.csv'):
 if x['entry']:ref[x['entry']]=x['local branch source']
for x in ledger.csvread('../obelisk-results-20261220/register.csv'):
 if x['id'] in ('C65','C77') and x['id'] not in ref:ref[x['id']]=P(x['source']).absolute().as_uri()
names=['Novelty','Hardness','Domain','Obelisk','Scoop','Supersession','Wait']
table=['|Rank|Program and canonical title|Verdict|N|H|D|O|S|R|W|Readiness|Action and venue ceiling|','|---:|---|---|---:|---:|---:|---:|---:|---:|---:|---|---|']
cards=[];final=[];fields=[]
for i,k in enumerate(ids,1):
 title,t,nums,status,w,action,notes,keys,r=d[k]
 vals=[str(x) for x in nums];vals[-1]=format(nums[-1],'+d')
 table.append('|'+ '|'.join([str(i),'['+k+' · '+title+'](#p'+k+')',t]+vals+[status,('Archive' if w=='A' else 'W'+w)+' · '+action])+'|')
 final.append(dict(zip(['rank','code','title','verdict']+names+['readiness','wave','action','evidence','sources']+[x+' reason' for x in names],[i,k,title,t]+nums+[status,w,action,' '.join(notes),' '.join(keys)]+r)))
 links=' · '.join('['+z+'](<'+ref[z]+'>)' if z in ref else z for z in keys)
 for n in notes:
  if n not in fields:fields.append(n)
 a=' · '.join('[Evidence '+n+'](#e'+n+')' for n in notes)
 txt='<a id="p'+k+'"></a>\n\n### '+k+' · '+title+'\n\n**'+t+'** · '+status+' · '+action+'\n\n'+a+'  \n'+links+'\n\n'
 for j,label in enumerate(names):txt+='- **'+label+' '+vals[j]+'** — '+r[j].rstrip('.')+'.\n'
 if int(nums[3])>7:leak='High architectural relevance. Limit this release to the stated model and observable menu.'
 elif nums[3]>4:leak='Moderate coupling. Release the mathematical model independently and reserve the broader application.'
 else:leak='Low coupling. The external statement can stand independently.'
 txt+='\n'+leak+' [Back to matrix](#matrix)\n'
 cards.append(txt)
ledger.write('Matrix.csv',final)
fields=['Scope','Versions']+fields+['Topology']
assert len(set(fields))==len(fields)
def note(f):
 z=read('field/'+f+'.md')
 if f=='Bell':z=z[:z.index('## M16')]+'M16 is treated in the [independent reassessment](#eRigidity).\n\n'+z[z.index('## M17'):]
 z=z.replace('This zero','This zero').replace('public publication law','public report law')
 z=re.sub(r'^## Preliminary (?:scores|priority).*?(?=^## |\Z)','',z,flags=re.M|re.S)
 z=re.sub(r'^## Preliminary .*?(?=^## |\Z)','',z,flags=re.M|re.S)
 z=re.sub(r'\\lim_\{','\\\\lim_{',z)
 z=re.sub(r'^\*\*Scores\*\* N/T/D/P/S/R/W.*','',z,flags=re.M)
 z=re.sub(r'(?m)^([#]+) ',lambda m:'#'*(len(m[1])+2)+' ',z)
 z=z.replace('](../','](@@').replace('](@@../','](../').replace('](@@','](')
 z=re.sub(r'\]\(<?(/Users/[^)\n>]+)>?\)',lambda m:'](<file://'+re.sub(r':(\d+)$',r'#L\1',m[1]).replace(' ','%20')+'>)',z)
 z=re.sub(r'\]\((file://[^)\n]+)\)',lambda m:'](<'+m[1].replace(' ','%20')+'>)',z)
 return '<a id="e'+f+'"></a>\n\n'+z.strip()+'\n\n[Back to ranking](#matrix) · [Publication sequence](#roadmap)\n'
body=read('work/front.md').replace('## 1.','<a id="matrix"></a>\n\n## 1.').replace('regulatory distinction','key distinction')+'\n'+'\n'.join(table)+'\n\n<a id="dossiers"></a>\n\n## 2. Program dossiers and prior-art evidence\n\nEach scorecard links to the detailed mathematics, priority comparison, proof limits and next experiment in the evidence chapters below. The first two chapters cover search boundaries and version control. Related programs share evidence to keep their hypotheses directly comparable. The matrix and scorecards are the final editorial judgments. Any ratings inside specialist notes are first-pass assessments. In particular the independent Rigidity, Cube, CSS and NPT checks supersede earlier assessments of those claims.\n\n'+' · '.join('['+f+'](#e'+f+')' for f in fields)+'\n\n'+'\n'.join(cards)+'\n\n'+'\n\n'.join(note(f) for f in fields)+'\n\n'+read('work/back.md').replace('## 3.','<a id="sleepers"></a>\n\n## 3.').replace('## 4.','<a id="roadmap"></a>\n\n## 4.')
P('Audit.md').write_text(body)
print(len(ids),len(fields),len(body.split()),'unused',set(p.stem for p in P('field').glob('*.md'))-set(fields))
