"""Streaming full-bank emitter on the calibrated 48-site witness, no giant dictionary."""
import sys
from pathlib import Path
from itertools import chain,islice
sys.path.insert(0,str(Path.cwd()))
from mixing import *
D=build()
C=audit(D)
H=[r['h']for r in D['rows']for _ in range(3)]
def name(s,f,t=0):
    # A named output. The empty support with a single factor is an affine reference.
    if not s:return 'q'+str(t)
    return 'b'+'.'.join('%d_%d'%e for e in zip(s,f))+'q'+str(t)
def local(i,k):return name((i,),(k,))
def prepare():
    for i in range(48):
        for j,(a,b)in enumerate(lib.net,4):
            yield local(i,j),[local(i,h)for h in bits(a)],[local(i,h)for h in bits(b)]
def pure(S,f):
    return name(S,f),[name(S[:-1],f[:-1])],[local(S[-1],f[-1])]
def stage():
    terms=[]
    for i,j,h in C:
        terms.append((name((i,j),(0,3))if i<j else name((j,i),(3,0)),h))
    for j,g in enumerate(D['gates']):
        n='m'+str(j);terms.append((n,g['v']))
        yield n,[local(i,0)for i in g['left']],[local(i,3)for i in g['right']]
    terms.extend((local(i,k),h)for i,h in enumerate(H)for k in bits(lib.c))
    for j in range(6):yield name((),(),1<<j),[v for v,h in terms if h>>j&1],None
def quotient(cols):
    # Coefficient masks on the six independent signs.
    K=[];span={0}
    for x in range(1,64):
        if x not in span and all(not dot(x,c)for c in cols):
            K.append(x)
            span|={v^x for v in span}
    assert len(K)==6-len(cols)
    return K
def tail(S,f,K):
    for t in range(1,1<<len(K)):
        b=t&(t-1)
        if b or S:
            a=K[(t^b).bit_length()-1]
            yield name(S,f,t),[name(S,f,b)],[name((),(),1<<j)for j in bits(a)]
def emit():
    yield from prepare()
    for S in lib.subsets(H,6):
        if len(S)>1:
            for f in product(range(13),repeat=len(S)):yield pure(S,f)
    yield from stage()
    for S in chain([()],lib.subsets(H,6)):
        K=quotient([H[i]for i in S])
        for f in product(range(13),repeat=len(S)):yield from tail(S,f,K)
def check():
    W=D['bill']
    probe=list(islice(emit(),512))
    assert probe[:432]==list(prepare())
    A=list(stage())
    assert len(A)==16 and len(set(n for n,_,_ in A))==16
    print('first 512 stream records and all 16 middle records, ten paid')
    # Count by types in place of visiting the entire stream. Check every quotient basis.
    types=H[::3];p=q=0;count=0
    for s in chain([()],lib.subsets(types,6)):
        X=[types[i]for i in s]
        K=quotient(X)
        count+=1
        S=[3*i for i in s];f=[0]*len(s)
        if len(S)>1:assert pure(S,f)[0]==name(S,f)
        z=list(tail(S,f,K))
        assert len(z)==(1<<len(K))-1-(0 if s else 6)
        if len(s)>1:p+=39**len(s)
        q+=len(z)*39**len(s)
    assert p+432==W['prefix']and q==W['tail']
    print('quotient bases',count,'paid',p+432,10,q,'total',p+442+q)
    print('formula check only, unexpanded full stream')
if __name__=='__main__':
    if '--all'in sys.argv:
        for op in emit():print(json.dumps(op,separators=(',',':')))
    else:check()
