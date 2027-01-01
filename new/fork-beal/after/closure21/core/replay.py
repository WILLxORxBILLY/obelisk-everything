"""Compile historical finite() in a temporary directory. Recompute every row via native profiles."""
import hashlib,itertools,json,subprocess,sys,tempfile
from pathlib import Path
base=Path(__file__).resolve().parent
repo,exe,swift=map(lambda x:Path(x).absolute(),sys.argv[1:4])
write='--write' in sys.argv
def save(name,data):
    if write:(base/name).write_text(data)
    assert (base/name).read_text()==data,name
def store(name,v):
    save(name,json.dumps(v,indent=1,sort_keys=True)+'\n')
def sha(b):return hashlib.sha256(b).hexdigest()
commit='b2f02922558bfaf4bf1c8ac11f0aa12c6337d578'
core='3-studies/apps-and-tools/earlier/obelisk-core/Sources/'
def build(w):
    pins={'Finite':'23f6d516f84d2997aeff772179c8a9ba2c2ccae80161f2b68028d7bcd802ab85',
          'Sign':'712dac10d13c071b79f8f93a4f8afd4fc1f7c6d2705c9fc30d47084f534c4a82',
          'Wire':'c3cf087b51ef97e2056c79a4d9e3ffb7c1c4ddec9146b0dd041216d4f49ab9f2'}
    for k,h in pins.items():
        f=k+'.swift'
        orig=subprocess.check_output(['git','-C',repo,'show',commit+':'+core+f])
        assert sha(orig)==h
        if k=='Wire':
            assert orig.count(b'Darwin')==2
            orig=orig.replace(b'Darwin',b'Glibc')
        (w/f).write_bytes(orig)
        print('source',k,h)
    (w/'main.swift').write_text("""let frames = Frames()
while let line = try frames.next() {
    var input = Parser(line)
    print(try finite(input.parse(), Budget()).json)
}
""")
    print(subprocess.check_output([swift,'--version']).decode().strip())
    subprocess.run([swift,'-use-ld=bfd','-warnings-as-errors','Finite.swift','Sign.swift',
                    'Wire.swift','main.swift','-o','core'],cwd=w,check=True)
    return w/'core'
I=list(range(5))
Q=[0,1,0,0,0]
H=[0,2,1,3,4]
C=[[int(i==3)^int(j==4) for j in I] for i in I]
G=list(map(list,zip(*C)))
codes=[[0,0,0],[1,1,0],[0,1,0],[1,0,0],[0,0,1]]
probes=list(map(list,zip(*codes)))
zero=[0]*5
portrait=[[Q[i],Q[H[i]],C[i][0],C[0][i]] for i in I]
def check_swift(tool):
    requests={
        'current':dict(records=zero,targets=Q,probes=probes,actions=[H],table=C),
        'close':dict(records=Q,targets=portrait,probes=probes,actions=[H],table=C),
        'all':dict(records=zero,targets=portrait,probes=probes),
        'omitAction':dict(records=Q,targets=portrait,table=C),
        'omitLeft':dict(records=Q,targets=portrait,actions=[H,*C]),
        'omitRight':dict(records=Q,targets=portrait,actions=[H,*G]),
        'repairOnly':dict(records=codes,targets=Q,actions=[H],table=C),
        'omitProbe':dict(records=zero,targets=portrait,probes=probes[:2]),
        'keepXY':dict(records=[r[:2] for r in codes],targets=Q,actions=[H],table=C),
    }
    ins=''.join(json.dumps(s,separators=(',',':'))+'\n' for s in requests.values())
    save('finite.jsonl',ins)
    data=subprocess.check_output([tool],input=ins.encode())
    assert data==subprocess.check_output([tool],input=ins.encode())
    outs=dict(zip(requests,map(json.loads,data.splitlines()),strict=True))
    store('swift.json',outs)
    assert outs['current']['current']=={'collision':[0,1]}
    assert outs['current']['memory']['states']==1
    for name,ix,n in [('current',[0,1],1),('all',[0,1,2],1),('close',[0,1,2],1)]:
        a=outs[name]['repair']
        assert (a['minimum'],a['probes'],a['optimal_count'])==(len(ix),ix,n)
    for name,i in [('omitAction',2),('omitLeft',3),('omitRight',4)]:
        a=outs[name]['memory']
        assert a['states']==4 and a['target']=={'collision':[0,i]},(name,a)
    assert outs['omitProbe']['repair']=={'sufficient':False,'collision':[0,4]}
    def apply(d,i,j=None):
        if j is not None:i|=j<<d['right_shift']
        def calc(x):
            if x<2:return x
            k,y,n=d['nodes'][x-2]
            return calc(y if i>>k&1 else n)
        return sum(calc(v)<<k for k,v in enumerate(d['roots']))
    for key in ['close','repairOnly','keepXY']:
        a=outs[key]['memory']
        assert a['ids']==I
        assert [apply(a['actions'][0],i) for i in I]==H
        assert [[apply(a['compose'],i,j)for j in I]for i in I]==C
        assert [apply(a['target']['decoder'],i) for i in I]==outs[key]['target_ids']
    print('Swift finite x',len(outs),'twice, minimum probes 2 / 3, closure 1 / 5, each deletion 4, every action and both slots')
