from proof import *
up=P.home()/'ArkenOS/obelisk-v7-ship/palomar/.work'
dirs=[root.parent/'fundamental-9d56c052/lean/.build',root.parent/'codex-grand-synthesis/lean']+[up/s for s in 'unified/autonomous unified/internal unified/rigidity five-syntheses paired-readout unified otherness whole-corpus c76-encoded c76-exchange c76-register c76-retry encounter encounter/lane4-sign'.split()]
dirs+=sorted(set(p.parent for p in up.rglob('*.olean') if '.lake' not in p.parts and len(p.relative_to(up).parts)<=3)-set(dirs))
(root/'work/importpaths').write_text('\n'.join(map(str,dirs)))
for i in [2,1,3]:
 d=next(root.parent.glob(f'lane{i}-*/lean'))
 for name in re.search(r'MODULES=\(([^)]+)',(d/'verify_lean.sh').read_text())[1].split():
  if i==1 and name.startswith(("Pauli","Hexagon")): continue
  run('Fixed'+str(i),d/(name+'.lean'),270,dirs+[root/'work/lean/Lane1'])
