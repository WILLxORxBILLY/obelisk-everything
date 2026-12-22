import json,sys,re,html
from pathlib import Path as P
tag=sys.argv[1] if len(sys.argv)>1 else 'pre'
A=json.load(open(tag+'.json'));H=json.load(open('hermes.json'));L=json.load(open('letta.json'))
data=[];ledger=['# Reading ledger','', 'Each entry links to the reader report. Counts include inherited positions. Each report gives its own limits. The closing refresh is separate from reader coverage.','', '|ID|History|Positions|Withheld|Reader scope|','|---|---|---:|---:|---|']
def add(i,title,group,text,code=None):
 data.append(dict(id=str(i),title=title,group=group,text=text,code=code or {}))
for key,title in [('Grand','The Observatory'),('Foundations','From a distinction to an act'),('Science','Proof and experiment'),('Machine','Language and continuation'),('Return','When prior readings disappear'),('Updates','What changed during the reading'),('Evidence','Verification and coverage')]:
 p=P(key+'.md')
 if p.exists():add(key,title,'Grand Plan',p.read_text())
for i in list(range(1,151))+['L'+str(k)for k in range(279,288)]+['H'+str(k)for k in range(1,5)]:
 p=P(f'notes/{i}.md');s=p.read_text().strip()
 prior=None;group='Codex'
 if isinstance(i,int):
  r=A['rows'][i-1];src=r['id'];title=r['title'];n=r['local']+r['inherited'];w=r['masked'];prior=json.load(open('../ActiveObservatory/scope.json'))['rows'][i-1]['prior']
  loc=f"[Codex session](codex://threads/{src}) · {r['local']} local positions · {r['inherited']} inherited · {w} withheld"
 else:
  group='Hermes' if i[0]=='H' else 'Letta'
  src=H[int(i[1:])-1]['id'] if group=='Hermes' else L[int(i[1:])]['file']
  title=s.splitlines()[0].lstrip('# ').removeprefix(i).strip(' ·–—-')
  if len(title)>115:title=title[:111]+'…'
  a=P('src/'+i).read_text();a+=P(f'{tag}-{i}').read_text() if P(f'{tag}-{i}').exists() else '';w=a.count('[withheld]');n=len(re.findall(r'(?m)^\d+ '+i+r'\.\d+ ',a))
  loc=f'{group} · {n} exported positions · {w} withheld · '+src.split('/')[-2] if group=='Letta' else group+' · '+src
 code={};links=[f'[Reader note]({p})',f'[Local text](src/{i})']
 for label,path in [('Timeline',f'traces/{i}.obl'),('Finite illustration',f'cases/{i}.obl'),('Previous study',f'../Pass62/studies/{prior}.obl'),('Loss test',f'return/{prior}.obl'),('Compiled decoder',f'compiled/{prior}.obl')]:
  if P(path).exists():
   links.append(f'[{label}]({path})');code[label]=P(path).read_text()
 if prior:loc+=' · Prior study '+str(prior)
 if P(f'{tag}-{i}').exists():links.append(f'[Closing additions]({tag}-{i})')
 scope=s.splitlines()[-1].replace('|','/').replace('**','')
 ledger.append(f'|[{i}]({p})|{title.replace("|","/")}|{n}|{w}|{scope}|')
 add(i,str(i)+' · '+title,group,loc+'\n\n'+s+'\n\n'+' · '.join(links),code)
P('Ledger.md').write_text('\n'.join(ledger))
P('index.html').write_text(P('page.html').read_text().replace('BOOKDATA',json.dumps(data,ensure_ascii=False).replace('<',r'\u003c')))
print(len(data))