def array(xs):return '['+','.join(map(str,xs))+']'
def export():
    body=['model R {',' port [e1,e2,e3,e4]',' compare = [[0,1,1,1],[1,0,1,1],[1,1,0,1],[1,1,1,0]]',' case 5','}',
          'e0 = other(e1,e1)','a12 = produce(e1,e2)','case states = [e0,e1,e2,e3,e4]']
    def xor(items):
        if len(items)==1:return items[0]
        return 'other('+items[0]+','+xor(items[1:])+')'
    for i in range(1,5):
        body.append('d%d = '%i+xor(['e'+str(j) for j in range(1,5)if i!=j]))
        body.append('read v%d = compare(d%d,states)'%(i,i))
    body+=['read x = other(v1,v3)','read y = other(v1,v2)','read z = other(v4,v4)','read q = change(x,y)',
           'read h = other(y,q)','read f = other(x,q)','read g = other(v4,z)',
           'prove force(z,0,q,"free")','prove force(z,1,q,"infeasible")','refute covers(z,q)',
           'refute derive([z],q)','prove covers([x,y],q)','prove derive([x,y],q)',
           'prove force(z,0,other(q,v1),0)','prove force(q,1,v1,1)','prove force(q,0,v1,0)',
           'refute reuse(states,q,[turn(a12)])','prove compile(states,q,[turn(a12)],3)']
    for i in I:
        body.append('h%d = turn(a12,e%d)'%(i,i))
        for k in [3,4]:
            v='e'+str(i)
            for j,d in enumerate(['d'+str(k),'d1','e1']):
                t='c%di%dt%d'%(k,i,j)
                body.append(t+' = other(turn('+d+','+v+'),'+v+')')
                v=t
    body+=['case updates = [h0,h1,h2,h3,h4]','read hx = compare(d1,updates)','prove force(z,0,other(h,hx),0)']
    for i,j in itertools.product(I,repeat=2):body.append(f'm{i}{j} = other(c3i{i}t2,c4i{j}t2)')
    for letter in ['L','R']:
        for i in I:
            tag=letter+str(i)
            names=['m%d%d'%((j,i) if letter=='L' else (i,j)) for j in I]
            body+=['case bank'+tag+' = '+array(names),'read t'+tag+' = compare(d1,bank'+tag+')',
                   'prove covers([x,y,v4],t'+tag+')','prove derive([x,y,v4],t'+tag+')']
    body+=['refute covers([x,y],tR0)','refute covers([q,h,tL0],tR0)',
           'refute covers([q,h,tR0],tL0)','refute covers([q,tL0,tR0],hx)',
           'prove covers([x,y,v4],[v1,hx,tL0,tR0])','refute covers([x,y],[v1,hx,tL0,tR0])',
           'prove force(z,0,other(f,tL0),0)','prove force(z,0,other(g,tR0),0)']
    body+=['read outside = other(other(q,h),other(f,g))',
           'read nonzero = other(other(v1,hx),other(tL0,tR0))']
    for i,field in enumerate(['outside','q','h','f','g']):
        wanted=int(i!=0)
        for j,target in enumerate(['nonzero','v1','hx','tL0','tR0']):
            value=int((i==j)==(j!=0))
            body.append(f'prove force({field},{wanted},{target},{value})')
    return '\n'.join(body)+'\n'
