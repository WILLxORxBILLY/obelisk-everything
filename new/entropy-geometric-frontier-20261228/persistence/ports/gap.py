"""Check the local edits proving sharpness, without instantiating bulky global memory."""
from collections import Counter
import sys
if not __debug__:
    raise RuntimeError("Use assertions")
print("Python",sys.version.split()[0])

def check(m):
    # Name zero denotes the common silent command p.
    original=list(range(m))*m
    minus=original[1:]
    # Retain positive names, and use m+1 copies of zero with successive
    # gaps m-1 except for two gaps m.
    names=iter([a for a in original if a])
    plus=[]
    for t in range(m+1):
        plus.append(0)
        plus.extend(next(names) for _ in range(m-2+int(t<2)))
    assert all([x for x in seq if x]==[x for x in original if x] for seq in (plus,minus))
    assert Counter(plus+minus)==Counter(original*2)
    assert len(plus)==m*m+1 and len(minus)==m*m-1
    def gap(seq):
        last={}
        g=len(seq)
        for i,a in enumerate(seq+seq):
            if a in last:g=min(g,i-last[a])
            last[a]=i
        assert set(last)==set(range(m))
        return g
    assert [gap(seq) for seq in (original,minus,plus)]==[m,m-1,m-1]
    if m==572:
        print("Local lengths",len(original),len(minus),len(plus))
        print("Shortest repeat gaps",gap(original),gap(minus),gap(plus))
        print("Whole return",294*512*m*m,"normal flat",512*m*m,"signed word",m*m)
for m in list(range(2,100))+[572]:
    check(m)
print("PASS")
