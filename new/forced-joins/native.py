"""Actual interpreter plus isolated judgment reversal checks."""
from join import *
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


from recipes import tests,turn,val
FORMS={6:(36,20,11,4,2,1),8:(22,41,73,134,97,146,148,104)}
def installed(k):
    n=int(k[-1]);V=[1<<i for i in range(n)]
    if k[0]=='U':V[:4]=[14,13,11,7]
    if n==8:V=[V[i]for i in [0,3,1,2,4,5,6,7]]
    return FORMS[n],V
def emit(c):
    n=c['n'];L=[];names=[f'h{i}' for i in range(n)]
    for i,j in c['prep']:
        L.append(f'a{i} = other({names[i]},{names[j]})');names[i]=f'a{i}'
    for step,(x,y,r) in enumerate(c['gates']):
        if step+1<len(c['gates']):
            L.append(f'z{step} = produce({names[x]},{names[y]})');names.append(f'z{step}')
        else:L.append(f'read verdict = [compare({names[x]},{names[y]})]')
    return L
def audit(c,title,M,V,keep):
    L=model(title,M)+[f'h{i} = {expr(x)}'for i,x in enumerate(V)]+emit(c)
    H=gram(M,V);desired=int(tuple(c['start'])==H)
    L+=[f'prove force([0],0,verdict,{desired})']
    if keep:v=verify(save(title,L))['values']
    else:v=execute(('\n'.join(L)+'\n').encode())['values']
    assert v['verdict']==[desired]
    A=list(V)
    for i,j in c['prep']:A[i]^=A[j]
    for t,(i,j,_) in enumerate(c['gates'][:-1]):
        a,b=A[i],A[j];A.append((a^b) if B(M,a,b) else 0)
        assert v[f'z{t}']['answers']==[B(M,A[-1],1<<u) for u in range(len(M))]
    return sha(('\n'.join(L)+'\n').encode())
def control():
    M=(2,1)
    # Same first computation, same actual returned target. Actor supplied afresh.
    L=model('Two',M)+['c = turn(p0,p1)','read before = [compare(p0,p1),compare(p0,p1)]',
      'read next = [compare(p0,c),compare(c,c)]','refute covers(before,next)',
      'prove force(before,1,next,"free")','refute derive([before],next)']
    r=verify(save('Two',L))['values'];assert r['next']==[1,0]
    # Independent nonzero initial grades in a nonsingular ambient space.
    M=(2,1,8,4)
    L=model('Gap',M)+['a = p0','b = p1','z = other(p1,p2)','c = turn(a,b)',
      'w = turn(a,z)','s = turn(z,a)','t = turn(w,a)','restored = turn(a,w)',
      'read entry = [compare(a,c),compare(a,c)]','read second = [compare(z,a),compare(w,a)]',
      'read link = [compare(z,c),compare(w,c)]','read tap = [compare(s,c),compare(t,c)]',
      'read afterundo = [compare(restored,c),compare(z,c)]','refute covers(entry,tap)',
      'prove force(second,1,link,"free")','refute derive([entry,second],link)',
      'prove derive([tap],link)','prove force(entry,1,afterundo,1)']
    r=verify(save('Gap',L))['values']
    assert [r[k]for k in ['entry','second','link','tap','afterundo']]==[[1,1],[1,1],[1,0],[0,1],[1,1]]
    L=model('Splice',M)+['a = p0','b = p1','d = other(p0,p2)','z = other(p1,p2)',
        'v = produce(a,b)','held = produce(v,d)','loose = produce(v,z)','u = turn(b,a)',
        'read receipt = [compare(held,a),compare(loose,u)]',
        'read first = [compare(a,b),compare(a,b)]','read second = [compare(v,d),compare(v,z)]',
        'read honest = [compare(held,a),compare(loose,a)]',
        'read chord = [compare(a,d),compare(a,z)]','read finalchord = [compare(a,d),compare(u,z)]',
        'read cross = [compare(b,d),compare(b,z)]','read finalcross = [compare(b,d),compare(b,z)]',
        'refute derive([first,second,receipt],chord)','refute covers(receipt,cross)',
        'prove force(receipt,1,finalchord,"free")','prove derive([honest],cross)']
    v=verify(save('Splice',L))['values']
    assert [v[k]for k in ['receipt','first','second','honest','chord','finalchord','cross']]==[[1,1],[1,1],[1,1],[1,0],[0,1],[0,1],[1,0]]
    # An explicit closure test on the full unary profile domain.
    L=model('Future',(2,1))+['o = other(p0,p0)','c = other(p0,p1)','case all = [o,p0,p1,c]',
      'read x = compare(p0,all)','read y = compare(p1,all)','read exact = [0,1,2,3]',
      'refute reuse(all,x,[turn(p0),turn(p1)])','prove reuse(all,exact,[turn(p0),turn(p1)])',
      'prove compile(all,x,[turn(p0),turn(p1)],4)','prove reversible(all,exact,x,[turn(p0),turn(p1)])']
    verify(save('Future',L))

def recipes(key,G,M,V):
    L=model('Pairs'+key,M)+[f'h{i} = {expr(x)}' for i,x in enumerate(V)]
    def term(e):
        if type(e)==int:return 'h'+str(e)
        return 'turn('+term(e[0])+','+term(e[1])+')'
    R=tests(G)
    for i,(_,x,y) in enumerate(R):
        L.extend([f'l{i} = {term(x)}',f'r{i} = {term(y)}'])
    L+=['read residual = ['+','.join(f'compare(other(l{i},r{i}),p{j})' for i in range(len(R)) for j in range(len(M)))+']',
        'prove force('+str([0]*(len(R)*len(M)))+',0,residual,0)']
    v=verify(save('Pairs'+key,L))['values']
    for i,(_,x,y) in enumerate(R):
        expected=val(M,V,x,True)
        assert val(M,V,y,True)==expected
        assert v['l'+str(i)]['answers']==v['r'+str(i)]['answers']==[B(M,expected,1<<t)for t in range(len(M))]

cert={};flips={}
with tempfile.TemporaryDirectory()as d:
    tmp=Path(d)/'trial.obl'
    control()
    A=json.loads(Path('data/programs.json').read_text())
    for k,G in program_cases().items():
        c=A[k];n=len(G);W=[1<<i for i in range(n)]
        M,V=installed(k)if k in ('E6','E8','U6','U8') else (G,W)
        assert gram(M,V)==G
        audit(c,'Yes'+k,M,V,True)
        if k in ('E6','E8','U6','U8','Path','Islands'):
            recipes(k,G,M,V)
        flips[k]=[]
        for i in range(len(pairs(n))):
            H=unpack(n,pack(G)^(1<<i))
            if not any(H):H=H+(2<<(n),1<<(n))
            flips[k].append(audit(c,'Fault'+k+'x'+str(i),H,W,i==0))
        if k in ('E6','E8','U6','U8'):
            other=('U' if k[0]=='E'else'E')+k[1]
            audit(c,'Cross'+k,*installed(other),True)
print('native',len(cert),'saved fixtures,',sum(v['reversed']for v in cert.values()),'isolated judgment flips,',sum(map(len,flips.values())),'single-edge perturbations')
write('receipts',cert);write('faults',flips)
