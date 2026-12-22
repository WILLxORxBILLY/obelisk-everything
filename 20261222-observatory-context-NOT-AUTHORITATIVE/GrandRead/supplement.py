"""Supplementary scan of project archives whose internal names were generic."""
from sweep import *
from downloads.primary import get
r=[]
for row in a:
 if row['status']!='archive_no_scope_signal' or not row['path'].startswith('obelisk'):continue
 z=get(row['path'])
 for m in z.infolist():
  if m.is_dir():continue
  b=z.read(m)
  r.append(dict(path=row['path']+'::'+m.filename,size=len(b),h=sha(b),previous=sha(b) in d))
mem=[]
for p in sorted(H.glob('memories-*.zip')):
 z=get(p.name)
 for k in z.namelist():
  if not k.endswith('.json'):continue
  b=z.read(k)
  for t in json.loads(b).get('memory_files',[]):
   if t['path']=='/areas/obelisk.md':mem.append(dict(package=p.name,entry=sha(b),project_note=sha(t['content'])))
P('downloads/secondary.json').write_text(json.dumps(dict(rows=r,project_notes=mem),indent=1))
print(len(r),sum(x['previous']for x in r),len(set(x['h'] for x in r if not x['previous'])),len(mem))