def check_obl(w):
    s=export()
    save('Bank.obl',s)
    def invoke(src,mode='run',code=0):
        path=w/'Bank.obl'
        path.write_text(src)
        c=subprocess.run([exe,mode,path],capture_output=True)
        assert c.returncode==code,(c.returncode,c.stderr[:300])
        p=json.loads(c.stdout)['payload']
        assert p['input']['source_sha256']==sha(src.encode())
        return p['result']
    q=invoke(s)
    assert q==invoke(s) and q['all_satisfied']
    v=q['values']
    assert [v[k]for k in ['x','y','v4']]==probes
    assert v['q']==Q and v['hx']==[Q[j] for j in H]
    assert [v['tL'+str(i)] for i in I]==G and [v['tR'+str(i)] for i in I]==C
    assert [list(a)for a in zip(*[v[k]for k in ['q','h','f','g']])]==portrait
    for i in I:
        assert v['h'+str(i)]['coord']==[0,1,2,4,8][H[i]]
        for j in I:assert v[f'm{i}{j}']['coord']==C[i][j]
    js=q['judgments']
    assert all(a['satisfied']for a in js)
    assert js[9]['evidence']['colliding_states']==[0,2]
    assert js[10]['evidence']['class_of']==[0,1,2,0,0]
    assert js[2]['evidence']['collision']==[0,1]
    assert js[5]['evidence']['tree_change_cost']==1
    assert all(r['evidence']['least_witness']==i//5 for i,r in enumerate(js[-25:]))
    import re
    neg=invoke(re.sub(r'^(prove|refute)( .*)$',lambda m:m[0]+'\n'+('refute' if m[1]=='prove' else 'prove')+m[2],s,flags=re.M),code=2)
    assert neg['values']==v and len(neg['judgments'])==2*len(js)
    for i,row in enumerate(neg['judgments']):
        assert row['satisfied']==(i%2==0)
        assert row['evidence']==js[i//2]['evidence']
    t=invoke(s,'check')
    costs={k:s.count(k+'(')for k in ['turn','produce','compare','other','change']}
    costs['checker']=sum(t['paid_change_costs'].values())
    assert costs['checker']==costs['change']==1
    store('evidence.json',dict(judgments=js,inputs=codes,portrait=portrait,
        transitions=H,table=C,costs=costs,source=sha(s.encode()),byteCount=len(s.encode())))
    print('CLI',sha(exe.read_bytes()))
    print('Bank.obl',sha(s.encode()),len(s.encode()),'bytes',costs)
    print('native x 2',len(js),'judgments, same number of failing twins')
def grow(code,w,unit):
    # Bit order fixed by the admitted cases. Witness DAG uses only acknowledged products.
    n=len(code)
    B={}
    def enlarge(x):
        while x:
            k=x.bit_length()-1
            if k not in B:
                B[k]=x
                return True
            x^=B[k]
        return False
    if unit:enlarge((1<<n)-1)
    for j in range(w):
        enlarge(sum((u>>j&1)<<i for i,u in enumerate(code)))
    rank=len(B)
    agenda=list(B.values())
    witnesses=[]
    for i,x in enumerate(agenda):
        for j,y in enumerate(agenda[:i]):
            if enlarge(x&y):
                agenda.append(x&y)
                witnesses.append((i,j))
    missing=[i for i in range(1,n) if enlarge(1<<i)]
    return rank,len(witnesses),missing

def family():
    for n in range(5,66):
        w=(n-1).bit_length()
        for values,unit in [(list(range(n)),True),(list(range(n)),False),(list(range(1,n+1)),False)]:
            width=max(values).bit_length()
            r,k,lost=grow(values,width,unit)
            assert not lost and k==n-r-int(not unit and values[0]==0)
        r,k,lost=grow([1,0,*range(2,n)],w,False)
        assert lost==[1]
    print('61 sizes x four supply patterns. Rank formula and misplaced zero obstruction checked')

    for m in range(2,11):
        n=1<<m
        mask=(1<<n)-1
        # Monomial truth tables as bitsets. Grow by one product per degree >=2 monomial.
        rows=[mask]
        for j in range(m):
            u=sum(1<<i for i in range(n)if i>>j&1)
            rows.extend([a&u for a in rows])
        # XOR transform to all indicators.
        for j in range(m):
            for i in range(n):
                if not i>>j&1:rows[i]^=rows[i^(1<<j)]
        assert rows==[1<<i for i in range(n)]
    print('Simultaneous indicators reconstructed exactly at widths 2 through 10')
with tempfile.TemporaryDirectory() as f:
    w=Path(f)
    check_swift(build(w))
    check_obl(w)
    family()
