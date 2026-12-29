"""Actual star words, record bank and exact audit of occurrences."""
import runpy, sys
from pathlib import Path
from fractions import Fraction as F
from math import lcm
from collections import Counter
from itertools import product, combinations
if not __debug__:
    raise RuntimeError('Enable assertions')
root=Path(__file__).resolve().parent
via=runpy.run_path(str(root.parent/'sign'/'witness.py'))
pack,star,dot=map(via.get,['pack','star','dot'])
V=range(8)
X=range(4)
Y=(0,1,3,6,7,4,5,2)
maps=[(4,1,3,2,0,7,6,5),(0,5,3,2,6,1,4,7),(1,0,6,3,4,7,2,5),
      (0,3,2,5,7,6,4,1),(0,5,7,6,4,3,2,1)]
A=(0,0,2,2,6,6,4,4)
def diff(s):
    return (s>>2)*2+((s>>1)&1)*4
def graph(g):
    return Counter({(s,t):F(1) for s,t in enumerate(g)})
def mix(weights, laws):
    assert min(weights)>=0 and sum(weights)==1 and len(laws)==len(weights)
    p=Counter()
    for u,L in zip(weights,laws):
        for st,w in L.items():
            if u: p[st]+=u*w
    return p
def midpoint(g,h):
    return mix([F(1,2)]*2,[graph(g),graph(h)])
focus=midpoint(Y,[Y[s]^diff(s) for s in V])
full=midpoint(A,[t^1 for t in A])
zero=midpoint(Y,[t^4 for t in Y])
family=list(map(graph,maps))+[full]
def audit(L):
    assert all(s in V and t in V and w>0 for (s,t),w in L.items())
    assert all(sum(L[s,t] for t in V)==1 for s in V)
    for a,b in product(V,repeat=2):
        if dot(a,b)==0:
            assert sum(w*(-1)**(dot(a,s)^dot(b,t)) for (s,t),w in L.items())==8*int(not(a or b))
    for i,j in combinations(range(1,16),2):
        assert sum(w for (s,t),w in L.items() if star['reply'](pack(s,t),i,j))==4
    return tuple(sum(L[x,t]*(-1)**(t>>2) for t in V) for x in X)
def chart(f):
    assert 1>=f[0]>=f[1]>=f[2]>=abs(f[3])
    S=sum(f)
    if S<=2:
        c=[(S-2*b)*F(1,4) for b in f]
        gap=(1-sum(map(abs,c)))/2
        weights=[max(0,c[0])+gap]+c[1:]+[max(0,-c[0])+gap,F(0)]
    else:
        weights=[(1-b)*F(1,2) for b in f]+[F(0),S/2-1]
    return mix(weights,family)
example=tuple(F(a,1000) for a in (997,989,984,981))
# Insert mass on -e0 by transferring it off e1,e2,e3 and onto all plus twice.
menu=mix([F(i,2000) for i in (3,9,14,17,2,1955)],family)
def choices(L):
    return [sorted(t for t in V if L[s,t]) for s in V]
def parity(names):
    t,*rest=names
    for k in rest: t=f'other({t},{k})'
    return t
def encode(s,t):
    x1,x2,z=s&1,s>>1&1,s>>2
    y1,y2,w=t&1,t>>1&1,t>>2
    a=x2^y2^w
    return y1^((x1^w)&a),y2^((z^w)&a)
def starcode(name,L):
    rows=sorted(L)
    labels=[pack(s,t) for s,t in rows]
    n=lcm(*(x.denominator for x in L.values()))
    weights=[int(n*L[st]) for st in rows]
    assert sum(weights)==8*n
    template=star["build"]()
    code='# One case per attained six-bit response. External occurrence counts\n# '
    code+=' '.join(map(str,weights))+'\n'+template[:template.index('case t1')]
    for i,probe in enumerate("pqr",1):
        turns=star["encode"](star["run"](s,probe) for s in labels)
        code+=f"case t{i} = {turns}\n"
    code+=template[template.index("read b12"):template.index("prove perp")]
    rec='b12,b13,b14'
    target='[b34,b24,b23]'
    if name=='Focus':
        code+='read choice = other(other(b24,b23),change(b14,b23))\n'
        fix='choice'
    else:
        code+='''read mask = other(other(b13,b24),b23)
read left = other(b34,change(other(b12,b23),mask))
read right = other(b24,change(other(b14,b23),mask))
'''
        fix='left,right'
    code+=f'prove perp([{rec},b34,b24,b23])\nrefute perp([{rec}])\n'
    code+=f'refute covers([{rec}],{target})\n'
    if name=='Focus':
        for i in range(1,8):
            expr=parity([k for j,k in enumerate(('b34','b24','b23')) if i>>j&1])
            code+=f'refute covers([{rec},{expr}],{target})\n'
        for s,ts in enumerate(choices(L)):
            b=ts[0]>>2
            resp=str(b) if all(t>>2==b for t in ts) else '"free"'
            code+=f'prove force([{rec}],{s},b23,{resp})\n'
    code+=f'refute derive([{rec}],b23)\nprove perp([{rec},{fix}])\n'
    code+=f'prove covers([{rec},{fix}],{target})\n'
    for reply in ('b34','b24','b23'):
        code+=f'prove derive([{rec},{fix}],{reply})\n'
    return code,labels
