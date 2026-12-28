"""Display selected public answers from the local pointer list. Row numbers start at 0."""
import sys,json,csv,hashlib
from pathlib import Path
home=Path.home()/'.codex'
files={f.name:f for x in ['sessions','archived_sessions'] for f in (home/x).rglob('*.jsonl')}
a=list(csv.DictReader(open('answers.tsv'),delimiter='\t'))
for i in sys.argv[2:]:
 row=a[int(i)]
 with files[row['segment']].open('rb') as f:
  for n,l in enumerate(f,1):
   if n==int(row['line']):break
 p=json.loads(l)['payload']
 t='\n'.join(s['text'] for s in p['content'] if s.get('type')=='output_text').strip()
 assert hashlib.sha256(t.encode()).hexdigest()==row['sha256']
 print(i,row['thread'][:8],row['line'],t[:int(sys.argv[1])])
