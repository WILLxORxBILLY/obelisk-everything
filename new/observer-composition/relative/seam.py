"""Anonymous role observations joined by an actual comparison across consecutive calls."""
from experiment import *
from itertools import permutations
from functools import lru_cache
from wire import step8
d,c,lab=targets()
rev=dict(zip('ABCDXY','DCBAYX'))
f=program['u']+'BABDCD'
tape=f+f[::-1]
cuts=[3,4,16,30,42,43]
sym={0,10,26,34,41,42}
def change_word(z):
    return ''.join(rev[t] if sum(z>>k&1 for k,x in enumerate(cuts)if i>=x)%2 else t for i,t in enumerate(tape))
def histories(n,b):
    out=[]
    for z in range(64):
        word=change_word(z)
        path=[move(c[0],word[:i])for i in range(47)]
        y=lab['Y'][c.index(path[17])]
        assert y==1-(z&7).bit_count()%2 and path[-1]==c[0]
        assert [i for i in range(1,46)if c.index(path[i])in sym]==cuts
        ret=[grade(v,b)for v in path]
        a=[decode(v,b)[2:4]for v in path]
        if z:assert ret==out[0]['counts']
        out.append(dict(word=word,d=y,counts=ret,grades=a))
    return out
clean='ABXCXBYXDYAYDXCXYXA'
clean_tape=clean+'BABDCD'+'BABDCD'[::-1]+clean[::-1]

pairs=list(product(range(2),[2,3]))+list(product(range(4),range(4,8)))
def orders(a):
    i,j=ops[a]
    for x in ([i]if i<2 else [0,1]):
        for dz in permutations(range(4,8)):yield (x,x^1,j,j^1)+dz
def raw(g,p):return tuple(B(g[p[i]],g[p[j]]) for i,j in pairs)
@lru_cache(None)
def views(g,a):
    return frozenset(raw(g,p)for p in orders(a))
def check(n,b):
    P=[1,0,3,2,5,4,7,6]
    lift={lin(k,b):lin(k,[b[j]for j in P])for k in range(256)}
    assert len(lift)==256 and all(B(x,y)==B(lift[x],lift[y]) for x,y in product(b,b))
    G=[tuple(decode(s,b))for s in c]
    rho=[G.index(tuple(lift[g[k]]for k in P))for g in G]
    assert {i for i,j in enumerate(rho)if i==j}==sym and rho[3]==11
    eq=[set()for _ in range(8)]
    for i,g in enumerate(G):
        assert [rho[rho[i]],rho[i]in sym]==[i,i in sym]
        for a in ops:
            j=c.index(move(c[i],a))
            assert step8(g,ops[a])==G[j]
            assert move(c[rho[i]],rev[a])==c[rho[j]]
            assert views(g,a)==views(G[rho[i]],rev[a])
            for k in range(1,8):
                take=[z for z in range(20) if k & (1 if z<4 else 2 if z<12 else 4)]
                val=lambda x:(ops[x][0]>=2,min(tuple(r[z]for z in take)for r in views(g,x)))
                for x in ops:
                    if val(a)==val(x):eq[k].add((i,a,x))
        if i in sym:
            bit=B(g[2],g[3])
            assert bit==(i not in (10,41))
            if not bit:assert all(B(g[2]^g[3],y)for y in g[4:])
        # Even the entire typed graph cannot break simultaneous exchange at the six fixed cuts.
        for j in [2,3]:
            assert B(g[j],g[j])==0
    assert eq[7]=={(i,a,x)for i in range(54)for a,x in product(ops,ops)if x==a or (i in sym and x==rev[a])}
    assert all(eq[7]<eq[k]for k in range(1,7))
    def matches(word):
        poss={c[0]:['']};s=c[0]
        for a in word:
            g=G[c.index(s)]
            go=defaultdict(list)
            for v,ww in poss.items():
                for k in ops:
                    if (ops[a][0]>=2)==(ops[k][0]>=2) and views(g,a)==views(G[c.index(v)],k):
                        go[move(v,k)].extend(w+k for w in ww)
            poss=go;s=move(s,a)
        return {w for ww in poss.values()for w in ww}
    ok={change_word(z)for z in range(64)}
    assert len(ok)==64 and matches(tape)==ok|{''.join(rev[x]for x in w)for w in ok}
    assert matches(clean_tape)=={clean_tape,''.join(rev[x]for x in clean_tape)}
    for w in [clean_tape,tape]:
        assert move(c[0],w)==c[0]
    assert all(move(u,clean)==move(u,program['u'])for u in c)
    for z in range(64):
        w=change_word(z)
        for k,i in enumerate(cuts):
            g=G[c.index(move(c[0],w[:i]))]
            x,y=(ops[t][1] for t in w[i-1:i+1])
            assert B(g[x],g[y])^(ops[tape[i-1]][1]!=ops[tape[i]][1])==(z>>k&1)
    print(n,'20-comparison local view, 6 seams, 128 distinct routed words for original, 2 for bypass. Deletion collisions', [len(eq[k])-len(eq[7])for k in [3,5,6]],flush=True)

