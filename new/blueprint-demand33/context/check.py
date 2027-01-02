"""Derive the controller from native responses. No pasted route table."""
from synth import *
from collections import Counter,defaultdict
import sys,os,json,tempfile,subprocess as sp
from pathlib import Path
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parents[1]/'blueprint-derive/compiler'))
temp=tempfile.TemporaryDirectory()
os.environ['DEST']=temp.name
import tools25 as t
if not __debug__:raise ValueError('keep assertions enabled')
write='--write' in sys.argv
def keep(f,body):
    if write:(here/f).write_text(body)
    assert (here/f).read_text()==body,f
def doc(f,obj):keep(f,json.dumps(obj,indent=2,sort_keys=True)+'\n')
def emit(name,lines):
    body='\n'.join(lines)+'\n'
    result=t.lang(name,body)
    keep(name+'.obl',body)
    return result
def machine(tag,bank):
    where={x:f'p{j}' for j,x in enumerate(bank)}
    def lin(x):
        return reduce(lambda a,b:f'other({a},{b})',[f'p{j}' for j in t.bases[tag][x]],'z')
    base=t.model(tag)+['z = other(p0,p0)']
    setup=['case allg = '+t.arr(lin(j) for j in range(256))]
    lines=base+setup+[f'read cmp{x} = compare({where[x]},allg)' for x in bank]
    rules=t.arr(f'turn({where[x]})' for x in bank)
    lines.extend(['read thin = cmp'+str(bank[0]),'machine = compile(allg,thin,'+rules+')',
        f'refute reuse(allg,thin,{rules})',f'prove reversible(allg,machine,thin,{rules})'])
    r=emit('Admission'+tag,lines)
    m=r['machine'];assert len(set(m['class_of']))==256 and m['is_reversible']
    def pol(x,y):return sum(r['cmp'+str(bank[i])][y] for i in t.bases[tag][x])%2
    def charge(x):
        ids=t.bases[tag][x]
        return (len(ids)+sum(pol(bank[i],bank[j]) for i,j in combinations(ids,2)))%2
    actors=[x for x in range(256) if charge(x)]
    assert actors==Q
    while len(where)<len(actors):
        count=len(where)
        for a,b in combinations(sorted(where),2):
            c=a^b
            if c not in where and pol(a,b):
                base.append(f'g{c} = produce({where[a]},{where[b]})');where[c]=f'g{c}'
        assert count<len(where)
    pre=base+setup+['read wprobe = compare(p0,allg)','full = compile(allg,wprobe,'+t.arr(f'turn({where[x]})' for x in actors)+')','refute perp([wprobe])']
    got=emit('Closure'+tag,pre)
    assert all(got['g'+str(x)]['answers']==[pair(x,y) for y in bank] for x in Q if x not in bank)
    full=got['full'];classes=full['class_of'];inverse={v:j for j,v in enumerate(classes)}
    rows={x:[inverse[row[j]] for j in classes] for x,row in zip(actors,full['transitions'])}
    assert len(inverse)==256 and all(rows[x][y]==turn(x,y) for x in Q for y in range(256))
    print(tag,'native root closure, generated actors, full transitions',len(classes),len(actors),len(actors)*256)
    return lambda x,y:rows[x][y]
