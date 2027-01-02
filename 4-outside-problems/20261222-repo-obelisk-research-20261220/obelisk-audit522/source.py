import re,os,sys,csv,hashlib,json,collections
from pathlib import Path
W=Path.cwd().parent;I=W/'obelisk-integrated-20261220';V=W.parent/'obelisk-v7';E=W/'obelisk-results-20261220';K=W/'obelisk-foundations-recheck-20261220'
def read(f):
 with Path(f).open(encoding='utf-8-sig') as h:return list(csv.DictReader(h))
def save(p,rows):
 with open(p,'w',encoding='utf-8-sig',newline='') as f:
  w=csv.DictWriter(f,fieldnames=list(rows[0]));w.writeheader();w.writerows(rows)
lib=read(I/'Library.csv');sel=read(I/'Selections.csv');old=read(I/'register.csv');a=read(I/'Assessment.csv')
decks={'211':sel,'269':lib,'index':old}
def links(items):
 return set(x[k]for x in items for k in ('source','companion')if x[k])
ref={k:links(v) for k,v in decks.items()}
def digest(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
C=W/'obelisk-coverage-20261220'
dirs=[x for x in read(C/'content.csv')if x['root']==str(W)and x['index']==x['matched']=='0']
ar=[x for x in read(C/'Archive.csv')if x['action'].startswith('Needs')]
