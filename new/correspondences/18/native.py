"""Native replay of raw gate words. Only turn changes the live roles."""
from pathlib import Path
import hashlib,subprocess,tempfile,sys,os,json
sys.path.insert(0,str(Path(__file__).resolve().parent))
from core import *
def vector(a):return '['+','.join(a)+']'
def fixture(r):
    g=comb(5)
    P=[unit(i)for i in range(10)]+[a for a,b in cc_trials()]
    names=['p'+str(i)for i in range(len(P))]
    src=['model Loop { port '+vector(names)+' compare = '+str([[B(g,x,y)for y in P]for x in P])+' }']
    expected=[];out=[];ref=[];starts=[]
    for j,(x,y)in enumerate(cc_trials()):
        inputs=[x]+[unit(1+2*(i%2)) for i in range(r-1)]
        final=[y]+inputs[1:]
        state=['p'+str(10+j)]+['p'+str(1+2*(i%2))for i in range(r-1)]
        for k,(t,i)in enumerate(cycle(r)):
            name=f'z{j}x{k}'
            actor=state[i]if i>=0 else 'p'+str(-1-i)
            src.append(name+' = turn('+actor+','+state[t]+')')
            state[t]=name
        for t,z in enumerate(state):
            for i in range(10):
                out.append('compare('+z+',p'+str(i)+')')
                expected.append(B(g,final[t],unit(i)))
        ref.append('compare('+state[0]+',p7)')
        starts.append('compare(p'+str(10+j)+',p7)')
    src+=['read result = '+vector(out),'read expected = '+str(expected),'read updated = '+vector(ref),'read old = '+vector(starts),
       'read want = '+str([v>>6&1 for _,v in cc_trials()]),'prove covers(updated,want)','refute covers(old,want)']
    return ('\n'.join(src)+'\n').encode(),expected
def pulse():
    P=['axis','flag','listener','base']+[f'v{i}'for i in range(4)]
    G=[[0]*len(P)for p in P]
    def put(i,j):G[i][j]=G[j][i]=1
    put(1,2);put(0,3)
    for i in range(4):
        if i&1:put(0,i+4)
        if i&2:put(3,i+4)
    src=['model Pulse { port '+vector(P)+' compare = '+str(G)+' }','mixed = other(axis,flag)','neg = other(base,flag)']
    out=[];old=[];exp=[]
    for i in range(8):
        x=P[4+i%4]
        r='neg' if i>=4 else 'base'
        old.append('compare('+r+',listener)')
        for j,a in enumerate([x,'axis','mixed',x,'axis','mixed']):
            t=f'p{i}x{j}';src.append(t+' = turn('+a+','+r+')');r=t
        out.append('compare('+r+',listener)')
        exp.append((i>>2)^int(i%4==3))
    src+=['read result = '+vector(out),'read expected = '+str(exp),'read updated = '+vector(out),
          'read old = '+vector(old),'read want = '+str(exp),'prove covers(updated,want)','refute covers(old,want)']
    return ('\n'.join(src)+'\n').encode(),exp
def run(code,exp,rev):
    if rev:code=code.replace(b'refute covers(old',b'prove covers(old')
    with tempfile.TemporaryDirectory()as t:
        p=Path(t)/'Gate.obl';p.write_bytes(code)
        z=subprocess.run([os.environ['OBELISK'],'run',str(p)],capture_output=True)
        assert z.stdout,(z.returncode,z.stderr[:300])
        a=json.loads(z.stdout)['payload']
        assert a['input']['source_sha256']==hashlib.sha256(code).hexdigest()
        r=a['result'];v=r['values']
        assert r['all_satisfied']==(not rev) and sum(not t['satisfied'] for t in r['judgments'])==int(rev)
        assert v['result']==v['expected']==exp and v['updated']==v['want']
        print('PASS',rev,'status',z.returncode,'comparisons',len(exp),'leaves',r['occurrences']['total_leaf_occurrences'])
if __name__=='__main__':
    for r in (2,3,4,0):
        src,exp=fixture(r) if r else pulse();p=Path('Cycle'+str(r)+'.obl' if r else 'Pulse.obl')
        if '--write'in sys.argv:p.write_bytes(src)
        assert p.read_bytes()==src
        print(r,len(cycle(r)) if r else 6,hashlib.sha256(src).hexdigest(),flush=True)
        if '--run'in sys.argv:
            for rev in [False,True]:run(src,exp,rev)
