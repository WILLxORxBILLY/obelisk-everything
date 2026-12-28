from pathlib import Path
import re,csv,hashlib,os,collections
W=Path.cwd().parent;D=W.parent;V=D/'obelisk-v7';H=Path.home();A=H/'ArkenOS/obelisk-v7-ship'
roots=[V,W,A/'palomar',D/'obelisk-v6',D/'obelisk-frontier',D/'obelisk-target',D/'obelisk-v4',D/'obelisk-v7-wt',H/'ArkenOS/qntm-oblsk/obelisk',H/'.codex/worktrees',H/'.codex/visualizations',H/'open-probs']
skip=re.compile(r'/([.]git|[.]lake|node_modules|site-packages|[.]venv.*|target|vendor|references|literature|arxiv[^/]*|refs|third.party|raw|source_material|[.]cargo|[.]rustup|paper_src|paper-source|eprint_unpacked|papers/\d{4}\.|orig|pdfcache|downloads|Mathlib|\.cache|\.local|\.npm|\.elan|\.codex/skills|deps|cached_papers|.*venv|local-paper-packages-2026-12-19|sources/arxiv[^/]*)/',re.I)
def scan():
 for root in roots:
  for d,ds,fs in os.walk(root):
   ds[:]=[n for n in ds if not skip.search(d+'/'+n+'/')]
   for name in fs:
    if name.lower().endswith(('.pdf','.tex','.typ')) and re.search(r'obelisk|palomar|qntm-oblsk|open-probs|/obl-',d+'/'+name,re.I):yield Path(d)/name
def digest(b):return hashlib.sha256(b).hexdigest()
if __name__=='__main__':
 seen=set()
 with open('typeset.tsv','w') as out:
  for f in scan():
   if not f.is_file() or f.stat().st_size>60000000:continue
   b=f.read_bytes();h=digest(b)
   if h in seen:continue
   seen.add(h)
   print(f.suffix,len(b),h,f,sep='\t',file=out)
