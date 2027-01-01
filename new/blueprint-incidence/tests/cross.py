"""Reconstruct observation equality and check the literal bit protocol."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'compiler'))
from path import *
def record(masks,u):
    s=0;r=[]
    for x,i in zip(masks,u):
        r.append((readouts[i]^(one*s))&x)
        s^=words[i]['q']
    return r,s
def check(exe):
    def rust(*args,data=None):return sp.check_output([exe,*args],input=data)
    assert list(map(int,rust('--traces').splitlines()))==readouts
    t=relations();assert rust('--relations')==t
    print('Independent Rust hit and inversion recurrence matched 44 raw readings')
    print('All 131072 collision relations matched SHA-256',digest(t))
    reps=sorted({i:t.index(i) for i in t}.values())
    cases=['','1','\n'.strip(),'00','100','10'+'1'*16,'10'+'1'*18,'10'+'x'*17]
    n=coll=0
    for m in range(5):
        for masks in product(reps,repeat=m):
            cases.append(wire(masks))
            blocks=partition([t[x] for x in masks])
            for h in product([0,1],repeat=m):
                test=all(len({h[i] for i in b})==1 for b in blocks)
                sep=separate(masks,h);n+=1
                if sep is None:assert test
                else:
                    assert not test
                    l,r=zip(*sep)
                    assert record(masks,l)==record(masks,r)
                    assert X((words[a]['q']^words[b]['q'])*z for (a,b),z in zip(sep,h))==1
                    coll+=1
                if m<=3:
                    answers=decode(masks,*record(masks,[0]*m),h)
                    assert 0 in answers and (not test or answers=={0})
    print(n,'parity requests',coll,'fail with concrete equal-record witnesses')
    for m in [8,31,64,233,1024]:
        for masks in [[0]*m,[106]*m,[(7*i+1)*2347&span for i in range(m)]]:
            cases.append(wire(masks))
            n,c=prices(partition([t[j] for j in masks]))
            print(m,'first mask',masks[0],'N bits',(n-1).bit_length(),'C bits',(c-1).bit_length())
    data=''.join(s+'\n' for s in cases).encode()
    result=rust(data=data)
    assert result==''.join(transduce(s)+'\n' for s in cases).encode()
    print(len(cases),'packets incl malformed inputs, output bytes',len(result),'SHA-256',digest(result))
if __name__=='__main__':check(sys.argv[1])
