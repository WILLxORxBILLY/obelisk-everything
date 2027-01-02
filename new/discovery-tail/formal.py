from fold import D,P,json
from fractions import Fraction as F
from pathlib import Path
from math import lcm
pi={int(k):F(v) for k,v in json.loads((P/'study.json').read_text())['pi'].items() if F(v)}
roots=list(pi)
norm=lcm(*(p.denominator for p in pi.values()))
def nums(v):return ' '.join(map(str,v))
code=[]
for line in (D/'kernel.out').read_text().splitlines():
    k,a,b=line.split()
    code.extend(['EMSCR'.index(k),roots.index(int(a)) if k in 'ER' else int(a),int(b)])
g=F((P/'final.cost').read_text().split()[0])
f=F(json.loads((D/'law.json').read_text())['8'][0])
s=Path('Formal.in').read_text()
for key,v in dict(CODE=nums(code),PI=nums([int(v*norm) for v in pi.values()]),DEN=norm,NUM=f.numerator,FDEN=f.denominator,GAIN=g.numerator,UNIT=g.denominator).items():
    s=s.replace('@'+key+'@',str(v))
(D/'Tail.lean').write_text(s)
