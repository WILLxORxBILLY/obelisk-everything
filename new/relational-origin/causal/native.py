"""Emit fixed local operations with no addressed branch per step."""
from check import B,Q,walk
from pathlib import Path
import json,subprocess,sys,os
CMD=os.environ['B']
def vec(xs):
    return '['+','.join(str(i) for i in xs)+']'

def emit(r):
    # Positive tags and a reader. All named tags needed by static checks are installed.
    starts=[(1,2,0),(1,2,4),(1,10,0),(1,10,5)]
    trials=[walk(*s) for s in starts]
    probes=[1<<i for i in range(r)]
    V=sorted(set(probes+[12,8,7,6]+([52] if r==6 else [])+
          [v for trial in trials for s,w in trial for v in s]))
    ids=['v'+str(i) for i in V]+['lens']
    matrix=[[B(i,j) for j in V]+[1-Q(i)] for i in V]+[[1-Q(i) for i in V]+[0]]
    out=['model Chain'+str(r)+' {',' port '+vec(ids),' compare = '+vec(map(vec,matrix)),'}']
    cols=[];expect=[]
    for j,((x,y,d),tour) in enumerate(zip(starts,trials)):
        a=f'v{x}';b=f'v{y}';p=f'v{x^d}';q=p
        for i,(s,w) in enumerate(tour):
            k=f't{j}n{i}'
            D,A,C,Y,P,Z=[k+c for c in 'dacypr']
            out += [f'{D} = other({q},turn({a},{q}))',
                    f'{A} = other({a},{D})',f'{C} = other({D},turn({b},{D}))',
                    f'{Y} = turn({A},{b})',f'{P} = turn({C},{p})',
                    f'{Z} = other(produce({A},{b}),produce({C},{p}))']
            cols.extend([Y,P,Z])
            expect.extend('v'+str(v) for v in tour[(i+1)%6][0][1:])
            b,p,q=Y,P,Z
    out+=['case actual = '+vec(cols),'case expected = '+vec(expect),
          'read zero = '+vec([0]*len(cols))]
    for probe in [f'v{i}' for i in probes]+['lens']:
        out+=[f'prove force(zero,0,other(compare({probe},actual),compare({probe},expected)),0)']
    # Optional, one left, one right, both via two successive left/right contacts.
    # 121 -> 131 -> 132. Also 121 -> 123.
    out+=['case middles = [v2,t0n0y,v2,t0n0y]',
          'case ends = [v1,v1,turn(v2,v1),t0n1p]',
          'read u = compare(v2,middles)','read v = compare(v1,ends)',
          'read diff = other(u,v)','read joint = change(u,v)',
          'prove force(diff,1,joint,0)','prove force(diff,0,joint,"free")',
          'refute covers(diff,joint)','prove covers([diff,joint],joint)',
          'case reach = [t0n4r,t1n4r]',
          'read internal = compare(v1,reach)','read paid = compare(v8,reach)',
          'read chart = compare(lens,reach)',
          'prove force(internal,1,paid,"free")',
          'refute covers([internal,chart],paid)',
          'line first = line(v2,v3)','line second = line(v3,v1)',
          'line third = line(v2,v7)','line fourth = line(v7,v1)',
          'line l1 = compose(first,second)','line l2 = compose(third,fourth)',
          'case endpoints = [l1,l2]','read fixed = compare(v1,endpoints)',
          'refute covers(fixed,paid)']
    return '\n'.join(out)+'\n'
def run():
    entries=json.loads(subprocess.check_output([CMD,'dict']))['payload']['result']['entries']
    tokens=[t['token'] for t in entries]
    assert tokens=='model port line case word bit read compare other change branch turn braid produce witness compose compile enact covers force switch perp cancel derive reuse reversible build encode decide perp_inf prove refute'.split()
    print('Pinned dictionary',len(tokens),*tokens)
    for r in [4,6]:
        f=Path(f'Chain{r}.obl')
        body=emit(r)
        if '--write' in sys.argv:f.write_text(body)
        assert f.read_text()==body
        p=subprocess.run([CMD,'run',str(f)],capture_output=True,text=True)
        if p.returncode:print(p.stderr[:480],p.stdout[-400:])
        assert p.returncode==0
        result=json.loads(p.stdout)['payload']['result']
        data=result['values']
        assert data['diff']==[0,1,1,0] and data['joint']==[0,0,0,1]
        assert data['paid']==[0,1] and data['internal']==[1,1] and data['chart']==[0,0]
        print(f,'24 fixed steps | selected payloads and captured products verified')
        print('TwoBits',data['diff'],data['joint'],'probe 8',data['paid'])
    for f,error in [('Collapse.obl.reject','1-end collapse'),
                    ('../junction/GeneratedPort.obl.reject','cannot implicitly cast Profile to Port')]:
        p=subprocess.run([CMD,'run',f],capture_output=True,text=True)
        assert p.returncode==2 and error in p.stderr
        print(f,'rejected',error)
if __name__=='__main__':run()
