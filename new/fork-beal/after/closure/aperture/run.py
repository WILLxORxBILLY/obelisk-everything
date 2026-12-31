"""Fresh exact capture of PairFold-6-v1 using a single .obl body on held scalar versions."""
from pathlib import Path
from fractions import Fraction as F
from itertools import product
from hashlib import sha256
from tempfile import TemporaryDirectory
from subprocess import check_output
import json,sys
from concurrent.futures import ThreadPoolExecutor
root=Path(__file__).resolve().parent
sys.path.insert(0,str(root))
import emit
from emit import coords
sys.path.insert(0,str(root.parents[1]/'lift'))
import pair

def sha(b): return sha256(b).hexdigest()
def record(name,b):
    path=root/name
    if '--record' in sys.argv:path.write_bytes(b)
    assert b==path.read_bytes(),name

raw=(root/'six.json').read_bytes()
assert sha(raw)=='d8b7394b4c6b347db525601fc7a4f24a7eec4b9e54763b7c883559e096b1249c'
packet=json.loads(raw)
schedule=packet['row_ti']
assert schedule==[[t,i] for t in range(1,5) for i in range(2+t%2)]
assert coords==pair.slots
A=packet['integer_rows']
opt=[1,2,4]
body=emit.Circuit().generate()

def rows(x,t):
    return [sum(m for m,(_,j) in zip(x,coords) if j<=i) for i in range(2+t%2)]
def pack(x,t):
    v=rows(x,t)
    return [v[j]+1024+2048*j+8192*(t-1) if j<len(v) else 0 for j in range(3)]
def prepared(a,b,aligned):
    return [int((i,j) in ([(a,b),(a+1,b+1)] if aligned else [(a,b+1),(a+1,b)])) for i,j in coords]
def trajectory(x):
    for _ in range(4):
        x=pair.tick(x)
        yield x

def honest(a,b,aligned):
    ans=[]
    x=prepared(a,b,aligned)
    for t,z in enumerate(trajectory(x),1):
        ans.append((z,t,t,opt,0))
    return ans

def output(values,c):
    return [sum(values[c+str(j)][k]<<j for j in range(15)) for k in range(3)]
