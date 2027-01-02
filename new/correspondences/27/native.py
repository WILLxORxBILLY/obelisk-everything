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
    H=list(product((0,1),repeat=6))
    for i,z in enumerate('abcdef'):L.append('read v'+z+' = '+str([v[i]for v in H]))
    def mux(test,y,n):
        return f'other({n},change({test},other({y},{n})))'
    L+=['read one = '+str([1]*64),
        'read ac = other(va,vc)','read be = other(vb,ve)','read ab = other(va,vb)',
        'read lossA = change(va,vb)','read lossB = change(vc,vd)','read lossC = change(ve,vf)',
        'read good = change(other(one,lossA),change(other(one,lossB),other(one,lossC)))',
        'read early = '+mux('va','vb','vd'),'read middle = '+mux('vb','va','vf'),
        'read apart = '+mux('va','vd','vf'),'read late = '+mux('ab','apart','va'),
        'read later = '+mux('be','middle','late'),'read result = '+mux('ac','early','later'),
        'prove force(good,1,result,0)','prove force(good,0,result,"free")']
    for i,j in [('A','B'),('B','C'),('C','A')]:
        L+=[f'read omit{i}{j} = other(one,change(other(one,loss{i}),other(one,loss{j})))',
            f'prove force(omit{i}{j},0,result,"free")']
    L+=['read same = [0,0]','read identity = [0,1]','refute covers([same],identity)',
        'prove force(same,0,identity,"free")','prove force(same,1,identity,"infeasible")']
    histories=list(product((0,1),repeat=3))
    for j,s in enumerate(['rr','ss','tt']):
        L.append('read '+s+' = '+str([u[j] for u in histories]))
    L+=['read rs = other(rr,ss)','read st = other(ss,tt)','read rt = other(rr,tt)',
        'read gap = change(rs,st)','read miss = '+mux('rs',mux('st','rt','st'),'rs'),
        'prove force(gap,1,rt,0)','prove force(gap,1,rs,1)',
        'prove force(rs,1,miss,0)','prove force(rs,0,miss,0)',
        'prove force(rs,1,st,"free")']
    return ('\n'.join(L)+'\n').encode()
def run(c):
    for k,d in enumerate([c,c.replace(b'refute covers([same]',b'prove covers([same]'),c.replace(b'force(good,1,result,0)',b'force(good,1,result,1)'),c.replace(b'force(gap,1,rt,0)',b'force(gap,1,rt,1)')]):
        with tempfile.TemporaryDirectory()as t:
            f=pathlib.Path(t)/'Probe.obl';f.write_bytes(d)
            r=subprocess.run([os.environ['OBELISK'],'run',str(f)],capture_output=True)
            a=json.loads(r.stdout)['payload']
            if 'result'not in a:print(str(a)[:700]);raise ValueError()
            assert a['input']['source_sha256']==hashlib.sha256(d).hexdigest()
            rows=a['result']['judgments']
            bad=[i for i,x in enumerate(rows)if not x['satisfied']]
            print('Rust exit',r.returncode,len(rows),'judgments. Failed',bad)
            assert r.returncode==(2 if k else 0) and bad==[[],[19],[14],[22]][k]
for name,g in [('E',E),('U',U)]:
    p=pathlib.Path(name+'.obl')
    c=emit(g)
    if '--write'in sys.argv:p.write_bytes(c)
    assert p.read_bytes()==c
    print(name,len(c),hashlib.sha256(c).hexdigest())
    if '--run'in sys.argv:run(c)
