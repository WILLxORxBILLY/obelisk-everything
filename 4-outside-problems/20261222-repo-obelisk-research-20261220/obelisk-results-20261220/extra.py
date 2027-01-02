"""Build the additional named results and supporting sources from read-only research trees."""
from moretexts import *
from collections import Counter
import json
COLS='collection id title statement evidence scope source line companion'.split()
def read(n,d=','):
 with open(n,encoding='utf-8-sig') as f:return list(csv.DictReader(f,delimiter=d))
def save(n,r):
 with open(n,'w',encoding='utf-8-sig',newline='') as f:
  w=csv.writer(f);w.writerow(COLS);w.writerows(r)
def norm(s):return ' '.join(re.sub(r'[\x00-\x08\x0b\x0c\x0e-\x1f]','[?]',s).split())
rows=[];idx=set()
def add(g,i,t,b,e,s,p,n=1,a=''):
 p=p.resolve()
 assert p.is_file() and (not a or Path(a).is_file()),(p,a)
 assert (g,i) not in idx,(g,i)
 idx.add((g,i))
 rows.append([g,i,norm(t),norm(b),e,norm(s),str(p),n,str(a)])
for l in Path('recovered.txt').read_text().splitlines():
 k,e,t,b,s,p,needle=l.split('|');f=W/p
 n=next((i for i,x in enumerate(f.open(),1) if needle in x),None)
 assert n,(k,needle)
 tag=int(k[1:])
 c={9:'parent_check.py',14:'parent_check.py',15:'population.py',16:'parent_check.py',17:'parent_check.py',18:'lost_check.py',19:'lost_check.py',20:'lost_check.py'}.get(tag)
 a=Path(c).resolve() if c else f.parent/'Probe.lean' if (f.parent/'Probe.lean').is_file() else ''
 add('Recovered results','RX'+k[1:],t,re.sub(r'\bR(?=\d\d\b)','RX',b),e,re.sub(r'\bR(?=\d\d\b)','RX',s),f,n,a)
save('recovered.csv',rows)
def texdata(p):
 return re.sub(r'(?m)(?<!\\)%.*','',p.read_text())
def tex(p,family,prefix,pat,scope):
 t=texdata(p)
 if family=='v7 blueprint' and p.name=='emergence.tex':
  # Missing end delimiter in frozen file. Add no newlines so the source numbers are exact.
  anchor=r'\section{The cone from an operational requirement}'
  assert t.count(anchor)==1
  t=t.replace(anchor,r'\end{theorem}'+anchor)
 for j,m in enumerate(re.finditer(r'\\begin\{('+pat+r')\*?\}(?:\[([^\n]*?)\])?(.*?)\\end\{\1\*?\}',t,re.S),1):
  label=re.search(r'\\label\{([^}]+)\}',m[3])
  title=m[2] or (label[1] if label else p.stem+' '+m[1]+' '+str(j))
  body=re.sub(r'\\(?:label|lean|uses|leanok|leanproof|leanverified|mathlib)\{[^}]*\}|\\leanok\b','',m[3])
  tags=re.findall(r'\\lean\{([^}]+)\}',m[3])
  s=scope+(' Formal references include '+tags[0][:270] if tags else '')
  if p.name=='emergence.tex' and j in (49,50):
   s='The source omits a closing theorem delimiter between these entries. The index separates them at the section break. Interpret the scalar compression condition with the conventions in the formal source. '+s
  add(family,prefix+'-'+str(j),title,body,m[1]+' · '+p.stem,s,p,1+t.count('\n',0,m.start()),p.with_suffix('.pdf') if p.with_suffix('.pdf').exists() else '')
for c in 'content information dynamics games emergence sandwich'.split():
 tex(V/'blueprint/src'/(c+'.tex'),'v7 blueprint','BP-'+c,'theorem|lemma|corollary|proposition','As stated in the frozen blueprint. The collection includes background results and bridges. Read the assumptions and proof in context.')
for p in sorted((A/'papers').glob('*/*.tex')):
 if not p.name.endswith('-isit.tex'):tex(p,'Paper certificates','PC-'+p.parent.name+'-'+p.stem,'certificate|fact|maintheorem','Additional labeled claims and finite certificates in the primary manuscripts. A named certificate can require separate computation.')
