"""Derive the common E/U Bell reader, charge control, and folded parity tests."""
from pathlib import Path
from collections import Counter
from itertools import combinations,product,permutations
from math import comb
from fractions import Fraction as F
from operator import xor
from functools import reduce
import sys,json,subprocess as sp,re,hashlib
assert __debug__
exe=Path(sys.argv[1]).resolve()
out=Path(sys.argv[2]).resolve()
out.mkdir(parents=True,exist_ok=True)
digest=lambda b:hashlib.sha256(b).hexdigest()
form=lambda ns:'['+','.join(map(str,ns))+']'
def pin(k):return sp.check_output(['git','show',k]).decode()
receipts={}
def run(name,s):
    if isinstance(s,list):s='\n'.join(s)+'\n'
    for inv in [False,True]:
        text=s if not inv else re.sub('^(prove|refute) ',lambda m:'prove ' if m[1]=='refute' else 'refute ',s,flags=re.M)
        f=out/(name+('.obl' if not inv else '.opposite.obl'))
        f.write_text(text)
        def once():
            z=sp.run([exe,'run',f],capture_output=True)
            assert z.returncode==2*inv,(name,inv,z.stderr[:350],z.stdout[:350])
            return z.stdout
        b=once()
        assert b==once()
        t=json.loads(b)['payload']
        assert t['input']['source_sha256']==digest(f.read_bytes())
        r=t['result'];J=r['judgments']
        for j in J:assert j['satisfied']!=inv,j
        assert J
        receipts[f.name]=[len(J),digest(f.read_bytes()),digest(b),2*int(inv)]
        if not inv:res=r['values']
    print(name,len(J),'positive 0 twice, opposite 2 twice')
    return res
U=range(256);axes=[1<<i for i in range(8)]
bank=Path('../../descent/data')
# Start on the historical signed commutator, not an XOR gate supplied by the host.
p=run('Join',pin('84b335c834776c4ea9aaab076dcae8ec1982e53e:new/first-act/data/Join.obl'))
assert sum(x<<i for i,x in enumerate(p['out']))==150
w=run('Witness',(bank/'Witness.obl').read_text())
E=[sum((sum(u*v for u,v in zip(w['r'+str(i)],w['r'+str(j)]))%2)<<j for j in range(8)) for i in range(8)]
source=pin('f143930a54a68abc8b9d849fb4825bb4eb383bc0:new/joint-acquisition-frontier/core-concordance-v1/TRIPLE-COPY-ENTROPY-AND-NATIVE-COMPLEX-SECTOR.md')
e,u=re.search(r'E=\(([\d,]+)\), U=\(([\d,]+)\)',source).groups()
assert E==list(map(int,e.split(',')))
rows={'E':E,'U':list(map(int,u.split(',')))}
def span(xs):
    s=[0]
    for x in xs:s += [a^x for a in s]
    return s
def actor(x):return 'a'+str(x) if x not in axes else 'p'+str(x)
H={};bs={};qs={};stocks={}
for t,r in rows.items():
    s=['model Bank { port '+form(map(actor,axes))+' compare = '+form(form((v>>i)&1 for i in range(8)) for v in r)+' }']
    for x in U:
        if x in axes:continue
        s.append(f'p{x} = '+(f'other(p{x&(x-1)},p{x&-x})' if x else 'other(p1,p1)'))
    s+=['case states = '+form(f'p{x}' for x in U)]
    s +=[f'read v{i} = compare(p{x},states)' for i,x in enumerate(axes)]
    s+=['read label = '+form(U),'prove covers([v0,v1,v2,v3,v4,v5,v6,v7],label)','refute covers(v0,label)']
    ans=run('Read'+t,s)
    edge=[[sum(ans[f'v{i}'][y] for i in range(8) if x>>i&1)%2 for y in U] for x in U]
    bs[t]=edge
    eta=[[((x&y).bit_count()+sum(ans[f'v{i}'][y&((1<<i)-1)] for i in range(8) if x>>i&1))%2 for y in U] for x in U]
    assert all(edge[x][y]==eta[x][y]^eta[y][x] for x,y in product(U,repeat=2))
    q=qs[t]=[eta[x][x] for x in U]
    live=set(axes);rounds=[8]
    while True:
        new={}
        for a,b in combinations(sorted(live),2):
            if a^b not in live and edge[a][b]:new.setdefault(a^b,(a,b))
        if not new:break
        for c,(a,b) in sorted(new.items()):s.append(f'a{c} = produce({actor(a)},{actor(b)})')
        live.update(new);rounds.append(len(live))
    assert sorted(live)==[x for x in U if q[x]]
    H[t]=s;stocks[t]=live
    print(t,'rows',r,'production',rounds)
