"""Compile and independently multiply the positive selective pulse programs."""
from group import *
import json
import numpy as np
from verify import gate
from compiler import counts
from collections import Counter
def inv(a):
    if a==0:return [0]*3
    b=next(v for v in A if B(a,v) and eta(a^v,v))
    return [a,b,b,a^b,a^b]
def reverse(w):return [p for a in reversed(w) for p in inv(a)]
def seed(w):return ([0,0]+w+[0,0]+reverse(w))*2
def select(x):
    if x==112:return []
    if B(x,112):return [x^112]
    y=next(y for y in A if B(x,y) and B(y,112))
    return [x^y,y^112]
def program(x):
    w=select(x)
    return w+seed(g)+reverse(w)
def direct(w,start):
    x=start
    for a in w:
        if a: yield a
        elif joint(x):yield 1;yield 7
        x=marker(a,x)
def signs(w):
    # Evaluate every output of the real column circuit at exact integer scale.
    ans=[]
    for x in A:
        m=I
        exponent=0
        for a in direct(w,x):
            m=R[a]@m
            exponent+=1
            if exponent>=2 and not (m%2).any():m=m//2;exponent-=2
            assert abs(m).max()<=16 and exponent<10
        assert not exponent and np.array_equal(m,m[0,0]*I) and abs(m[0,0])==1
        if m[0,0]<0:ans.append(x)
    return ans
def test():
    assert signs(seed(g))==[112]
    for i in range(len(g)):
        v=signs(seed(g[:i]+g[i+1:]))
        assert v!=[112]
        print('helper deletion',i,'phase weight',len(v))
    w=seed(g)
    assert all(tags(w,u)==u for u in CTRL)
    # Explicit 61,440 signed reference paths, no assumption that signs disappear.
    for x in A:
        p=list(direct(w,x))
        for s in range(512):
            t=s
            for a in p:t=P(a,t)
            assert t==s
    lib={}
    for x in A:
        q=select(x)
        assert path(q,x)[0]==112
        for a in q:
            assert all(tags([a]+inv(a),v)==v for v in CTRL)
            assert np.array_equal(R[inv(a)[4]]@R[inv(a)[3]]@R[inv(a)[2]]@R[inv(a)[1]]@R[a]@R[a],8*I)
        lib[x]=program(x)
    print('selective sign',w)
    print('all returned; positive catalogue lengths',Counter(map(len,lib.values())))
    print('seed ordinary gates',sum((counts(circuits[str(a)]) for a in w if a),Counter()),'K count',w.count(0))
    print('sum all lengths',sum(map(len,lib.values())))
    if len(sys.argv)>2:
        Path(sys.argv[2]).write_text(json.dumps(lib,sort_keys=True,separators=(',',':'))+'\n')
if __name__=='__main__':
    circuits=json.loads(Path(sys.argv[1]).read_text())
    I=np.eye(16,dtype=np.int64)
    R={}
    for a in A:
        u=I
        for op in circuits[str(a)]['data']:u=gate(op)@u
        R[a]=u
    test()
