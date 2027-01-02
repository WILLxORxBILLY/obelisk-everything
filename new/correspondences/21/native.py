"""Emit actual target operations, check every coordinate against independent expected rows."""
import os,sys,json,hashlib,tempfile,subprocess
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from event import *
from dual import COMMON
def make(g):
    out=['model Shared { port [p0,p1,p2,p3,p4,p5,p6,p7] compare = '+str(list(g))+' }',
         'flip = turn(p0,p1)']
    def constant(a):return 'flip' if a==3 else 'p'+str(a.bit_length()-1)
    def readcol(n,z):out.append(f'read {n} = {list(z)}')
    # Collision readout is calculated below, after actual turns.
    def case(n,Z):out.append('case '+n+' = ['+','.join(Z)+']')
    def group(name,starts,words,ends,rev=False):
        m=len(starts);readcol(name+'blank',[0]*m)
        def grade(z):return ['p'+str((z>>i)&1) for i in range(4)]
        cols=[]
        for row,(w,z) in enumerate(zip(words,starts)):
            vals=grade(z)
            ops=sum((actions(2,a,g)if not name.startswith('dual') or a=='S' else [(j|h,c,j)for h in [1<<(ord(a)-65)]for j in range(4)if j&h==0 for c in COMMON] for a in w),[])
            if rev:ops.reverse()
            for t,(i,c,j) in enumerate(ops):
                n=f'{name}r{row}t{t}'
                out.append(f'{n} = turn({constant(c) if c else vals[j]},{vals[i]})')
                vals[i]=n
            cols.append(vals)
        for j in range(4):
            n=f'{name}b{j}'
            case(n,[r[j]for r in cols])
            out.append(f'read {n}v = compare(p0,{n})')
            for i in range(8):
                readcol(f'{n}w{i}',[B(1<<i,1+((q>>j)&1),g)for q in ends])
                out.append(f'read {n}e{i} = other(compare(p{i},{n}),{n}w{i})')
                out.append(f'prove force({name}blank,0,{n}e{i},0)')
    words=['SSBSBA','SASBSB'];Y=[encode(derivative(w))for w in words]
    group('twin',[0,0],words,Y)
    out+=['refute covers([twinb0v,twinb1v,twinb2v],twinb3v)',
          'prove force(twinb0v,1,twinb3v,"free")','prove force(twinb0v,0,twinb3v,"infeasible")',
          'prove force(twinb3v,1,twinb3v,1)','prove force(twinb3v,0,twinb3v,0)']
    group('undo',Y,words,[0,0],True)
    for a in 'SAB':group('letter'+a,list(range(16)),[a]*16,[step(i,a)for i in range(16)])
    group("dualTwin",[0,0],words,Y)
    for a in "AB":group("dual"+a,list(range(16)),[a]*16,[step(i,a)for i in range(16)])
    return ('\n'.join(out)+'\n').encode()
def verify(name,code,flip):
    if flip:code=code.replace(b'refute covers',b'prove covers')
    with tempfile.TemporaryDirectory() as d:
        path=Path(d)/'Shared.obl';path.write_bytes(code)
        r=subprocess.run([os.environ['OBELISK'],'run',str(path)],capture_output=True)
        assert r.stdout,r.stderr[:400]
        data=json.loads(r.stdout)['payload']
        assert data['input']['source_sha256']==hashlib.sha256(code).hexdigest()
        res=data['result'];bad=[i for i,t in enumerate(res['judgments']) if not t['satisfied']]
        assert bad==([32]if flip else []) and r.returncode==2*flip,(bad,r.returncode)
        assert [res['values'][f'twinb{i}v']for i in range(4)]==[[1,1]]*3+[[1,0]]
        print(name,'Rust exit',r.returncode,'judgments',len(res['judgments']),'failures',bad)
if __name__=='__main__':
    for name,g in zip('EU',[E,U]):
        code=make(g);p=Path(name+'.obl')
        if '--write' in sys.argv:p.write_bytes(code)
        assert p.read_bytes()==code
        if '--run' in sys.argv:
            for b in [False,True]:verify(name,code,b)
