"""Positive turns on immutable versions of the nine stored grades. No sampling."""
from collections import Counter
from functools import reduce
from hashlib import sha256
from itertools import combinations
from pathlib import Path
import json,sys
if not __debug__:raise RuntimeError("Assertions needed")
HERE=Path(__file__).resolve().parent
B=[22,41,73,134,97,146,148,104]
H=[36,67,96,99,100]
def hit(x,y):
    return sum((a&y).bit_count() for i,a in enumerate(B) if (x>>i)&1)%2
def pack(xs):return json.dumps(xs,separators=(',',':'))
def fetch(root):
    def get(f):return json.loads((root/(f+'-replay.json')).read_text())
    fixed=get('simultaneous-axis')['simultaneous']
    paths=get('all-seeds-shortest')
    return ([[z['tag'],z['h'],z['ops'],z['final']] for z in fixed]+
            [[t,z['seed'],z['path'],z['final']] for t in ['E','U'] for z in paths[t]['paths']])
def rows(bank):
    for idx,(tag,seed,path,final) in enumerate(bank):
        init=([1,2,4,8,16,32,64,128] if tag=='E' else [14,13,11,7,16,32,64,128])+[seed]
        ht=lambda x:[i for i in H if hit(x,i)]
        avail=[j for j,v in enumerate(final) if v not in H]
        good=[j for j in avail if len(ht(final[j]))==2]
        t=7 if 7 in good else (good[0] if good else next(j for j in avail if len(ht(final[j]))==4))
        prep=[] if good else [[final.index(ht(final[t])[0]),t]]
        start=final[t]^(final[prep[0][0]] if prep else 0)
        assert len(ht(start))==2
        a,c=ht(start)
        b,d,e=[v for v in H if v not in (a,c)]
        order=[a,b,c,d,e]
        assert len({final.index(x) for x in order})==5
        for mode in [1,0]:
            op=[0,1,2,3,4,3]+([0,1,2] if mode else [2,1,0])
            test=[[final.index(order[i]),t] for i in op]
            stages=path+prep+test+prep+path[::-1]
            begin=len(path)+len(prep)
            data=init.copy()
            traces=[]
            for step,(i,j) in enumerate(stages):
                assert i!=j
                if step==len(path):assert data==final
                if step==begin: assert data[t]==start
                v,u=data[i],data[j]
                ok=hit(v,u)
                assert ok==(step!=begin+4)
                data[j]^=v*ok
                traces.append([i,j,v,u,ok,data[j]])
                if step==begin+8:assert data[t]==start
            assert data==init
            inner=traces[begin:begin+9]
            cuts=[start]+[z[-1] for z in inner]
            calls=[z[2] for z in inner if z[4]]
            inv=sum(x>y for j,y in enumerate(calls) for x in calls[:j])%2
            assert inv==mode
            assert Counter(calls)==Counter({a:2,b:2,c:2,d:2})
            assert hit(a,cuts[7])==mode==1-hit(a,cuts[8])
            yield dict(idx=idx,tag=tag,seed=seed,prep=(final[prep[0][0]] if prep else None),
                       initial=final[t],target=t,init=init,order=order,turns=len(path),begin=begin,
                       trace=traces,cuts=cuts,minus=mode)
