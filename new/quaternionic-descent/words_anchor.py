"""Duplication and sharp sparse repair on a spectator-preserving native lift."""
from collections import Counter, deque
from hashlib import sha256
from pathlib import Path
import json, re, subprocess, sys, tempfile
from bank import V, B, axes, actors, eta, here
from occurrence import rpc

assert __debug__

def word_table():
    # Original left-regular signed representation plus one explicit spectator.
    lines=(here/'native-bank.obl').read_text().splitlines()[:4]
    lines+=['word w0 = word("IIIIIIIII")','word marker = word("IIIIIIIIX")']
    for i in axes:
        x=''.join('X' if i==j else 'I' for j in axes)+'I'
        z=''.join('Z' if eta(i,j) else 'I' for j in axes)+'I'
        lines.append(f'word w{i} = word("{x}", "{z}")')
    for x in V:
        if x and x not in axes:lines.append(f'word w{x} = enact(w{x&-x}, w{x&(x-1)})')
    lines+=['word minusword = enact(w1, w1)']
    for x in V:lines.append(f'word w{x+256} = enact(minusword, w{x})')
    for x in range(512):lines.append(f'word r{x} = enact(w{x}, marker)')
    ordered=', '.join(f'w{x}, r{x}' for x in range(512))
    lines.append('case states = ['+ordered+']')
    names=', '.join(f'enact(w{a})' for a in actors)
    for key,supp in [('old',[0,1]),('once',[3]),('failed',[0,3]),('joint',[0,1,3]),('flat',[0,1,13])]:
        lines.append('read '+key+' = '+str([int(i in supp) for i in range(1024)]))
        lines.append(f'{key}q = compile(states, {key}, [{names}])')
    lines+=['read target = '+str([i%2 for i in range(1024)]),
            'read pairlabel = '+str(list(range(1024))),
            'refute covers(oldq,target)','prove covers(onceq,target)',
            'refute covers(onceq,pairlabel)','refute covers(failedq,target)',
            'prove covers(jointq,pairlabel)','prove covers(flatq,target)','refute covers(flatq,pairlabel)']
    return '\n'.join(lines)+'\n'

def all_words(exe):
    src=here/'words_anchor.obl'
    assert src.read_bytes().startswith((here/'native-plane.obl').read_bytes())
    entries=json.loads(subprocess.check_output([exe,'dict']))['payload']['result']['entries']
    vocab={e['token'] for e in entries}
    tokens=re.findall(r'\b[a-z_]+\b',re.sub(r'#.*','',src.read_text()))
    assert len(vocab)==32 and vocab<=set(tokens)
    result=rpc(exe,src)
    assert rpc(exe,src)==result
    v=result['values']
    assert v['twinned']['class_of']==v['handle']==[0,0,1,1,2,2,3,3]
    assert v['twinned']['is_reversible']
    assert v['actual']==v['decision']==[0,1]*4
    assert v['prev']['phase']==v['bb']['phase']==v['aa']['phase']==2
    assert v['next']['phase']==0 and v['lab']['ends']==['a','b']
    assert v['u']==v['ab']==v['pair'][0]
    assert result['derived_hyperedges']['c']==['lac','lcb','lca']
    j=[t['evidence'] for t in result['judgments']]
    assert len(j)==51 and j[29]['collision']==j[30]['least_twin']==j[-1]['collision']==[0,1]
    assert j[29]['supplement_labels']==2
    assert all(j[31+i]==dict(status='free',least_false=2*i,least_true=2*i+1) for i in range(4))
    assert j[35]['status']=='infeasible' and j[46]['gates_used']==j[47]['j_w']==0
    # Vary only the custodian pairing. Both tags are physically possible
    # behind each actually observed pair of profiles.
    for i in range(8):
        assert tuple(v[k][i] for k in ['first','second','moving'])==tuple(
            v[k][i^1] for k in ['first','second','moving'])
        assert v['actual'][i]!=v['actual'][i^1]
    print('all 32 words, 51 judgments twice, owner free on each twin, least collision 0,1')