def cover(act):
    assert len(Z)==600 and len(H)==100
    inside={a:{x for x in range(256) if act(a,x) in L} for a in Q}
    visible={a:{act(a,x) for x in H} for a in Q}
    reach=defaultdict(list)
    distribution=Counter()
    for a in Q:
        assert not any(set(t)<=inside[a] for t in Z)
        for b in Q:
            contexts=tri(visible[a]&inside[b])
            distribution[len(contexts)]+=1
            for line in contexts:reach[tuple(sorted(act(a,x) for x in line))].append((a,b))
    assert set(reach)==set(Z) and {len(p) for p in reach.values()}=={72}
    assert distribution=={0:8200,6:3600,8:1800,9:800}
    print('settings to local contexts',sorted(distribution.items()),'72 words each')
    allplans=0
    for l,r in product(tri(A & set(Q)),tri(C & set(Q))):
        sq=square(l,r)
        p=Counter()
        for i,line in enumerate(sq):
            for w in reach[tuple(sorted(line))]:p[w]|=1<<i
        assert Counter(m.bit_count() for m in p.values())=={1:72,2:108,4:36}
        assert not any(m|p[b,a]==63 for (a,b),m in p.items())
        for i,j in product(range(3),repeat=2):
            g=sq[i][j];mask=63^(1<<i)^(1<<(3+j))
            choices=[(a,b,c) for (a,b),m in p.items() if m==mask for c in Q
                     if pair(b,c) and p[a,c]==63-mask]
            assert choices
            probes=[a for a in Q if all(pair(a,x)==pair(g,x) for line in sq for x in line)]
            assert len(probes)==6
            assert all(sum((pair(a,x)|pair(a,y))<<k for k,(x,y,z) in enumerate(sq))==mask for a in probes)
            allplans+=1
    print(allplans,'pivots with 2 settings, 3 actors, 6 charged probes')
def cache(bank,p):
    layer={frozenset(bank)};sizes=[]
    while layer:
        sizes.append(len(layer))
        winners=[S for S in layer if reduce(int.__or__,(p.get((a,b),0) for a,b in product(S,S)),0)==63]
        if winners:return sizes,len(winners)
        layer={S|{a^b} for S in layer for a,b in combinations(S,2) if pair(a,b) and a^b not in S}
def choose(tag,bank,act):
    p=masks(Q,square(),act)
    sizes,winners=cache(bank,p);print(tag,'immutable inventory layers',sizes,'covers',winners)
    front,plans=two(bank,p,act);print(tag,'two-rail setup layers',front,'winners',len(plans))
    assert (len(sizes)-1,len(front)-1)==((3,4) if tag=='E' else (1,3))
    options={}
    for ((root,ops),side,(a,b,x,y),m,n) in plans:
        for flip in [0,1]:
            for probe in bank:
                z=sum((pair(probe,u)|pair(probe,v))<<j for j,(u,v,w) in enumerate(square()))
                h=z^(63*flip)
                if (m|h)==63 and (n&h)==h:
                    options.setdefault(z,dict(root=root,ops=ops,order=[side,1-side],probe=probe,flip=flip))
    print(tag,'optimal installed-root OR masks',sorted(options))
    return options
def xor(bits):return reduce(int.__xor__,bits,0)
def signed(a,x,inverse=False):
    g,b=a;v,s=x
    return turn(g,v),s^(pair(g,v)&(b^eta(g,v)^int(inverse)))
def route(cfg,bank,l,m):
    work=[(cfg['root'],0),(bank[m^cfg['flip']],0)]
    start=work.copy()
    for t,a in cfg['ops']:work[t]=signed((a,0) if a else work[1-t],work[t])
    agents=[work[t] for t in cfg['order']]
    result=[(v,0) for v in l]
    for actor in agents:result=[signed(actor,x) for x in result]
    back=result
    for actor in reversed(agents):back=[signed(actor,x,True) for x in back]
    assert back==[(v,0) for v in l]
    for t,a in reversed(cfg['ops']):work[t]=signed((a,0) if a else work[1-t],work[t],True)
    assert work==start
    dest,flips=map(list,zip(*result))
    if not set(dest)<=L:return
    u,=[x for x in dest if x in A];v,=[x for x in dest if x in C]
    coeff=[int(x!=v)+2*int(x!=u) for x in dest]
    assert sorted(coeff)==[1,2,3]
    signs=[s^(eta(u,v) if k==3 else 0) for s,k in zip(flips,coeff)]
    assert xor(signs)==eta(*l[:2])
    return dict(grades=l,actors=[v for v,s in agents],actor_signs=[s for v,s in agents],mode=m,
                local=dest,local_basis=[u,v],signs=flips,parity=eta(*l[:2]),masks=coeff,outcome_signs=signs)
