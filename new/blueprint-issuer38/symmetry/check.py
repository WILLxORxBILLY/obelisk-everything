"""Actual installed-head mark tests. Requires OBL and FINITE paths."""
import tempfile,os,sys,collections,json,itertools,math
from functools import lru_cache
from pathlib import Path
root=Path(__file__).resolve().parent
out=tempfile.TemporaryDirectory()
os.environ['DEST']=out.name
sys.path.insert(0,str(root.parents[1]/'blueprint-derive/compiler'))
import tools25 as a
bp=root.parents[1]/'blueprint-installed37'
D=json.loads((bp/'generated/install.json').read_text())
def literal(x):
    def eta(y):return sum(((1<<i|r&((1<<i)-1))&y).bit_count() for i,r in enumerate(a.cfg['form']) if x>>i&1)%2
    return ''.join('IXZJ'[(x>>i&1)+2*eta(1<<i)] for i in range(8))
def native(tag):
    K=D[tag]['clique'];x=K[0];D0=[x^z for z in K[1:]]
    names={z:f'p{i}' for i,z in enumerate(a.cfg['roots'][tag])}
    s=(bp/'native'/('Station'+tag+'.obl')).read_text().split('case listpost')[0].strip().splitlines()
    for l in s[4:]:
        n=l.split()[0];names[int(n[1:])]=n
    h=[names[k] for k in D0]
    def add(n,expr):s.append('read '+n+' = '+expr);return n
    def red(op,L):
        acc=L[0]
        for v in L[1:]:acc=f'{op}({acc},{v})'
        return acc
    def vec(n,vs):return add(n,a.arr(vs))
    s+=['case curr = '+a.arr(h),'case prev = '+a.arr(h[-1:]+h[:-1])]
    vec('wanted',[1]+[0]*6);vec('ones',[1]*7)
    add('own','compare(p0,curr)');add('prior','compare(p0,prev)')
    ds=[];vs=[];ts=[];neg=[]
    for i in range(8):
        d=add(f'd{i}',f'compare(p{i},curr)');v=add(f'v{i}',f'compare(p{i},prev)')
        ds.append(d);vs.append(v);ts.append(add(f't{i}',f'change({d},{v})'))
        # Extra launch-aware predicate for support inclusion
        u=vec(f'x{i}',[f'compare(p{i},p0)']*7)
        neg.append(add(f'neg{i}',f'other(ones,change(other({v},{u}),other(ones,other({d},{u}))))'))
    def pair(X):
        return red('other',[f"change({X[i]},{red('other',X[:i])})" for i in range(1,8)])
    add('vt',red('other',vs));add('tt',red('other',ts))
    add('vp',pair(vs));add('tp',pair(ts))
    add('mark','other(change(tp,other(ones,vt)),change(tt,other(vp,other(ones,vt))))')
    add('included',red('change',neg))
    s+=['refute covers([own,prior],wanted)','prove force(own,1,wanted,"free")',
        'prove force(mark,1,wanted,1)','prove force(mark,0,wanted,0)',
        'prove covers(included,wanted)','prove derive([mark],wanted)']
    s+=['launchW = word("'+literal(x)+'")']+[f'h{i} = word("{literal(y)}")' for i,y in enumerate(D0)]
    s+=['mm = enact(launchW,launchW)']
    fold=[];pair=[];suppressed=[]
    for i in range(7):
        acc='h'+str(i)
        for j in range(1,7):
            name=f'w{i}s{j}';s.append(f'{name} = enact({acc},h{(i+j)%7})');acc=name
        fold.append(f'enact({acc},"sign")')
        s+=[f'raw{i} = enact(h{i},launchW)',f'opposite{i} = enact(mm,raw{i})']
        pair.append(f'enact(raw{i},"sign")')
    vec('full',fold);vec('shorter',pair)
    s+=['refute covers(full,wanted)','refute covers(shorter,wanted)']
    r=a.lang('Roots'+tag,'\n'.join(s))
    assert r['mark']==r['included']==r['wanted']
    assert len(set(r['full']))==1 and len(set(r['shorter']))==2
    for i in range(7):
        assert (r[f'opposite{i}']['phase']-r[f'raw{i}']['phase'])%4==2
    print(tag,'mark',r['mark'],'cyclic signs',r['full'],'pair signs',r['shorter'])
    A=[[r['d%d'%i][j]+2*r['v%d'%i][j]+4*r['x%d'%i][j] for i in range(8)] for j in range(7)]
    masks=[{i for i,c in enumerate(row) if (c&1)^(c>>2)} for row in A]
    counts=collections.Counter()
    for suffix in itertools.permutations(range(1,7)):
        order=(0,)+suffix
        counts[sum(masks[order[j-1]]<masks[t] for j,t in enumerate(order))]+=1
    print(tag,'inclusions over all 720 orders',sorted(counts.items()),'tag supports',[sorted(s) for s in masks])
    return A
