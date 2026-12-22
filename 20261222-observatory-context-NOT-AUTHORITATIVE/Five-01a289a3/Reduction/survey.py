from pathlib import Path
import re,hashlib
rx=re.compile(r'(?i)\b(?:theorem|lemma|def|structure)\s+([\w.]+)')
terms='recover observ joint cancel parity spectral pbh holonomy cycle fibre repair admissible paired witness compress entropy'.split()
with open('survey.tsv','w') as f:
 print('path','sha256','declarations','hits',sep='\t',file=f)
 for tree in ['../../../obelisk-v7','../../../obelisk-v6','../../obelisk-core','../../obelisk-local']:
  n=d=h=0
  for p in sorted(Path(tree).rglob('*.lean')):
   if any(s.startswith('.') and s!='..' or s=='Guardrails' for s in p.parts) or p.is_symlink():continue
   b=p.read_bytes();a=rx.findall(b.decode(errors='replace'));z=[x for x in a if any(t in x.lower() for t in terms)]
   print(p,hashlib.sha256(b).hexdigest(),len(a),' '.join(z),sep='\t',file=f);n+=1;d+=len(a);h+=bool(z)
  print(tree,n,d,h)
