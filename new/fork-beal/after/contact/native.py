"""Replay from newly made temp files. Check the native objects against independent arithmetic."""
import sys,hashlib,subprocess,tempfile,re,json
from pathlib import Path
from collections import Counter
sys.path.insert(0,str(Path(__file__).resolve().parent))
from emit import install,panel,phase
from contact import Frame,bit,test,dot
exe=Path(sys.argv[1]).resolve()
sha=lambda x:hashlib.sha256(x).hexdigest()
book={}
def invoke(s,mode='run',status=0):
    path.write_text(s)
    c=subprocess.run([exe,mode,path],capture_output=True)
    assert c.returncode==status,(mode,c.returncode,c.stderr[:150],c.stdout[:180])
    j=json.loads(c.stdout)['payload']
    assert j['input']['source_sha256']==sha(s.encode())
    return j['result']
def run(s,name=None):
    if name:
        t=invoke(s,'check')
        paid=sum(t['paid_change_costs'].values())
        b={k:s.count(k+'(')for k in ('enact','word','turn','produce','branch','compare','other','change')}
        b.update(bytes=len(s.encode()),digest=sha(s.encode()),bindings=len(t['bindings']),expanded=paid,leaves=t['leaf_occurrences'])
        book[name]=b
        print(name,b['digest'][:12],b['bytes'],'B',b['turn'],'turns',b['enact'],'enact',b['change'],'change',b['branch'],'branch',paid,'checker')
    q=invoke(s)
    rows=q['judgments']
    assert q['all_satisfied'] and all(i['satisfied'] for i in rows)
    def twin(m):return m[0]+'\n'+('refute' if m[1]=='prove' else 'prove')+m[2]
    t=invoke(re.sub(r'^(prove|refute)( .*)$',twin,s,flags=re.M),status=2)
    assert t['values']==q['values'] and len(t['judgments'])==len(rows)*2
    for j,r in enumerate(t['judgments']):
        assert r['satisfied']==(j%2==0) and r['goal']==rows[j//2]['goal']
        assert r['evidence']==rows[j//2]['evidence']
    counts['runs']+=1
    counts['goals']+=len(rows)
    if name:book[name]['judgments']=len(rows)
    return q['values'],[i['evidence']['status']for i in rows]
def one(C,h,flip=0,fault='',bridge=None,name=None):
    s=install(C,h,flip,fault,bridge)
    v,j=run(s,name)
    m=C.cross(h)
    ok=not fault
    assert v['ready']==ok and v['restored']==1
    assert v['locked']==(fault not in ('phase','quarter','grade'))
    assert j[-5:-3]==['free','infeasible']
    if bridge:
        for slot,t in zip('PQRS',h):
            o=1 if C.n==6 else 15
            assert v['aa'+slot]['answers'][o:o+C.n]==[C.B(t,1<<k) for k in range(C.n)]
    def word(label,t):
        g,b=t
        w=v[label]
        assert w['phase']==b and w['sign']==b//2,(label,w,t)
        for i,k in enumerate('xz'):
            assert w[k]==''.join(str(bit(C.c[g],a)) for a in range(i,C.n,2))
    for i in range(4):
        a=str(i)
        for side,root in [('L','rootA'),('R','rootB')]:
            assert v['back'+side+a]==v[root]
        assert v['mar'+a]==bit(m,i)
        assert v['returned'+a]==[int(ok)]*2 and v['stray'+a]==[0,0]
        for j,key in enumerate(['rootA','rootN']):assert v['again'+a+str(j)]==v[key]
    if not ok:
        assert v['refused'] and not any(v[k] for k in ['wordOK','answer','distinctOK','directOK','directSign'])
        return
    k,L,R=test(C,h,flip)
    p,q,r,t=h
    a,b=p^q,r^t
    assert v['aliasAB']==(a==b)
    assert v['distinctOK']==(a!=b)
    assert v['directOK']==(m in (0,15)) and v['directSign']==(m==15)
    assert v['wordOK']==(k!=None)
    assert v['scalarOK']==(k!=None and not k[0]) and v['answer']==(k==(0,2))
    assert v['refused']==1-v['scalarOK']
    assert (v['orderL']['coord']!=v['orderR']['coord'])==bool(v['odd'])
    assert v['gradeBack']['answers']==([C.B(p,z) for z in h+C.e] if not bridge else v['aaP']['answers'])
    H=[C.stamp(x,bit(flip,i)) for i,x in enumerate(h)]
    for t,U in [('liftA',H[:2]),('liftB',H[2:])]:word(t,C.mul((0,1),*U))
    if k:
        assert k[1]==v['echoHigh']*2+v['echoLow']
        for i,z in enumerate(C.e[:6 if bridge else C.n]):assert v['echo'+str(i)]==C.B(k[0],z)
    for i,(l,r) in enumerate(zip(L,R)):
        a=str(i)
        word('legL'+a,l)
        word('legR'+a,r)
        word('runL'+a,C.mul(l,C.stamp(7)))
        word('runR'+a,C.mul(r,C.stamp(7)))
        sign=bit(m,i)
        word('swap'+a,(0,2*sign))
        assert v['after'+a]==[sign,1-sign]
        assert v['light'+a]==[1-sign]*2 and v['dark'+a]==[sign]*2
        assert v['tag'+a]==v['minus'+a]==1-v['plus'+a]==sign
        assert v['joinL'+a] and v['joinR'+a]==v['runR'+a]['sign']
counts=Counter()
def suite():
    print('CLI',sha(exe.read_bytes()))
    for n in [6,8]:
        C=Frame(n)
        for m in range(16):
            for f in range(16):
                one(C,C.pick(m),f,name='solo'+str(n) if (m,f)==(15,0) else None)
        for fault in ['phase','quarter','grade','axis','square']:one(C,C.pick(15),fault=fault)
        one(C,[7,7,7,39],fault='silent')
        for f in range(16):one(C,[7,39,39,7],f)
        one(C,[7,39,39,55 if n==6 else 103])
        for bank in 'eu':
            for m in (15,0,9,3,7):
                name=None
                one(C,C.pick(m),bridge=bank,name=name)
            if n==8:
                for h in [[3,35,4,68],[3,35,39,103],[7,39,39,103],[3,35,36,100],[67,99,36,100]]:
                    name='Cross' if (h[0]==3 and h[2]==4 and bank=='e') else None
                    if name:assert install(C,h,bridge=bank)==Path('Cross.obl').read_text()
                    one(C,h,bridge=bank,name=name)
        print('rank',n,'16 masks × 16 signs, six faults, sixteen aliases, consecutive parents, E/U bank tests')
    v,j=run(panel(),'Panel')
    assert sum(v['accept'])==2 and sum(v['answer'])==1 and j[3:6]==['forced','free','infeasible']
    C=Frame(6)
    one(C,[7,8,11,55])
    s=Path('../joint/Seam.obl').read_text()+phase()
    v,j=run(s,'Phase')
    X=[sum(v['xbit'+str(b)][i]<<b for b in range(6))for i in range(512)]
    k,_,_=test(C,[7,8,11,55],0)
    assert k[0]==51
    mask=[C.B(k[0],x)for x in X]
    assert v['signal']==mask==v['mask']==v['continues']==v['erased']
    sums=[sum(1-2*b for b in mask[t::2])for t in [0,1]]
    assert sums==[-20,20]
    records=[]
    for m in range(1,18):
        tag=[sum(v['at'+str(m)+'b'+str(t)][i]<<t for t in range(2)if 'at'+str(m)+'b'+str(t)in v)for i in range(512)]
        cells=set(zip(tag,tag[1:]+tag[:1]))
        assert len(cells)>len(set(tag))
        A=Counter()
        for i,t in enumerate(tag):A[t]+=1-2*mask[i]
        assert not any(A.values())
        records.append([len(A),len(cells)])
    print('mask',sum(mask),'parity residues',sums,'failed schedules',len(records))
    book['clock']=dict(X=X,mask=mask,records=records,sums=sums)
    print('PASS',counts['runs'],'programs',counts['goals'],'judgments plus same number of failed reversals')
    s=json.dumps(book,sort_keys=True,indent=1)+'\n'
    if '--write' in sys.argv:Path('native.json').write_text(s)
    assert Path('native.json').read_text()==s
with tempfile.TemporaryDirectory() as d:
    path=Path(d)/'Cross.obl'
    suite()
