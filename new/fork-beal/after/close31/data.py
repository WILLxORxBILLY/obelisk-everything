import json
from pathlib import Path
D=json.loads(Path('../rigid30/profiles.json').read_text())
def target(t,b):
    v=0
    for j in range(b):
        v^=int(t&15 in (1,2,4,8,15))
        t>>=4
    return v^((t&t>>1&0x155).bit_count()%2)
def support(d):
    return ''.join((str(target(i,len(d['coupled'])))if m>>h&1 else '.')for i,m in enumerate(d['h'])for h in range(4))
if __name__=='__main__':
    for i,d in enumerate(D):
        if d['test']=='unresolved':print(i,support(d))
