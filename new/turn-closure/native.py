"""Actual interpreter plus isolated judgment reversal checks."""
from gates import *
def bit(M,i,j):return M[i]>>j&1
import subprocess,tempfile,os,hashlib
from functools import reduce
from pathlib import Path
sha=lambda a:hashlib.sha256(a).hexdigest()
def model(title,M):
    return ['model '+title+' {',' port ['+','.join('p'+str(i) for i in range(len(M)))+']',
            ' compare = '+str([[bit(M,i,j) for j in range(len(M))] for i in range(len(M))]),'}']
def expr(v):
    return reduce(lambda x,y:f'other({x},{y})',[f'p{i}'for i in range(v.bit_length())if v>>i&1]) if v else 'other(p0,p0)'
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
FORMS={6:(36,20,11,4,2,1),8:(22,41,73,134,97,146,148,104)}
def installed(k):
    n=int(k[-1]);V=[1<<i for i in range(n)]
    if k[0]=='U':V[:4]=[14,13,11,7]
    if n==8:V=[V[i]for i in [0,3,1,2,4,5,6,7]]
    return FORMS[n],V

def result(L,M,x,value,label):
    out=[B(M,value,1<<i) for i in range(len(M))]
    for i,b in enumerate(out):
        L.extend([f'read {label}r{i} = [compare({x},p{i})]',f'prove force([0],0,{label}r{i},{b})'])

def trace(C,M,V,desired,title,keep=True):
    L=model(title,M)+[f'x{i} = {expr(x)}'for i,x in enumerate(V)]
    n=len(V);W=V.copy()
    for h,(t,i,j) in enumerate(C.rows):
        L.append(f'x{n+h} = {["other","turn"][t]}(x{i},x{j})')
        W.append(T(M,W[i],W[j]) if t else W[i]^W[j])
    assert W[C.out]==desired
    result(L,M,'x'+str(C.out),desired,'edge')
    obj=verify(save(title,L)) if keep else execute(('\n'.join(L)+'\n').encode())
    for i,a in enumerate(W):
        v=obj['values']['x'+str(i)]
        if v['kind']=='port':
            assert 1<<v['id']==a
            continue
        assert obj['values']['x'+str(i)]['answers']==[B(M,a,1<<j) for j in range(len(M))]
def ambient(G):
    n=len(G)
    return tuple(x|(1<<(i+n))for i,x in enumerate(G))+tuple(1<<i for i in range(n)),[1<<i for i in range(n)]
def image(v,y):return reduce(xor,(v[i]for i in bits(y)),0)
def run():
    K=banks()
    atlas=json.load(open('data/atlas.json'))
    flips=0
    for n in [6,8]:
        d=atlas['R'+str(n)]
        Z=max(((len(w),i,j,w)for i,row in enumerate(d['words'])for j,w in enumerate(row)))
        for bank,ix in [('E',1),('U',2)]:
            k=bank+str(n);G=K[k]
            M,V=installed(k)
            assert [sum(B(M,x,y)<<j for j,y in enumerate(V))for x in V]==list(G)
            C=Circuit(n);C.out=0
            for j in Z[3]:C.out=C.add(j,C.out,1)
            trace(C,M,V,image(V,d[['rows','cols'][ix-1]][Z[ix]]),'Longest'+k)
            Gref=K['E'+str(n)]
            c=selector(Gref,7)
            trace(c,M,V,image(V,7) if bank=='E' else 0,'Select'+k)
            # Flip each input edge of this proposal in a standalone table.
            if bank=='E':
                for j in range(len(pairs(n))):
                    H=table(n,mask(G)^1<<j)
                    # Basis may be degenerate, full rank isn't needed to reject.
                    trace(c,H,[1<<i for i in range(n)],0,'Perturb'+k,False)
                    flips+=1
    # Every test table has an independent lift, including all silent and radical cases.
    for k in range(8):
        M,V=ambient(table(3,k))
        for name,g in [('Silence',0),('Radical',1)]:
            trace(selector(table(3,g),4),M,V,4 if k==g else 0,name+str(k))
        F=[4,3,7,0,6,1,2,5]
        trace(truth(3,F),M,V,F[k],'Map'+str(k))
    # The three-plane dependence. One common word in the extended language
    # reaches color (0,0,1) forbidden by the affine turn relation.
    triple=atlas['plane']['roots']
    F=[0]*8
    M=(2,1)
    for j,v in enumerate(zip(*triple)):
        m=sum(B(M,v[a],v[b])<<i for i,(a,b) in enumerate(pairs(3)))
        F[m]=[1,1,4][j]
    for j,v in enumerate(zip(*triple)):
        trace(truth(3,F),M,list(v),[1,1,2][j],'Break'+str(j))
    L=model('Mix',M)+['c = other(p0,p1)','x = turn(p1,p1)','y = turn(p1,c)',
        'read offered = [compare(p1,p0),compare(c,p0)]',
        'read changed = [compare(x,p0),compare(y,p0)]',
        'read actor = [compare(p1,p1),compare(c,p1)]',
        'refute covers(offered,changed)','prove force(offered,1,changed,"free")',
        'refute derive([offered],changed)','prove derive([actor],changed)']
    verify(save('Mix',L))
    save_data('native',cert)
    print('native',len(cert),'inverted judgments',sum(x['reversed'] for x in cert.values()),'edge changes',flips)

if __name__=='__main__':
    cert={}
    with tempfile.TemporaryDirectory() as d:
        tmp=Path(d)/'Round.obl'
        run()
