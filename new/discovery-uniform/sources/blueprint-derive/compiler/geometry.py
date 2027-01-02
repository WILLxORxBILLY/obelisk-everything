from tools25 import *

def abstract():
    # Solve all alternating forms on X,A,...,E consistent with the admitted guards.
    pairs=list(combinations("X"+abc,2))
    eq=set()
    for w in cfg['cases']:
        trace='X'
        for a in w:
            row=sum((trace.count(i if j==a else j)%2)<<k for k,(i,j) in enumerate(pairs) if a in (i,j))
            eq.add((row,int(a!='E')))
            if a!='E':trace+=a
    models=[m for m in range(1<<len(pairs)) if all((m&r).bit_count()%2==b for r,b in eq)]
    valid=[]
    for mask in models:
        def pair(a,b):return sum((mask>>k)&1 for k,p in enumerate(pairs) if {a,b}==set(p))
        def walk(s):
            if len(s)==9:
                yield s
                return
            for a in ('E' if len(s)==4 else 'ABCD'):
                if s.count(a)<2 and X(pair(a,b) for b in 'X'+s.replace('E',''))==int(a!='E'):
                    yield from walk(s+a)
        w=list(walk(''))
        perfect=sorted(w)==sorted(cfg['cases'])
        dep=all(X(pair(a,b) for a in abc)==0 for b in 'X'+abc)
        valid.append(dict(ones=[''.join(p) for k,p in enumerate(pairs) if mask>>k&1],count=len(w),extra=next((s for s in w if s not in cfg['cases']),None),exact=perfect,zeroSumCompatible=dep))
    save('evidence/forms.json',valid)
    print('Ordered comparisons from admitted guards',[(z['count'],z['exact'],z['zeroSumCompatible']) for z in valid])
    # A zero-sum five-axis installation is an explicit obligation. Use its contraction.
    only,=[x for x in valid if x['exact'] and x['zeroSumCompatible']]
    assert all(a+b in only['ones'] for a,b in combinations(abc,2))
    return [int('X'+a in only['ones']) for a in abc]

def charge(x):
    # Unique quadratic refinement with charge one on every E basis vector.
    v=[1<<j for j in range(8) if x>>j&1]
    return len(v)%2^X(B(i,j) for i,j in combinations(v,2))
def enumerate_installs(v):
    assert all(charge(i)==1 for i in v)
    j=v[0]^v[1];c=j^v[6]
    assert B(v[0],v[1]) and not B(j,v[6]) and not charge(c)
    def rec(a,slots,n,path):
        if len(slots)+n<5:return
        if len(slots)>=5:
            for s in combinations(sorted(a[j] for j in slots),5):
                if c in s and not X(s) and all(B(i,j) for i,j in combinations(s,2)) and sum(B(a[7],x) for x in s)==2:
                    yield s,path,a
        if not n:return
        for i,b in enumerate(a):
            for k,x in enumerate(a):
                if k in (4,7) or not B(x,b):continue
                st=slots^{k} if i in slots else slots
                if len(st)+n-1>=5:
                    yield from rec(a[:k]+(b^x,)+a[k+1:],st,n-1,path+((i,k),))
    return list(rec(tuple(v)+(c,),{8},5,()))
