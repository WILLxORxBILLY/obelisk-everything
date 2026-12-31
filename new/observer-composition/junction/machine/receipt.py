"""Rebuild the 42 native inputs and after-images independently of the historical executable."""
from native import *
from functools import reduce
from operator import and_
x=json.loads((HERE/'native.json').read_text())
R=initial(x['mode'],*x['input'])
w=schedule('edge')
assert x['input']==[69353063684157,0,1] and len(x['blocks'])==(len(w)+7499)//7500
for i,(s,n,k,sha,result) in enumerate(x['blocks']):
    assert s==7500*i
    z=w[s:s+7500]
    src,ix,t=source(z,R)
    assert t==n and k==len(ix) and sha==hashlib.sha256(src).hexdigest()
    for op in z:
        if all(R[j]==2 for j in op[1:]):
            q=target(op[0]);R[q]=3-R[q]
    assert hashlib.sha256(R).hexdigest()==result
assert sum((r-1)<<i for i,r in enumerate(R) if r==2)==int(x['output'])==1+(4<<56)+(1<<62)
print('Every streamed file and reached rail boundary matched. Decoded actor 4, parent 1, status 1. All other slots clean.')
