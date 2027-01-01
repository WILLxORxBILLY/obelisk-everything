"""Original Swift Core, actual profile actions, and hidden-denial derivatives."""
import hashlib,itertools,json,subprocess,sys,tempfile,re,os
from pathlib import Path
from collections import Counter

base=Path(__file__).resolve().parent
repo,exe,swift=map(lambda x:Path(x).absolute(),sys.argv[1:4])
write='--write' in sys.argv
def save(name,data):
    if write:(base/name).write_text(data)
    assert (base/name).read_text()==data,name
def store(name,v):
    save(name,json.dumps(v,separators=(',',':'),sort_keys=True)+'\n')
def sha(b):return hashlib.sha256(b).hexdigest()
commit='b2f02922558bfaf4bf1c8ac11f0aa12c6337d578'
core='3-studies/apps-and-tools/earlier/obelisk-core/Sources/'
def build(w):
    pins={'Finite':'23f6d516f84d2997aeff772179c8a9ba2c2ccae80161f2b68028d7bcd802ab85',
          'Sign':'712dac10d13c071b79f8f93a4f8afd4fc1f7c6d2705c9fc30d47084f534c4a82',
          'Wire':'c3cf087b51ef97e2056c79a4d9e3ffb7c1c4ddec9146b0dd041216d4f49ab9f2'}
    for k,h in pins.items():
        f=k+'.swift'
        orig=subprocess.check_output(['git','-C',repo,'show',commit+':'+core+f])
        assert sha(orig)==h
        if k=='Wire':
            assert orig.count(b'Darwin')==2
            orig=orig.replace(b'Darwin',b'Glibc')
        (w/f).write_bytes(orig)
        print('source',k,h)
    (w/'main.swift').write_text("""let frames = Frames()
while let line = try frames.next() {
    var input = Parser(line)
    let v = try input.parse()
    if CommandLine.arguments.count > 1 { print(try applyDecision(v, Budget()).json) }
    else { print(try finite(v, Budget()).json) }
}
""")
    env=dict(os.environ,TMPDIR=str(w))
    print(subprocess.check_output([swift,'--version'],env=env).decode().strip())
    subprocess.run([swift,'-use-ld=bfd','-warnings-as-errors','Finite.swift','Sign.swift',
                    'Wire.swift','main.swift','-o','core'],cwd=w,check=True,env=env)
    return w/'core'

G=[22,41,73,134,97,146,148,104]
abc='ABCDE'
H=[36,96,67,99,100]
def v(a,b):return (a&b).bit_count()%2
def cmp(a,b):return sum(v(b,g)for i,g in enumerate(G)if a>>i&1)%2
def turn(a,x):return x^a if cmp(a,x)else x
def norm(vals):
    d={}
    return [d.setdefault(x,len(d))for x in vals]
def arr(xs):return '['+','.join(map(str,xs))+']'
def xor(xs):
    a=list(xs)
    if len(a)==1:return a[0]
    m=len(a)//2
    return 'other('+xor(a[:m])+','+xor(a[m:])+')'
