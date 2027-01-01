"""Decode a response record supplied as 8 strings of 512 canonical-relative bits."""
from pathlib import Path
import sys,json,os
file=Path(sys.argv[1]).resolve() if len(sys.argv)>1 else None
sys.path.insert(0,str(Path(__file__).resolve().parent))
from audit import *

def setup():
    data,ctx=construct()
    word=ctx[5]
    diff=[word(i)[0]^word((i+1)%512)[0]for i in range(512)]
    _,solve=span([mask(i for i,x in enumerate(diff)if x>>j&1)for j in range(527)])
    def decode(e):
        if not (isinstance(e,list) and len(e)==8 and all(type(s)==str and len(s)==512 and set(s)<=set('01') for s in e)):
            raise ValueError('Expected JSON array of eight strings, each 512 binary characters')
        z=[list(map(int,r))for r in e]
        b=[fold(z[0][i+j]for j in [0,8,256,264])for i in range(248)]
        u=sum((z[j][0]^z[0][0])*j for j in (1,2,4))
        for i,v in enumerate(b):
            if v!=b[0]:return dict(outcome='inconsistent',timing=[0,i])
        for a in range(1,8):
            for i in range(512):
                if z[a][i]^z[0][i]!=par(a&u):return dict(outcome='inconsistent',address=a,phase=i,expectedDrift=par(a&u))
        k=b[0]+2*u
        rem,m=solve(mask(i for i in range(512) if z[0][i]^((word(i)[0]>>1)&k&1)))
        assert not rem
        for a in range(8):
            for i,x in enumerate(diff):
                assert z[a][i]==par(m&x)^par(k&((word(i)[0]>>1&1)|(a<<1)))
        return dict(outcome='character_extension' if k else 'installed',twist=k,negativeActors=list(bits(m)))
    return diff,word,decode
if __name__=='__main__':
    D,word,decode=setup()
    if file:print(json.dumps(decode(json.loads(file.read_text()))))
    else:
        for k in range(16):
            m=mask(i for i in range(527)if (i+3*k)%13 in [1,2,4,8])
            e=[''.join(str(par(m&x)^par(k&((word(i)[0]>>1&1)|(a<<1))))for i,x in enumerate(D))for a in range(8)]
            ans=decode(e)
            assert ans['twist']==k
            e[7]=e[7][:-1]+str(1^int(e[7][-1]))
            assert decode(e)['phase']==511
        assert decode(['1'+'0'*511]*8)['timing']==[0,1]
        print('PASS 16 full syntheses with 65536 checked responses, 16 address faults and a timing fault')