for p in sorted((V/'research/v7').glob('*/*.tex'))+list((V/'research/v7/eight-mode-proof/proof').glob('*.tex')):
 if p.parent.name not in ['six-mode-proof','seven-mode-proof','eight-mode-proof','linear-cubic','arbitrary-mode-entropy','proof']:continue
 tex(p,'Clifford notes','CL-'+p.stem,'lemma|theorem|corollary|proposition|maintheorem','Historical calculation. The unrestricted nine-mode entropy certificate is invalidated by X01. Check the quantifiers of this individual statement.')
# Retain the most recent keyed synthesis as the main entry, with earlier labels and source in companion.
G=W/'Reduction-01a28995'
for n,x in enumerate(read(G/'Deductions.tsv','\t'),2):
 k=x['Turn'];p=G/(k[0]+'plus.md')
 add('Eight conversation deductions','RD-'+k,k+' · '+x['Result or correction'][:95],x['Result or correction'],x['Status']+' · prior report',x['Dependence or argument'],G/'Deductions.tsv',n,p if p.exists() else G/'Entry.md')
for n,x in enumerate(read(W/'Grand-Weave-01a28996/ledger.tsv','\t'),2):
 p=W/'Grand-Weave-01a28996/ledger.tsv'
 if not re.search(r'(?i)theorem|sharp|bound|counterexample|proved|proves|proof|conjecture|minimum|exact|fails|stabiliz|optimum|necessary|suffici|impossib|classif|hypothesis',x['delta']):continue
 add('Eight conversation comparisons','GW-'+x['id'],x['id']+' · '+x['axes'],x['delta'],'earlier comparison','The source is a turn summary. Original thread '+x['source']+' at event '+x['ordinal']+'.',p,n,p.parent/'Proof.md')
p=W/'grand-synthesis-1218-d/Turns.tsv'
for n,x in enumerate(read(p,'\t'),2):
 k=x['Turn']
 add('Five conversation deductions','FS-'+k,k+' · '+x['Operation'],x['Claim'],x['Outcome']+' · prior report','Source outcome tag applies to this exchange. See later corrections. Original event range '+x['Range']+'.',p,n,p.parent/'Synthesis.md')
p=W/'whole-3e80-obl/Map.md'
for n,l in enumerate(p.open(),1):
 m=re.match(r'^\| \[(\d+)\]\([^)]+\) \| (.*?) \| (.*?) \| (.*) \|',l)
 if not m:continue
 add('Native study review','OB-'+m[1],m[2],m[4],'finite scope','Programs referenced here include '+re.sub(r'\[([^\]]+)\]\([^)]+\)',r'\1',m[3]),p,n,p.parent/'Proof.md')
p=W/'reground-29199/map.tsv'
for n,l in enumerate(p.open(),1):
 k,t,v,b=l.rstrip().split('\t')
 add('Premise review','PR-'+k,t,b,'interpretation',v+' · Earlier answer number '+k,p,n,p.parent/'Read.md')
# A PDF page is navigated by page number. All other locators are source lines.
books={x['source']:x for x in read('pdfs.csv')}
for n,x in enumerate(read('pages.csv'),1):
 p=x['source'];i=x['page']
 add('PDF passages','PDF-'+str(n),Path(p).stem+' · page '+i,x['excerpt'],'page excerpt',x['terms']+' · Text extraction may misread mathematical notation. Check the original page. '+books[p]['opening'][:110],Path(p),int(i))
save('additional.csv',rows)
print(Counter(r[0] for r in rows),len(rows))
# Reading copy for the six official blueprint chapters.
seq=[x for x in rows if x[0]=='v7 blueprint']
s=['# Obelisk blueprint · 273 statements','','[Research register](index.html) · [Reading edition](Results.md) · [Coverage](Coverage.md)','',
'These are statements from the six frozen v7 blueprint chapters. The blueprint includes elementary lemmas, known results, conditional interpretations and candidate contributions. The original files contain the mathematical context, definitions, named formal references and proof text where supplied. This extraction preserves the source TeX. It strips reference metadata from the body and lists the first formal reference separately. Chapter-specific TeX macros may require the source definitions.','']
from itertools import groupby
for group,items in groupby(seq,key=lambda a:Path(a[6]).stem):
 block=list(items);s+=['## '+group.capitalize()+' · '+str(len(block)),'']
 for g,k,t,b,e,scope,p,n,alt in block:
  tag=scope.partition('Formal references include ')[2]
  s+=['### '+k+' · '+t,'',b,'','[Original '+e.split(' · ')[0]+' · line '+str(n)+']('+Path(p).as_uri()+'#L'+str(n)+')'+(' · `'+tag+'`' if tag else ''),'']
Path('Blueprint.md').write_text('\n'.join(s)+'\n')
