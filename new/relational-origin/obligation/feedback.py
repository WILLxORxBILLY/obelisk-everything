"""A constant-body native controller and physical mass circuit. No step or requested address input."""
from fold import reps,buttons,D,targets,action,commit,walk,prefix
from pathlib import Path
import hashlib,os,sys,subprocess,json,tempfile

fixtures=dict(reps())
width=16
cols=len(fixtures)
vec=lambda bits:'['+','.join(map(str,bits))+']'
def label(k):return str(k[0])+str(k[1])
def source(lines):return '\n'.join(lines)+'\n'
def digest(b):return hashlib.sha256(b.encode()).hexdigest()
def save(path,s):
    f=Path(path)
    if '--write' in sys.argv:f.write_text(s)
    assert f.read_text()==s
def invoke(lines):
    s=source(lines)
    with tempfile.TemporaryDirectory() as root:
        path=Path(root)/'Device.obl'
        path.write_text(s)
        r=subprocess.run([os.environ['B'],'run',str(path)],capture_output=True,text=True)
    if r.returncode:raise ValueError((r.returncode,r.stderr[:200],r.stdout[:650]))
    p=json.loads(r.stdout)['payload']
    assert p['input']['source_sha256']==digest(s)
    return p['result']['values']
def inputs(W,o,A):
    b=['model Acquisition {',' port [e,f]',' compare = [[0,1],[1,0]]','}',
       'zero = other(e,e)','both = other(e,f)','read low = '+vec([0]*cols)]
    def flag(name,v):
        b.append(name+' = other(f,'+('e' if v else 'zero')+')')
    def bits(name,x):
        assert len(x)==cols and all(0<=y<1<<width for y in x)
        b.extend('read '+name+'b'+str(j)+' = '+vec([(z>>j)&1 for z in x]) for j in range(width))
    flag('shutter',o)
    for k in targets:
        flag('v'+label(k),k in A)
        bits('s'+label(k),A.get(k,[0]*cols))
    for k in buttons:bits('w'+label(k),[x[k] for x in W])
    return b
def net():
    out=[]
    def emit(eq,name=None,kind=''):
        y=name or 't'+str(len(out))
        out.append(kind+y+' = '+eq)
        return y
    def rail(z):return emit(f'other({z},f)')
    def xor(x,y):return emit(f'other({x},{y})')
    def mul(x,y):
        t=emit(f'turn(both,{y})')
        return emit(f'other(turn({x},{t}),{t})')
    def inv(x):return xor('e',x)
    def route(flag,name):
        c=emit(vec([flag]*cols),kind='case ')
        return emit('compare(f,'+c+')',name,'read ')
    # First unfinished physical batch. Every tap has a fixed predecessor set.
    armed=rail('shutter')
    V={t:rail('v'+label(t)) for t in targets}
    earlier='e';grant={};remain={};anyneed='zero'
    for t in targets:
        need='e'
        for p in targets:
            if p[0]<t[0]:need=mul(need,V[p])
        need=mul(need,inv(V[t]))
        grant[t]=mul(earlier,need)
        earlier=mul(earlier,inv(need))
        remain[t]=need
    tick=mul(inv(armed),inv(earlier))
    fire={t:mul(armed,grant[t]) for t in targets}
    for t in targets:
        z=xor(remain[t],grant[t])
        anyneed=xor(anyneed,mul(inv(anyneed),z))
    close=mul(armed,inv(anyneed))
    post=emit('turn('+xor(tick,close)+',shutter)','newShutter')
    fold=route(mul(inv(armed),xor(post,'shutter')),'advance')
    route(earlier,'stopped')
    tap={}
    for t in targets:
        before='v'+label(t)
        a=emit('turn('+fire[t]+','+before+')','newV'+label(t))
        tap[t]=route(xor(before,a),'take'+label(t))
    def bits(name):return [name+'b'+str(i) for i in range(width)]
    def read(expr,name=None):return emit(expr,name,'read ')
    def add(x,y):
        a=[];c='low'
        for u,v in zip(x,y,strict=True):
            uv=read(f'other({u},{v})')
            a.append(read(f'other({uv},{c})'))
            c=read(f'other(change({u},{v}),change({uv},{c}))')
        return a
    def select(g,x,y,z):
        for j,(s,t) in enumerate(zip(x,y,strict=True)):
            read(f'branch({g},{s},{t})',z+'b'+str(j))
    def mass(i,j):return bits('w'+label((min(i,j),max(i,j))))
    def nbr(i,j):return mass(max(0,min(i,5)),max(0,min(j,5)))+['low']*2
    # Average the four neighbors on the reflected symmetric grid.
    for i,j in buttons:
        a=add(nbr(i-1,j),nbr(i+1,j))
        b=add(nbr(i,j-1),nbr(i,j+1))
        q=add(a,b)
        select(fold,q[2:],mass(i,j),'newW'+label((i,j)))
    # Only the enabled prefix crosses to the common sum. All other inputs are zero.
    fields=[]
    for i in range(3):
        g='low'
        for t in targets:
            if t[1]>i:g=read('other('+g+','+tap[t]+')')
        for j in range(i+1):
            w=[read(f'change({g},{s})') for s in mass(i,j)]
            fields.append(w if i==j else ['low']+w[:-1])
    result=fields[0]
    for x in fields[1:]:result=add(result,x)
    for t in targets:
        select(tap[t],result,bits('s'+label(t)),'newS'+label(t))
    return out