def audit():
    A=native('E')+native('U')
    expected=[int(i%7==0) for i in range(14)]
    # Generate candidates from measured triple signatures. No designated root labels.
    columns=[[int(any(mask>>j&1 for j in row)) for row in A] for mask in range(256)]
    zero=[0]*len(A)
    singles=[]
    for offset in range(0,256,12):
        fit=a.core('inc'+str(offset),records=zero,targets=expected,probes=columns[offset:offset+12])
        q=fit['repair']
        assert 'collision' in fit['current']
        if q.get('minimum')==1:
            assert q['optimal_count']==1
            singles.append(offset+q['probes'][0])
            assert a.runprog('decoder',q['decoder'],q['record_ids'])==a.classes(expected)
    assert singles==[36] and columns[36]==[1-y for y in expected]
    rows=[[sum(1 for j in row if j%4==v) for v in range(4)] for row in A]
    return rows
def achieve(x):
    n=sum((x>>(2*j+1))&1 for j in range(8));t=sum((x>>(2*j))&1&(x>>(2*j+1)) for j in range(8))
    return (math.comb(t,2)*(1+n)+t*(math.comb(n,2)+n+1))&1
def certify(rows):
    X=sorted(set((sum(z<<(2*j) for j,z in enumerate(p)),int(q%7==0)) for q,row in enumerate(rows) for p in set(itertools.permutations(sum(([i]*n for i,n in enumerate(row)),[])))))
    assert all(achieve(x)==v for x,v in X)
    P=[sum(((u>>k)&1)<<i for i,(u,v) in enumerate(X)) for k in range(16)]
    T=sum(v<<i for i,(u,v) in enumerate(X))
    z=dict(X)
    assert all(any(z[x] and not z.get(x^(1<<t),1) for x in z) for t in range(16))
    @lru_cache(None)
    def solve(s):
        mask=(1<<len(X))-1
        for i,row in enumerate(s):
            for j,b in enumerate(row):
                if b<2:mask&=P[2*i+j] if b else ~P[2*i+j]
        if mask&T==0 or mask&~T==0:return 0
        scores=[]
        for i,row in enumerate(s):
            if i and s[i-1]==row:continue
            for j,b in enumerate(row):
                if b!=2:continue
                choices=[]
                for v in (0,1):
                    t=list(s);r=list(row);r[j]=v;t[i]=tuple(r)
                    choices.append(solve(tuple(sorted(t))))
                scores.append(1+max(choices))
        return min(scores)
    ans=solve(((2,2),)*8)
    assert len(X)==7812 and ans==13
    print('Permuted response rows',len(X),'fixed bits 16 adaptive bits',ans,'DP states',solve.cache_info().misses)
    # Row reduction with signed witness tracking on the 7812 rows. Check the
    # selected relation independently against all 2517 monomial columns.
    C=[];B={}
    for d in range(5):
        for m in itertools.combinations(range(16),d):
            p=(1<<len(X))-1
            for i in m:p&=P[i]
            C.append(p)
            while p:
                j=p.bit_length()-1
                if j not in B:B[j]=p;break
                p^=B[j]
    y=T
    while y and y.bit_length()-1 in B:y^=B[y.bit_length()-1]
    assert y and len(C)==2517 and len(B)==2479
    w=1<<(y.bit_length()-1)
    for j in sorted(B):
        if (B[j]&w).bit_count()%2:w|=1<<j
    assert all((u&w).bit_count()%2==0 for u in C) and (w&T).bit_count()%2
    print('Degree 4 columns',len(C),'rank',len(B),'odd-target zero-moment witness',w.bit_count(),'rows. Degree 5 achieved.')
    a.save('evidence/odd.json',[x for i,x in enumerate(X) if w>>i&1])
    a.save('evidence/rows.json',rows)
if __name__=='__main__':
    certify(audit())
    a.save('evidence/inputs.json',a.native);a.save('evidence/core.json',a.corelog)
    print('Core',len(a.corelog),'programs',len(a.native),'mutants',sum(len(x['flips']) for x in a.native.values()))
    for sub in ('native','evidence'):
        files={x.name:x.read_bytes() for x in (a.out/sub).iterdir()}
        d=root/sub
        if '--write' in sys.argv:
            d.mkdir(exist_ok=True)
            for k,v in files.items():(d/k).write_bytes(v)
        assert files=={x.name:x.read_bytes() for x in d.iterdir()}
    out.cleanup()
