"""A common prefix turns a certified collision into one on every seed."""
from six import examples, fired, run, D
from collections import deque
from pathlib import Path

def find():
    menu='ABCDEGH'
    q=deque([(tuple(D),'')])
    seen=set()
    table=[(i,u,v) for i,T,u,v in examples()]
    def reports(w,x):
        hits=''
        for a in w:
            j=ord(a)-65
            if x>>j&1:
                hits+=a
                x^=D[j]
        return hits
    while q:
        sig,p=q.popleft()
        if sig in seen:continue
        seen.add(sig)
        for i,u,v in table:
            if all(reports(u,x)==reports(v,x) for x in sig):
                return i,p,p+u,p+v
        for a in menu:
            j=ord(a)-65
            q.append((tuple(x^D[j]*(x>>j&1) for x in sig),p+a))
i,p,u,v=find()
print('bank of all eight named seeds',i,'prefix',p,'words',u,v)
for j in range(8):
    x=fired(u,1<<j)
    y=fired(v,1<<j)
    assert x==y
    print(chr(65+j),x[0])
for f in range(256):
    par=lambda x:(x&f).bit_count()%2
    assert run(u,f)^run(v,f)==15*par(48)^48*par(15)
print('exact nonzero wedge on all columns')
def code(w):return '['+','.join(str(ord(a)-65) for a in w)+']'
path=Path('SeedBank.lean')
s='''import Six
namespace Six
theorem seed_failure : twin rows '''+code(u)+' '+code(v)+''' 1 = true := by
  set_option maxRecDepth 8192 in
    set_option maxHeartbeats 4000000 in
      decide
#print axioms seed_failure
end Six
'''
import sys
if '--write' in sys.argv:path.write_text(s)
assert path.read_text()==s
