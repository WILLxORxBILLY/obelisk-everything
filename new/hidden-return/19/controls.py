"""Keep Blueprint's actual immutable body. Replace only the supplied comparison header and expected packet."""
from live import *
import subprocess,sys,re,hashlib
rack=Path('source/rack')
def job(kind,u,x):
    v=frames[u];z=51
    W=[1,2,4,8,16,32]+v+[x,63,z,v[0],64,128,256,512]
    src=(rack/(kind+'.obl')).read_text().splitlines()
    assert src[1].strip()=='port [p0,p1,p2,p3,p4,p5,r0,r1,r2,r3,r4,r5,ask,arg,reader,shadow,aux0,aux1,aux2,aux3]'
    src[2]=' compare = '+json.dumps([[dot(lin(B,t),w) for w in W] for t in W],separators=(',',':'))
    src[-1]='prove force([0,0],0,other(packet,[1,'+str(dot(x,z))+']),0)'
    return '\n'.join(src)+'\n'
def monitor():
    # h=3. Tick columns are protected inputs. Padded columns with tick off do nothing.
    samples=['','012345','054321','012340','012345#','01234500','012345###','0123450000','012345####','######','0012345']
    out=['model End {',' port [z,a]',' compare = [[0,1],[1,0]]','}']
    def read(key,values):out.append('read '+key+' = ['+','.join(map(str,map(int,values)))+']')
    read('zero',[0]*len(samples))
    low=high='zero';p=['zero']*6
    def assign(key,u):
        out.append('read '+key+' = '+u)
        return key
    for k in range(10):
        t='tick'+str(k)
        read(t,[len(s)>k for s in samples])
        high=assign('h'+str(k),f'other({high},change({low},{t}))')
        low=assign('l'+str(k),f'other({low},{t})')
        for j in range(6):
            q=f'role{j}step{k}'
            read(q,[s[k:k+1]==str(j) for s in samples])
            p[j]=assign('p'+str(j)+'step'+str(k),f'other({p[j]},{q})')
    read('one',[1]*len(samples))
    ready=reduce(lambda x,y:f'change({x},{y})',p+[high,'other(one,'+low+')'])
    assign('passage',ready)
    read('truth',[sorted(s)==list('012345') for s in samples])
    read('legal',[len(s)<=9 for s in samples])
    out+=['prove force(legal,1,other(passage,truth),0)','refute covers(passage,truth)','prove force(truth,1,passage,1)']
    Path('native/End.obl').write_text('\n'.join(out)+'\n')
    return samples
def walk():
    ports=['p'+str(i) for i in range(10)]
    out=['model Repeat {',' port ['+','.join(ports)+']',' compare = '+json.dumps([[dot(x,1<<j) for j in range(10)] for x in B],separators=(',',':')),'}']
    cache={}
    def put(expr):
        if expr not in cache:
            v='w'+str(len(cache));cache[expr]=v;out.append(v+' = '+expr)
        return cache[expr]
    def val(x):return reduce(lambda a,b:put(f'other({a},{b})'),[v for i,v in enumerate(ports) if x>>i&1])
    words=[g,a,g+g,a+a,g+a,a+g,g+g+g+g]
    terminal=[];back=[];cross=[]
    for w in words:
        z=val(1)
        for t in w:z=put(f'turn({val(t)},{z})')
        terminal.append(z)
        for t in w[::-1]:z=put(f'turn({val(t)},{z})')
        back.append(put('other(p0,'+z+')'))
    for name,m in [('terminal',terminal),('back',back)]:
        out.append('case '+name+' = ['+','.join(m)+']')
    out+=['read zero = [0,0,0,0,0,0,0]','read kinds = [0,1,2,3,4,5,6]','read steps = [1,1,2,2,2,2,4]']
    for j in range(10):
        out.append(f'read c{j} = compare(p{j},terminal)')
        out.append(f'read u{j} = compare(p{j},back)')
    out+=['read seal = compare('+val(51)+',terminal)']
    expected=[lin(B,word(w,1)) for w in words]
    for j in range(10):
        vec=','.join(str(dot(y,1<<j)) for y in expected)
        out.append(f'prove force(zero,0,other(c{j},[{vec}]),0)')
        out.append(f'prove force(zero,0,u{j},0)')
    out+=['prove force(zero,0,seal,1)','refute covers(seal,kinds)','refute covers(c0,steps)']
    Path('native/Walk.obl').write_text('\n'.join(out)+'\n')
def run(tmp):
    engine=tmp/'work/fund/rust/target/debug/obelisk-lang'
    p=tmp/'r19.obl'
    def test(s,neg=-1):
        p.write_text(s)
        r=subprocess.run([engine,'run',p],capture_output=True)
        j=json.loads(r.stdout)['payload']['result']
        if neg<0:assert r.returncode==0 and j['all_satisfied']
        else:assert r.returncode and [k for k,q in enumerate(j['judgments']) if not q['satisfied']]==[neg]
        return j
    cases=monitor()
    walk()
    for key,kind in zip('GAS',['fiveEdata','best7Edata','fiveserialdata']):
        Path('native',key+'.obl').write_text(job(kind,1,1))
    neg=[]
    for src in sorted(rack.glob('*.obl'))+sorted(Path('native').glob('*.obl')):
        s=src.read_text();res=test(s);lines=s.splitlines()
        if src.stem=='End':
            assert res['values']['passage']==[int(i in [1,2,7,8]) for i in range(len(cases))]
        for j,k in enumerate(i for i,l in enumerate(lines) if l.startswith(('prove ','refute '))):
            a,b=lines[k].split(' ',1)
            t=lines[:];t[k]=('refute' if a=='prove' else 'prove')+' '+b
            fail=test('\n'.join(t)+'\n',j)
            assert [z['verdict'] for z in res['judgments']]==[z['verdict'] for z in fail['judgments']]
            neg.append([str(src),j,t[k],fail['judgments'][j]['verdict']])
    print(len(neg),'single negative judgments failed at exactly the requested index')
    results=[]
    for kind,mode,idx in [('fiveEdata','G',121),('best7Edata','A',126),('fiveserialdata','S',150),('fiveEreuse','G',121),('best7Ereuse','A',126)]:
        for x,u in product(range(64),range(2)):
            s=job(kind,u,x);r=test(s);v=r['values'];ref=echo(x,u,mode)
            assert v['packet']==[1,ref['bit']]
            moves=[]
            for j,lane in enumerate(ref['lanes']):
                path=lane['path'][1:]
                for offset,y in zip([0,1,2,4,5,6],path):
                    answers=v['s'+str(idx+19*j+offset)]['answers']
                    observed=sum(q<<i for i,q in enumerate(answers[:6]+answers[-4:]))
                    assert observed==lin(B,y),(kind,x,u,j,offset)
                moves.append(lane['flags'])
            results.append(dict(name=kind,x=x,frame=u,hits=moves,packet=v['packet'],sha=hashlib.sha256(s.encode()).hexdigest()))
    save('native',dict(runs=results,neg=neg,samples=cases))
    print('640 native unit jobs, 23040 first-echo forward and reverse versions. All packet and comparison rows agree.')
if __name__=='__main__':run(Path(sys.argv[1]))
