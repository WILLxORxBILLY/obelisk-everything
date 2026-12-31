"""Internal variable orders and directly checkable fixed-order reversals."""
from fractions import Fraction as F
from pathlib import Path
import sys,math,json,hashlib
root=Path(__file__).resolve().parent
sys.path.insert(0,str(root))
from lift import Extract,Nodes,Bank,machine,evaluate

def triples(r):
    B=Bank(9*r+3)
    en=B.n+1
    for b in range(3):
        z=B.n
        for i in range(b*r,(b+1)*r):
            z=B.xor(z,B.gate(B.gate(i,i+3*r),i+6*r))
        en=B.gate(en,B.gate(B.xor(z,9*r+b)))
    return B,en

def ordered(raw,local,W):
    src=Extract(raw,False)
    n=src.n
    # Public first-use order of raw operands in literal instructions.
    order=list(dict.fromkeys([j for op in src.ops for j in op if j<n]+list(range(n)))) if local else list(range(n))
    rename=dict(zip(order,range(n)))
    code=src.code[:n+2]+[(op,*(rename.get(j,j) for j in a)) for op,*a in src.code[n+2:]]
    k=Nodes(n)
    top=k.build(code,rename.get(src.w,src.w))
    return order,machine(k,[top],W)

def count(order,M,v):
    p=[1]
    for i,layer in enumerate(M['edges']):
        m=len(M['out']) if i+1==len(order) else len(M['edges'][i+1])
        q=[0]*m
        for j,(u,w) in enumerate(layer):
            if order[i]>=len(v) or v[order[i]]=='0':q[u]+=p[j]
            if order[i]>=len(v) or v[order[i]]=='1':q[w]+=p[j]
        p=q
    return sum(w*b[0] for w,b in zip(p,M['out']))

def table(r):
    B,en=triples(r)
    raw=B.encode(en,[])['raw']
    sys.setrecursionlimit(max(5000,3*len(raw)))
    plain=ordered(raw,False,8)[1]
    order,S=ordered(raw,True,8)
    assert S and count(order,S,'')==1<<(9*r)
    v=''
    for i in range(len(order)):
        a,b=count(order,S,v+'0'),count(order,S,v+'1')
        assert a+b==count(order,S,v)<1<<(len(order)-i)
        v+='0' if a<1<<(len(order)-i-1) else '1'
    assert not evaluate(B.n,B.ops,en,v)
    return dict(r=r,N=B.n,H=len(raw),A=B.encode(en,[])['A'],digest=hashlib.sha256(raw.encode()).hexdigest(),
      width=S['width'],states=sum(len(x) for x in S['edges']),order=order,plain=bool(plain),seed=v,
      budget=str(1<<(B.n-2)),slots=str(1<<(B.n-3)),priceSquaredNumerator=str(4**r),
      priceSquaredDenominator=str(7**2*3**r))

def grid(m):
    # All tags first, then all vertices, then all edge bits.
    b=m*m
    edges=[(i,i+k) for i in range(b) for k in (1,m) if i+k<b and (k==m or i%m!=m-1)]
    h=3+3*(b+len(edges))
    B=Bank(h)
    g=B.gate
    en=h+1
    for t in range(3):
        phase=t
        for j,(a,c) in enumerate(edges):
            e=3+3*b+t*len(edges)+j
            phase=B.xor(phase,g(g(3+t*b+a,3+t*b+c),e))
        en=g(en,g(phase))
    return B,en

def extract(raw):
    src=Extract(raw,False)
    n=src.n
    code=src.code
    todo=[src.w]
    visited=set()
    terms=[]
    while todo:
        i=todo.pop()
        if i in visited or i==n+1:continue
        visited.add(i)
        op,*a=code[i]
        if op=='and':
            todo.extend(a)
            continue
        assert op=='neg'
        active={a[0]}
        cubes=[]
        tag=[]
        while active:
            j=max(active)
            active.remove(j)
            if j<n:
                tag.append(j)
                continue
            op,x,y=code[j]
            if op=='xor':
                active.symmetric_difference_update([x,y])
            else:
                r,u,v=code[x]
                assert r==op=='and' and u<v<n and y<n
                cubes.append((u,v,y))
        assert len(tag)==1
        terms.append((tag[0],sorted(cubes)))
    tags=[t for t,c in terms]
    vertices={u for t,c in terms for e in c for u in e[:2]}
    private=[e[2] for t,c in terms for e in c]
    assert len(terms)==3 and set(tags)==set(range(3))
    assert min(vertices)>=3 and max(vertices)<min(private)
    assert len(private)==len(set(private))
    return n,sorted(terms)

