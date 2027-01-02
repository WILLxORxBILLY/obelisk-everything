import sys,pathlib,subprocess,tempfile,os,hashlib,json
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
from sign import *
def emit(g):
    # The extra two dependent input ports are explicitly supplied to the profile reader.
    P=roots[1:]+[6]
    def row(x):
        return mask(x&255,g)*256+mask(x>>8,g)
    def bit(x,y):return (row(x)&y).bit_count()%2
    def test(x):return [bit(x,y)for y in P]
    L=['model Supply { port ['+','.join('p'+str(j+1)for j in range(18))+'] compare = '+str([test(x)for x in P])+' }']
    W=[];outputs=[]
    for j,line in enumerate(open('sign.txt')):
        if '|'not in line:continue
        a,b,seed,*series=map(int,line.replace('|','').split())
        v=f'p{seed}'
        for i,z in enumerate(series):
            n=f's{j}v{i}'
            L.append(f'{n} = turn(p{z},{v})')
            v=n
        W+=[v,f'turn({v},p18)']
        outputs+=[word(a,b),word(a,b)^6]
    L+=['case paths = ['+','.join(W)+']','read zero = '+str([0]*len(W))]
    for i in range(16):
        L += [f'read e{i} = '+str([bit(P[i],x) for x in outputs]),f'read d{i} = other(compare(p{i+1},paths),e{i})',f'prove force(zero,0,d{i},0)']
    # three Bell blocks in the six-mode construction
    X=[[(j>>i)&1 for j in range(8)]for i in range(3)]
    L+=[f'read x{i} = {x}'for i,x in enumerate(X)]
    L+=['read ab = other(x0,x1)','read bc = other(x1,x2)','read ac = other(x0,x2)',
        'refute covers([ab,bc],x0)','prove force(ab,0,x0,"free")',
        'prove covers([ab,bc],ac)','prove derive([ab,bc],ac)',
        'refute covers([ab],ac)','refute covers([bc],ac)',
        'read classical = [0,0,0,0]','read lossEven = [0,1,0,1]',
        'read lossOdd = [0,0,1,1]','read damaged = [0,1,1,1]',
        'refute covers([classical],damaged)','refute covers([lossEven],damaged)',
        'refute covers([lossOdd],damaged)','prove derive([lossEven,lossOdd],damaged)',
        'prove force(classical,0,damaged,"free")','prove force(classical,1,damaged,"infeasible")',
        'prove force(damaged,1,damaged,1)','prove force(damaged,0,damaged,0)']
    return ('\n'.join(L)+'\n').encode()
def run(c):
    for k,d in enumerate([c,c.replace(b'refute covers([ab,bc]',b'prove covers([ab,bc]'),c.replace(b'refute covers([classical]',b'prove covers([classical]')]):
        with tempfile.TemporaryDirectory()as t:
            f=pathlib.Path(t)/'Probe.obl';f.write_bytes(d)
            r=subprocess.run([os.environ['OBELISK'],'run',str(f)],capture_output=True)
            a=json.loads(r.stdout)['payload']
            if 'result'not in a:print(str(a)[:700]);raise ValueError()
            assert a['input']['source_sha256']==hashlib.sha256(d).hexdigest()
            rows=a['result']['judgments']
            bad=[i for i,x in enumerate(rows)if not x['satisfied']]
            print('Rust exit',r.returncode,len(rows),'judgments. Failed',bad)
            assert r.returncode==(2 if k else 0) and bad==[[],[16],[22]][k]
for name,g in [('E',E),('U',U)]:
    p=pathlib.Path(name+'.obl')
    c=emit(g)
    if '--write'in sys.argv:p.write_bytes(c)
    assert p.read_bytes()==c
    print(name,len(c),hashlib.sha256(c).hexdigest())
    if '--run'in sys.argv:run(c)
