"""Generate real 530-site native word tests. The host selects the schedule, with all hit checks exposed."""
import sys,os,tempfile,subprocess,hashlib,json
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from audit import *
def sha(x):return hashlib.sha256(x).hexdigest()
def inv(a):return 'enact('+a+',"inv")'
def product(a,b):return 'enact('+a+','+b+')'
def sign(a):return 'enact('+a+',"sign")'
def vec(v):return '['+','.join(v)+']'
def generate(ctx,rows):
    G,L,form,mul,B,word,act,U=ctx
    def literal(w):
        x,s=w
        st=lambda x,c:''.join(c if x>>i&1 else 'I'for i in range(530))
        z='word("'+st(x,'X')+'","'+st(form(x),'Z')+'")'
        return product('neg',z) if s else z
    P=[U]+[word(i)[0] for i in rows[0]]
    ports=['p'+str(j) for j in range(len(P))]
    mat=lambda W:[[B(x,y)for y in W]for x in W]
    q=mat(P)
    a=['model Stream { port '+vec(ports)+' compare = '+str(q)+' }','neg = word("-'+'I'*530+'")','seed = '+literal((U,0))]
    t='p0';guards=[]
    for j in range(1,len(P)):
        guards.append('compare(p'+str(j)+','+t+')')
        t='turn(p'+str(j)+','+t+')'
    a+=['read guards = '+vec(guards),'prove force(guards,1,guards,1)']
    for j in sorted(set(sum(rows,[]))):a.append('v'+str(j)+' = '+literal(word(j)))
    out=[]
    for n,row0 in enumerate(rows):
        V=[U]+[word(i)[0]for i in row0]
        # This shared table represents the joint comparisons, not an independence promise.
        assert mat(V)==q
        t='seed'
        for j,k in enumerate(row0):
            u='t'+str(n)+'x'+str(j)
            a.append(u+' = '+product('v'+str(k),t))
            t=u
        v='r'+str(n)
        a.append(v+' = '+product(inv('seed'),t))
        out.append(sign(v))
    # Countermodel: sign flip of the last parent of the first test.
    t='seed'
    for j,k in enumerate(rows[0]):
        t=product('v'+str(k) if j+1<len(rows[0]) else product('neg','v'+str(k)),t)
    a+=['bad = '+product(inv('seed'),t),'read receipt = '+vec(out),'read sealed = [0,0]','read worlds = [0,1]','read reveal = [enact(r0,"sign"),enact(bad,"sign")]','refute covers(sealed,worlds)','prove covers(reveal,worlds)','prove force(receipt,0,receipt,0)']
    return ('\n'.join(a)+'\n').encode()
def run(exe,path,n,reverse=False):
    src=path.read_bytes()
    if reverse:src=src.replace(b'refute covers',b'prove covers')
    with tempfile.TemporaryDirectory() as td:
        p=Path(td)/'Gate.obl';p.write_bytes(src)
        z=subprocess.run([exe,'run',str(p)],capture_output=True)
        if not z.stdout:raise ValueError(z.stderr[:300])
        a=json.loads(z.stdout)['payload']
        assert a['input']['source_sha256']==sha(src)
        r=a['result'];v=r['values']
        assert r['all_satisfied']!=reverse and sum(not t['satisfied']for t in r['judgments'])==int(reverse),str(r['judgments'])[:500]
        assert v['reveal']==[0,1] and v['receipt']==[0]*n and all(v['guards'])
        for i in ['r'+str(j)for j in range(n)]+['bad']:
            w=v[i]
            assert w['x']==w['z']=='0'*530 and w['sign']==int(i=='bad') and w['phase']==2*int(i=='bad'),str(w)[:110]
        return len(r['judgments']),r['occurrences']['total_leaf_occurrences']
def main():
    data,ctx=construct()
    L=data['short']
    # Group by actual Gram at the marker. All cross-address rectangles agree.
    groups=[('Short',L[:240]),('Long',L[240:]),('Link',links()),('Plane',planes())]
    tests=[]
    for name,rows in groups:
        for i in range(0,len(rows),96):
            batch=rows[i:i+96]
            src=generate(ctx,batch)
            key=name+str(i//96)
            if i==0:
                p=Path(name+'.obl')
                if '--write' in sys.argv:p.write_bytes(src)
                assert p.read_bytes()==src
            tests.append((key,src,len(batch),sum(map(len,batch))))
    report=''.join(f'{key} {n} {cost} {sha(src)}\n' for key,src,n,cost in tests)
    if '--write' in sys.argv:Path('programs.txt').write_text(report)
    assert Path('programs.txt').read_text()==report
    print('programs',len(tests),'tests',sum(t[2]for t in tests),'positive writes',sum(t[3]for t in tests),'source bytes',sum(len(t[1])for t in tests),flush=True)
    if '--run' in sys.argv:
        exe=os.environ['OBELISK']
        with tempfile.TemporaryDirectory() as td:
            for key,src,n,cost in tests:
                p=Path(td)/'Gate.obl';p.write_bytes(src)
                j,l=run(exe,p,n)
                if key.endswith('0') and not key[-2].isdigit():run(exe,p,n,True)
                print(key,n,cost,j,l,'PASS',flush=True)
        print('PASS four reversed judgments failed as intended')
if __name__=='__main__':main()
