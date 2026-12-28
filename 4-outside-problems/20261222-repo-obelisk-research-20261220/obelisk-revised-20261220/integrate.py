import csv,json,re,collections,os
from pathlib import Path as P
def get(n):return json.loads(P('tmp/'+n+'.json').read_text())
def put(n,a):P('tmp/'+n+'.json').write_text(json.dumps(a,ensure_ascii=False))
R=list(csv.DictReader(open('../obelisk-audit522/register.csv',encoding='utf-8-sig')))
def section(k):return [x for x in R if x['section']==k]
L=get('Leads')
for a,b in zip(L,section('New results')):
 assert a['title']==b['title'];a['id']=b['id'];a['statement']=b['statement'];a['scope']=b['scope'];a['evidence']=b['evidence']
put('Leads',L)
F=get('Folders')
for a,b in zip(F,section('Folders')):
 assert a['folder']==b['tags'] and a['id']==b['id']
 a.update(title=b['title'],scope=b['evidence']+'. '+b['decision'])
put('Folders',F)
M=get('Matrix')
put('Matrix',json.loads(json.dumps(M).replace('Proof companion, Gate costs.','Foundations, pages 21–26.')))
def clean(t):
 t=re.sub(r'/Users/\S+','source file',' '.join(t.split()))
 return ("’" if t.startswith('=') else '')+t
def table(n,heads,widths,rows,h):return [n,heads,widths,[[clean(x) if type(x)==str else x for x in r] for r in rows],h]
axes=['Novelty','Hardness','Domain','Obelisk','Scoop','Supersession','Wait']
data=[table('Ranking',['Rank','Code','Program']+axes+['Wave','Proof status','Verdict','Action and venue'],[68,82,395,96,100,95,95,95,140,80,100,160,186,425],[[int(x['rank']),x['code'],x['title'],*[int(x[k]) for k in axes],x['wave'] if x['wave'] in ['1','2','3'] else 'Archive',x['readiness'],x['verdict'],x['action']]for x in M],76),
table('Reasons',['Code','Dimension','Score','Basis for score'],[86,142,82,625],[[x['code'],k,int(x[k]),x[k+' reason']]for x in M for k in axes],84),
table('Guide',['Field','Interpretation'],[220,580],[[a,b] for a,b in [('Ranking','64 editorial judgments in publication order. The original programs are 01–16. See the PDF for statements, bibliography and proofs.'),('Scores','Novelty, difficulty, external importance and architectural importance rise from 1 to 10. Higher scoop and supersession scores mean greater danger.'),('Wait','−5 favors an immediate release. 0 is a packaging choice. +5 favors a research sprint before release.'),('Wave','1 = priority release, 2 = strengthen or combine, 3 = architectural synthesis. Archive = keep as supporting evidence.'),('Sources','39,923 overlapping records as captured on December 20. Search by section, identifier and title. Index numbers are for lookup only. Earlier ranking is historical.'),('Review scope','A folder screen checks coverage. A source match verifies provenance. Neither proves a theorem. See Archive for individual judgments and the PDF for proof scope.'),('Identifiers','F01–F08 are programs. F001–F415 identify folders. U1–U6 and J01–J17 integrate the companion session. The same object can appear under several headings.')]],72),
table('Findings',['ID','Title','Evidence','Statement','Scope and argument','Route'],[75,255,140,420,545,295],[[a['id'],a['title'],a['evidence'],a['statement'],a['scope'],a['decision']] for a in L],240),
table('Archive',['ID','Title','Verdict','Review','Route','Comparison'],[94,260,150,535,145,490],[[x[k] for k in ['id','title','evidence','scope','decision','details']]for x in section('Archive audit')],230),
table('Folders',['ID','Folder','Topic','Evidence','Scope','Decision'],[85,262,295,178,325,375],[[x[k]for k in ['id','tags','title','evidence','scope','decision']] for x in section('Folders')],109),
table('Sources',['Row','Section','ID','Collection','Title or index entry'],[84,165,245,225,580],[[i,x['section'],x['id'],x['collection'],x['title']] for i,x in enumerate(R,1)],58)]
for n,hh,ww,rr,h in data:print(n,len(rr),[max(len(str(x)) for x in y) for y in zip(*rr)])
put('book',data)