def bank():
    template=star['build']()
    code='# Autonomous star bank in order b,c,d,e,a from the low bit.\n'
    code+=template[:template.index('h12 =')]
    def state(s):
        expr='s'
        for i,x in enumerate("bcdea"):
            if s>>i&1: expr=f'turn({x},{expr})'
        return expr
    code+='case x = '+star['encode'](state(s) for s in range(32))+'\n'
    code+=''.join(f'read {l} = compare({a},x)\n' for l,a in zip(('onebit','twobit','zbit','high','total'),'pqrvs'))
    code+='read wbit = '+parity(['total','onebit','twobit','zbit','high'])+'\n'
    code+='read choice = other(other(high,wbit),change(zbit,wbit))\n'
    rec='[onebit,twobit,zbit,choice]'
    core='[turn(a),turn(b),turn(c),turn(e)]'
    allturns=core[:-1]+',turn(d)]'
    code+=f'''refute covers({rec},wbit)
refute derive({rec},high)
prove reuse(x,{rec},{core})
prove compile(x,{rec},{core},16)
refute reuse(x,{rec},[turn(d)])
refute compile(x,{rec},{allturns},16)
prove compile(x,{rec},{allturns},32)
prove reuse(x,[onebit,twobit,zbit,high,wbit],{allturns})
'''
    return code,None
examples={'Focus':focus,'Bank':None,'Menu':menu}
def build(name):
    return bank() if name=='Bank' else starcode(name,examples[name])
def verify(name,values):
    code,labels=build(name)
    assert (root/(name+'.obl')).read_text()==code
    if name=='Bank':
        for i,k in enumerate(['onebit','twobit','zbit','high','wbit']):
            assert values[k]==[s>>i&1 for s in range(32)]
        assert values['choice']==[(s>>3&1)^((s>>4)&(1^(s>>2))) for s in range(32)]
        print('Five bank variables and choice read on 32 expressions')
    else:
        for k,(i,j) in enumerate(star['edges']):
            assert values['b%d%d'%(i+1,j+1)]==[s>>k&1 for s in labels]
        assert values['joint']==[((s>>2)^(s>>3))&1 for s in labels]
        print('Individual bit readbacks',len(labels)*6,'joint',len(labels))
        if name=='Focus':
            assert values['choice']==[((s>>4)^(s>>3)^((s>>2)&(s>>3)))&1 for s in labels]
        else:
            assert list(zip(values['left'],values['right']))==[encode(s,t) for s,t in sorted(menu)]

if __name__=='__main__':
    assert audit(focus)==(1,1,0,0) and audit(zero)==(0,)*4
    assert audit(menu)==example
    assert audit(chart(example))==example
    print('Focus',choices(focus))
    for i,L in enumerate(family):
        f=audit(L)
        assert f==tuple(1-2*int(j==i) if i<4 else (2*int(j==0)-1 if i==4 else 1) for j in X)
        print(i,'profile',*f)
    union=[sorted(set().union(*(choices(L)[s] for L in family))) for s in V]
    for s,row in enumerate(union):
        assert len(row)<=4 and len({encode(s,t) for t in row})==len(row)
    print('Combined menu',union,'example',choices(menu))
    for L in (union,choices(menu)):
        print('Unbalanced rows', [next((s for s,row in enumerate(L) if len(row)==4 and
              sum(dot(t,d) for t in row)!=2),None) for d in range(1,8)])
    for name in examples:
        code,labels=build(name)
        path=root/(name+'.obl')
        if sys.argv[1:]==['--write']:path.write_text(code)
        assert path.read_text()==code
        print(name, len(labels) if labels else 32,'cases')
