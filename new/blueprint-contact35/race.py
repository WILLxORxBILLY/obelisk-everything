"""Synthesize a live-left relay from two original simultaneous hot closures."""
from compiler import a,arr,Word
from collections import deque
import itertools,json
from pathlib import Path

K=[1,2,3,5,6,7,9,10,11,12]
# Local coordinates x, y, s=x+p3, t=x+p5+p7.
def install(tag,full,model=True):
    p=Word(tag)
    v=a.cfg['roots'][tag]
    assert all(a.B(v[u],v[w]) for u,w in [(0,1),(5,7)])
    names={1:'p0',2:'p1',3:'pivot',5:'p3'}
    val={1:v[0],2:v[1],3:v[0]^v[1],5:v[3]}
    names[9]=p.put('produce(p5,p7)');val[9]=v[5]^v[7]
    for i,j in [(2,5),(2,9)]+([(1,7),(1,11),(5,9)] if full else []):
        assert a.B(val[i],val[j])
        names[i^j]=p.put('produce('+names[i]+','+names[j]+')')
        val[i^j]=val[i]^val[j]
    basis=[v[0],v[1],v[3]^v[0],v[5]^v[7]^v[0]]
    assert all(a.X(b for j,b in enumerate(basis) if k>>j&1)==x for k,x in val.items())
    assert all(a.B(i,j)==int(m^n==1) for m,i in enumerate(basis) for n,j in enumerate(basis))
    print(tag,'installed',val)
    return p,names,val
def learn(tag):
    p,refs,actual=install(tag,True)
    cols=[refs[h] for h in K]+[p.turn(refs[h],refs[i]) for h in K for i in K]
    for i in K:p.read('r'+str(i),cols,refs[i])
    p.s+=['prove covers([r1,r2,r5,r9],r3)','refute covers([r1,r2],r5)']
    replies=p.run('Chart'+tag)
    vectors=list(zip(*(replies['r'+str(i)] for i in K)))
    names=dict(zip(vectors,K));assert len(names)==10
    T={(h,i):names[r] for (h,i),r in zip(itertools.product(K,repeat=2),vectors[10:],strict=True)}
    hit={i:replies['r3'][j] for j,i in enumerate(K)}
    assert all(T[h,T[h,i]]==i for h,i in T)
    return T,hit
