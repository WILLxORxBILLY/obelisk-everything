import subprocess,shutil,hashlib,csv,re
from pathlib import Path as P
h=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
with open('Typesetting.csv','w') as f:
 w=csv.writer(f);w.writerow(['id','path','input sha256','exit','PDF sha256','verified pages','warnings','log'])
 for i,p in enumerate(sorted(P('../local-paper-packages-2026-12-19').glob('paper-*/main.tex')),10):
  if i in (12,18):continue
  g='M'+str(i);wd=P('typeset')/g;wd.mkdir(exist_ok=True,parents=True)
  for s in [p,*p.parent.glob('*.bib')]:shutil.copyfile(s,wd/s.name)
  with open(wd/'build.log','wb') as out:
   try:exitcode=subprocess.run(['tectonic','--untrusted','--keep-logs','main.tex'],cwd=wd,stdout=out,stderr=subprocess.STDOUT,timeout=95).returncode
   except subprocess.TimeoutExpired:exitcode=124
  q=wd/'main.pdf';logs=(wd/'build.log').read_text(errors='ignore');n=0
  if q.exists() and q.read_bytes().startswith(b'%PDF'):
   try:
    import fitz
    n=len(fitz.open(q))
   except:n='header'
  w.writerow([g,p,h(p),exitcode,h(q) if q.exists() else '',n,logs.count('warning:'),wd/'build.log']);f.flush()
