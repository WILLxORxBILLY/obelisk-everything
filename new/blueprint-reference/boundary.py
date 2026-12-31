"""Instrument the physical edge separately from the presented response.
The honest and bypass paths here are two fixed installations, never branches."""
from issuer import *
import subprocess as sp
from itertools import product
def event(mode):
    raw=header(1+(1<<25))
    z=[raw,'unitE = other(t7,other(t6,other(t5,other(t4,other(t3,other(t2,t1))))))',
       'unitEF = other(unitE,p1)','shadow = other(t26,other(p1,p1))',
       'g = t1','pulse = other(g,unitE)']
    # At site 26 the lowest hitting axis is 1. A matching private lift is t26.
    actual='turn(pulse,t26)' if mode=='Live' else 't26'
    restore='turn(pulse,now)' if mode=='Live' else 'now'
    z+=['now = '+actual, 'returned = '+restore,
        'echoTag = other(turn(returned,pulse),pulse)',
        'tap = other(turn(now,returned),turn(other(now,unitE),returned))',
        'fake = turn(pulse,shadow)',
        'claim = other(turn(fake,shadow),turn(other(fake,unitE),shadow))',
        'tappedSignal = '+('claim' if mode=='Substitute' else 'tap'),
        'seen = other(other(turn(other(echoTag,p1),tappedSignal),tappedSignal),turn(unitEF,tappedSignal))',
        'privateE = turn(unitEF,other(turn(p1,seen),seen))',
        'carry = other(seen,privateE)',
        'case portsOut = [echoTag,seen,carry,returned,now,tap,claim]',
        'read byF = compare(p1,portsOut)','read byY = compare(t1,portsOut)',
        'read bySlot = compare(t26,portsOut)']
    live=mode=='Live'; ok=mode!='Suppress'
    vals=[90,90*ok,26*ok,90,90^int(live),64*live,64]
    return '\n'.join(z)+'\n',{k:[hit(a,x) for x in vals] for k,a in zip(['byF','byY','bySlot'],[128,65,90])}
def obstruction():
    z=[header(1),'ma = produce(t1,t2)','mb = produce(t1,t15)','rootTree = produce(ma,mb)',
       'case starts = ['+','.join('t'+str(i) for i in range(1,64))+']',
       'case moved = ['+','.join(f'other(t{i},ma)' for i in range(1,64))+']',
       'read firstHit = compare(t1,starts)','read thirdHit = compare(t1,moved)',
       'read coexist = change(firstHit,thirdHit)',
       'case made = [ma,mb,rootTree]','read legal = compare(t1,made)']
    v=[hit(1,x) for x in range(1,64)]
    return '\n'.join(z)+'\n',dict(firstHit=v,thirdHit=[x^1 for x in v],coexist=[0]*63,legal=[1,1,0])
def main(exe,record):
    samples={}
    for k in ['Live','Suppress','Substitute','NoStart']:
        raw,want=obstruction() if k=='NoStart' else event(k)
        path=ROOT/'native'/(k+'.obl')
        if record:path.write_text(raw)
        assert path.read_text()==raw
        if exe!='-':
            p=sp.run([exe,'run',path],capture_output=True)
            assert p.returncode==0,(k,p.stderr[:300])
            j=json.loads(p.stdout)['payload']
            assert j['input']['source_sha256']==sha(raw.encode()) and j['result']['all_satisfied']
            for key,val in want.items():assert j['result']['values'][key]==val,(key,j['result']['values'][key],val)
        print(k,sha(raw.encode()),sum(map(len,want.values())),sha(json.dumps(want,sort_keys=True).encode()))
        if k!='NoStart':samples[k]=[v[:4] for v in want.values()]
    assert samples['Live']==samples['Substitute']!=samples['Suppress']
    print('Bypass changes a wired tap. A substitute tap forges the same exposed record.')
    # Compare anonymous and issuer-conditioned recovery after observing replies.
    triples=[]
    for i in range(1,64):
        low=(i&-i).bit_length()-1
        h=1<<(low//2*2)
        if i& (3*h)==h:triples.append((i,i^h^(2*h),i^(2*h)))
    assert len(triples)==21 and len({x for t in triples for x in t})==63
    for flags in product([0,1],repeat=3):
        states=[]
        for abc in triples:
            d=dict(zip(abc,flags))
            f={i:i^(axis(i)*d[i]) for i in abc}
            path={i:i for i in abc}
            maxima=[]
            for depth in range(1,10):
                path={i:f[z] for i,z in path.items()}
                maxpre=lambda g:max(sum(g(i)==g(j) for i in abc) for j in abc)
                maxima.append((maxpre(path.get),maxpre(lambda v:(path[v],d[v]))))
                assert maxima[-1][1]<=2
            assert len(set(maxima[1:]))==1
            assert (maxima[0][0]==1)==(flags[0]==0 and flags[1]==flags[2])
            states.append(maxima[:2])
        assert len(set(map(str,states)))==1
        print(''.join(map(str,flags)),*states[0])
if __name__=='__main__':main(sys.argv[1],'--record' in sys.argv)
