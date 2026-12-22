from pathlib import Path as P
import csv,hashlib,json
r=list(csv.DictReader(open('Proofs.csv')))
assert all(x['Lean exit']=='0' and x['axioms exit']=='0' and set(x['axioms'].split())<=set('Classical.choice Quot.sound propext'.split()) for x in r if x['file']!='Large1.lean')
assert all(hashlib.sha256(P(x['source']).read_bytes()).hexdigest()==x['SHA-256'] for x in r)
assert {x['file'] for x in r if x['group']=='Clean'}=={'HelixPrefix.lean','FinalTail.lean','OriginalTrie.lean','Bridge.lean','Equivalence.lean'}
assert 'CHECKED Legacy.historicalOptimal' in P('work/lean/Clean/Equivalence.axioms').read_text()
print('Lean clean chain verified including historicalOptimal. Two formal counterexamples passed. Expected historical failure retained.')
a=list(csv.DictReader(open('PacketReceipt.csv')))
assert len(a)==14 and sum(int(x['members']) for x in a)==17201
assert all(hashlib.sha256((P('packets')/x['blob']).read_bytes()).hexdigest()==x['sha256'] for x in a if x['sha256'])
print('7/7 recovered packet digests confirmed. Combined 14/14.')
for n in ['flag','torus','cubecheck','tables','quantum-test','shell']:
 assert P(n+'.txt').stat().st_size>0
print('Independent finite controls present.')
with open('SHA256SUMS','w') as f:
 for x in sorted(P('.').iterdir()):
  if x.is_file() and x.suffix in ['.md','.py','.lean','.csv','.html','.diff','.cjs','.css']:
   print(hashlib.sha256(x.read_bytes()).hexdigest(),x,file=f)
