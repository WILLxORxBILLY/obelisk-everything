"""Find a comparison lost by all three-colour shadows of the order-four certificate."""
from four import *
from bridge import save,run,write
import collections,json
def compress(L):
    d={}
    return [d.setdefault(t,len(d)) for t in L]
def shadow(a,b,e):
    return (ix(a,b,I),ix(a,b,e,e),tuple(sorted((ix(a,I,e),ix(b,I,e)))))
P=compress(shadow(*p) for p in reps)
groups=collections.defaultdict(list)
for i,p in enumerate(P):groups[p].append(i)
def mapping(p):
    d=dict(p);d.update({b:a for a,b in p})
    return [d[i]for i in range(8)]
K=[[mapping(p)for p in (*s,I)] for s in reps]
def fixed(k,w):
    t=tuple(range(8))
    for a in w:t=tuple(k[a][i]for i in t)
    return sum(i==j for i,j in enumerate(t))
def hit(k,w):
    return int(any(fixed(t,w) for t in (k,[k[1],k[0],*k[2:]])))
if __name__=='__main__':
    print(len(groups),collections.Counter(map(len,groups.values())))
    print([g for g in groups.values()if len(g)>1][:15])
pairs=[g for g in groups.values()if len(g)>1]
assert len(pairs)==24 and all(len(p)==2 for p in pairs)
def candidates():
    def canon(w):
        rev=w[::-1];other=tuple([1,0,2,3][i] for i in w)
        return min(t[k:]+t[:k] for t in (w,rev,other,other[::-1]) for k in range(len(t)))
    masks={};library=[]
    allpairs=(1<<len(pairs))-1
    for n in range(4,11):
        for w in product(range(4),repeat=n):
            if len(set(w))<4 or any(w[i]==w[i-1] for i in range(n)) or canon(w)!=w:continue
            m=sum((hit(K[i],w)^hit(K[j],w))<<a for a,(i,j) in enumerate(pairs))
            if m:
                library.append((m,w));masks.setdefault(m,w)
        union=0
        for m in masks:union|=m
        print('length',n,'distinct useful masks',len(masks),'reachable',union.bit_count(),'max',max([0]+[m.bit_count()for m in masks]))
        if union==allpairs:
            for l in range(1,6):
                for t in combinations(masks,l):
                    z=0
                    for m in t:z|=m
                    if z==allpairs:return [masks[m] for m in t],masks,library
def col(t):return '['+','.join(map(str,t))+']'
def generate():
    words,masks,library=candidates()
    assert [len(w) for w in words]==[4,4,5,5]
    row=json.load(open('data/proof-25-20.json'))['row']
    assert all(row[i]!=row[j]for i,j in pairs)
    nodes=[i for g in pairs for i in g]
    codes=[sum(hit(K[i],w)<<a for a,w in enumerate(words)) for i in nodes]
    assert len(set(zip((P[i] for i in nodes),codes)))==48
    # one Boolean for the choice between the two distinct coefficients in each fibre
    target=[int(row[i]>row[nodes[j^1]])for j,i in enumerate(nodes)]
    names=['s'+str(j) for j in range(5)]
    src=['model FourEnds { case 48 }','read price = '+col(target)]
    for j,n in enumerate(names):src+=['read '+n+' = '+col((i//2>>j)&1 for i in range(48))]
    selectors=list(masks.values())
    for j,w in enumerate(selectors):src+=['read h'+str(j)+' = '+col(hit(K[i],w) for i in nodes)]
    for n in range(4):
        for t in combinations(range(len(selectors)),n):
            src+=['refute covers(['+','.join(names+['h'+str(i)for i in t])+'],price)']
    src+=['prove covers(['+','.join(names+['h'+str(selectors.index(w)) for w in words])+'],price)']
    code=[i//2*16+c for i,c in enumerate(codes)]
    from polynomial import minimum,gates as price
    poly=minimum(code,target,9)
    src+=['read pack = '+col(code),'read one = '+col([1]*48)]
    four=['h'+str(selectors.index(w))for w in words]
    src+=['refute derive(['+','.join(names)+'],price)','prove derive(['+','.join(names+four)+'],price)']
    wires=four+names
    covers=[]
    from functools import reduce
    for option in combinations(library,4):
        if reduce(int.__or__,(m for m,w in option))!=(1<<24)-1:continue
        paths=[w for m,w in option]
        covers.append(paths)
        test=[j//2*16+sum(hit(K[i],w)<<a for a,w in enumerate(paths)) for j,i in enumerate(nodes)]
        if paths!=words:assert price(test,target,9,False) is None
    assert len(covers)==3
    terms,(err,offset)=price(code,target,9)
    assert not err and len(terms)==3
    def linear(mask):
        t=[w for j,w in enumerate(wires+['one'])if (mask>>j)&1]
        return reduce(lambda a,b:'other('+a+','+b+')',t)
    a=linear(offset)
    for j,(b,c) in enumerate(terms):
        g='g'+str(j)
        src+=['read '+g+' = change('+linear(b)+','+linear(c)+')']
        a='other('+a+','+g+')'
    src+=['read result = '+a,'read wrong = other(result,price)','prove force(one,1,wrong,0)']
    poly.update(changes=len(terms),ones=target,products=terms,offset=offset,repairs=covers)
    print('degree',poly['degree'],'gates',terms,offset,'witness',poly['parity'])
    for j in [0,1,46,47]:src+=[f'prove force(pack,{code[j]},price,{target[j]})']
    txt='\n'.join(src)+'\n'
    save('FourEnds.obl',txt)
    res=run('FourEnds',txt,True)[1]
    write('force',dict(poly=poly,words=words,options=selectors,masks=list(masks),native=res,
          twins=pairs,rows=[dict(i=i,edges=K[i],price=str(row[i]),code=c)for i,c in zip(nodes,codes)]))
    print('twins',pairs[0],K[nodes[0]],K[nodes[1]],codes[:2])
if __name__=='__main__':generate()
