"""Straight-line turn compiler. Local tooth coordinates interleave leaf then spine."""
from functools import reduce
from operator import xor
from itertools import product
from collections import Counter
from pathlib import Path
import os,sys,json
os.chdir(Path(__file__).resolve().parent)
sys.path.insert(0,os.getcwd())
from orbit import row,par,lin,span
fold=lambda xs:reduce(xor,xs,0)
def bits(v):
    while v:
        b=v&-v;yield b.bit_length()-1;v^=b
unit=lambda j:1<<j
mask=lambda js:fold(unit(j)for j in js)
def bank():
    w=json.load(open('words.json'))['words'][0];A=[int(a,16)for a in w['actors']];d=w['d']
    F=[row(a,d)for a in A]
    G=[mask(i for i,a in enumerate(A)if par(a&f))for f in F]
    assert len(A)==527 and span(F)[0]==527 and span(G)[0]==526
    return w,A,F,G,d
def raw(i):
    j,k=divmod(i,2)
    return min(526,2*j+3*k)
def comb(n):
    return [mask(([2*i+1]if j==0 else [2*i]+[2*k+1 for k in (i-1,i+1) if 0<=k<n]))for i in range(n)for j in range(2)]
def B(g,x,y):return par(fold(g[i]for i in bits(x))&y)
def turn(g,a,x):return x^(a*B(g,a,x))
# Each entry is (resident to update, actor index). -1 uses the other resident.
def block(r,offset,word):
    return [(r,2*(offset+j%3)+j//3)for j in word]
def swap(i):return block(0,i,[3,0,4,1,3,0,4,3])
def add(r,i):return block(r,i,[3,5,2,4,1,3,4,5,2,4,1,3,4,5])
def cc():
    U=[(1,-1)]+add(1,2)+[(1,-1)]
    return U+[(0,-1),(0,1)]+U[::-1]
def cycle(r):
    assert r>=2
    U=[(1,0)]+[(1,-i-1)for j,i in add(1,2)]+[(1,0)]
    for t in range(2,r):
        U += [(t,t-1),(t,-(2*((t-2)%2)+1)-1)]
    if r%2:U += [(r-1,-2),(r-1,-4)]
    return U+[(0,r-1),(0,-2)]+U[::-1]
def cycle_run(g,r,x):
    data=[x]+[unit(1+2*(j%2))for j in range(r-1)]
    check=data[1:]
    for t,i in cycle(r):
        if i>=0:assert t==(i+1)%r
        a=data[i] if i>=0 else unit(-1-i)
        data[t]=turn(g,a,data[t])
    assert data[1:]==check
    return data[0]
def gate(n,controls,target):
    assert 3<=n<=261 and len(controls)<=2
    assert len(set(controls+[target]))==len(controls)+1 and all(0<=i<n for i in controls+[target])
    if len(controls)==2:
        slots=[controls[0],next(i for i in range(n+2) if i not in controls+[target,n]),controls[1],target,n]
        op=cc()
    else:
        slots=[controls[0]if controls else n+1,target,n]
        op=add(0,0)
    current=list(range(n+2));route=[]
    for k,a in enumerate(slots):
        for j in range(current.index(a)-1,k-1,-1):
            route+=swap(j)
            current[j],current[j+1]=current[j+1],current[j]
    return route+op+route[::-1]
def encode(n,x):return mask(2*i for i in bits(x|(par(x)<<n)|unit(n+1)))
def act(g,cmd,x,y=2):
    state=[x,y]
    for r,i in cmd:
        a=state[1-r]if i<0 else unit(i)
        state[r]=turn(g,a,state[r])
    return tuple(state)
def cc_trials():
    for x in range(32):
        u=mask(2*i for i in bits(x));v=u^((unit(6)|unit(8))if x&5==5 else 0)
        yield u,v
def main():
    w,A,F,G,d=bank()
    g=comb(263)
    assert len(set(map(raw,range(526))))==526
    assert all(m==mask(i for i in range(526) if G[raw(j)]>>raw(i)&1) for j,m in enumerate(g))
    for x in range(8):
        a=mask(2*i for i in bits(x))
        assert act(g,swap(0),a)==((a&16)|((a&1)<<2)|((a&4)>>2),2)
        assert act(g,add(0,0),a)==(a^(20*(x&1)),2)
    for x,y in cc_trials():assert act(g,cc(),x)==(y,2)
    print('263 teeth, 526 raw actors, 8 swap, 14 add, 34 CCX including',sum(i<0 for r,i in cc()),'cross turns')
    print('CCX',[(r,raw(i)if i>=0 else 'other resident')for r,i in cc()])
    for r in range(2,26):
        assert len(cycle(r))==34+4*(r-2)+4*(r%2)
        for x,y in cc_trials():assert cycle_run(g,r,x)==y
    print('PASS 24 directed cycle lengths 2..25, 768 inputs, all relays restored')
    fail=[]
    for i in range(len(cc())):
        u=cc()[:i]+cc()[i+1:]
        fail.append(sum(act(g,u,x)!=(v,2)for x,v in cc_trials()))
    print('deletion failures /32',fail)
    assert min(fail)>0
    for n in (3,4,5,6,261):
        tot=0;hi=0
        for t in range(n) if n<10 else [0,130,260]:
            for c in ([[]]+[[i]for i in range(n) if i!=t]+[[i,j]for i in range(n)for j in range(i) if t not in (i,j)])if n<10 else [[],[(t+259)%n],[(t+260)%n,(t+259)%n]]:
                seq=gate(n,c,t);hi=max(hi,len(seq))
                for x in range(1<<n)if n<10 else [0,(1<<n)-1,mask(c),mask(c+[t]),unit(130)]:
                    y=x^(unit(t)*all((x>>i)&1 for i in c))
                    assert act(g,seq,encode(n,x))==(encode(n,y),2)
                    tot+=1
        print(n,'data bits',tot,'executions, max sampled turn count',hi)
    PathResult=dict(deletions=fail,cc=cc(),sizes=[[n,len(gate(n,[n-1,n-2],n-3))]for n in (3,8,16,32,64,128,261)])
    src=json.dumps(PathResult,separators=(',',':'))+'\n'
    if '--write'in sys.argv:Path('gate.json').write_text(src)
    assert Path('gate.json').read_text()==src
if __name__=='__main__':main()
