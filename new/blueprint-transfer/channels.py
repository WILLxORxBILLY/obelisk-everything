"""A change of the live code only. Use actual Rust/native round trips as input.
Bits on the signed grade-128 cut are (sign(X), sign(W A^-1)), target in high position.
"""
from trials import *
from controller import P,build
from pins.eight import cross
from collections import defaultdict
S,N,prefix=build()
proper=sorted(r[2] for r in N if r[1]==128 and S[r[3]]['depth']!=9)
terminal=sorted((r[2],r[-1]) for r in N if S[r[3]]['depth']==9)
assert len(terminal)==44 and len(proper)==15
def solution(D):
    # Demand (grade-local rank, original X sign). The color must be chosen BEFORE noise.
    starts={(k,u):{(3*u)^(2*p)^d for d in D} for k,p in terminal for u in range(2)}
    tags={};occupied=[set() for i in range(4)]
    def assign(key,support):
        unavailable=set().union(*(occupied[x] for x in support))
        c=next(i for i in range(118) if i not in unavailable)
        tags[key]=c
        for x in support:occupied[x].add(c)
    for k,s in sorted(starts.items()):assign(k,s)
    for i in proper:
        for u in range(2):assign((i,u),{3*u})
    decode={}
    for k,c in tags.items():
        for obs in starts.get(k,{3*k[1]}):
            assert (obs,c) not in decode
            decode[obs,c]=k
    peak=1+max(tags.values())
    # Intersecting supports require distinct codes even when no single observation sees all.
    bound=max(map(len,occupied))
    if len(D)>=3:
        assert all(a&b for a in starts.values() for b in starts.values())
        bound=max(bound,len(starts))
    assert peak==bound
    return tags,decode,peak,max(map(len,occupied))
def obs(x,w,a):
    assert x[0]==128 and a[0]==36 and w[0]==164
    return 2*x[1]+(w[1]^a[1]^cross(36,36)^cross(164,36))
def replay(D,tags,decoder,data):
    cases=0;steps=0;hits=set()
    for run in data:
        d=2*run['tx']+run['w']
        if d not in D:continue
        cases+=1
        act=run['installed'][6]
        start=run['installed'][7][1]
        current=tags[0,start]
        for forward,rows in [(True,run['forward']),(False,run['inverse'])]:
            for i,r in enumerate(rows):
                x,y=r[5:7],r[8:10];w=r[11:13]
                if x[0]==128:
                    state=obs(x,w,act)
                    if not forward and i==0:
                        # Reconstruct the observed pins from measured channels in the trace.
                        # No injection bit is used to select the decoder entry.
                        sx=run['time']^start
                        observed=2*sx+(sx^run['rel'])
                        assert observed==state^d
                        state=observed
                    old,entry=decoder[state,current]
                    # The decoder sees only its observation and current record.
                    assert entry==start
                    hits.add((old,entry,state))
                    if not forward and i==0:
                        ideal=2*run['p']^3*entry
                        assert (state^ideal)==d
                else:old=current
                assert old==r[7]
                n=N[next(i for i,g,c,*_ in N if g==r[5] and c==old)]
                if not forward:
                    assert n[8]==r[0] and N[n[7]][2]==r[10]
                else:
                    assert any(z[7]==n[0] and z[8]==r[0] and z[2]==r[10] for z in N)
                current=r[10]
                if y[0]==128:
                    u=obs(y,w,act)&1
                    current=tags[current,u]
                steps+=1
        assert current==tags[0,start]
    assert len(hits)==len(decoder)
    return cases,steps
def program(tags,decoder,peak):
    # Exhaust each attained read, preserving symbol equality via covers (not boolean XOR of integers).
    enc=[[tags[k,u] for u in range(2)] for k in range(59)]
    dec=[[decoder.get((a,c),(255,0))[0]+59*decoder.get((a,c),(255,0))[1] for c in range(peak)] for a in range(4)]
    lines=['model Carrier {',' port [a,b]',' compare = [2,1]','}',
           'storeTable = '+dump(enc).decode(),'decodeTable = '+dump(dec).decode()]
    checks=[]
    for k in range(59):
        for u in range(2):
            lines.append(f't{k}u{u} = read(read(storeTable,{k}),{u})')
    for (obs,c),(k,u) in sorted(decoder.items()):
        j=len(checks)
        checks.append(f'good{j}')
        lines.append(f'good{j} = covers([0,0],[read(read(decodeTable,{obs}),t{k}u{u}),{k+59*u}])')
    lines+=['prove covers(['+','.join('0' for _ in range(len(checks)+1))+'],[1,'+','.join(checks)+'])']
    return ('\n'.join(lines)+'\n').encode()
def main():
    p=argparse.ArgumentParser()
    p.add_argument('exe');p.add_argument('--write',action='store_true')
    a=p.parse_args()
    data=[json.loads(line) for line in (P/'evidence/live.jsonl').read_text().splitlines()]
    logs=[]
    for subset in range(8):
        D=[0]+[i+1 for i in range(3) if subset>>i&1]
        tags,decoder,peak,obsmax=solution(D)
        n,m=replay(D,tags,decoder,data)
        name='Policy'+''.join(map(str,D))
        src=program(tags,decoder,peak)
        record('native/'+name+'.obl',src,a.write)
        r,rec=trial(a.exe,src,name)
        assert all(r['values'][f'good{i}'] for i in range(len(decoder)))
        rec.update(D=D,peak=peak,point=obsmax,entries=len(decoder))
        print(''.join('0WXB'[i] for i in D),'point',obsmax,'causal',peak,'bits',(peak-1).bit_length(),'runs',n,'edges',m,'native cases',len(decoder))
        logs.append(rec)
    record('evidence/channels.jsonl',b''.join(dump(z)+b'\n' for z in logs),a.write)
if __name__=='__main__':main()
