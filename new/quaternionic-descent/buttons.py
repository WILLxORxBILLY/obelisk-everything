"""Construct two-button operations, terminal scripts and classical prediction tests."""
from collections import deque,Counter
from itertools import product
from functools import cache
from pathlib import Path
import json,sys
from bank import V,actors,axes,B,q,eta,span,here
from calibration import J
from occurrence import rpc
import packed

assert __debug__
period=(2,4,8,32,128,64,16)
real=[a for a in V if a and not q(a)]

def make(squares):
    # Alice returns one bit for each of the four basis generators per
    # slot. The full signed character is determined by these eight bits.
    from cover import extra,decode
    sched=packed.schedule()[:4]
    settings=[]
    for j in range(6):
        current=[]
        for s in range(2):
            base=[]
            for h in [0,1]:
                k=s*2+h
                i=sched[k][j]
                x,y,z=[packed.mask(h,u) for u in packed.L[i]]
                assert eta(x,y)^packed.sumxor(squares[h][u] for u in (x,y,z))==(i==5)
                base.extend([x,y])
            current.append(base)
        settings.append(current)
    settings += [[[decode(x) for x in extra[s][j]] for s in [0,1]] for j in range(8)]
    rows=[]
    for a in settings:
        table=[]
        for s,base in enumerate(a):
            assert len(span(base))==16 and all(not q(x) for x in span(base))
            for i in range(1,16):
                x=0
                bit=0
                for j,y in enumerate(base):
                    if i>>j&1:
                        bit^=eta(x,y)
                        x^=y
                table.append([s,x,i<<(4*s),bit])
        rows.append(dict(basis=a,table=table))
    for s in [0,1]:
        known=set(squares[0])|set(squares[1])
        while True:
            n=len(known)
            for a in settings:
                known.update(span(known & set(span(a[s]))))
            if len(known)==n:break
        assert known==set(real)|{0}
    assert len(rows)==14
    return rows

def compile_controls(exe):
    data=rpc(exe,here/'native-bank.obl')['values']
    machine=data['whole']
    assert machine['class_of']==list(V) and machine['is_reversible']
    moves=dict(zip(actors,machine['transitions'],strict=True))
    def turn(a,x,inv):
        y=x%256
        return moves[a][y]+256*((x//256)^data['d'+str(a)][y]^(inv&data['b'+str(a)][y]))
    # Independent real matrix calculation. Check both values of each square
    # root and every column using (I±J_a)J_x = J_{x'}(I±J_a).
    for a in axes:
        for x in V:
            for inv in [0,1]:
                y=turn(a,x,inv)
                for j,(k,s) in enumerate(J[x]):
                    def pair(v0,v1):
                        c=Counter()
                        for b,t in (v0,v1):c[b]+=t
                        return c
                    u,t=J[a][k]
                    w,f=J[a][j]
                    h,l=J[y%256][w]
                    b,m=J[y%256][j]
                    sign=(-1)**(y//256)
                    assert pair((k,s),(u,s*t*(-1)**inv))==pair((b,m*sign),(h,f*l*sign*(-1)**inv))
    @cache
    def step(letter,state,inverse):
        s,x=state
        if letter=='a':
            if not s:x=turn(1,x,inverse)
        else:
            assert letter=='c'
            if not inverse:s^=1
            if not s:
                for a in (reversed(period) if inverse else period):x=turn(a,x,inverse)
            if inverse:s^=1
        return s,x
    def run(word,state,inv=False):
        for k in (reversed(word) if inv else word):state=step(k,state,inv)
        return state
    inputs=list(product(range(2),V))
    def order(letter):
        for n in range(1,257):
            if all(run(letter*n,z)==z for z in inputs):return n
        raise AssertionError
    power={k:order(k) for k in 'ac'}
    def inverse(w):return ''.join(a*(power[a]-1) for a in reversed(w))
    def paths(seed,inv=False):
        todo=deque([seed])
        result={seed:''}
        while todo:
            z=todo.popleft()
            for a in 'ac':
                y=step(a,z,inv)
                if y not in result:
                    result[y]=a+result[z] if inv else result[z]+a
                    todo.append(y)
        return result
    scripts=paths((0,6),True)
    orbit=paths((0,1))
    for d,labels,seed,inv in [(scripts,real,(0,6),True),(orbit,actors,(0,1),False)]:
        assert set(d)=={(s,x+256*b) for s,x,b in product(range(2),labels,range(2))}
        assert all(run(w,seed,inv)==z for z,w in d.items())
    # Implementation order is chronological, so h^-1 first, then a, then h.
    def rotate(s,x):
        h=orbit[s,x]
        return inverse(h)+'a'+h
    swap='c'+''.join(rotate(0,a+256) for a in reversed(period))
    assert all(run(swap,(s,x))==(1-s,x) for s,x in inputs)
    raw={}
    for s,a in product([0,1],actors):
        w=rotate(s,a)
        raw[f'{s}/{a}']=w
        for z in inputs:
            target=(s,turn(a,z[1],False)) if z[0]==s else z
            assert run(w,z)==target
    print('two positive buttons, orders',power,'mask orbit',len(orbit),'signed terminal orbit',len(scripts))
    print('all 122880 positive conjugations checked, swap length',len(swap),'longest turn',max(map(len,raw.values())))
    print('terminal length signed',max(map(len,scripts.values())),'unsigned',
          max(min(len(scripts[s,x]),len(scripts[s,x+256])) for s,x in product([0,1],real)))
    # Build the two reverse transitions on all 540 detector labels.
    table={str(s)+'/'+str(x):[list(step(k,(s,x),True)) for k in 'ac'] for s,x in scripts}
    return dict(period=period,orders=power,swap=swap,turns=raw,
                terminal={f'{s}/{x}':w for (s,x),w in scripts.items()},pullback=table)

def manifest(exe):
    settings=make(packed.native(exe))
    c=compile_controls(exe)
    c['alice']=settings
    print('reference menus',len(settings),'label counts',sorted(Counter(len(r['table']) for r in settings).items()))
    return json.dumps(c,sort_keys=True,separators=(',',':'))+'\n'

if __name__=='__main__':
    result=manifest(sys.argv[1])
    if len(sys.argv)==3:Path(sys.argv[2]).write_text(result)
    else:assert (here/'buttons.json').read_text()==result
