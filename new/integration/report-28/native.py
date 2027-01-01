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
res={}
X=list(product(range(2),range(2),range(2),range(3)))
m={k:[v[j]for v in X]for j,k in enumerate(['old','rowbit','work'])}
for j,k in [(1,'shift'),(2,'twist')]:m[k]=[int(a==j)for s,r,v,a in X]
m.update(archive=[s*r^((1-r)*v*(a==2))for s,r,v,a in X],moved=[v^((1-r)*(a==1))for s,r,v,a in X])
code=start('Writer',m)+['read hit = change(other(on,rowbit),shift)','read phased = change(change(other(on,rowbit),twist),work)','read result = other(phased,change(old,rowbit))',
'prove force(on,1,other(result,archive),0)','prove force(on,1,other(other(moved,hit),work),0)',
'refute covers([rowbit,work,shift,twist],archive)','refute covers([rowbit,old,work,twist],moved)',
'prove derive([rowbit,moved,shift],work)','prove force(rowbit,1,other(archive,old),0)']
res['Writer']=evaluate('Writer',code)
E=json.loads(Path('data/words.json').read_text())['edges'];l=len(E)
bits=lambda i,n,k:{k+str(j):[e[i]>>j&1 for e in E]for j in range(n)}
src=bits(0,13,'u');letter=bits(1,2,'a');out=bits(2,13,'v')
# Native sample of parity under forward and reverse extension, across all edges.
assert len({(i,a)for i,a,j in E})==l==len(set(j for i,a,j in E))
s=start('Paths',{**src,**letter,**out})+[
'prove covers('+vec([*src,*letter])+',v0)',
'refute covers('+vec([*src])+',v0)',
'prove covers('+vec([*out])+',u0)',
'refute covers([a0,a1],u0)',
'prove force(a1,1,a0,0)']
res['Paths']=evaluate('Paths',s)
# Site i and 13-i must read the same local reflection in opposite orientations.
y=list(range(1,7));ys=y+y
t=[0,1,1,0,0,1];a=[0,0,0,0,1,1]
z={f'loc{j}':[v>>j&1 for v in ys]for j in range(3)}
m=dict(z,flipped=[0]*6+[1]*6,axis=a+a,polarity=t+t,bug=a+a[::-1])
s=start('Orientation',m)+['prove covers([loc0,loc1,loc2],axis)','prove derive([loc0,loc1,loc2],polarity)',
'refute covers([loc0,loc1,loc2],bug)','prove derive([loc0,loc1,loc2,flipped],bug)',
'prove force(flipped,0,other(bug,axis),0)','prove force(flipped,1,other(bug,axis),"free")']
res['Orientation']=evaluate('Orientation',s)
p=Path('data/native.json')
if '--write'in sys.argv:p.write_text(json.dumps(res,sort_keys=True)+'\n')
assert json.loads(p.read_text())==res
