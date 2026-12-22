from pathlib import Path
import json,re,os
m=json.load(open('data/manifest.json'))
rows=json.load(open('data/ledger.json'))['rows'];assert len(rows)==247
assert [r['id'] for r in rows]==[k+str(i).zfill(3) for k,v in m['threads'].items() for i in range(1,v['entries']+1)]
for k,x in m['threads'].items():
 b=Path('chapters/'+k+'.md').read_text()
 ids=set()
 for a,r,z in re.findall(r'\b'+k+r'(\d{3})(?:([–-])'+k+r'?(\d{3}))?',b):
  ids.update(range(int(a),int(z or a)+1))
 missing=set(range(1,x['entries']+1))-ids
 print(k,'user entries',x['entries'],'missing',sorted(missing))
 assert not missing
for f in list(Path('chapters').glob('*.md'))+list(Path('bridges').glob('*.md'))+list(Path('studies').glob('*.md'))+list(Path('.').glob('*.md')):
 bad=[]
 for z in re.findall(r'\]\(([^)\n]+)\)',f.read_text()):
  if '://' in z or z.startswith('#'):continue
  if not (f.parent/z.split('#')[0]).exists():bad.append(z)
 if bad:print(f,'missing links',bad[:8])
