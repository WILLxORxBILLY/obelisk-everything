"""Local-address recurrence and the minimum blind trigger family. Run with -B."""
from pathlib import Path
from itertools import combinations, product
import json, sys, os, tempfile
if not __debug__:
    raise RuntimeError('checks require Python assertions')
here = Path(__file__).resolve().parent
work = tempfile.TemporaryDirectory(prefix='obl-cover-')
os.environ['DEST'] = work.name
sys.dont_write_bytecode = True
sys.path.insert(0, str(here.parents[1]/'blueprint-derive/compiler'))
import tools25 as a

def eta(x,y):
    return sum((y & ((1<<i)|(r&((1<<i)-1)))).bit_count() for i,r in enumerate(a.cfg['form']) if x>>i&1)%2

H = [x for x in range(256) if eta(x,x)]
assert len(H)==120
assert all(a.B(x,y)==eta(x,y)^eta(y,x) for x in range(256) for y in range(256))
def turn(x,y):
    return x^y if a.B(x,y) else y

def signed(actor,word,d=0):
    x,s = word
    return (actor^x,s^eta(actor,x)^d) if a.B(actor,x) else word

# Minimum installation for exactly six charged covering actors.
bits = {x:sum(1<<j for j,h in enumerate(H) if a.B(x,h)) for x in H}
full = (1<<120)-1
def first_menu(roots):
    stage = {frozenset(roots):[]}
    sizes=[]
    for depth in range(4):
        sizes.append(len(stage))
        for bag,path in stage.items():
            for A in combinations(sorted(bag),6):
                i,j,k,l,m,n = A
                if bits[i]|bits[j]|bits[k]|bits[l]|bits[m]|bits[n] == full:
                    assert depth==3
                    return path, sizes
        if depth<3:
            later={}
            for bag,path in stage.items():
                for i,j in combinations(sorted(bag),2):
                    if a.B(i,j) and i^j not in bag:
                        later.setdefault(bag|{i^j},path+[(i,j)])
            stage=later
    raise ValueError("no menu")

def setup(tag,path):
    rows=a.model(tag)
    refs={x:'p%d'%i for i,x in enumerate(a.cfg['roots'][tag])}
    for i,j in path:
        assert a.B(i,j) and i^j not in refs
        k='h%d'%(i^j)
        rows.append(f'{k} = produce({refs[i]},{refs[j]})')
        refs[i^j]=k
    rows.extend('x%d = '%h+a.expr(tag,h) for h in H)
    return rows,refs

def discovery(tag):
    roots=a.cfg['roots'][tag]
    path,sizes=first_menu(roots)
    rows,refs=setup(tag,path)
    actors=list(refs)
    rows+=['case starts = '+a.arr('x%d'%x for x in H)]
    for i,u in enumerate(refs.values()):
        rows.append(f'read c{i} = compare({u},starts)')
    rows+=['refute covers(c0,c1)','prove force(c0,1,c1,"free")']
    val=a.lang('Menu'+tag,'\n'.join(rows))
    columns=[]
    for i,u in enumerate(actors):
        hits=val['c%d'%i]
        assert hits==[a.B(u,x) for x in H]
        columns.append([0]+hits)
    # One dummy zero transcript stands for the silent branch.
    goal=[0]+[1]*len(H)
    r=a.core(tag+' trigger',records=[0]*len(goal),targets=goal,probes=columns)['repair']
    assert r['minimum']==6
    assert a.runprog(tag+' trigger execution',r['decoder'],r['record_ids'])==goal
    A=[actors[i] for i in r['probes']]
    kernel=[x for x in range(256) if all(not a.B(u,x) for u in A)]
    assert len(kernel)==4 and not set(kernel)&set(H)
    return path,A,dict(stages=sizes,products=path,actors=A,annihilator=kernel,optima=r['optimal_count'])

def issue(rows,refs):
    def apply(u,k):
        n='t%d'%len(rows)
        rows.append(f'{n} = turn({refs[u]},{k})')
        return n
    return apply

