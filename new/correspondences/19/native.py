"""Compile the uniform two-comparison valve, check its local table, use actual receipts as a driver."""
from pathlib import Path
import hashlib,subprocess,tempfile,json,sys,os
sys.path.insert(0,str(Path(__file__).resolve().parent))
from ring import *
def generate():
    # u, v and a third local tag z. prev0/1 witnesses model a cold/hot requested tap.
    pairs=[(0,1),(0,2),(1,2),(4,0),(4,1),(4,2),(5,3),(5,4),(5,0)]
    G=[[int((i,j)in pairs or(j,i)in pairs)for j in range(6)]for i in range(6)]
    src=['model Valve { port [u,v,z,prev0,prev1,link] compare = '+str(G)+' }','actor = other(u,v)']
    out=[];fired=[];exp=[];flag=[]
    for w in [0,1,None]:
        for j,x in enumerate(['u','v','z']):
            for b in (0,1):
                name='h'+str(len(flag));a='prev'+str(b)
                if w is None:
                    src.append(name+'a = other(turn(v,'+x+'),'+x+')')
                else:
                    src+= [name+'p = other(turn('+a+','+x+'),'+x+')',name+'a = other(turn(link,'+name+'p),'+name+'p)']
                src.append(name+'b = other(turn(actor,'+name+'a),'+name+'a)')
                arm=name+'b' if w!=0 else 'other(actor,'+name+'b)'
                src.append(name+'c = turn('+arm+','+x+')')
                fired.append('compare('+name+'c,'+x+')')
                fire=int(j<2 and (j==0 if w is None else b==w))
                flag.append(fire)
                for i,ref in enumerate(['u','v','z']):
                    out.append('compare('+name+'c,'+ref+')');exp.append(int(i!=(j^fire)))
    src+=['read result = ['+','.join(out)+']','read fires = ['+','.join(fired)+']','read want = '+str(flag),
          'read blind = '+str([0]*len(flag)),'prove covers(fires,want)','refute covers(blind,want)']
    return ('\n'.join(src)+'\n').encode(),flag,exp
def emitted(code,flags,expected,reverse=False):
    if reverse:code=code.replace(b'refute covers',b'prove covers')
    with tempfile.TemporaryDirectory()as t:
        f=Path(t)/'Valve.obl';f.write_bytes(code)
        p=subprocess.run([os.environ['OBELISK'],'run',str(f)],capture_output=True)
        assert p.stdout,p.stderr[:300]
        d=json.loads(p.stdout)['payload'];r=d['result'];v=r['values']
        assert d['input']['source_sha256']==hashlib.sha256(code).hexdigest()
        assert r['all_satisfied']!=reverse and sum(not a['satisfied']for a in r['judgments'])==int(reverse)
        assert p.returncode==2*int(reverse)
        assert v['fires']==flags and v['result']==expected
        print('Rust exit',p.returncode,'leaves',r['occurrences']['total_leaf_occurrences'],'fires',v['fires'])
        return v['fires']
def drive(flags):
    # Host uses local Gram comparisons and only the gate table to determine all effects.
    @lru_cache(None)
    def table(k,prev,x):
        bit=cross(prev,x);out=[]
        for j,(u,v,w) in enumerate(rules(k)):
            pos=0 if x==u else 1 if x==v else 2
            if flags[6*[0,1,None].index(w)+2*pos+bit]:out.append((j,v if pos==0 else u))
        return out
    for k in 'HDP-':
        for y,x in product(TAGS,repeat=2):assert tuple(table(k,y,x))==live(k,y,x)
    for start in range(8):
        k,x=initial(start&3,[start>>2],[1]*5);old=x.copy()
        for j in range(540):
            (i,_,v),=[(i,n,v)for i,key in enumerate(k)for n,v in table(key,x[i-1],x[i])]
            x[i]=v
            if j==269:
                h,d,p=decode(k,x)
                assert (h|d[0]<<2)==(start^(4 if start%4==3 else 0))and p==[1]*5
        assert x==old
    print('PASS 50176 typed pairs, 8 Toffolis with exact physical record return at 540')
if __name__=='__main__':
    s,f,e=generate()
    if '--write'in sys.argv:Path('Valve.obl').write_bytes(s)
    assert s==Path('Valve.obl').read_bytes()
    print('Valve',hashlib.sha256(s).hexdigest())
    if '--run'in sys.argv:
        f=emitted(s,f,e)
        emitted(s,f,e,True)
    drive(f)
