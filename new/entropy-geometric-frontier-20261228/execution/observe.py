"""Independent check on the register, hidden comparison, and terminal tests."""
from runpy import run_path
from pathlib import Path
from fractions import Fraction
from collections import Counter
import sys
if not __debug__:
    raise RuntimeError("Use assertions")
print("Python",sys.version.split()[0])
m=run_path(str(Path(__file__).parent/'ring.py'))
def switch(x):
    return (x & 254) + ((x & 1)<<8) + (x>>8)
def run(label,encode):
    f,v,k=286,8,256
    z=(f,0,0)
    states=[]
    menus=set()
    for _ in range(294*512):
        i,t,u=z
        states.append(z)
        cmd,b=m['choose'](i,t)
        a,c,d=cmd
        d=encode(d)
        menus.add((a,c,d))
        j,r=m['press'](i,u,(a,c,d))
        z=(j,b,r)
    assert z==(f,0,0) and len(set(states))==len(states) and len(menus)==572
    pre=Counter((i,t) for i,t,u in states)
    assert len(pre)==294*256 and set(pre.values())=={2}
    assert all((i,t,u^encode(256))==(j,b,r) for (i,t,u),(j,b,r) in zip(states,states[75264:]))
    answers=Counter()
    words=Counter()
    for i,t,u in states:
        if i>=f:
            y=((i-f).bit_count()+(u>>6).bit_count())%2
            w=m['word'](i,u)
            assert y==w.bit_count()%2
            words[w]+=1
            answers[i,t]+=(-1)**y
    assert len(words)==4096 and set(words.values())=={1}
    assert len(answers)==2048
    cond=Fraction(2*sum(s==0 for s in answers.values()),len(states))
    assert cond==(Fraction(4,147) if encode(256)==256 else 0)
    assert len(set(map(abs,answers.values())))==1
    print(label,"lap shift",encode(256),"U given (record,slot)",cond,
          "r^2",cond+Fraction(36,49))
    # Terminal alternative q with the exception moved from (286,0) to (286,u).
    # Pick one curved word on the other side of the slot's low-bit partition.
    def q(i,r,exc):
        return int(i>=f and (i,r)!=(f,exc))
    w=next(u for i,t,u in states if i==f and t%2)
    base=sum(q(i,u,0) for i,t,u in states)
    alt=sum(q(i,u,w) for i,t,u in states)
    adaptive=sum(q(i,u,0 if t%2 else w) for i,t,u in states)
    print("Fixed yes counts",base,alt,"adaptive",adaptive)
    assert (base,alt,adaptive)==(4095,4095,4096)
    # Verify that a single nonconstant *balanced* bit can carry no
    # information about Y at every one of the 294 visible records.
    both=Counter((i, t%2, (int(i>=269) if i<f else
            ((i-f).bit_count()+(u>>6).bit_count())%2)) for i,t,u in states)
    assert all(both[i,0,y]==both[i,1,y] for i in range(294) for y in range(2))
    print("The slot low bit is independent of (record,answer)")
run("Original",lambda x:x)
run("Exchange coordinates 0 and 8 of the shifts",switch)
print("PASS")