def decode(z,blocked=False):
    def flag(x):
        a=z[x]['answers']
        assert a in ([1,0],[1,1])
        return bool(a[1])
    def bits(x):
        return [sum((b<<j) for j,b in enumerate(v)) for v in zip(*(z[x+'b'+str(j)] for j in range(width)),strict=True)]
    def wire(x):
        assert z[x] in ([0]*cols,[1]*cols)
        return z[x][0]
    live=[t for t in targets if wire('take'+label(t))]
    if wire('advance'):live.append('F')
    if wire('stopped'):live.append('stop')
    if blocked and not live: live.append(None)
    assert len(live)==1
    A={}
    for t in targets:
        v=bits('newS'+label(t))
        if flag('newV'+label(t)):A[t]=v
        else:assert not any(v)
    P=[dict() for _ in fixtures]
    for k in buttons:
        for w,x in zip(P,bits('newW'+label(k)),strict=True):w[k]=x
    return P,flag('newShutter'),A,live[0]
def check():
    device=net()
    print('Static body',digest(source(device)),len(device),'bindings | turns',source(device).count('turn('))
    W=list(fixtures.values());o=False;A={};steps=[]
    initial=inputs(W,o,A)
    save('Feedback.obl',source(initial+device))
    # Test horizon is an assertion and an infinite-loop guard only.
    for _ in range(20):
        Z=invoke(inputs(W,o,A)+device)
        p,u,B,c=decode(Z)
        assert c==action(o,A)[0]
        if c=='stop':
            assert (W,o,A)==(p,u,B)
            break
        for i,w in enumerate(W):
            exp=commit(w,o,{t:b[i] for t,b in A.items()},c)
            assert exp==(p[i],u,{t:b[i] for t,b in B.items()})
        W,o,A=p,u,B
        steps.append([c if c=='F' else label(c),int(o),len(A)])
    else:raise AssertionError('failed to stop')
    assert len(steps)==14 and len(A)==10
    print('Actual steps',steps)
    print('Stop from the full ledger | fixture count',cols,'| exact common denominator',D)
    print('I',list(v[-2] for v in A.values()))
    print('II',list(v[-1] for v in A.values()))
    # Interrupt after fold 1. Reissue the exact same body with only the real recipient flag erased.
    p,u,B,c=decode(invoke(initial+device))
    assert c=='F' and u and not B
    left=decode(invoke(inputs(p,u,B)+device))
    right=decode(invoke(inputs(p,False,B)+device))
    assert left[-1]==(1,1) and right[-1]=='F'
    assert p[0]==W[0]==right[0][0]
    print('Same mass, same empty receipt cells | armed captures (1,1) | erased repeats F')
    # Remove the actual first-cell actuator, then challenge that tap with a zero data wire.
    stalled=['newV11 = turn(zero,v11)' if r.startswith('newV11 = ') else r for r in device]
    stuck=decode(invoke(inputs(p,u,B)+stalled),True)
    assert stuck==(p,u,B,None)
    miswired=[r.split(' = ')[0]+' = other(low,low)' if r.startswith('read newS11b') else r for r in device]
    shadow=decode(invoke(inputs(p,u,B)+miswired))
    assert shadow[-1]==(1,1) and shadow[2][1,1][0]==0!=left[2][1,1][0]
    assert shadow[2][1,1][-1]==left[2][1,1][-1]==0
    print('Suppressed actuator leaves the entire cut fixed | wrong wire can give the identical zero sample on II')
    save('run.json',json.dumps(dict(steps=steps,names=list(fixtures),receipts=list(A.values())),separators=(',',':'))+'\n')
if __name__=='__main__':check()
