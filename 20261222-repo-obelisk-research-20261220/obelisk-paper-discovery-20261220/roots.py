import os,re,sys
from pathlib import Path
h=Path.home()
skip=set('.git .lake .cache Cache Caches node_modules site-packages .Trash .rustup .elan .npm .cargo .pnpm-store .venv venv DerivedData obelisk-paper-discovery-20261220'.split())
bad=[]
with open('roots.txt','w') as f,open('bundlelist.txt','w') as g:
 for base in [h/'Developer',h/'ArkenOS',h/'Desktop',h/'Downloads',h/'Documents',h/'Code',h/'.codex/worktrees',Path('/private/tmp'),Path('/Users/Shared'),h]:
  if not base.is_dir(): continue
  for d,ds,fs in os.walk(base,onerror=lambda err:bad.append(err)):
   if d==str(h):ds[:]=[x for x in ds if x not in ('Developer','ArkenOS','Desktop','Downloads','Documents','Code','Library','.codex')]
   if '.git' in ds+fs or ('HEAD' in fs and 'objects' in ds and 'refs' in ds): print(d,file=f,flush=True)
   ds[:]=[x for x in ds if x not in skip and not x.endswith('.app')]
   for x in fs:
    if re.search('(?i)\\.(?:bundle|pack|gitbundle|bundle.gz)$',x) and re.search(r'(?i)obelisk|oblsk|palomar|canonicle|qntm|frontier|proof',d+'/'+x):print(d+'/'+x,file=g,flush=True)
print('errors',len(bad))