common=sorted(stocks['E']&stocks['U'])
assert bs['E'][3]==bs['U'][3]
silent=[x for x in common if not bs['E'][3][x]]
keys=[]
for k in silent+common:
    if k not in span(keys):keys.append(k)
assert len(keys)==8 and keys[0]==3 and keys[-1]==1
# A live bit controls one F18 instruction, targeting the other two labels.
a,b,c=next((a,b,c) for a,b,c in product(silent,repeat=3) if b^c in silent and
           all(not B[a][b] and not B[a][c] and B[b][c] for B in bs.values()))
inputs=[a,b];marks=[c,b^c]
print('common keys',keys,'live control',inputs,'target',marks)
duals={}
for t,B in bs.items():
    s=H[t].copy()
    words=[]
    for i,k in enumerate(keys):
        words.append(f'k{i}')
        s.append(f'read k{i} = compare({actor(k)},states)')
    s+=['prove covers('+form(words)+',label)','prove force(k0,0,k7,"free")','prove force(k0,1,k7,"free")']
    for i in range(8):
        s.append('refute covers('+form(words[:i]+words[i+1:])+',label)')
    s+=['prove covers('+form(words[:7])+', '+form(x if x&2==0 else x^3 for x in U)+')']
    # derive the phase path on these actual force fibres
    s+=['read phase = compare(p96,states)','refute covers('+form(words[:7])+',phase)','prove derive('+form(words)+',phase)']
    k8=run('Bell'+t,s)
    assert all(k8[f'k{i}']==B[k] for i,k in enumerate(keys))
    codes=[sum(k8[f'k{i}'][x]<<i for i in range(8)) for x in U]
    assert sorted(codes)==list(U)
    assert {codes[x]^codes[x^3] for x in U}=={128}
    ds=duals[t]=[codes.index(1<<i) for i in range(8)]
    assert all(d in stocks[t] for d in ds) and ds[-1]==3
    assert span(ds)==[codes.index(k) for k in U]
    print(t,'dual actors',ds)
    for a,b in product(U,repeat=2):
        assert codes[a]^codes[b]==codes[a^b]
        assert all((B[x][a]^B[x][b])==B[x][a^b] for x in keys)
    print('two-pair fold',len(U)**2,'all ordered pairs')
    # Synthesize full and restricted correction effects on grade signs from the Bell bits.
    s+=['read lost = other(phase,k7)','prove derive('+form(words[:7])+',lost)']
    for i,d in enumerate(ds):
        s.append(f'read f{i} = compare({actor(d)},states)')
        s.append(f'prove covers(f{i},f{i})')
    # Native same-source dirty accumulator, all 32 words of five control sites.
    for v in range(32):
        bits=[(v>>j)&1 for j in range(5)]
        for y in range(2):
            name=f'fold{v}n{y}';now=actor(marks[y])
            for j,x in enumerate(bits+bits[::-1]):
                nm=f'{name}j{j}'
                s.append(f'{nm} = turn({actor(inputs[x])},{now})')
                now=nm
                if j in (4,9):
                    exp=marks[y^(sum(bits)%2 if j==4 else 0)]
                    s.append(f'prove covers(compare({nm},states),compare({actor(exp)},states))')
    vals=run('Return'+t,s)
    assert all(vals[f'f{i}']==B[d] for i,d in enumerate(ds))
    assert all(vals[f'fold{v}n{y}j{j}']['coord']==marks[y^((v.bit_count()%2) if j==4 else 0)]
               for y,v,j in product(range(2),range(32),(4,9)))
    for x in U:
        assert [r for r in U if B[r][x]^B[r][span(ds)[codes[x]&127]]]==([r for r in U if B[3][r]] if codes[x]&128 else [])
    print(t,'reference fully restored on all 64 starts after five folds and five inverse turns')

# The same literal F18 words from original stock prepare either chart's dual actors,
# so no external table selector is needed for the actual controlled turn list.
paths={(k,k):(k,) for k in axes}
queue=list(paths)
for v in queue:
    for a in axes:
        w=tuple(x^(B[a][x]*a) for B,x in zip(bs.values(),v))
        if w not in paths:paths[w]=paths[v]+(a,);queue.append(w)
