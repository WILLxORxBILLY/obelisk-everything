import os,re,sys,collections
from pathlib import Path
omit=set('.git .lake node_modules __pycache__ .venv site-packages DerivedData .cargo .rustup .elan .npm .cache .pnpm-store venv .Trash Caches Cache .timemachine obelisk-results-20261220'.split())
def match(p):return re.search(r'obelisk|oblsk|[/_-]obl[-_/]|/ob[-_]|palomar|theorem|parity.switch|otherness|ndot|proof[-_ ]|/lean-push|/seam-bridge|/quantum-|/researchpass|/open-probs',p,re.I)
prefix=sys.argv[1]
with open(prefix+'.paths','w') as out,open(prefix+'.errors','w') as err,open(prefix+'.sessions','w') as sess,open(prefix+'.extras','w') as extra:
 for root in sys.argv[2:]:
  for d,ds,fs in os.walk(root,onerror=lambda e:print(e,file=err)):
   ds[:]=[s for s in ds if s not in omit and not s.endswith('.app')]
   m=match(d)
   for f in fs:
    p=d+'/'+f
    if f.endswith(('.jsonl','.jsonl.zst','.jsonl.gz')) and ('session' in d.lower() or '.claude' in d or 'rollout-' in f):print(p,file=sess)
    if f.lower().endswith(('.md','.tex','.lean','.rst','.org','.txt','.pdf','.html','.docx','.zip','.tar','.tgz','.bundle','.gz','.zst','.7z','.nb','.ipynb','.tsv','.csv','.json','.rtf','.typ','.mmd','.mdx','.markdown','.pages','.py','.cpp','.rs')):
     if m or match(f): print(p,file=out)
     elif prefix!='ext' and f.lower().endswith(('.md','.tex','.lean','.rst','.org','.txt','.typ','.mdx','.markdown','.rtf','.ipynb','.docx')):print(p,file=extra)
