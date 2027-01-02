from pathlib import Path
import re,hashlib,csv,os,json
from collections import Counter
import concurrent.futures as cf
# Reuse the path definitions of the first scan, without importing its analyzer.
ns={'__file__':str(Path('manuscripts/scan.py').resolve())}
s=Path('manuscripts/scan.py').read_text()
exec(s[:s.index('def enumerate_files():')]+s[s.index('def enumerate_files():'):s.index("logging.getLogger('pypdf')")],ns)
ns.update(scanned=Counter(),errors=[])
g=ns['enumerate_files']()
binary=ns['BINARY']
tag=re.compile(rb'(?i)\bobelisk\b|\boblsk\b|palomar|hexagon confinement|fermionic.{0,10}entropy|controlling.{0,10}carrier|wyner.{0,35}parity|damped reflections|dualities emerge|reciprocal binary|harmonic.{0,12}response|Clifford.{0,22}Harper|twisted.{0,16}gauging|Pauli.{0,20}quadrics|shot.?noise.*?fold' .replace(b'.*?',b'.{0,36}'))
paper=re.compile(rb'(?im)^(?:\\documentclass|\\title\s*\{|\s{0,5}#*\s{0,3}(?:\*\*)?(?:abstract|theorem|corollary|conjecture|main results?|proposition|proofs?|hypothes(?:is|es)|manuscript|preprint|lemma|appendix|introduction|references|open problems?|results? and methods)\b|<title>)')
filetag=re.compile(r'(?i)manuscript|publication|preprint|paper|monograph|dissertation|draft|article|proof|theorem|research|publishable|synthesis|axiom')
skip=re.compile('(?i)credentials|keychain|/auth/|/password|/private.key|/ssh/|secret|api.key|tokens?\\.')
def inspect(entry):
 p,size=entry;name=str(p);err=''
 if skip.search(name):return ('skip',None)
 pathhit=re.search(r'(?i)obelisk|oblsk|palomar',name)
 ext=p.suffix.lower()
 if ext in binary and not (pathhit or ns['CONTEXT'].search(p.name) or filetag.search(p.name)):return 'binary name only',None
 try:
  with p.open('rb') as f:b=f.read(98304)
 except OSError:return 'read error',None
 hit=bool(tag.search(b))
 if ext in binary:return ('binary header', [name,size,ext,0,'path' if pathhit else 'bytes'] if (pathhit or hit) and not re.search('(?i)/papers/\\d|/arxiv/|/reference[s]?/|/lit/|/literature/|/zotero/storage',name) else None)
 if not (pathhit or hit):return 'no project match',None
 if b'\0' in b[:1500]:return 'nontext',None
 score=len(paper.findall(b))
 if score or filetag.search(p.name) or ext in ['.tex','.typ','.qmd']:return ('screened', [name,size,ext,score,'path' if pathhit else 'bytes'])
 return 'no writing marker',None
count=Counter()
with open('direct-index.csv','w') as f,cf.ThreadPoolExecutor(max_workers=6) as ex:
 w=csv.writer(f);w.writerow(['source','size','ext','markers','signal'])
 import itertools
 while True:
  items=list(itertools.islice(g,1800))
  if not items:break
  for kind,r in ex.map(inspect,items):
   count[kind]+=1
   if r:w.writerow(r)
  f.flush()
  if sum(count.values())%36000==0:print(sum(count.values()),flush=True)
print(count)
Path('direct-counts.json').write_text(json.dumps({'total':sum(count.values()),'decisions':count,'directories':ns['scanned']['directories'],'traversal_errors':len(ns['errors'])},indent=2))
