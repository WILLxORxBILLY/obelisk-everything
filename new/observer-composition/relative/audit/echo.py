"""Native and exact checks for 47. Replay with bash verify.sh."""
import os, sys, json
from pathlib import Path
from itertools import product,combinations
here=Path(__file__).resolve().parent
upstream=here/'../../quantum/native'
sys.path.insert(0,str(upstream))
import experiment as exe
os.chdir(upstream)
c=exe.Chart(8)
os.chdir(here)
assert __debug__
H=[96,132,164,131,195]
N=[55,86,105,231,239]
perp={a^b for a,b in combinations(N,2)}
E=[1,2,4,8,16,32,64,128]
U=[14,13,11,7,16,32,64,128]
B=[[c.B(i,j)for j in range(256)]for i in range(256)]
assert all(c.q(t) for t in E+U)
assert all(c.q(r) for r in perp)
assert all(B[i][k]==0 for i in H for k in perp)

def spec(bank):
    if bank==E:return [],(3,7,2,5,6)
    return [(0,1),(7,0)],(0,1,7,6,5)

def calls(bank,probe,fault):
    prep,(r,m,n,p,s)=spec(bank)
    # A hit with flag zero is left multiplication, flag one right multiplication.
    load=[(a,b,0)for a,b in prep]
    def inv(w):return [(i,j,1-t)for i,j,t in reversed(w)]
    mount=[(r,m,0),(n,m,0)]
    touch=[(m,r,0),(m,r,1-probe)]
    def sweep(f):return mount+[(m,p,f)]+inv(mount)
    w=load+sweep(0)+touch+sweep(1-fault)+inv(touch)+inv(load)
    return w,inv(w)

def mount_min(bank,tracked,maxbound):
    # Mark any residual when present. Never overwrite it afterward. Independent
    # binary tag h is pushed through the ACTUAL elementary basis changes.
    marks=[(-1,0)]
    if tracked:marks.extend((i,1<<i) for i,v in enumerate(bank) if v in perp)
    wave={(tuple(bank),r,h)for r,h in marks}
    seen=set(wave)
    sizes=[]
    for d in range(maxbound):
        sizes.append(len(wave))
        nxt=set()
        for state,r,h in wave:
            for j,k in enumerate(state):
                if k not in perp or tracked and j!=r:continue
                for i,a in enumerate(state):
                    if a^k not in H or tracked and not(h>>i&1):continue
                    free=[s for s,t in enumerate(state)if s!=i and s!=j and not B[k][t] and not(h>>s&1)]
                    assert not any(state[s]^state[t] in H and (state[s]^state[t])!=(a^k)
                                   for s,t in combinations(free,2)), (state,r,h,d)
            if d==maxbound-1:continue
            for i,j in combinations(range(8),2):
                if not B[state[i]][state[j]]: continue
                for a,b in [(i,j),(j,i)]:
                    if b==r:continue
                    new=list(state);new[b]^=new[a];new=tuple(new)
                    nxt.add((new,r,h^((h>>a&1)<<b)))
                    if tracked and r<0:
                        nxt.update((new,j,1<<j)for j,x in enumerate(new)if x in perp)
        wave=nxt-seen;seen|=wave
    return sizes

