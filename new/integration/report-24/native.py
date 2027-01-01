"""Generate actual dictionary terms on the exact contraction and signed word model."""
from service import *
import hashlib,os,tempfile,subprocess
def vec(it):return '['+','.join(map(str,it))+']'
def run(file,src):
    path=Path(file)
    if '--write' in sys.argv:path.write_text(src)
    assert path.read_text()==src
    lines=src.splitlines(True);idx=[k for k,a in enumerate(lines)if a.startswith(('prove ','refute '))]
    print(file,hashlib.sha256(src.encode()).hexdigest(),len(idx),'judgments',flush=True)
    with tempfile.TemporaryDirectory() as d:
        for j in range(-1,len(idx)):
            a=lines[:];p=path
            if j>=0:
                i=idx[j];term,tail=a[i].split(' ',1)
                a[i]=('refute 'if term=='prove'else 'prove ')+tail
                p=Path(d)/'Control.obl';p.write_text(''.join(a))
            res=subprocess.run([os.environ['OBELISK'],'run',str(p)],capture_output=True)
            assert res.returncode==(0 if j<0 else 2),(res.stderr[:400],res.stdout[-450:])
            z=json.loads(res.stdout)['payload'];assert z['input']['source_sha256']==hashlib.sha256(p.read_bytes()).hexdigest()
            v=z['result']['judgments']
            assert len(v)==len(idx)and [x['index']for x in v if not x['satisfied']]==([]if j<0 else[j])
            print('original' if j<0 else 'reverse '+str(j),'exit',res.returncode,flush=True)
def model(name):
    return ['model '+name+' { port '+vec('p'+str(i)for i in range(8))+' compare = '+vec(M)+' }']
def inverse():
    # Receiver inputs are destination ordinal bits only. Each bit of the inverse
    # is synthesized from those bits, never from the expected answers.
    from stream import back
    src=model('Previous')
    data=load('data/stream.json')['44']['new']
    Q=data['q'];offset=[sum(q['count']for q in Q[:j])for j in range(len(Q))]
    vals=[]
    for q in range(1,len(Q)):
        for j in range(Q[q]['count']):
            p,b,a=back(q,j,Q)
            assert offset[q]+j==1+len(vals)
            vals.append(offset[p]+b+1024*'ABCDEabcde'.index(a))
    L=len(vals)
    def row(x,v):
        src.append('read '+x+' = '+vec(v))
    row('on',[1]*L);row('off',[0]*L)
    for i in range(10):row('dest'+str(i),[(j+1)>>i&1 for j in range(L)])
    ids={}
    def expression(i,v):
        if len(set(v))==1:return ['off','on'][v[0]]
        parts=tuple(expression(i-1,v[j:j+(1<<i)])for j in [0,1<<i])
        if parts[0]==parts[1]:return parts[0]
        key=(i,parts)
        if key not in ids:
            name='m'+str(len(ids));ids[key]=name
            src.append(f'read {name} = branch(dest{i},{parts[1]},{parts[0]})')
        return ids[key]
    out=[]
    for j in range(14):
        v=[k>>j&1 for k in vals]
        out.append(expression(9,[0]+v+[0]*(1023-L)))
    for i,x in enumerate(out):
        row('check'+str(i),[k>>i&1 for k in vals])
    for i,x in enumerate(out):
        src.append(f'prove force(on,1,other({x},check{i}),0)')
    src.append('refute covers([dest0,dest1,dest2,dest3,dest4,dest5,dest6,dest7,dest8],check9)')
    print(L,len(ids),'native inverse rows, branches')
    return '\n'.join(src)+'\n'

def adversary():
    src=model('Occupied')
    def bind(x):
        name='s'+str(len(src));src.append(name+' = '+x);return name
    def word(g):
        return bind('word("'+''.join('IXZJ'[B(g,r)+2*B(g,p)]for p,r in pairs)+'")')
    def prod(x,y):return bind('enact('+x+','+y+')')
    def mask(g):
        return reduce(lambda a,b:bind('other('+a+','+b+')'),['p'+str(i)for i in range(8)if g>>i&1])
    def pair(x,y):return bind(f'compare([{x}],[{y}])')
    def row(a,v):src.append('read '+a+' = '+vec(v))
    # Compute a true current refusal. Attempting A instead also yields zero.
    X=mask(128);G=[mask(h)for h in H];held=word(128);actors=[word(h) for h in H]
    neg=bind('word("-IIII")')
    witness=prod(held,actors[0]);Y=held
    for i in [0,1,2,3]:
        X=bind(f'turn({G[i]},{X})')
        Y=prod(Y,actors[i])
    zero=pair(X,G[4]);wrong=pair(X,G[0])
    copies=[X,bind(f'turn({G[4]},{X})'),bind(f'turn({G[0]},{X})')]
    copies.append(bind(f'turn({G[4]},{copies[1]})'))
    for i in [3,2,1,0]:Y=prod(Y,actors[i])
    def read(w,y):return prod(prod(prod(w,'"inv"'),prod(y,actors[0])),'"sign"')
    h=read(witness,Y);f=read(witness,prod(Y,neg));j=read(prod(witness,neg),Y)
    # true, omission, duplicate, wrong, split, substitute, stale, child, target
    row('ok',[1]*9);row('genuine',[1,0,0,0,0,0,1,1,1])
    row('phase',[0]*8+[1]);row('fresh',[1]*6+[0,1,1])
    row('answer',[h]*7+[j,f]);row('low',[zero]*3+[wrong]+[zero]*5)
    row('residue',[pair(copies[i],G[2])for i in [1,0,3,2,1,1,1,1,1]])
    row('expected',[0]*7+[1,1])
    # Five-child hybrid. All 14 possible non-target locator values and two target bits.
    p=load('data/front.json')['plans'][0][-2]
    errors=[-1]+[i for i in range(14)if i!=7]
    base=list(map(word,p['grades'][:9]))
    for a,b in p['pairs']:base.append(prod(base[a],base[b]))
    def sense(V,row):
        return prod(reduce(prod,(V[i]for i in row)),'"sign"')
    bits=[[]for _ in range(5)];expected=[[]for _ in range(5)]
    for b,e in it.product([0,1],errors):
        v=base[:]
        if b:v[7]=prod(v[7],neg)
        if e>=0:v[e]=prod(v[e],neg)
        for l,I in enumerate(p['rows']+[[7]]):
            bits[l].append(bind(f'other({sense(base,I)},{sense(v,I)})'))
            expected[l].append(b if l==4 else (0 if e<0 else p['closed'][e]>>l&1))
    row('allones',[1]*28)
    for l in range(5):row('v'+str(l),bits[l]);row('y'+str(l),expected[l])
    src+=['prove force(ok,1,low,0)','prove force(ok,1,other(answer,expected),0)',
          'refute covers([answer,low,residue],genuine)','refute covers([answer,low,residue,genuine],fresh)',
          'refute covers([answer,low,residue,genuine,fresh],phase)']
    for l in range(5):src.append(f'prove force(allones,1,other(v{l},y{l}),0)')
    return '\n'.join(src)+'\n'
if __name__=='__main__':
    run('Refusal.obl',adversary());run('Interval.obl',inverse())