assert len(paths)==14400
want=[(k,k) for k in keys+[53]]+list(zip(*duals.values()))
print('all charged pairs',len(paths),'shortest stock words',[paths[w] for w in want])
route=['r'+str(j) for j in range(len(want))]
for j,t in enumerate(rows):
    cmd=H[t].copy()
    for w,name in zip(want,route):
        first,*letters=paths[w];p=f'p{first}'
        for a in letters:p=f'turn(p{a},{p})'
        cmd+= [name+' = '+p,f'read {name}prof = compare({name},states)',f'prove covers(compare({name},states),compare({actor(w[j])},states))']
    cmd+=['read chart = [compare(p1,p32)]',f'prove force([0],0,chart,{j})']
    actual=run('Route'+t,cmd)
    assert all(actual[n+'prof']==bs[t][v[j]] for n,v in zip(route,want))
# Determine exact required sign for ordered conditional word correction.
def eta(r,x,y):return ((x&y).bit_count()+sum((v&y&((1<<i)-1)).bit_count() for i,v in enumerate(r) if x>>i&1))%2
G=[[[eta(r,x,y) for y in d] for x in d] for r,d in zip(rows.values(),duals.values())]
def rank(columns):
    piv={}
    for x in columns:
        while x:
            j=x.bit_length()-1
            if j not in piv:piv[j]=x;break
            x^=piv[j]
    return len(piv)
def cost(v):
    cols=[tuple(sum((g[x][y] if i<j else g[y][x] if i>j else 0)<<y for j,y in enumerate(v))
                for i,x in enumerate(v)) for g in G]
    return [rank(a) for a in cols]+[rank([x^y for x,y in zip(*cols)])]
order=list(permutations(range(8)))
freq=Counter(tuple(cost(p)) for p in order)
best,score,perm=min((max(c[:2]),c,v) for v in order for c in [cost(v)])
print('all 40320 orders',sorted(freq.items()),'minimum worst rank',best,score,perm)
assert best==4
def response(g,x):
    ix=[i for i in perm if x>>i&1]
    return (len(ix)+sum(g[i][j] for i,j in combinations(ix,2)))%2
def bit(a,x):return (a&x).bit_count()%2
def decompose(val):
    xs=[val(i) for i in U]
    terms=[]
    while True:
        p=next(((a,b) for a,b in combinations(axes,2) if xs[a]^xs[b]^xs[a^b]),None)
        if not p:break
        f,h=[sum(i*(xs[i]^xs[y]^xs[i^y]) for i in axes) for y in p]
        terms.append([f,h]);xs=[z^(bit(f,i)&bit(h,i)) for i,z in enumerate(xs)]
    fix=sum(a*xs[a] for a in axes)
    assert all(bit(fix,i)==xs[i] for i in U)
    return fix,terms
base=decompose(lambda x:response(G[0],x))
delta=decompose(lambda x:response(G[0],x)^response(G[1],x))
print('residual phase base, difference',base,delta)
def plus(xs):return reduce(lambda a,b:f'other({a},{b})',xs)
def row(i):return plus([f'b{j}' for j in range(8) if i>>j&1] or ['other(b0,b0)'])
def expression(f):
    a,pairs=f
    return plus([row(a)]+[f'change({row(x)},{row(y)})' for x,y in pairs])