# Five distinct input configurations plus two true aliases. 0 denotes current left.
P=[(1,1),(2,1),(2,2),(3,1),(3,2)]
S=(1,1,2,1,2,1,2)
F=(1,3,2,3,2,1,2)
def solve(T,hot,race):
    def ok(v):
        return not race or all(not hot[v[i]] or T[3,v[i]]==v[i+1] for i in (1,3))
    def step(v,j):
        return tuple(T[j or l,r] for (l,_),r in zip(P,v))+(tuple(T[j,r] for r in v[-2:]) if j else v[-2:])
    A={S:()};D={F:()};sizes=[]
    for d in range(1,60):
        V,W=(A,D) if d%2 else (D,A)
        layer={s:p for s,p in V.items() if len(p)==(d-1)//2}
        assert layer;sizes.append(len(layer))
        for s,path in layer.items():
            for a0 in [0]+K:
                t=step(s,a0)
                if t in V or not ok(t):continue
                V[t]=path+(a0,)
                if t in W:
                    word=A[t]+D[t][::-1]
                    assert len(word)==d
                    return word,sizes
    raise AssertionError('no synthesis')
def challenge(T,word):
    def act(left,r,k):
        for j,actor in enumerate(word):
            if k==j:r=T[3,r]
            r=T[actor or left,r]
        return r
    assert [act(l,r,-1) for l,r in P]==list(F[:5])
    exits=[[act(l,1,k) for k in range(len(word)+1)] for l in (2,3)]
    for x in [1,2]:
        r=x
        for actor in word:r=T[actor or r,r]
        assert r==x
    return exits
def emit(tag,word,short):
    for safe,W in [(False,short),(True,word)]:
        p,names,_=install(tag,not safe)
        def instance(allied,t1,t2,mirror=False):
            # Four sites, path 0 -> 1 -> 2 -> 3. At shared sites all names
            # select the same current version. No address reaches the reader.
            r=[names[1]]*(1 if allied else 4);log=[]
            def ix(i):return 0 if allied else i
            def use(actor,j):
                v=names[actor] if actor>0 else r[ix(-actor)]
                r[ix(j)]=p.turn(v,r[ix(j)]);log.append((actor,j))
            use(3,0)
            if not allied and t1:use(3,1)
            if mirror:use(3,3)
            use(0,1)
            if not allied and not t1:use(3,1)
            for k,d in enumerate(W):
                if not allied and t2==k:use(3,2)
                use(d if d else -1,2)
            if not allied and t2==len(W):use(3,2)
            use(-2,3)
            atGate=(r[ix(2)],r[ix(3)])
            if not allied and not mirror:use(3,3)
            left,right=r[ix(2)],r[ix(3)]
            for actor,j in reversed(log):
                v=names[actor] if actor>0 else r[ix(-actor)]
                r[ix(j)]=p.turn(v,r[ix(j)])
            return left,right,r,atGate
        rows=[instance(True,0,0),instance(False,1,0,True)]
        for t1 in [0,1]:
            for t2 in range(len(W)+1):rows.append(instance(False,t1,t2))
        p.s+=['read atExit = '+arr(f'compare({u},{v})' for u,v,_,_ in rows),
              'read atGate = '+arr(f'compare({u},{v})' for _,_,_,(u,v) in rows)]
        rest=[x for _,_,r,_ in rows for x in r]
        for i in [1,2,5,9]:p.read('back'+str(i),rest,names[i])
        p.s+=['read claimed = '+arr([0]+[1]*(len(rows)-1)),
              'refute covers(atExit,claimed)','prove force(atExit,0,claimed,"free")',
              'prove force(atExit,1,claimed,1)']
        if safe:
            p.s+=['read delayed = '+arr([0,0]+[1]*(len(rows)-2)),
                  'prove covers(atGate,delayed)','prove covers(atExit,delayed)','prove force(atExit,0,delayed,0)']
        r=p.run(('Interleave' if safe else 'Stable')+tag)
        assert r['atExit'][:2]==[0,0]
        if safe:assert r['atExit']==r['atGate']==r['delayed']
        else:
            assert 0 in r['atGate'][2:] and all(r['atGate'][j] for j in [2,2+len(W),3+len(W),3+2*len(W)])
        for i in [1,2,5,9]:
            assert set(r['back'+str(i)])=={int(i==2)}
        print(tag,len(W),'word,',len(rows),'native paths; misses right at gate / after tail',r['atGate'][2:].count(0),r['atExit'][2:].count(0))
def main():
    T,h=learn('E');assert learn('U')==(T,h)
    actions=[[K.index(T[i,j]) for j in K] for i in K]
    obs=[h[i] for i in K]
    ctx=a.core('axis',records=obs,targets=K,actions=actions,table=actions)['memory']
    assert ctx['states']==len(K)
    for i,row in enumerate(actions):
        ids=ctx['ids']
        assert a.runprog('step'+str(i),ctx['actions'][i],ids)==[ids[x] for x in row]
    inv={u:j for j,u in enumerate(ids)}
    T={(K[i],K[j]):K[inv[a.evalprog(ctx['actions'][i],ids[j])]] for i in range(10) for j in range(10)}
    short,shortsizes=solve(T,h,False)
    long,sizes=solve(T,h,True)
    print('optimal stable',short,'optimal interleaved',long)
    assert len(short)==8 and len(long)==45
    a0=challenge(T,short);a1=challenge(T,long)
    assert set(sum(a1,[]))=={2,3} and set(sum(a0,[]))!={2,3}
    for tag in 'EU':emit(tag,long,short)
    a.save('generated/relay.json',dict(charges=K,rows=actions,stable=short,race=long,stableLayers=shortsizes,raceLayers=sizes,stableExits=a0,raceExits=a1))
    a.save('generated/relay.txt',''.join(' '.join(map(str,w))+'\n' for w in [short,long]))
    a.save('evidence/relay-core.json',a.corelog);a.save('evidence/relay-native.json',a.native)
    print('Core calls',len(a.corelog),'programs',len(a.native),'reversals',sum(len(x['flips']) for x in a.native.values()))
if __name__=='__main__':main()
