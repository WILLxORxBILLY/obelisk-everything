import csv,hashlib,subprocess,itertools,json,os
from pathlib import Path
os.chdir(Path(__file__).resolve().parent)
rows=list(csv.DictReader(open('../obl-final-20261220/ranges.tsv'),delimiter='\t'))
def check(r):
 p=Path(r['path']);h=hashlib.sha256()
 if not p.is_file():return 'missing'
 proc=subprocess.Popen(['zstd','-qdc',p],stdout=subprocess.PIPE) if p.suffix=='.zst' else None
 with (proc.stdout if proc else p.open('rb')) as stream:
  for b in itertools.islice(stream,int(r['length'])):h.update(b)
 if proc:proc.wait()
 return 'match' if h.hexdigest()==r['prefix'] else 'mismatch'
for r in rows:r['status']=check(r)
with open('ranges.tsv','w') as f:
 w=csv.DictWriter(f,fieldnames=list(rows[0]),delimiter='\t');w.writeheader();w.writerows(rows)
print(len({r['thread'] for r in rows}),len(rows),sum(int(r['length']) for r in rows if r['status']=='match'),[r['slot'] for r in rows if r['status']!='match'])