def native(n,label,w,expect,detached=False):
    clean_run=label in ('Bypass','Wrong')
    ref=clean_tape if clean_run else tape
    when=19 if clean_run else 17
    b=Body(n);ok='1';state=c[0];cols=[]
    def AND(x,y):return b.op(x,y,'change')
    def NOT(x):return b.op(x,'1')
    def accept(bits,T):
        if not bits:return '1'
        groups=[[v[1:]for v in T if v[0]==k]for k in [0,1]]
        if not groups[0]:return AND(bits[0],accept(bits[1:],groups[1]))
        if not groups[1]:return AND(NOT(bits[0]),accept(bits[1:],groups[0]))
        l,r=[accept(bits[1:],v)for v in groups]
        return b.op(l,AND(bits[0],b.op(l,r)))
    for i,(actual,intended)in enumerate(zip(w,ref)):
        if when<=i<=when+6:cols.extend(b.count2())
        if not clean_run and i in cuts:
            j,k=ops[w[i-1]][1],ops[actual][1]
            if i==16 and detached:k^=1
            x=b.tap(j,k);expected=ops[ref[i-1]][1]!=ops[intended][1]
            ok=AND(ok,x if expected else NOT(x))
        g=tuple(decode(state,banks[n]))
        # Encounter type belongs to the instance. No physical read of this type is inferred.
        role=str(int((ops[actual][0]>=2)==(ops[intended][0]>=2)))
        p=list(orders(actual));order=p[(7*i+3)%len(p)]
        bits=[b.tap(order[x],order[y])for x,y in pairs]
        yes=accept(bits,views(g,intended))
        ok=AND(ok,AND(yes,role))
        b.apply(actual);state=move(state,intended)
    if label!='Wrong':assert b.s==tuple(b.b)
    t=census(n)
    def decode_bit(keys,i):
        vs=set(t[k][i]for k in keys)
        if len(vs)==1:return str(vs.pop())
        j=max(range(14),key=lambda j:-abs(sum(2*k[j]-1 for k in keys)))
        x,y=[decode_bit([k for k in keys if k[j]==z],i)for z in (0,1)]
        return b.op(x,AND(cols[j],b.op(x,y)))
    positive=b.op(*(decode_bit(list(t),j) for j in [0,1]))
    code=b.finish((expect,expect),(ok,AND(ok,positive)))
    with tempfile.TemporaryDirectory()as td:b.run(Path(td)/'seam.obl',code)
    tag=n+label
    if '--export'in sys.argv:Path(sys.argv[sys.argv.index('--export')+1],tag+'.obl').write_text(code)
    print(tag,expect,b.count,flush=True)
    return dict(source=sha(code),cost=b.count,size=len(code),target=lab['Y'][c.index(move(c[0],w[:when]))])
if __name__=='__main__':
    keep(Path('seam.json'),json.dumps({n:histories(n,b) for n,b in banks.items()},separators=(',',':'))+'\n')
    ledger={}
    for n,b in banks.items():
        check(n,b)
        for args in [('Bypass',clean_tape,1),('Wrong','X'+clean_tape[1:],0),('Linked',tape,1),('Switched',change_word(4),0),('Detached',change_word(4),1,True)]:
            ledger[n+args[0]]=native(n,*args)
    keep(Path('prices.json'),json.dumps(ledger,indent=1,sort_keys=True)+'\n')
