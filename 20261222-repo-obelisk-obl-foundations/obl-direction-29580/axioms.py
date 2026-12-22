from pathlib import Path
import re
p=Path('Probe.lean')
s=p.read_text().split('-- axiom reports')[0]
out=['Obelisk.recovery_iff_constant_on_fibres','Obelisk.Games.Agent.shareOne_unique','ObeliskFundamental.crossing_preserves']
for line in s.splitlines():
 if line.startswith('namespace '):ns=line.split()[1]
 if line.startswith('theorem '):out.append(ns+'.'+line.split()[1])
p.write_text(s+'-- axiom reports\n'+''.join('#print axioms '+k+'\n'for k in out))