for t,g in zip(rows,G):
    r=rows[t];B=bs[t];q=qs[t]
    # First available hyperbolic frames, then ordered-word central adjustment
    hx=[]
    for _ in range(4):
        silent0=[x for x in U if x and not q[x] and all(not B[x][y] for z in hx for y in z)]
        hx.append(next((x,y) for x,y in combinations(silent0,2) if B[x][y]))
    def coords(x):return tuple(sum(B[x][p[i]]<<j for j,p in enumerate(hx)) for i in [0,1])
    def bare(x,y):return bit(coords(x)[1],coords(y)[0])
    delta_eta=[(a,b) for a,b in combinations(axes,2) if eta(r,a,b)!=bare(a,b)]
    gauge=[sum(bool(x&a and x&b) for a,b in delta_eta)%2 for x in U]
    assert all(eta(r,x,y)==bare(x,y)^gauge[x]^gauge[y]^gauge[x^y] for x,y in product(U,repeat=2))
    def word(x):
        a,b=coords(x)
        body='enact(word("'+''.join('X' if a>>i&1 else 'I' for i in range(4))+'"),word("'+''.join('Z' if b>>i&1 else 'I' for i in range(4))+'"))'
        return f'enact(minus,{body})' if gauge[x] else body
    cmd=['model Phase { case 256 }','word minus = enact(enact(word("XIII"),word("ZIII")),enact(word("XIII"),word("ZIII")))']
    cmd+=[f'word w{x} = '+word(x) for x in U]
    ds=duals[t]
    terms=[]
    for z in U:
        body='w'+str(span(ds)[z])
        for j in perm:
            if z>>j&1:body=f'enact(w{ds[j]},{body})'
        terms.append('enact('+body+',"sign")')
    cmd+=['read defect = '+form(terms)]
    cmd+=[f'read b{i} = '+form((x>>i)&1 for x in U) for i in range(8)]
    cmd+=['read flag = '+form(int(t=='U') for z in U),'read fix = other('+expression(base)+',change(flag,'+expression(delta)+'))',
          'read left_over = other(defect,fix)','prove force(other(b0,b0),0,left_over,0)','prove force(other(b0,b0),0,defect,"free")',
          'prove derive([b0,b1,b2,b3,b4,b5,b6,b7],defect)']
    z=run('Phase'+t,cmd)
    assert z['defect']==[response(g,x) for x in U] and z['left_over']==[0]*256
    print(t,'hyperbolic chart',hx,'raw sign faults',sum(z['defect']),'corrected 0')
    # All 135 parity biases on the unit flat seed in the reconstructed Pauli basis.
    flat=[0,1,2,4,8,15]
    def flat_num(x):
        a,b=coords(x)
        return sum((-1)**(gauge[x]^bit(b,y)) for y in flat if a^y in flat)
    assert {abs(flat_num(x)) for x in U if x and not q[x]}=={2}
    print(t,'flat grade 96 numerator',flat_num(96),'of 6')
# Reconstruct signed parity on attainable rows with weights for output x=1/3.
for n in (2,3,5,7):
    cases=[x for x in range(1<<n) for _ in range(2-(x.bit_count()%2))]
    cmd=[f'model Parity {{ case {len(cases)} }}','word unit = word("I")','word m = enact(enact(word("X"),word("Z")),enact(word("X"),word("Z")))']
    cols=[f'b{i}' for i in range(n)]
    cmd+=[f'read {k} = '+form(x>>i&1 for x in cases) for i,k in enumerate(cols)]
    def signed(x):
        z='unit'
        for j in range(n):z='enact('+z+','+('m' if x>>j&1 else 'unit')+')'
        return 'enact('+z+',"sign")'
    cmd+=['read joint = '+form(signed(x) for x in cases)]
    ds=[f'd{k}' for k in range(1,n)]
    cmd+=[f'read d{k} = other(b0,b{k})' for k in range(1,n)]
    cmd+=['prove derive('+form(cols)+',joint)','prove force(b0,0,joint,"free")','prove force(b0,1,joint,"free")']
    for k in range(n):
        cmd+=['refute covers('+form(cols[:k]+cols[k+1:])+',joint)']
    cmd+=[('prove' if n%2 else 'refute')+' derive('+form(['joint']+ds)+',b0)']
    vals=run(f'Parity{n}',cmd)
    assert all(vals['joint'][i]==x.bit_count()%2 for i,x in enumerate(cases))
    assert all(set(Counter(x&~(1<<j) for x in cases).values())=={3} for j in range(n))
    print(n,'cases',len(cases),'odd',sum(vals['joint']),'even',len(cases)-sum(vals['joint']))
# Charge-counting proof of the common phase average, all rows and all weight sectors
for m in range(1,51):
    central=F(comb(2*m,m),4**m)
    avg=sum(F(comb(m,t)*comb(t,t//2),2**(m+t)) for t in range(0,m+1,2))
    assert central==avg
    if m<=8:print('helpers',2*m,'fidelity',(1+central)/2,'separate pair phase',(1+F(1,2**m))/2)
(out/'receipts.json').write_text(json.dumps(receipts,sort_keys=True,indent=1)+'\n')
print('total',sum(x[0] for x in receipts.values())//2)