def cover_count(vertices,edges,forced,matching):
    # All remaining vertices of an independent set outside this cover are free
    # after deleting forced zeros and neighbours of selected cover vertices.
    cover=[a for e in matching for a in e]
    rest=vertices-set(cover)
    result=0
    for i in range(1<<len(cover)):
        chosen={k for j,k in enumerate(cover) if (i>>j)&1}
        if chosen&forced:continue
        if any(a in chosen and b in chosen for a,b in edges):continue
        banned=forced|{u for a,b in edges for u,w in ((a,b),(b,a)) if w in chosen}
        result+=1<<len(rest-banned)
    return result

def price(n,terms,v,threshold=7):
    # Return 8 times the upper mass by summing all 8 signed totals.
    m=1<<(n-len(v))
    upper=m
    budgeted=0
    for I in range(1,8):
        tags=[t for t,_ in terms if (I>>t)&1]
        matched=set()
        matching=[]
        # Rightmost lower endpoint first. Extending a prefix can only remove
        # a tail of this scan, so the high-to-exact switch is synchronized.
        for u,w in sorted(((a,b) for t,c in terms if t in tags for a,b,e in c
                           if a>=len(v)),reverse=True):
            if u not in matched and w not in matched:
                matched.update((u,w))
                matching.append((u,w))
        if len(matching)>=threshold:
            budgeted+=1
            upper+=F(3,4)**threshold*m
            continue
        if max(tags)>=len(v):continue
        phase=sum(int(v[i]) for i in tags)
        forced=set()
        pairs=[]
        for t,cubes in terms:
            if t not in tags:continue
            for a,b,e in cubes:
                if a>=len(v):pairs.append((a,b))
                elif v[a]=='0':continue
                elif b>=len(v):forced.add(b)
                elif v[b]=='0':continue
                elif e>=len(v):break
                else:phase+=int(v[e])
            else:continue
            break
        else:
            variables=forced|{a for e in pairs for a in e}
            count=cover_count(variables,pairs,forced,matching)
            upper+=(-1)**phase*count*(m>>len(variables))
    return upper,budgeted


def execute(side):
    B,en=grid(side)
    raw=B.encode(en,[])['raw']
    n,terms=extract(raw)
    R=price(n,terms,'')[0]
    assert int(R//8)<=1<<(n-2)
    v=''
    path=[]
    for j in range(n):
        m=1<<(n-j)
        a,b=[price(n,terms,v+t) for t in '01']
        ub,w=price(n,terms,v)
        assert a[0]+b[0]<=ub and ub//8<m
        path.append([j,w,float(ub/(8*m)),float(a[0]/(4*m)),float(b[0]/(4*m))])
        v+='0' if a[0]//8<m//2 else '1'
    assert not evaluate(n,B.ops,en,v)
    print('Grid',side,n,len(raw),path[0][1],path[0][2],v.count('1'))
    return dict(side=side,n=n,H=len(raw),U=str(int(R//8)),seed=v,path=path,raw=raw,
                edges=[(u-3,w-3) for u,w,k in terms[0][1]])

def cube_check():
    # Three disjoint one-edge grids on twelve bits.
    B=Bank(12)
    g=B.gate
    en=13
    for j in range(3):en=g(en,g(B.xor(j,g(g(3+j*2,4+j*2),9+j))))
    n,T=extract(B.encode(en,[])['raw'])
    def rec(v):
        p=price(n,T,v,2)[0]
        if len(v)==n:
            y=evaluate(n,B.ops,en,v)
            assert p==8*y
            return y,p
        a,x=rec(v+'0')
        b,y=rec(v+'1')
        assert (a+b)*8<=x+y<=p
        return a+b,p
    assert rec('')[0]==512
    # All affine shifts of a two-product frequency map.
    worst=0
    for i in range(32):
        for j in range(32):
            cnt=[0]*4
            for x in range(16):
                y=x|16
                a=(x&1)&(x>>1)
                b=(x>>2)&(x>>3)
                cnt[(a^((y&i).bit_count()%2))+2*(b^((y&j).bit_count()%2))]+=1
            worst=max(worst,max(cnt))
    assert worst==9
    print('PASS 8191 prefix nodes and 1024 affine shifts. Maximum fibre',worst)

if __name__=='__main__':
    cube_check()
    data=dict(grids=[execute(s) for s in (2,4,6)],triples=[table(r) for r in (1,2,4,8,16,32,64)],
              asymptotic=[dict(side=m,Hbits=3+3*(m*m+2*m*(m-1)),cross=math.ceil(m/28),
                    log2SquaredPrice=round(math.ceil(m/28)*math.log2(4/3)-2*math.log2(28/3),5))
                    for m in (28,112,448,896,1792,3584,7168)])
    path=root/'switch.json'
    s=json.dumps(data,separators=(',',':'))+'\n'
    if '--write' in sys.argv:path.write_text(s)
    assert s==path.read_text()
    print('PASS',len(s),'bytes')