def check_one(k,job):
    x,t,a,route,r=job
    s=(emit.matrix(*job)+body).encode()
    if k==0:record('Window.obl',s)
    with TemporaryDirectory() as d:
        (Path(d)/'Window.obl').write_bytes(s)
        b=check_output([binpath,'run','Window.obl'],cwd=d)
    z=json.loads(b)['payload']
    assert z['input']['source_sha256']==sha(s)
    values=z['result']['values']
    for j in range(3):
        assert values['back'+str(j)+'p2']['coord']==1<<25
    actor=pack(x,t)
    expected=pack(x,a)
    sent=output(values,'a')
    commit=output(values,'c')
    for j,m in enumerate(route):
        v=0
        for i in range(3):
            if m>>i&1:v^=actor[i]
        assert sent[j]==(v if v&1024 else 0)
    right=all(a//1024==b//1024 for a,b in zip(sent,expected))
    assert values['accept']==[int(right and not r),int(right and r in (0,3))]
    assert commit==(sent if values['accept'][0] else [0]*3)
    return dict(input=sha(s),reply=sha(b),observed=sent,commit=commit,
                verdict=values['accept'],tick=t,ask=a,routes=route,retry=r)

def decode(v):
    return pair.apply([list(map(F,row)) for row in packet['physical_inverse']],v)
def all_routes():
    counts=[]
    for t in range(1,5):
        x=[0]*21
        actors=pack(x,t)
        active=(1<<(2+t%2))-1
        good=0
        for mask in product(range(8),repeat=3):
            seen=[]
            for m in mask:
                v=0
                for j in range(3):
                    if m>>j&1:v^=actors[j]
                seen.append(v if v&1024 else 0)
            ok=seen==actors
            criterion=all(m&active==1<<i if i<2+t%2 else (m&active).bit_count()%2==0
                          for i,m in enumerate(mask))
            assert ok==criterion
            good+=ok
        counts.append(good)
    assert counts==[1,16,1,16]
    return counts

def main():
    assert sha(binpath.read_bytes())=="b22ccb27b1bec7737ba31a36884b184b3ae9c62c18ac21b091aa79e704750606"
    print('CLI',sha(binpath.read_bytes()),'fixture',sha(raw))
    ranks=[pair.reduce(A[:h])[0] for h in (3,5,8,10)]
    assert ranks==[3,5,8,10] and abs(pair.reduce(A)[1])==12
    assert decode(list(map(F,packet['signed_test']['y'])))==packet['signed_test']['X']
    assert all(decode([F(row[j],d) for row,d in zip(A,packet['tick_denominators'])])==
               pair.ident(10)[j] for j in range(10))
    cases=[]
    jobs=[]
    for u in packet['six_bin_controls']:
        for side in (True,False):jobs.extend(honest(u['a'],u['b'],side))
    attacks=[]
    def attack(name,t,route,retry,truth,reason,ask=None,other=False):
        x=honest(0,1,not other)[t-1][0]
        v=honest(0,1,True)[(ask or t)-1][0]
        jobs.append((x,t,ask or t,route,retry))
        attacks.append(dict(name=name,truth=truth,reason=reason,expected=pack(v,ask or t)))
    attack('Honest',1,opt,0,True,'Genuine first window.')
    attack('Silent',1,[0,0,0],0,False,'No changes.')
    attack('Omit',1,[1,0,4],0,False,'Missing second site.')
    attack('Swap',1,[2,1,4],0,False,'First two actors interchanged.')
    attack('Fanout',1,[1,1,4],0,False,'First actor duplicated.')
    attack('Mix',1,[7,2,4],0,False,'Three actors combine to reserved ID 3.')
    attack('Early',1,opt,0,False,'Wrong held phase.',ask=3)
    attack('Closed',2,[1,2,1],0,False,'First actor hits closed third site.')
    attack('Dark',2,[5,6,3],0,True,'Extra route links have no effective turns.')
    attack('Twice',1,opt,1,False,'One extra fire cancels the first change.')
    attack('Thrice',1,opt,3,False,'Two extra fires imitate one to the endpoint check.')
    attack('Copied plant',1,opt,0,False,'Equal copy substituted together with its monitor.')
    attack('Other input',1,opt,0,False,'Wrong held preparation at the same phase.',other=True)
    with ThreadPoolExecutor(2) as pool:
        data=list(pool.map(lambda j:check_one(j,jobs[j]),range(len(jobs))))
    for k,u in enumerate(packet['six_bin_controls']):
        a,b=u['a'],u['b']
        z=dict(name=str(a)+str(b),aligned=[],crossed=[])
        for i,side in enumerate(['aligned','crossed']):
            for j in range(4):
                p=8*k+4*i+j
                word=data[p]['commit']
                t=j+1
                assert data[p]['verdict']==[1,1] and word==pack(jobs[p][0],t)
                actual=[s%1024 for s in word[:2+t%2]]
                assert actual==[F(v)*2*4**t for v in u[side][t][:2+t%2]]
                z[side].extend(actual)
        vals=[F(r-s,2*d) for r,s,d in zip(z['aligned'],z['crossed'],packet['tick_denominators'])]
        x=decode(vals)
        assert x==[F(int(j==k),2) for j in range(10)]
        assert [r-s for r,s in zip(z['aligned'],z['crossed'])]==[row[k] for row in A]
        z.update(values=list(map(str,vals)),decoded=list(map(str,x)))
        cases.append(z)
    for j,q in enumerate(attacks):
        row=data[80+j]
        q.update(observed=row['observed'],commit=row['commit'],endpoint=bool(row['verdict'][1]))
        q['pass']=bool(row['verdict'][0])
        assert q['pass']==(q['truth'] or j>=11)
        assert q['endpoint']==(q['pass'] or q['name']=='Thrice')
    assert data[80]==data[91]
    p=dict(body=sha(body.encode()),bytes=len(body),turn=body.count('turn('),other=body.count('other('),
           compare=body.count('compare('),ports=60,jobs=len(jobs),minBytes=min(len(emit.matrix(*j))+len(body) for j in jobs),
           maxBytes=max(len(emit.matrix(*j))+len(body) for j in jobs))
    assert p['minBytes']==p['maxBytes']
    print('Profile',p)
    counts=all_routes()
    print('All 2048 route matrices, effective passes',counts)
    print('Signed test and 20 positive four-tick trajectories. Ranks',ranks)
    print('Late square',cases[3]['values'])
    print('Window',[(q['name'],int(q['pass']),int(q['truth'])) for q in attacks])
    doc=dict(schedule=schedule,ranks=ranks,cases=cases,attacks=attacks,profile=p,routes=counts,records=data)
    record('runs.json',(json.dumps(doc,separators=(',',':'))+'\n').encode())
    print('PASS',sha((root/'runs.json').read_bytes()))

if __name__=='__main__':
    binpath=Path(sys.argv[1]).resolve()
    main()