def installations():
    prop=abstract()
    paths={t:enumerate_installs(v) for t,v in cfg['roots'].items()}
    plain=set.intersection(*[{s for s,p,v in z} for z in paths.values()])
    c,={v[0]^v[1]^v[6] for v in cfg['roots'].values()}
    layouts=sorted(h for s in plain for h in permutations(s) if h[2]==c and [B(128,x) for x in h]==prop)
    print('Common stocks',sorted(plain),'ordered installations',len(layouts))
    # Fixed calibration in the declared menu. Core supplies the actual decoder.
    probes=[(i,1<<j) for i in (0,1,3,4) for j in (0,1)]
    cols=[[B(s[i],x) for s in layouts] for i,x in probes]
    r=core('placement',records=[0]*len(layouts),targets=layouts,probes=cols)['repair']
    selected=[probes[j] for j in r['probes']]
    signatures=classes(tuple(cols[k][i] for k in r['probes']) for i in range(len(layouts)))
    assert r['record_ids']==signatures
    codewords=[list(k) for k in zip(*(cols[j] for j in r['probes']))]
    key=signatures[codewords.index(cfg['calibration'])]
    decoded=runprog('placementRead',r['decoder'],list(range(len(layouts))))
    H=layouts[decoded[key]]
    assert codewords[decoded[key]]==cfg['calibration']
    # Strengthen to every fixed probe of one named actor by any profile.
    cuts={}
    for i,x in product(range(5),range(256)):
        col=tuple(B(h[i],x) for h in layouts)
        if len(set(col))>1:cuts.setdefault(min(col,tuple(1-b for b in col)),(i,x))
    tested=Counter()
    for s in combinations(cuts,r['minimum']-1):
        tested[len(set(zip(*s)))]+=1
    assert max(tested)<len(layouts)
    # First identify the common stock, then the B,D,E permutation in three adaptive tests.
    def decision(ids):
        if len(ids)==1:return ids[0]
        col=min((c for c in cuts if len({c[k] for k in ids})>1),
                key=lambda c:abs(len(ids)-2*sum(c[k] for k in ids)))
        i,x=cuts[col]
        return [i,x]+[decision([k for k in ids if B(layouts[k][i],x)==j]) for j in [0,1]]
    adaptive=decision(list(range(len(layouts))))
    depths=[]
    for i,z in enumerate(layouts):
        leaf=adaptive;n=0
        while isinstance(leaf,list):
            n+=1;leaf=leaf[2+B(z[leaf[0]],leaf[1])]
        assert leaf==i
        depths.append(n)
    assert max(depths)==(len(layouts)-1).bit_length()
    print('Fixed calibration',selected,'answer',H,'cost',r['minimum'],'optimal subsets',r['optimal_count'],'universal cuts',len(cuts),'one fewer',tested,'adaptive',Counter(depths))
    place={}
    for t,choices in paths.items():
        good=[(p,v) for s,p,v in choices if set(s)==set(H)]
        # Ascending final roster, then descending actor address sequence, then lexical path.
        p,v=min(good,key=lambda k:(len(k[0]),k[1],tuple(-i for i,j in k[0]),k[0]))
        place[t]=dict(path=p,slots=[v.index(x) for x in H],bank=v,count=len(good),total=len(choices))
        print(t,place[t])
    save('evidence/installation.json',dict(layouts=layouts,stock=sorted(plain),calibration=selected,keys=codewords,alternativeTests=list(cuts.values()),adaptive=adaptive,oneLess=tested,paths=place))
    return list(H),place

