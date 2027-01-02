from pathlib import Path
import json
from functools import reduce
g=json.loads(Path('../24/delay.txt').read_text().split('graph ')[1])
w=next(l.split()[-1] for l in Path('full159.txt').read_text().splitlines() if l.startswith('witness 21'))
def bits(x):return '['+','.join(str(x>>j&1) for j in range(11))+']'
print("model Trace {\n port ["+','.join(f'p{i}' for i in range(11))+"]\n compare = ["+','.join(map(bits,g))+"]\n}")
print('read zero = '+bits(0))
r=['zero']*11
for k,i in enumerate(ord(c)-48 for c in w):
 v=[r[i],bits(1<<i)]+[r[j] for j in range(11) if g[i]>>j&1]
 r[i]=f'x{k}'
 print('read '+r[i]+' = '+reduce(lambda a,b:f'other({a},{b})',v))
for i,x in enumerate(r):
 print(('refute' if 832>>i&1 else 'prove')+f' force(zero,0,other({x},{bits(1181 if 1181>>i&1 else 0)}),0)')
