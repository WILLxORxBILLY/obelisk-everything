"""Assemble the stratified run for the final positive-offset diagonal."""
import sys,struct
from pathlib import Path
if not __debug__:raise SystemExit(2)
root=Path(sys.argv[1])
logs={};parts={}
for line in open(root/'strat.log'):
    i,ok,n,c,t,d,l,w=line.split()
    assert int(i) not in logs and int(ok)==1
    logs[int(i)]=(int(n),int(c),int(t),int(d),int(l),float.fromhex(w))
with open(root/'strat.bin','rb') as f:
    while h:=f.read(8):
        i,n=struct.unpack('<II',h)
        assert i not in parts and n==logs[i][0]
        parts[i]=f.read(n)
        assert len(parts[i])==n
assert set(logs)==set(parts)==set(range(512))
def combine(i,d):
    if d==9:return bytes([9])+parts[i]
    return bytes([d%6])+combine(2*i,d+1)+combine(2*i+1,d+1)
data=combine(0,0)
n,c,t,d,l,w=zip(*logs.values())
assert len(data)==sum(n)+1023
(root/'joined.bin').write_bytes(struct.pack('<II',267467,len(data))+data)
with open(root/'joined.log','w') as f:
    print(267467,667,667,1,len(data),sum(c),sum(t)+1,max(d)+9,sum(l),min(w).hex(),file=f)