def prove(data):
    # Pinned 270 pairs, excluding repeat audits on the ten simultaneous fixtures.
    D=data[20:]
    assert len(D)==540 and len(data)==560
    pairs=sorted({tuple(r['order'][::2][:2]) for r in D})
    print('first/last edges',pairs)
    print('layout count by successful writes',sorted(Counter(len(r['trace'])-1 for r in D[::2]).items()))
    for domain in (H,range(1,256)):
        for n in range(5):
            opts=[q for q in combinations(domain,n) if all(any(hit(i,a^c) for i in q) for a,c in pairs)]
            if opts:
                print('H' if domain==H else 'ambient','minimum',n,'menus',len(opts),'example',opts[0])
                assert n==(3 if domain==H else 2)
                break
    print('Adaptive tests, columns AC, read96(x), read35(x), y35, y64, y32, minus')
    raw=set()
    for r in D:
        x,y=r['cuts'][0],r['cuts'][7]
        a,b=hit(96,x),hit(35,x)
        d,e,h=hit(35,y),hit(64,y),hit(32,y)
        assert (d if a else e)==(d if b else h)==r['minus']
        raw.add((tuple(r['order'][::2][:2]),a,b,d,e,h,r['minus']))
    assert len(raw)==14
    assert len({(b,d,h) for _,a,b,d,e,h,_ in raw})==8
    for row in sorted(raw):print(*row)
    P=[{r['cuts'][7] for r in D if r['minus']==z} for z in (0,1)]
    assert P[0]&P[1]=={16,78}
    for value in sorted(P[0]&P[1]):
        print('cut 7 collision',value,
              [next((r['tag'],r['seed']) for r in D if r['minus']==z and r['cuts'][7]==value) for z in (0,1)])
    Q=[(j,i) for j in [0,7] for i in H]
    table=sorted({tuple(hit(i,r['cuts'][j]) for j,i in Q)+(r['minus'],) for r in D})
    assert len(table)==14
    def cover(U):
        d=[{tuple(t[i] for i in U) for t in table if t[-1]==z} for z in (0,1)]
        return not d[0]&d[1]
    for n in range(5):
        good=[tuple(Q[k] for k in S) for S in combinations(range(10),n) if cover(S)]
        print('nonadaptive',n,'valid menus',good)
        if n<4:assert not good
        else:assert ((0,96),(7,36),(7,99),(7,100)) in good and len(good)==4
    def decide(T,j,last=0):
        if len({t[-1] for t in T})<2:return True
        if j==0:return False
        return any(all(decide([t for t in T if t[i]==k],j-1,Q[i][0]) for k in (0,1))
                   for i in range(10) if Q[i][0]>=last and len({t[i] for t in T})==2)
    assert not decide(table,2) and decide(table,3)
    print('time ordered adaptive minimum 3 on 14 projected cases')
    # Extend beyond the two histories only as a falsification.
    base=[36,96,67,99,100]
    for order in [base]:
        for v in [128]:
            x=v;vs=[x]
            word=[2,1,0,3,4,3,2,1,0]
            for i,k in enumerate(word):
                m=hit(x,order[k]);assert (m==1)==(i!=4)
                x^=order[k]*m;vs.append(x)
            w=word[:4]+word[5:]
            actual=sum(a>b for i,b in enumerate(w)for a in w[:i])%2
            print('prefix swap',vs,'actual minus',actual,'prediction',hit(36,vs[7]))
            assert x==128 and hit(36,vs[7])!=actual
def grade(i):
    if not i:return 'other(p0,p0)'
    return reduce(lambda a,b:'other('+a+','+b+')',('p'+str(j) for j in range(8) if (i>>j)&1))
def emit(D):
    src=['# Two trajectories per case. The ninth stored value is an admitted seed.',
         'model Nine {',' port [p0,p1,p2,p3,p4,p5,p6,p7]',
         ' compare = '+pack([[hit(1<<j,1<<k) for k in range(8)] for j in range(8)]),'}']
    required=set(H)|{32}
    for r in D:
        required.update(r['init'])
        for t in r['trace']:required.update(t[2:4]+[t[-1]])
    src+=['g'+str(i)+' = '+grade(i) for i in sorted(required)]
    residuals=[]
    cuts=[]
    controls={}
    for n,r in enumerate(D):
        src.append('# '+str(r['idx'])+' '+r['tag']+' seed '+str(r['seed'])+' minus '+str(r['minus']))
        slots=['g'+str(i)for i in r['init']]
        series=[];errors=[]
        for k,(i,j,x,y,m,z) in enumerate(r['trace']):
            p,u=slots[i],slots[j]
            w='c'+str(n)+'j'+str(k)
            if k==r['begin']:series.append(u)
            spec=w+' = turn('+p+','+u+')'
            src.append(spec)
            if n==0 and k-r['begin'] in (0,4):
                controls[k-r['begin']]=(spec,w,p,u,x)
            slots[j]=w
            errors.append('other('+w+',g'+str(z)+')')
            if 0<=k-r['begin']<9:series.append(w)
        assert len(series)==10
        cuts.append(series)
        errors+=['other('+g+',g'+str(i)+')' for g,i in zip(slots,r['init'])]
        residuals.append(errors)
    def bank(name,items):src.append('case '+name+' = ['+','.join(items)+']')
    for i in range(10):bank('t'+str(i),[s[i] for s in cuts])
    for i in range(max(map(len,residuals))):
        bank('err'+str(i),[s[i] if i<len(s) else 'other(p0,p0)' for s in residuals])
    src+=['read zero = '+pack([0]*len(D)),
          'read one = '+pack([1]*len(D)),
          'read expected = '+pack([r['minus']for r in D])]
    src+=signed(D)
    # Error bit scans are split into rows to avoid a deep branch expression.
    for i in range(max(map(len,residuals))):
        f='zero' if not i else 'fault'+str(i-1)
        for j in range(8):f='branch(compare(p'+str(j)+',err'+str(i)+'),one,'+f+')'
        src.append('read fault'+str(i)+' = '+f)
    src+=['read x36 = compare(g36,t0)','read x96 = compare(g96,t0)',
          'read y36 = compare(g36,t7)','read y96 = compare(g96,t7)',
          'read y99 = compare(g99,t7)','read y100 = compare(g100,t7)',
          'read adapt = branch(x36,y36,branch(x96,y96,other(one,y100)))',
          'read recipe = change(change(y36,other(one,y100)),other(one,change(x96,y99)))',
          'read errA = other(adapt,relative)','read errB = other(recipe,relative)']
    src+=['# Marked role version at cut 7, calibrated by common occupied grades.',
          '# The evaluator forms both alternative probes and their inverses.',
          'pulse35 = turn(g96,g67)','pulse64 = turn(g100,g36)',
          'undo35 = turn(g96,pulse35)','undo64 = turn(g100,pulse64)',
          'read pre35 = compare(pulse35,t0)','read post35 = compare(pulse35,t7)',
          'read post64 = compare(pulse64,t7)','read post32 = compare(g32,t7)',
          'read two = branch(x96,post35,post64)',
          'read square = branch(pre35,post35,post32)',
          'read errTwo = other(two,relative)','read errSquare = other(square,relative)']
    for j in (0,4,5,7,8,9):
        for i in range(8):src.append(f'read t{j}b{i} = compare(p{i},t{j})')
    # Detect whether actor E issued a successful change via before and after grades.
    g='zero'
    for i in range(8):g=f'branch(other(t4b{i},t5b{i}),one,{g})'
    src.append('read changed5 = '+g)
    rec=lambda j:'['+','.join(f't{j}b{i}' for i in range(8))+']'
    src+=['prove force(zero,0,fault'+str(len(max(residuals,key=len))-1)+',0)',
          'prove force(zero,0,changed5,0)','prove force(zero,0,errA,0)','prove force(zero,0,errB,0)',
          'prove covers([x96,y36,y99,y100],relative)','refute covers('+rec(9)+',relative)',
          'refute covers(changed5,relative)','refute covers('+rec(4)+',relative)']
    src+=['prove force(zero,0,wrong,0)']
    if all(any(r['cuts'][7]==16 and r['minus']==b for r in D) for b in (0,1)):
        src.append('refute covers('+rec(7)+',relative)')
    src+=['prove force(zero,0,errTwo,0)','prove force(zero,0,errSquare,0)']
    return '\n'.join(src)+'\n',controls

