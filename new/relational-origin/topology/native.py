"""Static profile program. The host reloads the returned slots, never selects the next arm."""
from bank import B,Q,turn,receipt,mul,abc,board,physical,parent,who,arm,site,contact,alternatives
from tours import make,service,cycles
from collections import Counter
from pathlib import Path
import json,sys,hashlib,subprocess,tempfile,os
N=6
R=board(N)
def vec(x):return '['+','.join(map(str,x))+']'
def cal():
    S=[];span={0:'zero'}
    for i in range(1,64):
        h=who(i,parent(i))
        k=next(j for j in range(1,256) if B(h,j) and (len(span)==256 or j not in span))
        S.append(k)
        if k not in span:
            x='s'+str(i)
            span.update({a^k:(f'other({expr},{x})' if a else x) for a,expr in list(span.items())})
    assert len(span)==256 and len(set(S[:8]))==8
    return S,span
S,expanded=cal()
names=['s'+str(i) for i in range(1,64)]+['shadow']
slots=S+[S[3]]
header=['model Service {',' port '+vec(names),' compare = '+vec(vec(B(x,y) for y in slots) for x in slots),'}']
header+=['zero = other(s1,s1)']
for k in sorted({1,2,4,8,64,*abc}):
    header+=[f'h{k} = {expanded[k]}']
def initial():
    return [abc[v] for v in physical(4,N)],[4 if i==arm(4,2,N) else 0 for i in range(N)],S[:]
def load(u,k,s):
    rows=[f'u{i} = other(h{a},zero)' for i,a in enumerate(u)]
    rows+=[f'k{i} = other({"h4" if a else "zero"},zero)' for i,a in enumerate(k)]
    for i,(a,b) in enumerate(zip(S,s,strict=True),1):
        assert a^b in (0,who(i,parent(i)))
        rows+=[f'r{i} = other(s{i},{"h"+str(a^b) if a!=b else "zero"})']
    return rows

