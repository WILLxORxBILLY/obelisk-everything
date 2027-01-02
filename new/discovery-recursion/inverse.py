"""Exhibit scalar contradictions to cubic inversion. Each record can be checked by XOR."""
from pathlib import Path
from collections import Counter
from history import dump, native, H
import json,itertools
base=Path('../discovery-uniform')
A=json.loads((base/'encoder/one.json').read_text())['keys']
def bits(i):return [j for j in range(10) if i>>j&1]
M=[[sum(1<<i for i,m in enumerate(t for t in range(64) if t.bit_count()<=d) if m&x==m) for x in range(64)] for d in range(3)]
def put(B,x,tag):
 while x:
    j=x.bit_length()
    if j not in B:B[j]=x,tag;break
    y,h=B[j];x^=y;tag^=h
 return x,tag
def evaluate(B,x):
 v=0
 while x:
    j=x.bit_length()
    if j not in B:break
    y,h=B[j];x^=y;v^=h
 return x,v
def prepare(W):
 p=[(x&-x).bit_length()-1 for x in W]
 L=[i for i in range(10) if i not in p]
 cells=[[] for _ in range(64)]
 for x in A:
    r=x
    for i,h in zip(p,W):
        if x>>i&1:r^=h
    cells[sum((r>>i&1)<<j for j,i in enumerate(L))].append(sum((x>>i&1)<<j for j,i in enumerate(p)))
 B={}
 for x,c in enumerate(cells):
    if len(c)==4:
        i,j,k,l=c;rem,v=put(B,M[1][x],i^j^k^l)
        assert rem or not v
 assert len(B)==7
 t=[evaluate(B,m)[1] for m in M[1]]
 return cells,t
def row(x,h):return sum(M[2][x]<<(22*j) for j in bits(h))
def test(W):
 cells,t=prepare(W)
 B={};src=[];dst=[]
 for i,c in enumerate(cells):
    if len(c)<3:continue
    a,b,d=c[:3]
    for h in range(1,16):
        if all((h&z).bit_count()%2==0 for z in (a^b,a^d,t[i])):
            put(B,row(i,h),1<<len(src));src.append([i,h])
        elif (h&t[i]).bit_count()%2==0:
            dst.append([i,h])
 best=None
 for i,h in dst:
    r,p=evaluate(B,row(i,h))
    if r:continue
    if best==None or p.bit_count()<best[0]:best=p.bit_count(),i,h,p
 assert best
 m,i,h,p=best
 return [i,h,[z for j,z in enumerate(src) if p>>j&1]]
def inverse():
    masks=json.loads((base/'sources/sender.json').read_text())
    def encode(x):
        b=[(x&j).bit_count()%2 for j in masks]
        return sum(v<<j for j,v in enumerate(b[:8]))^((b[8]&b[9])<<7)
    Z=list(map(encode,A))
    B={};M={};D=0
    for m in sorted(range(256),key=int.bit_count):
        r=sum(int(x&m==m)<<i for i,x in enumerate(Z))
        M[m]=r
        if m.bit_count()<=4:put(B,r,1<<m)
    out=[];used=set()
    for j in range(10):
        r,p=evaluate(B,sum((x>>j&1)<<i for i,x in enumerate(A)))
        assert not r
        ids=[u for u in range(256) if p>>u&1];out.append(ids);used.update(ids)
    S=H+'read zero = '+str([0]*len(A))+'\nread m0 = '+str([1]*len(A))+'\n'
    for j in range(8):S+=f'read m{1<<j} = {[(x>>j)&1 for x in Z]}\n'
    def emit(m):
        nonlocal S
        if m.bit_count()<2 or m in seen:return
        I=bits(m);a=sum(1<<j for j in I[:len(I)//2]);b=a^m
        emit(a);emit(b);seen.add(m)
        S+=f'm{m} = change(m{a},m{b})\n'
    seen=set()
    for m in sorted(used):emit(m)
    for i,ids in enumerate(out):
        u=f'm{ids[0]}'
        for j in ids[1:]:u=f'other({u},m{j})'
        S+=f'read t{i} = {[(x>>i)&1 for x in A]}\nx{i} = {u}\nd{i} = other(t{i},x{i})\nprove force(zero,0,d{i},0)\n'
    S+='read target = '+str(A)+'\nprove covers(['+','.join('x'+str(i) for i in range(10))+'],target)\n'
    S+='refute covers(['+','.join('x'+str(i) for i in range(9))+'],target)\n'
    native('Inverse',S)
    print('interpolated',len(seen),'products',sum(len(y)-1 for y in out),'xor')
    dump('inverse.json',dict(inputs=masks,decoder=out))
if __name__=='__main__':
 inverse()
 R=[test(list(map(int,l.split()))) for l in Path('spaces.txt').read_text().splitlines()[:-1]]
 assert len(R)==2432
 print(Counter(len(z[2]) for z in R))
 dump('obstructions.json',R)