def plans():
    options={};setup={};routes={}
    for tag,b in zip('EU',(E,U)):
        act=machine(tag,b)
        if tag=='E':cover(act)
        options[tag]=choose(tag,b,act)
    joint,=set(options['E']) & set(options['U'])
    print('unique common selector',joint)
    for tag,b in zip('EU',(E,U)):
        c=setup[tag]=options[tag][joint]
        routes[tag]=[route(c,b,l,pair(c['probe'],l[0])|pair(c['probe'],l[1])) for l in square()]
        assert [r['parity'] for r in routes[tag]]==[0]*5+[1]
        print(tag,'program',c,'modes',[r['mode'] for r in routes[tag]])
    doc('routes.json',routes);doc('setup.json',setup)
    return setup,routes
def deploy(tag,bank,c):
    rows=[(list(l),m) for X in square() for l in permutations(X) for m in range(2)]
    n=len(rows);lines=t.model(tag)+['zz = other(p0,p0)']
    def prof(x):
        return reduce(lambda a,b:f'other({a},{b})',[f'p{j}' for j in t.bases[tag][x]],'zz')
    def term(expr):
        k='g'+str(len(lines));lines.append(k+' = '+expr);return k
    def read(expr):
        k='v'+str(len(lines));lines.append('read '+k+' = '+expr);return k
    def fold(vs):return reduce(lambda a,b:f'other({a},{b})',vs)
    def col(v):
        k='c'+str(len(lines));lines.append('case '+k+' = '+t.arr(v));return k
    def port(x):return 'p'+str(bank.index(x))
    zero=read(t.arr([0]*n));one=read(t.arr([1]*n))
    def fixed(a):return ([port(a)]*n,zero)
    reg=[fixed(c['root']),(['p'+str(m^c['flip']) for l,m in rows],zero)]
    for j in range(3):reg.append(([prof(l[j]) for l,m in rows],zero))
    x,y=[read(f"compare({port(c['probe'])},{col(vals)})") for vals,_ in reg[2:4]]
    mode=read(f'other(other({x},{y}),change({x},{y}))')
    supplied=read('compare(p0,'+col(reg[1][0])+')')
    if c['flip']:supplied=read(f'other({supplied},{one})')
    err=read(f'other({mode},{supplied})')
    lines.extend([f'prove covers([{x},{y}],{mode})',f'refute covers({x},{mode})',
                  f'refute covers({y},{mode})',f'refute force({mode},1,{err})',
                  f'tree = derive([{x},{y}],{mode})'])
    maps={sum(pair(x,i)*i for i in E):x for x in range(256)}
    @lru_cache(None)
    def cov(x):return term(prof(maps[x]))
    @lru_cache(None)
    def bits(exprs,mask):
        return read('compare('+cov(mask)+','+col(exprs)+')')
    def dot(u,v,fn):
        ans=[]
        for a in E:
            b=sum(fn(a,i)*i for i in E)
            if b:ans.append(f'change({bits(tuple(u),a)},{bits(tuple(v),b)})')
        return read(fold(ans))
    def update(aidx,zidx,inv):
        (u,s)=reg[aidx] if aidx>=0 else fixed(-aidx)
        (v,r)=reg[zidx]
        h=dot(u,v,pair);k=dot(u,v,eta)
        if inv:k=read(f'other({k},{one})')
        step=read(f'other({r},change({h},other({s},{k})))')
        reg[zidx]=([term(f'turn({a},{b})') for a,b in zip(u,v)],step)
    prog=[(-a if a else 1-j,j) for j,a in c['ops']]+[(a,j) for a in c['order'] for j in (2,3,4)]
    for a,z in prog:update(a,z,False)
    out=reg.copy()
    for a,z in reversed(prog):update(a,z,True)
    result=emit('Execute'+tag,lines)
    assert result['tree']['tree_change_cost']==1
    wrong=0
    for i,(l,m) in enumerate(rows):
        chosen=pair(c['probe'],l[0])|pair(c['probe'],l[1])
        assert result[mode][i]==chosen and result[err][i]==chosen^m
        def match(r,j,v,s):
            w,b=r[j]
            assert result[w[i]]['answers']==[pair(v,y) for y in bank] and result[b][i]==s
        for j,v in enumerate([c['root'],bank[m^c['flip']],*l]):match(reg,j,v,0)
        plan=route(c,bank,l,m)
        if plan is None:
            assert m!=chosen
            assert any(list(result[out[j][0][i]]['answers']) not in [[pair(v,y) for y in bank] for v in L] for j in [2,3,4])
            wrong+=1;continue
        for j,a,s in zip(c['order'],plan['actors'],plan['actor_signs']):match(out,j,a,s)
        for j,v,s in zip([2,3,4],plan['local'],plan['signs']):match(out,j,v,s)
    text='\n'.join(lines)
    print(tag,'72 cases, chosen 36, mode flips 36, flipped outside L',wrong,'turns each way',len(prog))
    print('source operators including audit and inverse',[(op,text.count(op+'(')) for op in ['compare','other','change','turn','produce']])