def xor(items):
    w=list(items)
    if not w:return 'zero'
    while len(w)>1:
        w=[f'other({a},{b})' for a,b in zip(w[::2],w[1::2])]+w[len(w)//2*2:]
    return w[0]
def body(mode='live',repaired=True):
    # Pulses on e=4 and f=64, perpendicular to chain colors.
    out=[]
    def bind(expr,name=None):
        n=name or 't'+str(len(out))
        out.append(n+' = '+expr)
        return n
    def add(*xs):return bind(xor(xs))
    def pulse(x,p):return bind(f'other(turn({x},{p}),{p})')
    def times(s,t):return pulse(s,bind(f'turn(other(h4,h64),{t})'))
    def move(s,w): # s is a bit on e, w belongs to the color plane
        return bind(f'other(other(turn(other({w},h64),{s}),{s}),turn(other(h4,h64),{s}))')
    # Extract B(u,b)e. On m=lambda*b the following two differences cancel the dual term.
    def test(u,b,c):
        m=pulse(b,u)
        return add(pulse(add('h4',c),m),pulse(c,m))
    # Decode each slot into coordinates on the ordered pair 17,35.
    d=[(test('u'+str(j),'h35','h17'),test('u'+str(j),'h17','h35')) for j in range(N+1)]
    bits=[add('h4',d[1][0])]
    for j in range(N-1):
        x,y=d[j];a,b=d[j+2]
        bits.append(add('h4',bits[-1],times(x,b),times(y,a)))
    # One pulse per word, then one per true incoming arm.
    active=['h4']
    for v in bits:
        rows=[]
        for a in active:
            z=times(a,v)
            rows.extend([add(a,z),z])
        active=rows
    mapping=R if repaired else {(v,a):b for v,a,b in make(N)['local']}
    gates=[[] for _ in range(N)]
    opened=[[] for _ in range(64)]
    for (v,a),b in sorted(mapping.items()):
        g=times(active[v],f'k{arm(v,a,N)}')
        gates[arm(v,b,N)].append(g)
        i=site(v,b)
        if i:opened[i].append(g)
    for j in range(N):
        act=move(add(*gates[j]),'u'+str(j))
        p=bind(f'turn({act},u{j+1})','new'+str(j+1))
        # Arrival for the next step is derived from actual slot differences.
        diff=add(p,'u'+str(j+1))
        h=test(diff,'h35','h17');g=test(diff,'h17','h35')
        bind(xor([h,g,times(h,g)]),'hit'+str(j))
    taps=[]
    for i in range(1,64):
        j=arm(i,parent(i),N)
        gate=add(*opened[i])
        a=move(gate,'u'+str(j))
        inp=f'r{i}'
        actual=a if mode in ('live','show') or i!=4 else 'zero'
        post=bind(f'turn({actual},{inp})',f'site{i}')
        if i==4 and mode!='live':
            shadow=bind(f'turn({a if mode=="substitute" else "zero"},shadow)','shadowPost')
            bind(f'turn({actual},{post})','restored')
            bind(f'turn({a if mode=="substitute" else "zero"},{shadow})','shadowRestore')
            # A presented result may be copied from the equal-valued shadow.
            bind(f'other({shadow if mode=="substitute" else post},zero)','presented')
        taps.append(add(post,inp))
    # Ten scalar readings of XORs of the actual 63 differences.
    for j in range(10):
        reads=[]
        for k in range(4):
            group=[taps[i-1] for i in range(1,64) if receipt(i,16<<k)>>j&1]
            if group:
                delta=add(*group)
                reads.append(f'compare(h{1<<k},{delta})')
        out.append(f'read bit{j} = '+xor(reads))
    return out

def answers(x):return [B(y,x) for y in slots]
def tag(s):
    return hashlib.sha256(('\n'.join(s)+'\n').encode()).hexdigest()
def write_file(f,lines):
    text='\n'.join(lines)+'\n';p=Path(f)
    if '--write' in sys.argv:p.write_text(text)
    assert p.read_text()==text
def execute(path,lines):
    path.write_text('\n'.join(lines)+'\n')
    r=subprocess.run([os.environ['B'],'run',str(path)],capture_output=True,text=True)
    if r.returncode:raise RuntimeError((r.returncode,r.stderr[:480],r.stdout[-400:]))
    data=json.loads(r.stdout)['payload']
    assert data['input']['source_sha256']==tag(lines)
    z=data['result']['values']
    def dec(a):
        t=z[a]['answers']
        k=decoder[tuple(t[:8])]
        assert t==answers(k)
        return k
    return dec,sum(int(z['bit'+str(j)])<<j for j in range(10))
decoder={tuple(answers(i)[:8]):i for i in range(256)}
def step_state(dec):
    return [17]+[dec(f'new{i}') for i in range(1,7)],[dec(f'hit{i}') for i in range(N)],[dec(f'site{i}') for i in range(1,64)]
def byword(w,pre):
    return [abc[v] for v in physical(w,N)],[4 if i==arm(w,pre,N) else 0 for i in range(N)],S[:]
def sample(mode,rows):
    # Initial arc 8 -> 4. The repaired exit descends to 2.
    p=byword(4,8)
    files=header+load(*p)+rows
    checks=['case pair = [s4,restored]','read checkRestore = compare(h1,pair)',
        'read idle = [0,0]','prove force(idle,0,checkRestore,0)',
        'case field = [site4,shadowPost,presented,restored,shadowRestore]']
    v=[mode=='show',mode=='substitute',mode!='bypass',False,False]
    for b in (1,2,4,8,16,32,64,128):
        reads=vec(B(b,9^(17 if t else 0)) for t in v)
        probe=f'h{b}' if b in (1,2,4,8,64) else expanded[b]
        checks.extend([f'read expected{b} = '+reads,
               f'prove force(allzero,0,other(compare({probe},field),expected{b}),0)'])
    checks.insert(4,'read allzero = [0,0,0,0,0]')
    return files+checks
def run():
    lookup=alternatives()
    print('Prepared basis',S[:8],'| port count',len(slots))
    with tempfile.TemporaryDirectory() as td:
        path=Path(td)/'One.obl'
        for mode in ['show','substitute','bypass']:
            files=sample(mode,body(mode))
            write_file(mode.title()+'.obl',files)
            dec,code=execute(path,files)
            assert dec('restored')==dec('shadowRestore')==S[3]
            assert lookup[code]==(4 if mode=='show' else 0)
            print(mode,'site4, shadow, presented, restored, shadow restored',
                  [dec(i) for i in ('site4','shadowPost','presented','restored','shadowRestore')], 'code',code)
        for full in [False,True]:
            M=R if full else {(v,a):b for v,a,b in make(6)['local']}
            net=body(repaired=full)
            print('Repaired' if full else 'Cyclic','body SHA256',tag(net),'| bindings',len(net),
                  '| turns',str(net).count('turn('),'| XOR',str(net).count('other('),'| comparisons',str(net).count('compare('))
            if full:write_file('Router.obl',header+load(*initial())+net)
            log=[]
            for orbit in cycles(service(M)):
                a,v=orbit[0]
                state=byword(v,a)
                old=state
                visits=Counter()
                entry=(a,v)
                for t in range(len(orbit)):
                    # The native result alone supplies the next value inputs.
                    # M is used independently to check the just-issued outcome.
                    dec,code=execute(path,header+load(*state)+net)
                    nxt=step_state(dec)
                    b=M[v,a]
                    exp=byword(b,v)
                    T,c=contact(state[2],v,b)
                    assert nxt==(exp[0],exp[1],T) and code==c,(a,v,b,t,code,c)
                    visits[lookup[code]]+=1
                    log.append([a,v,b,site(v,b),code])
                    state=nxt
                    a,v=v,b
                assert (a,v)==entry
                if full:
                    assert state==old and visits[0]==98 and all(visits[i]==2 for i in range(1,64))
                print('Dart period',len(orbit),'| reached sites',len(visits.keys()-{0}),
                      '| zero reports',visits[0],'| changed slots at return',sum(x!=y for x,y in zip(old[2],state[2])))
            write_file('repaired.json' if full else 'cyclic.json',[json.dumps(log,separators=(',',':'))])
if __name__=='__main__':run()
