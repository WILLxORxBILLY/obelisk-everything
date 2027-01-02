"""Pin-derived event test. Binary zero gate delay, continuous normalized RC charge.
No gate compiler imports. XML and BOM values are treated as data, never executable."""
from pathlib import Path
import xml.etree.ElementTree as ET
import math,csv,json,itertools,random
from closure import legal,ball,step,waves
xml=ET.parse('Mesh/net.xml')
pins={(v.get('ref'),int(v.get('pin'))):net.get('name') for net in xml.findall('.//net') for v in net.findall('node')}
vals={r['ref']:r['part'] for r in csv.DictReader(open('Mesh/pins.csv'))}
assert all(vals[v.get('ref')]==v.findtext('value') for v in xml.findall('.//comp'))
def p(u,k):return pins[u,k]
gates={}
regs=[]
def gate(z,op,*args):
    assert z not in gates
    gates[z]=(op,args)
def reg(q,c,d,r='VCC',s='VCC'):regs.append((q,c,d,r,s))
for u,v in vals.items():
    if not u.startswith('U'):continue
    t=v[6:-1]
    def a(*kk):return [p(u,k) for k in kk]
    n={'157':16,'574':20}.get(t,14)
    assert a(n//2,n)==['GND','VCC']
    if t=='574':
        assert p(u,1)=='GND'
        for i in range(8):reg(*a(19-i,11,2+i))
    elif t=='74':
        for q,c,d,r,s,b in [(5,3,2,1,4,6),(9,11,12,13,10,8)]:
            reg(*a(q,c,d,r,s))
            gate(p(u,b),'!',p(u,q))
    elif t=='14':
        for k in [1,3,5,9,11,13]:gate(p(u,k+1 if k<7 else k-1),'!',p(u,k))
    elif t=='157':
        assert p(u,15)=='GND'
        for k in [4,7,9,12]:
            h=-1 if k<8 else 1
            gate(p(u,k),'?',*a(1,k+2*h,k+h))
    else:
        for k in [3,6,8,11]:
            h=-1 if k<7 else 1
            gate(p(u,k),{'08':'&','32':'|','86':'^'}[t],*a(k+h,k+2*h))
rc={}
for i in range(1,16):
    r,c=f'R{i}',f'C{i+60}'
    assert p(r,2)==p(c,1) and p(c,2)=='GND'
    rc[p(c,1)]=(p(r,1),float(vals[r][:-1])*float(vals[c][:-1])/1000)
order=[]
def visit(k):
    if k in gates and k not in order:
        for arg in gates[k][1]:visit(arg)
        order.append(k)
for k in gates:visit(k)
def combine(d):
    for z in order:
        op,args=gates[z]
        x=d[args[0]]
        if op=='!':d[z]=1-x
        elif op=='?':d[z]=d[args[1+x]]
        else:
            y=d[args[1]]
            d[z]=x&y if op=='&' else x|y if op=='|' else x^y
def settle(d,last):
    for _ in range(12):
        combine(d)
        new={}
        for q,c,x,r,s in regs:
            assert d[r] or d[s]
            if not d[r]:new[q]=0
            elif not d[s]:new[q]=1
            elif d[c] and not last.get(c,0):new[q]=d[x]
        last.update({c:d[c] for _,c,*_ in regs})
        if all(d[q]==v for q,v in new.items()):return
        d.update(new)
    raise AssertionError('no stable digital state')
def put(d,k,w):
    for i in range(7):d[k+str(i)]=w>>i&1
def get(d,k):return sum(d[k+str(i)]<<i for i in range(7))
def start(w,auto,seed=0):
    d=dict(VCC=1,GND=0,AUTO=int(auto),IN=0,X=0,Y=0,T=0)
    for k in rc:d[k]=0
    for j,(q,*_) in enumerate(regs):d[q]=seed>>j&1
    for k,v in [('W',w),('Z',127-w),('A',0),('Y',0)]:put(d,k,v)
    return d

def static():
    accepted=0
    for w in range(128):
        v=ball(w)
        for auto,x,y,t in itertools.product(range(2),repeat=4):
            d=start(w,auto)
            d.update(CRUN=1,IN=1,X=x,Y=y,T=t)
            combine(d)
            assert d['CLEAN']==(w in legal) and d['REPAIR']==(v is not None and v!=w)
            assert d['PERMIT']==(v is not None) and d['ALARM']==(v is None)
            if v is not None:
                goal=step(v,x,y,t,auto) if v==w else v
                d.update(N=d['FN'],J=d['FJ'],H=d['FH'])
                combine(d)
                assert get(d,'F')==w^goal
                accepted+=1
            if d['DONE']:assert legal[w]==f"F{w&1}{d['DOUT']}" and d['ROUT']==(w&1)^d['DOUT']
        for i in range(7):
            d=start(w,1)
            d['CRUN']=1
            d[f'Z{i}']^=1
            combine(d)
            assert not d['PERMIT'] and d['ALARM']
    return accepted

watch='RUN LAUNCH BUSY ACK GO TAKE FIREA TESTA TESTB FIREB D4 D8 D9 ALARM DONE REQT REQXY IN'.split()
def trial(w,a,data=None,seed=0,count=1,fault='',record=False):
    rng=random.Random(seed)
    d=start(w,data is None,rng.randrange(1<<len(regs)))
    if fault=='open':d['Z0']=d['W0']
    charge=dict.fromkeys(rc,0.)
    params={}
    for k,(s,tau) in rc.items():
        # Per-stage tolerances. Normalized Schmitt thresholds, no leakage.
        r,lo,hi=(rng.uniform(.891,1.111),rng.uniform(.20,.43),rng.uniform(.46,.69)) if seed else (1,.355,.556)
        params[k]=(tau*r,lo,hi)
    last={}
    prev=dict.fromkeys(watch,0)
    time=0.;events=[];history=[];masks=[];stamps={};windows=[]
    snap=None
    for _ in range(1000):
        settle(d,last)
        now={k:d[k] for k in watch}
        diff=[('+' if now[k] else '-')+k for k in watch if prev[k]!=now[k]]
        if diff and record:events.append([round(time,6),diff,w,get(d,'M')])
        assert not (d['FIREA'] and d['FIREB'])
        def rise(k):return now[k] and not prev[k]
        def fall(k):return prev[k] and not now[k]
        if rise('LAUNCH'):
            assert ball(w)!=None and not masks
            snap=w
            goal=ball(w) if w not in legal else step(w,*(data or (0,0,0)),auto=data is None)
            assert d['REP']==(ball(w)!=w)
        if rise('GO'):
            assert not d['IN'] and snap is not None
        for k in ['TESTA','TESTB','FIREA','FIREB']:
            if rise(k):stamps[k]=time
            if fall(k):
                windows.append([k,round(stamps[k],6),round(time-stamps[k],6)])
                if k.startswith('TEST'):assert time-stamps[k]>10
                if k.startswith('FIRE'):
                    assert time-stamps[k]>10
                    target=a if k=='FIREA' else 127-a
                    if fault!='stuck':
                        blocked=1<<int(fault[-1]) if fault.startswith('dead'+k[-1]) else 0
                        w^=(w^target)&masks[-1]&~blocked
                    put(d,'W',w);put(d,'Z',127-w)
        for k in ['FIREA','FIREB']:
            if rise(k):
                assert snap is not None and len(masks)==(k=='FIREB')
                assert get(d,'M')==w^goal
                masks.append(get(d,'M'))
            if now[k]:assert d['GO'] and masks[-1]==get(d,'M')
        if fall('D9'):
            if fault and (not fault.startswith('dead') or d['BAD']):
                assert d['BAD'] and d['ALARM'] and not d['PERMIT']
                if fault.startswith('dead'):
                    assert d['FAILW'] and not d['FAILA'] and not d['FAILB']
                    return len(history)+1
                if fault=='sagA':assert len(masks)==1
                return
            assert w==goal and tuple(masks)==waves(snap,goal,a) and not d['BAD']
            history.append([snap,w,*masks])
            masks=[];snap=None
            if len(history)==count:
                return dict(ms=round(time,6),transactions=history,events=events,windows=windows)
        prev=now
        if data and (d['REQXY'] or d['REQT']) and not d['IN'] and snap is None:
            assert d['REQT']==(legal[w][0]=='P')
            d.update(IN=1,X=data[0],Y=data[1],T=data[2])
            continue
        if data and d['ACK'] and d['IN']:
            d.update(IN=0,X=1-data[0],Y=1-data[1],T=1-data[2])
            continue
        old=(get(d,'A'),get(d,'Y'))
        for ch,k in zip('AB','AY'):
            put(d,k,get(d,'M') if d['FIRE'+ch] and fault!='sag'+ch else 0)
        if old!=(get(d,'A'),get(d,'Y')) or any(k.startswith('-FIRE') for k in diff):continue
        todo=[]
        for k,(src,_) in rc.items():
            if d[src]!=d[k]:
                tau,lo,hi=params[k]
                ratio=(1-charge[k])/(1-hi) if d[src] else charge[k]/lo
                todo.append((tau*math.log(ratio),k))
        if not todo:
            assert (fault=='open' or ball(w)==None) and d['ALARM'] and not masks
            return
        dt,k=min(todo)
        assert dt>=-1e-9
        for j,(src,_) in rc.items():
            charge[j]=d[src]+(charge[j]-d[src])*math.exp(-dt/params[j][0])
        d[k]^=1
        time+=dt
    raise AssertionError('stalled')
def main():
    result=dict(accepted=static(),gate_outputs=len(gates),flip_flops=len(regs),cold=trial(0,85,count=5,record=True))
    cases=[]
    for i,w in enumerate(legal):
        for j in range(7):cases.append(trial(w^(1<<j),17*j,seed=1+i*7+j,count=2))
        for x,y,t in itertools.product(range(2),repeat=3):
            cases.append(trial(w,53,(x,y,t),seed=81+i*8+x*4+y*2+t,count=2))
    for a in range(128):cases.append(trial(54,a,seed=a+145,count=4))
    for w in range(128):
        if ball(w) is None:trial(w,0)
    for f in ['open','sagA','sagB','stuck']:trial(0,0,fault=f)
    result.update(good_runs=len(cases),refusals=72,injected=['open','sagA','sagB','stuck'],
        widths_ms={k:[fn(dt for c in cases for t,_,dt in c['windows'] if t==k) for fn in (min,max)] for k in ['FIREA','TESTA','TESTB','FIREB']})
    print(json.dumps(result,indent=2))
if __name__=='__main__':main()
