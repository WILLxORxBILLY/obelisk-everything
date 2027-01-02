import re,itertools
src=open('/home/user/obelisk-everything/framework-20261223/checks/StillScan.py',encoding='utf8').read(); exec("import numpy as np, itertools, collections\n"+src[src.index("W=[(1,0)"):src.index("def groups")])
s0={(0,0,0),(0,0,1),(0,-1,5),(-1,-1,3),(-1,-1,4),(-1,0,2)}
rot=lambda s:{(x-y,x,(i+1)%6) for x,y,i in s}; mir=lambda s:{(y,x,(2-i)%6) for x,y,i in s}
assert all(rot({(*W[i],i)})=={(*W[(i+1)%6],(i+1)%6)} and mir({(*W[i],i)})=={(*W[(2-i)%6],(2-i)%6)} for i in range(6))
for o in itertools.permutations((0,1,2)):
    n=0; ex=[]
    for m in (0,1):
        s=mir(s0) if m else s0
        for r in range(6):
            k=sum((lambda z:go(links(z,o))==z)({(x+a,y+b,i) for x,y,i in s}) for a in (0,1) for b in (0,1)); n+=k; ex.append(k); s=rot(s)
    print(o,'images of the body that stand still, of 12 at 4 kinds of place each:',ex)
