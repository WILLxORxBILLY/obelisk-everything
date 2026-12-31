"""Interpreter adapter, single-program replay, explicit post-read fault injection."""
from acquire import *
from source.model import cube,rows,table
from pathlib import Path
from collections import defaultdict
import subprocess,tempfile,os,json,hashlib,sys
def word(V):return '['+','.join(map(str,V))+']'
def add(V):
    if not V:return 'nil'
    if len(V)==1:return V[0]
    k=len(V)//2
    return 'other('+add(V[:k])+','+add(V[k:])+')'
def run(S):
    src=('\n'.join(S)+'\n').encode()
    with tempfile.TemporaryDirectory() as tmp:
        file=Path(tmp)/'Live.obl';file.write_bytes(src)
        p=subprocess.run([os.environ['B'],'run',file],capture_output=True,timeout=240)
        if p.returncode:raise RuntimeError((p.stderr[:370],p.stdout[:270]))
        data=json.loads(p.stdout)['payload']
        assert data['input']['source_sha256']==hashlib.sha256(src).hexdigest()
        return data['result']['values']
def public(n):return table(rows(cube) if n==8 else (36,20,11,4,2,1))
def installed(n,twin=True):
    return [(i^15 if i<16 and twin else i) for i in axes(n)]
def bind(n,twin,mode):
    B=public(n);E=axes(n);F=installed(n,twin);u=(1<<n)-1
    # Exact positive closure of both endpoint menus.
    closure=set(E)
    while True:
        after=closure|{i^j for i in closure for j in closure if dot(i,B[j])}
        if after==closure:break
        closure=after
    assert set(F)<=closure
    N=[f'{a}{i}' for a in 'abef' for i in range(n)]
    def pair(i,j):
        l,a=divmod(i,n);m,b=divmod(j,n)
        return dot(E[a],B[E[b]]) if l==m and l<2 else int({l,m}=={2,3} and a==b)
    S=['model Test {',' port '+word(N),' compare = '+word(word(pair(i,j) for j in range(4*n)) for i in range(4*n)),'}','nil = other(a0,a0)']
    def profile(bank,v):return add([bank+str(j) for j in bits(v)])
    S.append('unit = '+profile('a',B.index(u)))
    for i,a in enumerate(F):
        j=1-i if mode in ('cycle','blocked') and i<2 else i
        tag='f'+str(j)
        if mode=='cycle' and i<2:tag='other(f0,f1)'
        if mode=='shadow' and not i:tag='nil'
        S.extend([f'first{i} = other({profile("a",a)},e{i})',f'last{i} = other({profile("b",F[j])},{tag})'])
        if mode=='alias' and i==0:S.append('copy0 = other(last0,nil)')
        last='copy0' if mode=='alias' and i==0 else f'last{i}'
        S.extend([f'mid{i} = turn(first{i},unit)',f'hold{i} = turn({last},mid{i})' if mode!='skip' or i else 'hold0 = mid0'])
    S.append('receipt = '+add([f'hold{i}' for i in range(n)]))
    return S
