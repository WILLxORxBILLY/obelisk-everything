import pathlib,sys,subprocess,tempfile,hashlib,json,os
from itertools import product
E=(22,41,73,134,97,146,148,104)
U=(230,217,185,118,110,157,155,103)
def b(g,i,x):return sum((r&x).bit_count()for j,r in enumerate(g)if i>>j&1)%2
def act(g,m,x):return x^(m*b(g,m,x))
def emit(g):
    L=['model Echo { port [p0,p1,p2,p3,p4,p5,p6,p7] compare = '+str(list(g))+' }',
       'a = turn(p0,p2)','b = turn(a,p6)','d = turn(b,p7)','cold = produce(p7,a)']
    # d is the conditional transvection target. The echo H† P H acts on grades in the order H P H.
    def test(x):return [f'turn(p7,turn(b,turn(p7,{x})))',f'turn(d,{x})',f'turn(b,turn(p7,turn(b,{x})))']
    cases=['a','b','d','cold']+sum((test('p'+str(i)) for i in range(8)),[])
    V=[5,69,197,0]+sum(([act(g,197,1<<i)]*3 for i in range(8)),[])
    L+=['case actions = ['+','.join(cases)+']','read zero = '+str([0]*len(V))]
    for i in range(8):
        L+=[f'read exp{i} = '+str([b(g,1<<i,x)for x in V]),
            f'read diff{i} = other(compare(p{i},actions),exp{i})',f'prove force(zero,0,diff{i},0)']
    def letters(a,x):return ''.join(x if a>>j&1 else 'I' for j in range(8))
    for i in range(8):
        Z=(1<<i)|(g[i]&((1<<i)-1))
        L+=[f'j{i} = word("{letters(1<<i,"X")}","{letters(Z,"Z")}")']
    L+=['ja = enact(j0,j2)','jb = enact(ja,j6)','jd = word(j0,j2,j6,j7)',
        'right = enact(jb,j7)','wrong = enact(j7,jb)','face = enact(enact(j7,"inv"),jb)',
        'read signed = [enact(right,"sign"),enact(wrong,"sign")]',
        'read blind = [0,0]','read truth = [0,1]','refute covers(blind,truth)',
        'prove force(blind,0,truth,"free")','prove force(truth,0,signed,0)','prove force(truth,1,signed,1)',
        'read now = [enact(face,"sign"),enact(jd,"sign")]',
        'prove force(blind,0,now,0)','prove covers(signed,truth)']
    H=list(product(range(2),repeat=3))
    for j,k in enumerate('xyz'):L.append(f'read {k} = {[h[j]for h in H]}')
    L+=['read unit = [1,1,1,1,1,1,1,1]',
        'read nx = other(x,unit)','read ny = other(y,unit)','read nz = other(z,unit)',
        'read ph = other(other(x,y),z)','read phbar = other(other(nx,ny),nz)',
        'prove derive([x,y,z],ph)','prove force(unit,1,other(ph,phbar),1)',
        'read noId = [0,0]','read source = [0,1]',
        'refute covers([noId],source)','prove force(noId,0,source,"free")',
        'prove force(noId,1,source,"infeasible")','prove covers([source],source)']
    for n in range(1,8):
        live=[k for j,k in enumerate('xyz')if n>>(2-j)&1]
        def bit(S):
            if not S:return 'other(unit,unit)'
            if len(S)==1:return S[0]
            return 'other('+S[0]+','+bit(S[1:])+')'
        L+=[f'read live{n} = {bit(live)}',f'read probe{n} = {bit([k for k in "xyz" if k not in live])}',
            f'read witness{n} = other(other(live{n},probe{n}),ph)',
            f'prove force(unit,1,witness{n},0)',f'prove derive([live{n},probe{n}],ph)',
            f'refute covers([probe{n}],ph)']
    return ('\n'.join(L)+'\n').encode()
def run(c):
    for k,d in enumerate([c,c.replace(b'refute covers([noId]',b'prove covers([noId]'),c.replace(b'refute covers([probe1]',b'prove covers([probe1]')]):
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
