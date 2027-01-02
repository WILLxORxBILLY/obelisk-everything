"""Use only small witness sets. Lean rediscovers the covering words and legal exits."""
from pathlib import Path
import os,ast
D=Path(os.environ['OUT'])
frames={int(a[0]):list(map(int,a[3:13])) for a in map(str.split,Path('../discovery-seven/evidence/plan.txt').read_text().splitlines())}
g={}
for line in Path('evidence/cores.log').read_text().splitlines():
    i=int(line.split()[0])
    p=list(ast.literal_eval(line.split('minimal ')[1].split(' common')[0]))
    if p not in g.setdefault(i,[]):g[i].append(p)
a=[(frames[i],p) for i,p in g.items()]
(D/'Exclusion.lean').write_text(Path('../discovery-joint/evidence/Joint.lean').read_text()+'\n'+Path('Exclusion.in').read_text().replace('@EXCLUDED@',str(a)))
