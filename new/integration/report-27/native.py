import json,sys
from pathlib import Path
from itertools import product,combinations
from hashlib import sha256
import tempfile,subprocess,os
def vec(u):return '['+','.join(map(str,u))+']'
def evaluate(name,src):
    file=Path(name+'.obl');s='\n'.join(src)+'\n'
    if '--write' in sys.argv:file.write_text(s)
    assert file.read_text()==s
    idx=[i for i,a in enumerate(src)if a.startswith(('prove ','refute '))]
    data={}
    for j in range(-1,len(idx)):
        code=src[:]
        if j>=0:
            k=idx[j];t,z=code[k].split(' ',1)
            code[k]=('refute ' if t=='prove' else 'prove ')+z
        with tempfile.TemporaryDirectory()as D:
            p=Path(D,'Control.obl');p.write_text('\n'.join(code)+'\n')
            r=subprocess.run([os.environ['OBELISK'],'run',str(p)],capture_output=True,text=True)
            assert r.returncode==(0 if j<0 else 2),(j,r.stderr[:220],r.stdout[-360:])
            y=json.loads(r.stdout)['payload']
            assert y['input']['source_sha256']==sha256(p.read_bytes()).hexdigest()
            v=y['result']['judgments']
            assert len(v)==len(idx) and [a['index']for a in v if not a['satisfied']]==([]if j<0 else [j])
            if j==-1:
                data=dict(sha=y['input']['source_sha256'],total=len(v),negative=[a['evidence']for a in v if a['mode']=='refute'])
                print(name,data['sha'],len(v),'original + individual reversals',str(data['negative'])[:220],flush=True)
    return data
def start(name,cols):
    L=len(next(iter(cols.values())))
    return ['model '+name+' { case '+str(L)+' }']+['read '+k+' = '+vec(v) for k,v in cols.items()]+['read on = '+vec([1]*L)]
def repair(cols,candidates,tar):
    x=range(len(cols[tar]))
    for r in range(1+len(candidates)):
        for ss in combinations(candidates,r):
            twin=next(((i,j) for i,j in combinations(x,2) if cols[tar][i]!=cols[tar][j] and all(cols[s][i]==cols[s][j]for s in ss)),None)
            if twin is None:
                yield 'prove covers('+vec(ss)+','+tar+')'
                yield 'prove derive('+vec(ss)+','+tar+')'
                return
            if r:yield 'refute covers('+vec(ss)+','+tar+')'
    raise ValueError
X=list(product(range(2),repeat=3))
h={k:[v[j]for v in X]for j,k in enumerate(['origin','left','right'])}
h.update(active=[(a,c)[i]for i,a,c in X],unused=[(c,a)[i]for i,a,c in X],side=[i for i,a,c in X])
s=start('Sign',h)+['read calc = other(left,change(origin,other(left,right)))','prove force(on,1,other(calc,active),0)','prove force(active,1,origin,"free")','refute covers([left,right],active)','refute covers([active],side)','prove covers([origin],side)','refute covers([origin,active],unused)','prove force(on,1,other(other(calc,unused),other(left,right)),0)']
d={'Sign':evaluate('Sign',s)}
Y=[(a,b,a^b)for a,b in product(range(2),repeat=2)]
cols={'first':[a for a,b,c in Y],'second':[b for a,b,c in Y],'last':[c for a,b,c in Y]}
s=start('Parity',cols)+list(repair(cols,['first','second'],'last'))+['prove force(on,1,other(other(first,second),last),0)']
d['Parity']=evaluate('Parity',s)
P=json.load(open('data/groups.json'))['S3']['table']
Z=list(product(range(6),repeat=3))
A=[int(P[P[i][j]][k]==0) for i,j,k in Z]
B=[int(P[P[j][i]][k]==0) for i,j,k in Z]
s=start('Ordered',dict(forward=A,swapped=B,defect=[a^b for a,b in zip(A,B)]))
s+=['refute covers([swapped],forward)','prove force(swapped,1,forward,"free")','prove force(on,1,other(other(forward,swapped),defect),0)','prove derive([swapped,defect],forward)']
d['Ordered']=evaluate('Ordered',s)
R=list(product(range(2),repeat=4))
cols={k:[a[i]for a in R]for i,k in enumerate(['old','newer','which','tail'])}
cols['selected']=[(a,b)[j]^t for a,b,j,t in R]
s=start('Access',cols)+['read choice = other(old,change(which,other(old,newer)))','prove force(on,1,other(other(choice,tail),selected),0)','refute covers([old,which,tail],selected)','refute covers([newer,which,tail],selected)','refute covers([old,newer,tail],selected)','refute covers([old,newer,which],selected)','prove derive([old,newer,which,tail],selected)']
d['Access']=evaluate('Access',s)
p=Path('data/native.json')
if '--write'in sys.argv:p.write_text(json.dumps(d,sort_keys=True)+'\n')
assert json.loads(p.read_text())==d