def signs():
    # Compute a hyperbolic basis in the full data space. J denotes XZ, with J^2=-1.
    vs=list(range(1,256))
    pairs=[]
    while vs:
        u=vs[0];v=next(x for x in vs if hit(u,x))
        pairs.append((u,v))
        vs=[x for x in vs if not hit(u,x) and not hit(v,x)]
    assert len(pairs)==4
    code=[''.join("IXZJ"[hit(i,v)+2*hit(i,u)] for u,v in pairs) for i in range(256)]
    assert len(set(code))==256
    for i in range(256):
        for j in range(256):
            assert hit(i,j)==sum(a!=b and 'I' not in (a,b) for a,b in zip(code[i],code[j]))%2
    return pairs,{i:code[i] for i in H}
def signed(D):
    _,letters=signs()
    s=['# Compare a symbolic successful word to its grouped squares. No observed phase.']
    for i,l in letters.items():s.append('word a'+str(i)+' = word("'+l+'")')
    computed={}
    terms=[]
    for r in D:
        middle=r['trace'][r['begin']:r['begin']+9]
        w=tuple(t[2]for t in middle if t[4])
        if w not in computed:
            def product(items):
                return reduce(lambda a,b:f'enact({a},{b})',('a'+str(i) for i in items))
            name='signed'+str(len(computed))
            s.append(f'word {name} = enact('+product(w)+',enact('+product(sorted(w))+',"inv"))')
            computed[w]=name
        terms.append('enact('+computed[w]+',"sign")')
    s+=['read relative = ['+','.join(terms)+']','read wrong = other(relative,expected)']
    return s
def main():
    bank=json.loads((HERE/'layouts.json').read_text())
    data=list(rows(bank))
    prove(data)
    print('four formal word coordinates',signs())
    assert len(data)==560
    assert not any({35,32}&set(z[-1]) for z in bank[10:])
    for r in data:
        x=r['cuts'][0];u,v=(67,96) if hit(96,x) else (36,100)
        # The prepared target and temporary roles are disjoint in the live versions.
        actual=list(bank[r['idx']][-1])
        i,j=actual.index(u),actual.index(v)
        assert r['target'] not in [i,j] and hit(v,u)
        actual[r['target']]=r['cuts'][7]
        before=actual[:]
        actual[i]^=actual[j]
        assert hit(actual[i],actual[r['target']])==r['minus']
        assert hit(actual[j],actual[i])
        actual[i]^=actual[j]
        assert actual==before
    print('Two additional writes at cut 7, all 560 temporary probes and restores verified')
    src,_=emit(data)
    print('Nine.obl digest',sha256(src.encode()).hexdigest())
    print('syntax counts',[(x,src.count(x+'('))for x in ['turn','compare','enact','branch','change']])
    print('successful writes all and ten',sum(len(r['trace'])-1 for r in data[20:]),sum(len(r['trace'])-1 for r in data[:20]))
    if '--build' in sys.argv:(HERE/'Nine.obl').write_text(src)
    assert src==(HERE/'Nine.obl').read_text()
if __name__=='__main__':main()