def products(routes):
    lines=t.model('E')
    for i in E:
        x=''.join('X' if i==j else 'I' for j in E)
        z=''.join('Z' if eta(i,j) else 'I' for j in E)
        lines.append(f'word w{i} = word("{x}", "{z}")')
    lines+= [f'word w{x} = enact(w{x&-x},w{x&(x-1)})' for x in range(1,256) if x not in E]
    triples=[l for p in routes.values() for v in p for l in (v['grades'],v['local'])]
    triples+= [[*v['local_basis'],xor(v['local_basis'])] for p in routes.values() for v in p]
    for i,(x,y,z) in enumerate(triples):
        lines.append(f'word k{i} = enact(w{x},w{y},w{z})')
    lines+=['case ab = [p0,p1]','read r = compare(p0,ab)','prove perp([r])']
    res=emit('Section',lines)
    for i,(x,y,z) in enumerate(triples):
        assert res['k'+str(i)]['phase']==2*eta(x,y) and x^y==z and not q(z)
    print('native ordered signed triples',len(triples))
def main():
    setup,routes=plans()
    products(routes)
    for tag,bank in zip('EU',(E,U)):
        deploy(tag,bank,setup[tag])
        # All four possible local outcomes. Reject a flipped orientation even at equal grades.
        normal=bad=flipped=0
        for plan in routes[tag]:
            f=plan['actors'][0]
            for u,v in product(range(2),repeat=2):
                labels=[s ^ (u if k&1 else 0) ^ (v if k&2 else 0) for k,s in zip(plan['masks'],plan['outcome_signs'])]
                assert xor(labels)==plan['parity']
                normal+=1
                bad+=int(xor(s ^ (u if k&1 else 0) ^ (v if k&2 else 0) for k,s in zip(plan['masks'],plan['signs']))!=plan['parity'])
                changed=[s^pair(f,x) for s,x in zip(labels,plan['grades'])]
                assert xor(changed)==plan['parity']
                flipped+=int(changed!=labels)
        assert flipped>0
        print(tag,'outcome controls',normal,'omitting local section breaks parity',bad,
              'same grades and parity but changed outcomes after sign flip',flipped)
    doc('evidence.json',t.native)
    print('passed',len(t.native),'native programs, reversed judgments',sum(len(v['flips']) for v in t.native.values()))
    print(sp.check_output(['lean','-DwarningAsError=true','Selector.lean'],cwd=here,text=True),end='')
if __name__=='__main__':
    import io,contextlib
    with contextlib.redirect_stdout(io.StringIO()) as stream:main()
    keep('replay.log',stream.getvalue())
    print('Verified native contexts 600, pivots 900, both banks, signed round trips, Lean')
