from pathlib import Path
import csv,collections,hashlib,os,re,json,sys
from threads import *
csv.field_size_limit(10000000)
W=Path.cwd().parent
B=W/'obelisk-results-20261220';F=W/'obelisk-final-20261220';P=W/'obelisk-paper-discovery-20261220'
def read(p):
 with open(p,encoding='utf-8-sig',newline='') as f:return list(csv.DictReader(f))
R=read(B/'register.csv');A=read(F/'Matrix.csv');L=read(F/'Library.csv');S=read(F/'Selections.csv')
V=W/'frontier-second-pass-20261220';C=W/'frontier-closure-20261220';B3=W/'b03a-frontier-20261220';J=W/'frontier-audit-20261220'
def expand(p):
 return dict(W=W,F=F,C=C,V=V,B=B3)[p[0]]/p[2:]
def line(p,s):
 if not s:return 1
 return next((i for i,l in enumerate(p.open(),1) if s in l),0)
N=sorted([x.split('|') for x in Path('additions.txt').read_text().splitlines()],key=lambda r:('NXH'.index(r[0][0]),r[0]))
def save(p,rows):
 with open(p,'w',encoding='utf-8-sig',newline='') as s:
  w=csv.DictWriter(s,fieldnames=list(rows[0]));w.writeheader();w.writerows(rows)
studies=read(V/'Sessions62.csv')
selected=read(B/'historical-candidates.csv')
def source_set():
 ss={Path(x[k]) for x in R+L for k in ['source','companion'] if x[k] and not x[k].startswith('http')}
 ss.update([root,main,*[Path(x['study']) for x in studies],F/'Report.md',V/'Audit.md',P/'Catalogue.md',F/'Matrix.csv',F/'Library.csv',F/'Selections.csv',F/'Evidence.md',B/'register.csv',C/'Audit.md',J/'Matrix.csv',V/'Matrix.csv',J/'Audit.md',V/'Proofs.csv',C/'Proofs.csv',C/'PacketReceipt.csv',V/'Branch.csv',V/'Sessions62.csv',B/'historical-candidates.csv',F/'checks.log',F/'Quantum.md',F/'Return.md',F/'Lifts.md',F/'Memory.md'])
 ss.update(expand(x[i]) for x in N for i in (6,8))
 for p in [V/'Proofs.csv',C/'Proofs.csv']:
  ss.update(Path(x['source']) for x in read(p) if Path(x['source']).is_file())
 ss.update(phone.glob('*.pdf'))
 return ss
phone=W/'obelisk-ios-20261220/output/pdf'