def reach(exe):
    v=rpc(exe,here/'native-bank.obl')['values']
    ts=v['whole']['transitions']
    assert v['whole']['class_of']==list(V)
    assert all(ts[i][x]==x^(a*B(a,x)) for i,a in enumerate(actors) for x in V)
    todo=set(V)
    orbits=[]
    while todo:
        x=min(todo)
        C={x}
        while True:
            D=C|{t[y] for y in C for t in ts}
            if C==D:break
            C=D
        assert C<=todo
        orbits.append(len(C))
        todo-=C
    assert sorted(orbits)==[1,120,135]
    print('turn-only minimum support 3 on orbits',orbits)

def mul(x,y):
    return x^y^(eta(x&255,y&255)<<8)

def inv(x):
    return x^(eta(x&255,x&255)<<8)

def detector_checks(exe):
    src=word_table()
    with tempfile.TemporaryDirectory() as td:
        p=Path(td)/'bank.obl'
        p.write_text(src)
        r=rpc(exe,p)
        assert r==rpc(exe,p)
    v=r['values']
    print('signed marker source sha256',sha256(src.encode()).hexdigest())
    for k,n in [('old',512),('once',513),('failed',512),('flat',768),('joint',1024)]:
        z=v[k+'q']
        assert z['is_reversible'] and z['num_classes']==n
        assert all(len(set(row))==n for row in z['transitions'])
        print(k,'support',sum(v[k]),'future classes',n)
    # Under the full repair all rows are distinct, so the actual quotient
    # recovers the full transition table. The spectator never participates.
    tr=v['jointq']['transitions']
    assert v['jointq']['class_of']==list(range(1024))
    for a,t in zip(actors,tr,strict=True):
        assert all(t[i]==2*mul(i//2,a)+i%2 for i in range(1024))
    dist={0:0}
    Q=deque([0])
    while Q:
        x=Q.popleft()
        for t in tr:
            y=t[2*x]//2
            if y not in dist:
                dist[y]=dist[x]+1
                Q.append(y)
    assert Counter(dist.values())=={0:1,1:120,2:391}
    assert Counter(dist[x]+dist[inv(x)] for x in dist)=={0:1,3:240,4:271}
    print('charged enacted moves 122880, distance 1+120+391, round trips 0/3/4')
    # Interrogate, undo, repeat. Raw address u is any signed displacement.
    # A detector high at identity and at J_1 on the second sheet.
    seen=set()
    cycles=[]
    for u in dist:
        if u in seen:continue
        cycle=[u]
        while mul(cycle[-1],1)!=u:cycle.append(mul(cycle[-1],1))
        assert len(cycle)==4
        cycles.append(cycle)
        seen.update(cycle)
    assert len(cycles)==128
    checker=[a for cycle in cycles for a in cycle[::2]]
    order=[cycle[j] for j in range(4) for cycle in cycles]
    assert len(set(order))==512
    counts=Counter()
    def find(replies,initial,full):
        seen=set()
        for u in initial:
            seen.add(u)
            if u in replies:
                hits={u}
                for a in [1,inv(1)]:
                    t=mul(u,a)
                    if t not in seen:
                        seen.add(t)
                        if t in replies:hits.add(t)
                if len(hits)==2:
                    head=next(k for k in hits if mul(k,1) in hits)
                    return head,1,len(seen)
                return u,0,len(seen)
        if full:return order[-1],0,len(seen)
        return None,0,len(seen)
    for x in dist:
        s=inv(x)
        for b in [0,1]:
            replies={u for u in dist if v['joint'][2*mul(x,u)+b]}
            assert replies==({s,mul(s,1)} if b else {s})
            a,c,k=find(replies,checker,False)
            assert c==b
            counts['owner']=max(counts['owner'],k)
            a,c,k=find(replies,order[:-1],True)
            assert (a,c)==(s,b)
            counts['full']=max(counts['full'],k)
    assert counts=={'owner':258,'full':511}
    print('all 1024 hidden starts, adaptive owner 258 full 511, fixed 512')

if __name__=='__main__':
    exe=sys.argv[1]
    all_words(exe)
    reach(exe)
    detector_checks(exe)