def model(bank):
    name='Echo'+('E' if bank==E else 'U')
    prep,(r,m,n,p,s)=spec(bank)
    order=prep+[(r,m),(n,m)]
    st=bank.copy()
    for i,j in prep:assert B[st[i]][st[j]];st[j]^=st[i]
    R,M,N,P,Q=[st[i] for i in (r,m,n,p,s)]
    K=R^M^N;X=M^N;Z=P^Q;Y=K^Z
    assert R in perp and X in H and Z in H and X!=Z
    assert B[R][M] and B[R][N] and B[K][P] and not B[K][Q]
    assert not any(B[R][v] for v in [P,Q,K,X,Z])
    assert not B[M][N] and not B[P][Q] and not c.q(Y)
    tracked=mount_min(bank,True,len(order))
    bare=mount_min(bank,False,2 if bank==E else 1)
    if bank==U:
        t=bank.copy();t[7]^=t[0]
        assert t[7] in perp and t[7]^t[1] in H and 32^64 in H and B[bank[0]][bank[7]]
    assert [len(tracked),len(bare)]==([2,2]if bank==E else[4,1])
    T=exe.Test(c)
    # E primary ports are used as the physical basis chart only.
    starts=list(map(T.profile,bank));words=list(map(T.word,bank))
    traces=[];flips=[];probes=[];tests=[];controls=[]
    for probe,fault in product(range(2),repeat=2):
        prog,undo=calls(bank,probe,fault)
        ww,gg=words[:],starts[:]
        def trace():
            v=[T.g[x]for x in gg];w=[T.w[x]for x in ww]
            assert [x for x,_ in w]==v
            return dict(grades=v,signs=[s for _,s in w])
        log=[trace()]
        def rel(a,b,wanted):
            d=T.times(a,T.inv(b))
            assert T.w[d]==(0,wanted)
            return T.sign(d)
        def step(i,j,t):
            assert B[T.g[gg[i]]][T.g[gg[j]]]
            gg[j]=T.turn(gg[i],gg[j])
            ww[j]=T.times(ww[j],ww[i])if t else T.times(ww[i],ww[j])
            log.append(trace())
        for h,op in enumerate(prog):
            if h==len(prep):
                original=ww[:];x=T.times(ww[m],ww[n]);z=T.times(ww[p],ww[s])
                assert T.w[x][0]==X and T.w[z][0]==Z
                y=T.times(T.inv(ww[r]),T.times(x,z))
                tests.extend([T.comm(x,z),T.comm(x,y),T.comm(y,z)])
                controls.extend([T.comm(x,ww[r]),T.comm(z,ww[r]),T.comm(y,ww[r])])
            step(*op)
            cut=h+1-len(prep)
            if cut==3:controls.append(rel(T.times(ww[p],ww[s]),y,0))
            if cut==5:controls.extend(rel(ww[i],original[i],0)for i in [r,m,n,s])
            if cut==7:probes.append(rel(ww[r],original[r],probe))
        # P,Q unchanged as profile at readout. Relative sign is the tested bit.
        flips.append(rel(ww[p],words[p],probe^fault))
        assert log[-1]['grades']==bank
        assert log[-1]['signs']==[(probe^fault)*int(i==p) for i in range(8)]
        for op in undo:step(*op)
        controls.extend(rel(a,b,0)for a,b in zip(ww,words))
        assert log==log[::-1]
        traces.append(dict(probe=probe,fault=fault,program=prog,log=log))
    assert all([x['grades']for x in row['log']]==[x['grades']for x in traces[0]['log']]for row in traces)
    T.test('hitPairs',tests,1)
    T.test('squareCheck',controls,0)
    T.test('sameReturn',flips,0,False)
    T.test('relativeOrientation',probes,0,False)
    T.test('aligned',[flips[0],flips[3]],0)
    T.test('disagree',[flips[1],flips[2]],1)
    T.lines+=['refute derive([relativeOrientation],sameReturn)']
    stats=T.run(name)
    # Basis gauge independence. All 256 original sign assignments, no fresh register.
    for trial in traces:
        for v in range(256):
            signs=[v>>i&1 for i in range(8)]
            raw=list(zip(bank,signs))
            for i,j,f in trial['program']:
                raw[j]=c.times(raw[j],raw[i]) if f else c.times(raw[i],raw[j])
            signs[p]^=trial['probe']^trial['fault']
            assert raw==list(zip(bank,signs))
    print(name,'R M N P Q',R,M,N,P,Q,'X Z Y',X,Z,Y,'mount layers',bare,tracked,
          'calls per forward',len(prog),'flipped judgments',stats['flips'])
    return dict(name=name,grades=dict(R=R,M=M,N=N,P=P,Q=Q,K=K,X=X,Z=Z,Y=Y),
                restricted=tracked,ordinary=bare,traces=traces,native=stats)

exe.save('echo.json',json.dumps([model(E),model(U)],indent=1)+'\n')
