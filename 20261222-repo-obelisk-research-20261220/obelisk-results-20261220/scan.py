import os,re,sys,hashlib,gzip,json,collections,zipfile
from pathlib import Path
from itertools import chain
S=collections.Counter()
skip=re.compile(r'/(?:\.pixi|vendor|mathlib4?|Mathlib|lib/python\d|dist-packages|site-packages|\.venv[^/]*|\.git|\.codex/memories|node_modules|\.rustup|\.lake|\.npm|\.cache|\.cargo|\.elan|\.local/share/uv|SDKs|\.pnpm|\.uv|build/lib|\.codex/plugins|\.codex/skills)/|/Library/(?:Containers|Developer|Mail|Messages|Safari|Calendars)/|/(?:auth|credentials|secrets|passwords|keychain)[./]',re.I)
def rank(p):
 for i,m in enumerate(['ArkenOS/obelisk-v7-ship/papers/','Developer/obelisk-v7/','Developer/obelisk-frontier/','Developer/obelisk-v6-wt/','ArkenOS/obelisk-v7-ship','Developer/obelisk-v6/','Developer/','ArkenOS/','Documents/Codex','Documents/Archives']):
  if m in p:return i,len(p)
 return 10,len(p)
def load(p,b,need):
 S['read']+=1
 if need and not re.search(rb'obelisk|oblsk|palomar|otherness.{0,20}dualit',b,re.I):return
 h=hashlib.sha256(b).hexdigest()
 print(h,p,sep='\t',file=manifest)
 if h in seen:return
 seen.add(h)
 t=b.decode('utf8','replace')
 if '\0' in t[:800]:return
 if p.endswith('.lean') or re.search(r'(?i)theorem|conjectur|lemma|proposi|hypothes|novel|publish|sharp|lower bound|proof|proved|held.out|counterexample|empirical|experiment|falsif|optimal|corollary|prior art|inequalit|preprint|verdict|open problem|impossib|exactly',t):
  S['keep']+=1
  print(json.dumps([p,h,t],ensure_ascii=False),file=out)
tag=sys.argv[1]
seen=set()
with open(tag+'-hash.tsv','w') as manifest,gzip.open(tag+'-content.gz','wt',compresslevel=1) as out,open(tag+'-miss.tsv','w') as misses:
 for e in ['paths','extras']:
  for p in sorted(set(x.rstrip() for x in open(tag+'.'+e)),key=rank):
   if skip.search(p) or not p.lower().endswith(('.md','.txt','.tex','.org','.lean','.typ','.mdx','.markdown','.rst','.zip','.docx','.ipynb','.rtf')):continue
   try:
    if not os.path.isfile(p):continue
    if p.endswith(('.zip','.docx')):
     if not 'obelisk' in p.lower() and e=='extras':continue
     with zipfile.ZipFile(p) as z:
      for j in z.infolist():
       if (j.filename.endswith(('.md','.tex','.lean','.org','.typ')) or j.filename=='word/document.xml') and not skip.search('/'+j.filename) and j.file_size<=2000000 and '__MACOSX' not in j.filename:
        load(p+'!'+j.filename,z.read(j),False)
     S['zips']+=1
    elif os.stat(p).st_size<=2000000 or p.endswith('WALL.md'):load(p,open(p,'rb').read(),e=='extras')
    else:print('large',p,sep='\t',file=misses)
   except Exception as ex: print(type(ex).__name__,p,sep='\t',file=misses)
print(S)