def proof_launches(tag,path,A):
    rows,refs=setup(tag,path)
    F=issue(rows,refs)
    w=A+[A[0]]
    answers=[[] for _ in range(6)]
    restored=[]; expect=[]
    for split in [0,1]:
        for x in H:
            v=['x%d'%x]*(1+split)
            prev=None
            for j,u in enumerate(w):
                i=j%len(v)
                if prev is not None:
                    answers[j-1].append(f'compare({prev},{v[i]})')
                prev=v[i]=F(u,v[i])
            for j in reversed(range(len(w))):
                i=j%len(v)
                v[i]=F(w[j],v[i])
            restored.extend(v)
            expect.extend([x]*len(v))
    for i,panel in enumerate(answers):
        rows.append('read s%d = '%i+a.arr(panel))
    rows+=['read truth = '+a.arr([i for i in [0,1] for x in H]),
           'case restored = '+a.arr(restored)]
    for j in range(8):
        rows.append(f'read back{j} = compare(p{j},restored)')
    ans='s0'
    for j in range(1,6):
        rows.append(f'read any{j} = other(other({ans},s{j}),change({ans},s{j}))')
        ans=f'any{j}'
    rows+=['refute covers([s0,s1,s2,s3,s4],truth)',
           'prove force(any4,0,truth,"free")',
           'prove covers(any5,truth)','prove force(any5,1,truth,1)',
           'prove force(any5,0,truth,0)',
           'decision = derive([s0,s1,s2,s3,s4,s5],truth)',
           'prove derive([s0,s1,s2,s3,s4,s5],truth)']
    val=a.lang('Alternation'+tag,'\n'.join(rows))
    assert val['any5']==val['truth']
    for j,u in enumerate(a.cfg['roots'][tag]):
        assert val['back%d'%j]==[a.B(u,x) for x in expect]
    collision=[x for i,x in enumerate(H,120) if not val['any4'][i]]
    # At a first differing launch of two versions B=1.
    for x in H:
        for s in (0,1):
            v=[(x,s),(x,s)]
            launch=v.copy()
            for j,u in enumerate(w):
                v[j%2]=signed(u,v[j%2])
            for j in reversed(range(len(w))):
                v[j%2]=signed(w[j],v[j%2],1)
            assert v==launch
    # Adaptive policy uses one actual old-grade receipt, then two commands at most.
    for x in H:
        for u in A:
            current=turn(u,x)
            if current==x:
                h=next(z for z in A if a.B(z,x))
                current=turn(h,current)
            assert a.B(current,x)==1 and a.B(current,current)==0
    return dict(prefix_misses=collision,expression=val['decision']['expr'])

def universal_pair(A):
    alphabet=list(product(range(2),A))
    word=[]
    for h,k in product(alphabet,repeat=2):
        word+=([h]+[k]*4+[h]*3 if h[0]==k[0] else [h]*4+[k]*4)
    assert set(zip(word,word[1:]+word[:1]))==set(product(alphabet,repeat=2))
    assert all(i[0]==j[0] or j[0]==k[0] for i,j,k in zip(word,word[1:]+word[:1],word[2:]+word[:2]))
    return word

def recurrence(tag,path,A):
    word=universal_pair(A)
    # Exhaust the common signed launches for the entire cyclic execution.
    for x,s in product(H,[0,1]):
        shared=(x,s); split=[shared]*2
        for i,u in word:
            assert shared==split[i]
            shared=signed(u,shared)
            split[i]=signed(u,split[i])
            assert shared==split[i]
        assert (x,s)==shared==split[0]==split[1]
    # Every singleton middle command that hits is exposed. Test every launch.
    for x in H:
        h=next(a0 for a0 in A if a.B(a0,x))
        assert a.B(turn(h,x),x)==1
    # Direct native control, shared and split with same public word.
    rows,refs=setup(tag,path)
    F=issue(rows,refs)
    x=next(z for z in H if a.B(z,A[0]))
    t='x%d'%x; v=[t,t]
    old=[]; mirror=[]; hits=[]
    for i,u in word:
        old.append(t);mirror.append(v[i])
        hits.append(f'compare({refs[u]},{t})')
        t=F(u,t);v[i]=F(u,v[i])
    # With matching old receipts, identical actor implies identical new.
    rows+=['case leftCol = '+a.arr(old+[t,t]),
           'case rightCol = '+a.arr(mirror+v),
           'read fires = '+a.arr(hits)]
    for i in range(8):
        rows+= [f'read left{i} = compare(p{i},leftCol)',
                f'read right{i} = compare(p{i},rightCol)',
                f'read diff{i} = other(left{i},right{i})']
    rows+=['read site = '+a.arr([i for i,u in word]),
           'refute covers(fires,site)','prove force(fires,1,site,"free")',
           'read empty = '+a.arr([0]*(len(word)+2)),
           'prove covers(empty,diff0)','refute covers(diff0,left0)']
    val=a.lang('Pairs'+tag,'\n'.join(rows))
    for j,p0 in enumerate(a.cfg['roots'][tag]):
        expected=[];g=x
        for i,u in word:
            expected.append(a.B(p0,g))
            g=turn(u,g)
        assert g==x
        assert val['left%d'%j]==val['right%d'%j]==expected+[a.B(p0,x)]*2
    return dict(steps=len(word),pairs=len(set(word))**2,hot=sum(val['fires']),launch=x)

def run():
    results={}
    for tag in ['E','U']:
        path,A,info=discovery(tag)
        info.update(proof_launches(tag,path,A))
        info.update(recurrence(tag,path,A))
        results[tag]=info
        print(tag,{k:v for k,v in info.items() if k!='expression'},flush=True)
    print('Core calls',len(a.corelog),'native files',len(a.native),'single reversals',sum(len(r['flips']) for r in a.native.values()))
    a.save('evidence/core.json',a.corelog)
    a.save('evidence/native.json',a.native)
    a.save('evidence/cover.json',results)
    for which in ('native','evidence'):
        dst=here/which
        if '--build' in sys.argv:
            dst.mkdir(exist_ok=True)
            for src in (a.out/which).iterdir():
                (dst/src.name).write_bytes(src.read_bytes())
        def read(folder):
            return {p.name:p.read_bytes() for p in folder.iterdir()}
        assert read(dst)==read(a.out/which)
if __name__=='__main__':
    run()
    work.cleanup()
