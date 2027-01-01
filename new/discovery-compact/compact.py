"""Compile the request layer from the full logical contract and static wire values."""
from pathlib import Path
import sys,json,itertools,functools
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'discovery-marker'))
from invariant import evalnet
from route import meta,validate
from history import Core,pack,dump,native,column,H
from tensor import Net,Span,finite_source,verify
if not __debug__:raise RuntimeError('assertions required')
here=Path(__file__).resolve().parent
def contract():
    c=Core();_,T,info=finite_source(c);c.close()
    R,K,acc,m=meta()
    commands=[[] for _ in range(12)]
    # Derive the differences of all history bits, the five committed pulses
    # and successful pop against idle. No split of active vs silent letters.
    for i,r in enumerate(R):
        for a,j in enumerate(r['next']+[r['parent']]):
            if j<0:continue
            word=(r['c']^R[j]['c'])|(1<<(6+(r['last'] if a==5 else a)))|(int(a==5)<<11)
            for b in range(12):
                if word>>b&1:commands[b].append((a,K[i]))
    M=[[sum(1<<x for a,x in col if a==i) for i in range(6)] for col in commands]
    return T,(R,K,acc,m),M
def space(V):
    B={}
    def reduce(x):
        w=0
        while x and x.bit_length() in B:
            r,t=B[x.bit_length()];x^=r;w^=t
        return x,w
    for j,z in enumerate(V):
        v,w=reduce(z)
        if v:B[v.bit_length()]=v,w^(1<<j)
    def express(x):
        r,w=reduce(x)
        return None if r else [i for i in range(w.bit_length()) if w>>i&1]
    return express
def wires(g):
    return evalnet(g,1024,[pack(x>>j&1 for x in range(1024)) for j in range(10)])
def default():
    return json.loads((here.parent/'discovery-marker/tensor/net.json').read_text())
def decoder(n):
    D=[1]
    for q in range(12,15):
        hi=[n.op('change',q,x) for x in D[1:]]
        hi=[n.parity([q]+hi)]+hi
        D=[n.op('other',x,y) for x,y in zip(D,hi)]+hi
    return D
def split(z,express):
    # Exact disjoint pairing by the recurrence on the first unassigned piece.
    allowed={};work=0
    for i,j in itertools.combinations(range(len(z)),2):
        if z[i] and z[j]:
            e=express(z[i]&z[j])
            if e is not None:allowed[i,j]=e
    @functools.lru_cache(None)
    def part(R):
        nonlocal work
        if not R:return (0,0,())
        a,*rest=R
        options=[]
        for b in [a]+rest:
            if b!=a and (a,b) not in allowed:continue
            work+=1
            v,w,p=part(tuple(x for x in rest if x!=b))
            options.append((1+v,w+len(allowed.get((a,b),[])),((a,b),)+p))
        return min(options)
    res=part(tuple(i for i,x in enumerate(z) if x))
    return res,dict(available=list(allowed),trials=work)
def start(g):
    n=Net(13);V=list(range(12))
    for op,a,b in g['nodes']:V.append(n.op(op,V[a],V[b]))
    n.roots=[V[i] for i in g['roots']]
    return n,V
def finish(n,Z,m):
    n.roots.append(n.parity(Z[6:11]))
    n.roots.extend(n.parity([j+2]+[Z[i+6] for i,w in enumerate(m['delta']) if w>>j&1]) for j in range(4))
    n.roots.extend(n.op('other',j+6,Z[j]) for j in range(6))
    n.roots.extend(Z[6:])
    return n.result()
def compile_layer(g,M,m,finalize=finish,active=range(6)):
    n,V=start(g);dec=decoder(n);D=[dec[i] for i in active]
    ex=space(wires(g))
    def read(z):
        e=ex(z);assert e!=None
        return n.parity([V[i] for i in e])
    marks=[];Z=[]
    for col in M:
        (cost,aux,parts),bill=split(col,ex)
        terms=[]
        for i,j in parts:
            l=read(col[i])
            if i==j:terms.append(n.op('change',l,D[i]))
            else:
                h=read(col[j]);correction=read(col[i]&col[j])
                x=n.op('change',n.op('other',l,D[j]),n.op('other',h,D[i]))
                terms.append(n.op('other',x,correction))
        Z.append(n.parity(terms))
        marks.append(dict(cost=cost,blocks=parts,**bill))
    return finalize(n,Z,m),marks
def main():
    T,(R,K,acc,m),M=contract();g=default()
    assert verify(g,T)
    net,marks=compile_layer(g,M,m)
    stats=validate(net,T,R,K,acc)
    p=lambda x:[z['cost'] for z in x]
    print(stats,p(marks))
    mixed=sum(M,[])
    rank=len(Span(mixed))
    print('Mixed rank',rank)
    assert rank==45 and len(Span(mixed+[(1<<1024)-1]))==46
    dump('net.json',net);dump('bill.json',dict(price=stats,rank=rank,plan=marks))
    # Native proof over all eight combinations obeying one exclusive pair.
    cases=[(a,b,i==1,i==2) for a,b,i in itertools.product(range(2),range(2),range(3))]
    src=H+''.join(f'read {k} = {column(pack(v),len(cases))}\n' for k,v in zip(['left','right','u','v'],zip(*cases)))
    native('Share',src+'''read zero = other(left,left)
read expected = other(change(left,u),change(right,v))
read meet = change(left,right)
read together = change(other(left,v),other(right,u))
read repaired = other(together,meet)
prove force(zero,0,other(expected,repaired),0)
refute covers(together,expected)
prove covers([together,meet],expected)
prove derive([together,meet],expected)
''')
if __name__=='__main__':main()
