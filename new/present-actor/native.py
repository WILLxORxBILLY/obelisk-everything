"""No history is passed to the purported decoder. The harness has both histories for validation."""
from audit import *
import os,hashlib,tempfile,subprocess
sha=lambda a:hashlib.sha256(a).hexdigest()
def save(name,L):
    file=Path('native/'+name+'.obl')
    file.write_text('\n'.join(L)+'\n')
    return file
def execute(raw,bad=False):
    tmp.write_bytes(raw)
    p=subprocess.run([os.environ['B'],'run',str(tmp)],capture_output=True)
    assert p.returncode==(2 if bad else 0),(p.returncode,p.stderr[:540],p.stdout[:440])
    a=json.loads(p.stdout)['payload']
    assert a['input']['source_sha256']==sha(raw) and a['result']['all_satisfied']==(not bad)
    return a['result']
def verify(file):
    raw=file.read_bytes();lines=raw.splitlines(keepends=True)
    idx=[i for i,x in enumerate(lines) if x.startswith((b'prove ',b'refute '))]
    v=execute(raw)
    assert len(v['judgments'])==len(idx)>0
    for j,k in enumerate(idx):
        x=lines.copy()
        x[k]=(b'refute ' if x[k].startswith(b'prove ')else b'prove ')+x[k].split(b' ',1)[1]
        t=execute(b''.join(x),True)
        assert t['values']==v['values'] and [a['index']for a in t['judgments'] if not a['satisfied']]==[j]
    cert[file.stem]=dict(source=sha(raw),values=sha(json.dumps(v['values'],sort_keys=True).encode()),reversed=len(idx),judgments=v['judgments'])
    return v
def array(t):return '['+','.join(map(str,t))+']'
def vals(v,k):
    t=v[k]
    return t if isinstance(t,list)else t["values"]
def fold(mask,n):
    axes=['p'+str(i)for i in range(n) if bit(mask,i)]
    x=axes[0]
    for a in axes[1:]:x=f'other({x},{a})'
    return x
def fork(name,g,X):
    # Use slots h=0, a=1, x=2. The incoming branches differ on one update only.
    T=table(g); n=len(X)
    L=['model '+name+' { port '+array('p'+str(i)for i in range(n))+' compare = '+str([[bit(v,i)for i in range(n)]for v in g])+' }']
    h,a,x=X[:3]
    assert T[h][a] and T[h][x] and not T[a][x]
    Y=h^a^x
    L+=['g'+str(i)+' = '+fold(v,n)for i,v in enumerate(X)]
    L+=['f = turn(g0,g1)','w = turn(g0,g2)','l = turn(f,g2)','r = turn(g1,w)']
    vecs={'pre':['compare(g0,g1)','compare(g0,g2)'],'live':['compare(f,g2)','compare(g1,w)'],
        'sign':['compare(f,l)','compare(g1,r)']}
    checks=dict(pre=[1,1],live=[1,1],sign=[1,1])
    for t,(i,j,p,q) in enumerate([('l','r',Y,Y),('f','g1',a^h,a),('g2','w',x,x^h),
              ('turn(l,f)','turn(r,g1)',x,x^h),('turn(l,g2)','turn(r,w)',a^h,a)]):
        for k,m in enumerate(X):
            s='v'+str(t)+'p'+str(k)
            vecs[s]=[f'compare(g{k},{i})',f'compare(g{k},{j})']
            checks[s]=[T[m][p],T[m][q]]
    for s,v in vecs.items():L.append('read '+s+' = '+array(v))
    for s in ['pre','live','sign']: L.append(f'prove force([0,0],0,{s},1)')
    post=['v0p'+str(k)for k in range(n)]+['live','pre','sign']
    L+=['refute covers('+array(post)+',v1p1)','refute covers('+array(post)+',v2p1)',
        'prove covers('+array(post+['v2p1'])+',v1p1)']
    for u,v in [(2,3),(1,4)]:
        for k in range(n):L.append(f'prove force([0,0],0,other(v{u}p{k},v{v}p{k}),0)')
    # Keep the submitted two incoming names fixed. Exchange the center and one leaf by live hits.
    L+=['t = turn(g0,g2)','u = turn(t,g0)','v = turn(u,t)',
        'one = turn(g0,g2)','two = turn(g1,one)',
        'first = turn(u,v)','last = turn(g1,first)',
        'read prepSwap = [compare(g0,g2),compare(t,g0),compare(u,t)]',
        'prove force([0,0,0],0,prepSwap,1)',
        'read hits = [compare(g0,g2),compare(g1,one),compare(u,v),compare(g1,first)]',
        'prove force([0,0,0,0],0,hits,1)',
        'read earlier = [compare(g0,two),compare(u,last)]']
    checks.update(prepSwap=[1,1,1],hits=[1,1,1,1],earlier=[0,1])
    for i,p in enumerate(X):
        L.append(f'read now{i} = [compare(g{i},two),compare(g{i},last)]')
        checks['now'+str(i)]=[T[p][Y]]*2
    L.append('refute covers('+array('now'+str(i)for i in range(n))+',earlier)')
    result=verify(save(name,L))['values']
    for s,v in checks.items():assert vals(result,s)==v,(s,v)
    print('Fork',name,'preimages',(a^h,x),(a,x^h),'present',Y)
def charged():
    # Evaluate the charged set and all positive ordered pairs on the historical installation.
    L=['model Charged { port '+array('p'+str(i)for i in range(8))+' compare = '+str([[bit(v,i)for i in range(8)]for v in G])+' }']
    L+=['a'+str(v)+' = '+fold(v,8)for v in R]
    def g(i):return 'a'+str(i)
    for y in R:
        L.append('read col'+str(y)+' = '+array('compare('+g(y)+','+g(a)+')'for a in R))
    # All 56 actors of one observed grade, with the actual target reconstructed in the harness.
    H=[a for a in R if B[3][a]];L+=['read positive = '+array('compare('+g(a)+','+g(a^3)+')'for a in H)]
    L+=['prove force('+array([0]*len(H))+',0,positive,1)']
    for j in range(8):
        L.append(f'read y{j} = '+array(f'compare(p{j},turn({g(a)},{g(a^3)}))'for a in H))
    res=verify(save('Charged',L))['values']
    for y in R:assert vals(res,'col'+str(y))==[B[y][a]for a in R]
    for j in range(8):assert vals(res,'y'+str(j))==[B[1<<j][3]]*56
    print('Native charged comparison table',len(R)**2,'entries and 56 active histories at present grade 3')
cert={}
with tempfile.TemporaryDirectory() as d:
    tmp=Path(d)/'run.obl'
    v=verify(Path('native/Plane.obl'))['values']
    for s,u in dict(nowA=[1,1],nowB=[1,1],actorA=[0,1],oldA=[1,0],status=[1,0]).items():assert vals(v,s)==u
    fork('Path',(6,1,9,4),(1,2,4,8))
    fork('E',G,E);fork('U',G,U);charged()
    print('Native cases',len(cert),'single reversed judgments',sum(x['reversed']for x in cert.values()))
    saveLog=Path('evidence/native.json')
    saveLog.write_text(json.dumps(cert,sort_keys=True,indent=1)+'\n')