def native(w,file,lines):
    src='\n'.join(lines)+'\n'
    save(file+'.obl',src)
    def invoke(s,mode='run',exitcode=0):
        path=w/(file+'.obl')
        path.write_text(s)
        p=subprocess.run([exe,mode,path],capture_output=True)
        assert p.returncode==exitcode,(p.returncode,p.stderr[:500],p.stdout[:600])
        payload=json.loads(p.stdout)['payload']
        assert payload['input']['source_sha256']==sha(s.encode())
        return payload['result']
    check=invoke(src,'check')
    result=invoke(src)
    assert result==invoke(src) and result['all_satisfied']
    def twin(m):
        return m[0]+'\n'+('prove' if m[1]=='refute' else 'refute')+m[2]
    neg=invoke(re.sub(r'^(prove|refute)( .*)$',twin,src,flags=re.M),exitcode=2)
    q=result['judgments']
    assert neg['values']==result['values'] and len(neg['judgments'])==2*len(q)
    for i,row in enumerate(neg['judgments']):
        assert row['satisfied']==(i%2==0) and row['evidence']==q[i//2]['evidence']
    costs={k:src.count(k+'(')for k in ['compare','other','turn','change']}
    assert sum(check['paid_change_costs'].values())==costs['change']
    store(file+'.json',dict(judgments=q,occurrences=costs,sha=sha(src.encode()),bytes=len(src.encode())))
    print(file,len(q),'judgments twice and failing polarity twins',costs,sha(src.encode()))
    return result['values'],q
def orbit(r):
    S={128}
    while True:
        T=S|{turn(a,g)for a in H[:r]for g in S}
        if S==T:return sorted(T)
        S=T
def setup(grades):
    def bits(x):
        return xor('p'+str(i)for i in range(8)if x>>i&1)
    return ['model Grades {',' port '+arr('p'+str(i)for i in range(8)),
            ' compare = '+arr(G),'}']+['a'+a+' = '+bits(y)for a,y in zip(abc,H)]+[
            'g'+str(g)+' = '+bits(g)for g in grades]
def physical(w):
    """Use the actual native transforms and readings as input to the quota recursion."""
    gs=orbit(4)
    assert len(gs)==10 and len(orbit(5))==15
    lines=setup(gs)
    lines+=['case bank = '+arr('g'+str(g)for g in gs)]
    acts=arr('turn(a'+a+')'for a in abc[:4])
    for a in abc:lines+=['read h'+a+' = compare(a'+a+',bank)']
    signals=arr('h'+a for a in abc[:4])
    lines+=['read zero = other(hA,hA)','visible = compile(bank,hA,'+acts+')',
            'refute reuse(bank,hA,'+acts+')','prove compile(bank,hA,'+acts+',10)',
            'prove reuse(bank,'+signals+','+acts+')','prove reuse(bank,visible,'+acts+')',
            'prove covers('+signals+',visible)','prove covers(visible,'+signals+')',
            'prove force(hA,1,hB,"free")','refute derive([hA],hB)',
            'prove derive('+signals+',hE)','prove force(zero,0,other(hE,other(other(hA,hB),other(hC,hD))),0)']
    for a in abc[:4]:
        lines.append('refute reuse(bank,'+arr('h'+b for b in abc[:4] if b!=a)+','+acts+')')
        for g in gs:lines+=['n'+a+str(g)+' = turn(a'+a+',g'+str(g)+')']
        lines+=['case after'+a+' = '+arr('n'+a+str(g)for g in gs)]
        for b in abc:
            key='out'+a+b
            expected='h'+b if b==a else 'other(h'+b+',h'+a+')'
            lines+=['read '+key+' = compare(a'+b+',after'+a+')',
                    'prove derive('+signals+','+key+')',
                    'prove force(zero,0,other('+key+','+expected+'),0)']
    values,proof=native(w,'Grades',lines)
    assert proof[1]['evidence']['class_of']==list(range(10))
    guards={}
    for i,g in enumerate(gs):
        for j,a in enumerate(abc):
            hit=values['h'+a][i]
            assert hit==cmp(g,H[j])
            if j<4:
                u=values['n'+a+str(g)]['coord']
                assert u==turn(H[j],g)
                for k,b in enumerate(abc):
                    assert values['out'+a+b][i]==cmp(u,H[k])
            else:u=g
            guards[g,a]=hit,u
    return guards

def closure(readings,acts):
    p=norm(readings)
    rows=[p]
    while True:
        q=norm((x,*(p[c[i]] for c in acts))for i,x in enumerate(p))
        if q==p:return rows
        p=q
        rows.append(p)
def counts(rows):
    return [len(set(row))for row in rows]
def first(p,t):
    return next(([i,j]for i,j in itertools.combinations(range(len(p)),2)
                 if p[i]==p[j]and t[i]!=t[j]),None)
def inputs(guards):
    def walk(word,g,parity):
        if len(word)==9:
            assert g==128 and word.count('E')==1
            assert parity==sum(a>b for i,a in enumerate(word)for b in word[i+1:] if 'E' not in (a,b))%2
            yield word,parity
            return
        if len(word)==4:
            hit,y=guards[g,'E']
            if not hit:yield from walk(word+'E',y,parity)
            return
        for a in abc[:4]:
            hit,y=guards[g,a]
            if hit and word.count(a)<2:
                flip=sum(b>a and b!='E' for b in word)%2
                yield from walk(word+a,y,parity^flip)
    words=dict(walk('',128,0))
    assert len(words)==44 and sum(words.values())==16
    P=list(dict.fromkeys(w[:i]for w in words for i in range(10)))
    N=len(P)
    assert N==231
    # Absent rows are never admitted just because the immediate comparison would pass.
    A=[[P.index(w+a) if w+a in P else N for w in P]+[N]for a in abc]
    S=[[i if j==N else j for i,j in enumerate(col[:-1])]for col in A]
    grade=[]
    for p in P:
        g=128
        for a in p:
            hit,g=guards[g,a]
            assert bool(hit)==(a!='E')
        grade.append(g)
    T=[words.get(p,-1)for p in P]
    V=closure([0]*N+[1],A)
    U=closure(T+[2],A)
    F=U[-1][:-1]
    L=V[-1][:-1]
    assert counts(U)==[4,22,59,69,76,83,86]
    assert counts(V)==[2,17,52,56,58,60,61]
    assert norm(tuple(sorted((w[len(p):],b) for w,b in words.items() if w.startswith(p)))for p in P)==F
    assert norm(tuple(sorted(w[len(p):]for w in words if w.startswith(p)))for p in P)==L
    assert first(F,grade)==first(L,grade)==None
    print('language',len(words),'signed terminals',sum(words.values()),'negative. Live prefixes',N)
    print('with diagnostic sink',counts(V),counts(U))
    return P,grade,T,A,S,F,L

def masks(P,grade,T,F,w):
    one=1<<45
    # Report 21 masks, without loading any history or transition file.
    match=[64,167943392]
    fields=[35325250844965,35225275306373,277294259264,1246748774593]
    keys=[sum(1<<(5*i+abc.index(a))for i,a in enumerate(p))for p in P]
    words=[k+one*v(k,match[0])*v(k,match[1])for k in keys]
    packed=[sum(v(k,m)<<i for i,m in enumerate(fields))for k in words]
    assert norm(zip(grade,packed))==F
    lines=setup(sorted(set(grade)))
    lines+=['case prefixGrades = '+arr('g'+str(g)for g in grade)]
    for j in range(45):
        lines+=['read x'+str(j)+' = '+arr(k>>j&1 for k in keys)]
    def term(mask):
        return xor('x'+str(j)for j in range(46)if mask>>j&1)
    lines+=['read x45 = change('+term(match[0])+','+term(match[1])+')']
    for i,m in enumerate(fields):lines+=['read r'+str(i)+' = '+term(m)]
    lines+=['read hB = compare(aB,prefixGrades)','read signal = other(hB,r0)',
            'read hA = compare(aA,prefixGrades)',
            'read fast = other(change(other(other(r0,r1),r2),r3),other(other(r0,r3),hA))',

            'read signedFuture = '+arr(F),'read observedGrade = '+arr(grade),
            'read allowedA = '+arr(int(p+'A'in P)for p in P),
            'prove covers(signedFuture,fast)','refute covers(fast,signedFuture)',
            'prove force(fast,0,allowedA,"free")','prove force(fast,1,allowedA,"free")',
            'prove derive([hB,r0],signal)','prove derive([hB,signal],r0)',
            'refute derive([signal],allowedA)','refute covers(signal,signedFuture)',
            'prove covers(signedFuture,signal)','prove force(signal,0,allowedA,"free")',
            'prove force(signal,1,allowedA,"free")',
            'prove covers([observedGrade,r0,r1,r2,r3],signedFuture)',
            'prove covers(signedFuture,[observedGrade,r0,r1,r2,r3])']
    d,q=native(w,'Signal',lines)
    assert [sum(d['r'+str(j)][i]<<j for j in range(4))for i in range(len(P))]==packed
    signal=d['signal']
    assert signal==[cmp(g,H[1])^(r&1)for g,r in zip(grade,packed)]
    return packed,signal,d['fast']

def compress(clauses):
    return tuple(sorted(set(clauses),key=lambda s:(len(s),s)))
def subst(clauses,lo,hi,s):
    """Endpoint 2*i+p names bit i XOR p. Enforce bit(lo) XOR bit(hi) = s."""
    L=[]
    for clause in clauses:
        J=set()
        for a,b in clause:
            if a//2==hi//2:a=lo^(a&1)^(hi&1)^s
            if b//2==hi//2:b=lo^(b&1)^(hi&1)^s
            if a==b:continue
            if a//2==b//2:break
            if a>b:a,b=b,a
            J.add((a&~1,b^(a&1)))
        else:
            if not J:return ((),)
            L.append(tuple(sorted(J)))
    return compress(L)
def solve(q,n):
    visits=0
    def branch(q):
        nonlocal visits
        visits+=1
        if not q:return [0]*n
        if not q[0]:return None
        k=len(q[0])
        U=Counter(p for c in q if len(c)==k for p in c)
        (lo,hi),_=U.most_common(1)[0]
        assert not lo&1 and lo//2<hi//2
        for s in ([1]if k==1 else [0,1]):
            z=branch(subst(q,lo,hi,s))
            if z is not None:
                z[hi//2]=z[lo//2]^(hi&1)^s
                return z
        return None
    return branch(q),visits
def reach(d,h):
    for p in itertools.combinations(range(len(d)),2):
        r={p}
        for _ in range(h):
            r|={tuple(sorted((a,b)))for i,j in r for a,b in zip(d[i],d[j]) if a!=b}
        yield tuple(sorted((2*i,2*j) for i,j in r))
def exact(P,grade,T,S,F,packed,z,fast):
    R=[F.index(i)for i in range(85)]
    D=[[F[col[i]]for col in S]for i in R]
    for i,p in enumerate(P):
        assert D[F[i]]==[F[c[i]] for c in S]
        assert len(p)==len(P[R[F[i]]])
    for i,r in enumerate(R):
        assert all(i==j or len(P[r])+1==len(P[R[j]])for j in D[i])
    sinks=[(i,j)for i,j in itertools.combinations(range(len(R)),2)
           if all(x==y or (x,y)==(i,j) for x,y in zip(D[i],D[j]))]
    assert sinks==[(8,9),(9,23),(9,25),(22,23),(23,39)]
    print('pair sinks',sinks)
    feats=[x|sum(cmp(y,g)<<(j+4)for j,y in enumerate(H[:4]))for x,g in zip(packed,grade)]
    assert norm(feats)==F and set(grade)==set(orbit(4))
    assert fast==[v(7,x)*v(8,x)^v(25,x)for x in feats]
    # Raw grades carry at most these affine variables on this orbit.
    for j in range(8):
        assert any(len({v(m,feat)^((g>>j)&1)for feat,g in zip(feats,grade)})==1
                   for m in range(0,256,16))

    pat=[]
    for mask in range(256):
        col=[v(mask,x)for x in feats]
        if mask==33:assert col==z
        rows=closure(col,S)
        assert (rows[-1]==F)==all(col[R[i]]!=col[R[j]]for i,j in sinks)
        pat.append(counts(rows))
    hits=[m for m,d in enumerate(pat)if d[-1]==85]
    assert len(hits)==32 and all(len(pat[m])==7 for m in hits)
    pair=first(closure(z,S)[-2],F)
    print('affine masks without offsets',hits,'depth 6. Late split for mask 33',pair,[P[i]for i in pair])
    clauses=compress(c for c in reach(D,2) if len(c)<=4)
    assert len(clauses)==436
    no,v2=solve(clauses,85)
    assert no is None
    print('depth two refuted by',len(clauses),'short pair clauses in',v2,'nodes')
    yes,v3=solve(compress(reach(D,3)),85)
    steps=closure([yes[c]for c in F],S)
    assert len(steps)==4 and steps[-1]==F
    print('depth three checked with',v3,'nodes',counts(steps),''.join(map(str,yes)))
    cheap=closure(fast,S)
    assert len(cheap)==4 and cheap[-1]==F
    print('native one-extra-product mask (7 AND 8) XOR 25',counts(cheap))
    store('horizon.json',dict(representatives=R,successors=D,sinks=sinks,prefixes=P,features=feats,
          maskCounts=pat,searchTable=yes,searchRounds=steps,fastTable=[fast[r]for r in R],fastRounds=cheap,signalRounds=closure(z,S),
          shortClauses=[[(x//2,y//2)for x,y in c]for c in clauses],nodes=[v2,v3]))

def swift_checks(tool,g,T,A,S,F,L,x,z,fast):
    n=len(F)
    probes=[[j>>i&1 for j in x]for i in range(4)]
    def req(a,b=F,c=S,**kw):return dict(records=norm(a),targets=b,actions=c,**kw)
    roles={
        'diagnosticLegal':req([0]*n+[1],L+[60],A),
        'diagnosticSigned':req(T+[2],F+[85],A),
        'empty':req([0]*n),
        'unsigned':req([t!=-1 for t in T],L),
        'signed':req(T),
        'grade':req(g,L),
        'gradeShortfall':req(g,probes=probes),
        'packet':req(list(zip(g,x))),
        'oneBit':req(z),
        'oneBitFast':req(fast)
    }
    def batch(queries,extra=[]):
        s=''.join(json.dumps(q,separators=(',',':'))+'\n' for q in queries)
        if not extra:save('finite.jsonl',s)
        r=subprocess.check_output([tool,*extra],input=s.encode())
        assert r==subprocess.check_output([tool,*extra],input=s.encode())
        return [json.loads(row)for row in r.splitlines()]
    got=dict(zip(roles,batch(roles.values()),strict=True))
    calls=[]
    outputs=[]
    def check(program,ids,target):
        calls.append(dict(program=program,ids=ids))
        outputs.append({'outputs':target})
    def decoder(answer,ids,target):
        if 'decoder'in answer:
            check(answer['decoder'],ids,target)
        else:
            pair=next([ids.index(key),j]for j,key in enumerate(ids)
                      if target[ids.index(key)]!=target[j])
            assert answer['collision']==pair
    store('swift.json',got)
    for name,q in roles.items():
        u=got[name]
        m=u['memory']
        rows=closure(q['records'],q['actions'])
        ids=rows[-1]
        assert m['ids']==ids and m['states']==len(set(ids))
        assert (ids==q['targets'])==(name not in ('empty','gradeShortfall'))
        assert u['target_ids']==q['targets'] and u['record_ids']==q['records']
        print('Swift',name,counts(rows),'initial',u['current'].get('collision','exact'),
              'closure',m['target'].get('collision','exact'))
        check(m['observe'],ids,q['records'])
        decoder(u['current'],q['records'],q['targets'])
        decoder(m['target'],ids,q['targets'])
        for act,col in zip(m['actions'],q['actions'],strict=True):
            check(act,ids,[ids[i]for i in col])
    repair=got['gradeShortfall']['repair']
    assert (repair['probes'],repair['minimum'],repair['optimal_count'])==([0,1,2,3],4,1)
    assert repair['record_ids']==F
    check(repair['decoder'],F,F)
    assert batch(calls,['apply'])==outputs
    print('Swift grade repair 4 of 4. applyDecision',len(outputs),'programs',
          sum(len(u['outputs'])for u in outputs),'answers twice')

with tempfile.TemporaryDirectory()as tmp:
    w=Path(tmp)
    print('CLI',sha(exe.read_bytes()))
    P,g,T,A,S,F,L=inputs(physical(w))
    x,z,fast=masks(P,g,T,F,w)
    exact(P,g,T,S,F,x,z,fast)
    swift_checks(build(w),g,T,A,S,F,L,x,z,fast)