def orbit(t,H,plan):
    roots=cfg['roots'][t];v=plan['bank'];x0=v[7]
    reached={x0}
    while True:
        z=reached|{x^a for x in reached for a in H if B(x,a)}
        if z==reached:break
        reached=z
    domain=sorted(reached)
    # Core comparison receives just the actual Gram table and recursive XOR terms.
    terms=list(range(8));sym=list(roots)
    for x in list(v)+domain:
        if x in sym:continue
        k,*js=bases[t][x]
        for l in js:
            terms.append([k,l]);sym.append(sym[k]^sym[l]);k=len(terms)-1
    comparison=[''.join(str(B(i,j)) for j in roots) for i in roots]
    co=core('profiles'+t,'comparison',comparison=comparison,terms=terms,probes=[sym.index(h) for h in H])
    assert co['rank']==8
    # Construct each actual profile using the generated path. No numeric transition table.
    lines=model(t);names=[f'p{i}' for i in range(8)]
    lines+=['born = other(p0,p1)','silent = other(born,p6)']
    names.append('silent')
    proofs=['prove covers([0,0],[1,compare([p0],[p1])])','refute covers([0,0],[1,compare([born],[p6])])']
    for k,(i,j) in enumerate(plan['path']):
        a,x=names[i],names[j]
        lines+= [f'b{k} = compare([{a}],[{x}])',f'y{k} = other({a},{x})']
        names[j]=f'y{k}'
    axes=[names[j] for j in plan['slots']]
    lines+=['case orbit = '+arr(expr(t,x) for x in domain)]
    tr=arr(f'turn({x})' for x in axes)
    for i,a in enumerate(axes):lines+=[f'read h{i} = compare({a},orbit)']
    lines+=['read joint = change(h0,h1)',f'future = compile(orbit,h0,{tr})',
            'hidden = perp([h0,h1,h2,h3])']
    proofs+=[f'prove covers({arr([0]*(1+len(plan["path"])))},{arr([1]+["b"+str(k) for k in range(len(plan["path"]))])})',
             f'refute reuse(orbit,h0,{tr})',f'prove reuse(orbit,future,{tr})',f'prove compile(orbit,h0,{tr},{len(domain)})','prove perp([h0,h1,h2,h3])','prove derive([h0,h1],joint)']
    v=lang('Orbit'+t,'\n'.join(lines+proofs))
    machine=v['future']
    assert machine['class_of']==list(range(len(domain))) and machine['is_reversible']
    guards=[[v['h'+str(i)][k] for i in range(len(H))] for k in range(len(domain))]
    assert all(''.join(map(str,col))==co['records'][sym.index(x)] for col,x in zip(guards,domain))
    return {x:tuple((col[i],domain[machine['transitions'][i][k]]) for i in range(len(H))) for k,(x,col) in enumerate(zip(domain,guards))}
if __name__=='__main__':
    axes,prep=installations()
    for t in prep:print(orbit(t,axes,prep[t]))


def section():
    available=[i for i in range(1,256) if not charge(i)]
    pairs=[]
    while available:
        a,b=next((i,j) for i in available for j in available if B(i,j))
        pairs.append((a,b))
        available=[x for x in available if not (B(x,a) or B(x,b))]
    assert len(pairs)==4
    x=[sum(B(v,b)<<i for i,(a,b) in enumerate(pairs)) for v in range(256)]
    z=[sum(B(v,a)<<i for i,(a,b) in enumerate(pairs)) for v in range(256)]
    assert all((x[v]&z[v]).bit_count()%2==charge(v) for v in range(256))
    assert all(((x[v]&z[w])^(x[w]&z[v])).bit_count()%2==B(v,w) for v,w in product(range(256),repeat=2))
    print('Generated signed section',pairs)
    return pairs

def native_phase(H,names):
    # Column j,a is one exactly when the j-th paid actor is a. E and padding vanish.
    lines=model('E')+['read z = '+arr([0]*len(names)),'read u = '+arr([1]*len(names))]
    prior=['z']*4;p='z'
    for i,j in combinations(range(4),2):
        lines.append(f'read b{i}{j} = read([z,u],compare([{expr("E",H[i])}],[{expr("E",H[j])}]))')
    for k in range(max(map(len,names))):
        nex=[]
        for i in range(4):
            r=f'r{k}{i}';s=f's{k}{i}'
            lines.extend([f'read {r} = '+arr(int(w[k:k+1]==abc[i]) for w in names),f'read {s} = other({r},{prior[i]})'])
            nex.append(s)
            for j in range(i+1,4):
                t=f't{k}{i}{j}'
                lines.append(f'read {t} = other({p},change(b{i}{j},change({r},{prior[j]})))')
                p=t
        prior=nex
    lines+=['read phase = '+p,'refute covers(z,phase)','prove force(z,0,phase,"free")']
    return lang('Phase','\n'.join(lines))['phase']

