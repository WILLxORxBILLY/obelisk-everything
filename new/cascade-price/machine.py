"""Fixed-word enumeration. Path coordinates are the four consecutive edges of K5."""
from itertools import product,permutations
from pathlib import Path
from collections import Counter
import json,struct
assert __debug__
def emit(file,obj):
    Path('evidence/'+file+'.json').write_text(json.dumps(obj,sort_keys=True,indent=1)+'\n')
def dot(x,y):
    return (((x*2)^(x//2))&y).bit_count()%2
def turn(x,y):return y^(x if dot(x,y) else 0)
base=(1,2,4,8)
edges={(1<<j)-(1<<i):(i,j)for i in range(5)for j in range(i+1,5)}
flip=[2,4,0,8,4,0,4,0,8,4,2]
inc=[4,0,8,4,0,4,0,2,4,8,4,2,0,4,0,4,0,8,4,2]
def run(word,x,t):
    for c in word:t=turn(c or x,t)
    return t
def bfs():
    for x,y in product(edges,repeat=2):
        a,b=edges[x]
        assert {b if v==a else a if v==b else v for v in edges[y]}==set(edges[turn(x,y)])
    # Keep the ordered images of A,B per x. C is their binary sum.
    pair=list(permutations(range(5),3))
    def idx(e,f):return pair.index((*(set(edges[e])-set(edges[f])),*set(edges[e]).intersection(edges[f]),*(set(edges[f])-set(edges[e]))))
    ix=idx(1,2); goal=[idx(2,1),idx(2,3)]
    def perm(i,j):
        a,b=edges[i]
        return pair.index(tuple(b if v==a else a if v==b else v for v in pair[j]))
    tab={i:[perm(i,j)for j in range(60)]for i in edges}
    start=(ix,)*3
    def count(pool):
        tr=[tuple(tab[g or v] for v in (1,2,3))for g in (0,*pool)]
        q=[start];d={start:0}
        for a,b,c in q:
            for r,s,t in tr:
                nxt=(r[a],s[b],t[c])
                if nxt not in d:d[nxt]=d[a,b,c]+1;q.append(nxt)
        assert len(q)==60**3
        return dict(first=[d[i,ix,ix]for i in goal],sizes=list(sorted(Counter(d.values()).items())))
    result=[count(base),count(edges)]
    assert [i['first']for i in result]==[[11,20],[9,12]]
    cases=[]
    for x,y in product(range(1,4),repeat=2):
        for word,target in [(flip,turn(3,y)),(inc,1+y%3)]:
            t=y;seq=[t];hits=[]
            for c in word:
                hits.append(dot(c or x,t));t=turn(c or x,t);seq.append(t)
            assert t==(target if x==1 else y)
            cases.append(dict(x=x,y=y,trace=seq,hits=hits))
    # Exact loss of the gate. Cut each address once.
    ablate=[[sum(run(f[:i]+f[i+1:],x,y)!=run(f,x,y) for x,y in product(range(1,4),repeat=2))for i in range(len(f))]for f in [flip,inc]]
    assert min(map(min,ablate))>0
    emit('search',dict(steps=result,flip=flip,inc=inc,cases=cases,ablate=ablate))
    print('BFS 2 x 216000 states. Flip / increment',*[r['first']for r in result],'deletion defects',ablate)
# A fixed control from a desired trit applies one target transposition.
# Replace the acting address x by T_p(x) via T_p T_x T_p.
def select(label=1,axis=3):
    word=[]
    for c in flip:
        word.extend([1^label,0,1^label] if not c and label!=1 else [c])
    w=[] if axis==3 else [3^axis]
    # T_C = T_A T_B T_A in this plane
    return [a for g in w+word+w for a in ([1,2,1]if g==3 else [g])]
def program():
    # Symbol 1 represents true, 2 false, 3 unused on bit boundaries.
    # All eight outputs start at 2. Two control parities are already among them.
    masks=json.loads(Path('peer/sender.json').read_text())
    assert masks[8:]==[masks[5],128]
    words=[]
    def act(ctrl,w):
        words.extend([('x'+str(ctrl) if not a else str(a))for a in w])
    for m in masks[:8]:
        words=[]
        for j in range(10):
            if m>>j&1:act(j,flip)
        yield list(words)
    # Conditional [swap(1,2), swap(1,3)] maps 2 to 3 or 1. Use the order giving 1.
    for ax in (1,2):
        for rev in (False,True):
            left=['s' if not a else str(a) for a in flip]
            right=['x7' if not a else str(a) for a in select(1,ax)]
            order=right+left if rev else left+right
            w=order+order
            def check(s,t):
                v=2
                for a in w:v=turn(s if a=='s'else t if a=='x7'else int(a),v)
                return v
            if all(check(s,t)==(1 if s==t==1 else 2)for s,t in product([1,2],repeat=2)):
                yield w;return
    raise AssertionError
def pack():
    raw=struct.unpack('<8192Q',Path('peer/derived.bin').read_bytes())
    keys=[k for k in range(1024)if any(z!=k<<48 for z in raw[8*k:8*k+8])]
    masks=json.loads(Path('peer/sender.json').read_text())
    words=list(program())
    # Scratch 8 holds ell_516 * x7. Uncompute it after the final XOR.
    todo=list(enumerate(words))+[(7,['tmp' if not a else str(a) for a in flip]),(8,words[8][::-1])]
    output=[];linear=[];cost=Counter()
    for k in range(1024):
        reg={str(a):a for a in base}
        reg.update({'x'+str(j):2-((k>>j)&1)for j in range(10)})
        vals=[2]*9;hits=0
        for j,w in todo:
            reg.update(s=vals[5],tmp=vals[8])
            for a in w:
                hits+=dot(reg[a],vals[j])
                vals[j]=turn(reg[a],vals[j])
        assert vals[-1]==2 and set(vals)<={1,2}
        v=sum((2-x)<<j for j,x in enumerate(vals[:8]))
        r=[(m&k).bit_count()%2 for m in masks]
        linear.append(sum(x<<j for j,x in enumerate(r[:8])))
        assert v==linear[-1]^((r[8]&r[9])<<7)
        output.append(v);cost[hits]+=1
    assert len(keys)==len({output[k] for k in keys})==231 and 1 not in keys and 645 in keys and output[1]==output[645]
    emit('pack',dict(keys=keys,answers=output,schedule=todo,hits=cost))
    print('Blueprint raw',len(output),'live',len(keys),'affine images',len({linear[k]for k in keys}),'alias',output[1],'turns',sum(len(w)for j,w in todo),'hits',min(cost),max(cost))
def path():
    # Find actual native actor words in both supplied banks. No identification of installations.
    R=[22,41,73,134,97,146,148,104]
    def b(x,y):return sum((r&y).bit_count()for i,r in enumerate(R)if x>>i&1)%2
    out={}
    for name,bank in [('E',[1,2,4,8,16,32,64,128]),('U',[14,13,11,7,16,32,64,128])]:
        def ok(t):return all(b(x,y)==(abs(i-j)==1)for i,x in enumerate(t)for j,y in enumerate(t))
        d={x:[i]for i,x in enumerate(bank)}
        raw=sum(map(ok,permutations(bank,4)))
        for x,y in product(bank,repeat=2):
            if b(x,y):d.setdefault(x^y,d[x]+d[y]+d[x])
        t=next(t for t in product(bank[:1],bank,d,d) if ok(t))
        q=[d[v]for v in t]; w=[j for c in flip for j in (q[c.bit_length()-1]if c else [-1])]
        for x,y in product(range(1,4),repeat=2):
            p=[None,t[0],t[1],t[0]^t[1]]
            z=p[y]
            for j in w:
                u=p[x]if j<0 else bank[j]
                if b(u,z):z^=u
            assert z==p[run(flip,x,y)]
        out[name]=dict(roots=bank,raw=raw,path=t,actors=q,control=w)
        print(name,'raw paths',raw,'actors',t,'issued',len(w))
    emit('banks',dict(rows=R,banks=out))
if __name__=='__main__':
    bfs();path();pack()
