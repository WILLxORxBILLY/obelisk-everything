"""Pure mathematical .obl controls with explicit predicates and negative replays."""
from audit import *
import subprocess,tempfile,os,hashlib
def source():
    def vec(xs):return '['+','.join(map(str,xs))+']'
    def fold(xs,op='other'):
        if len(xs)==1:return xs[0]
        j=len(xs)//2
        return op+'('+fold(xs[:j],op)+','+fold(xs[j:],op)+')'
    p=['p'+str(i)for i in range(10)]
    def v(x):return fold([s for i,s in enumerate(p) if x>>i&1])if x else 'other(p0,p0)'
    rows=['model Joint {',' port '+vec(p),' compare = '+vec(vec(t>>j&1 for j in range(10)) for t in B),'}']
    tests=[]
    def put(tag,body):rows.append(tag+' = '+body);return tag
    def read(tag,x):put('read '+tag,vec(x))
    def chain(x,word):
        for a in word:x='turn('+a+','+x+')'
        return x
    W=[put('a'+str(i),v(a))for i,a in enumerate(c['words']['five'])]
    read('allx',[1]*64)
    def check(s):tests.append('prove force(allx,1,'+s+',0)')
    for i in E:
        a=chain(v(i),W)
        put('l'+str(i),a)
    for i in [63,51]:put('l'+str(i),chain(v(i),W))
    put('case inp',vec(v(i)for i in range(64)))
    put('case prim',vec(v(apply(D,i))for i in range(64)))
    put('case tag',vec(v(apply(F,i)<<6)for i in range(64)))
    # Test the actual word on all inputs and on the same states through its inverse.
    put('case full',vec(chain(v(i),W)for i in range(64)))
    put('case ret',vec(chain(chain(v(i),W),W[::-1])for i in range(64)))
    errs=[]
    for j,a in enumerate(p):
        vals=[put('read '+t+str(j),'compare('+a+','+t+')').split()[1] for t in ('inp','prim','tag','full','ret')]
        errs.append(fold(vals[1:4]));errs.append(fold([vals[0],vals[-1]]))
    # OR of error reads via disagreement and product.
    def anyerr(xs):
        if len(xs)==1:return xs[0]
        n=len(xs)//2;l=anyerr(xs[:n]);r=anyerr(xs[n:])
        return put('read err'+str(len(rows)),f'other(other({l},{r}),change({l},{r}))').split()[1]
    check(anyerr(errs))
    for y,name in [('inp','sign'),('full','held')]:
        put('read '+name,'compare(l51,'+y+')')
    check('other(sign,held)')
    # Algebraic LSB two-colour bits for record 10, evaluated from actual unit observations.
    bits=[]
    for i in E:bits.append(put('read b'+str(i),'compare(l'+str(i)+',inp)').split()[1])
    for j in range(2):
        seq=[l>>j&1 for l in records[9]['labels']];q=seq[:]
        for a in E:
            for i in range(64):
                if i&a:q[i]^=q[i^a]
        terms=[fold([b for a,b in zip(E,bits)if i&a],'change')if i else 'allx'for i,t in enumerate(q)if t]
        put('read cell'+str(j),fold(terms));read('oracle'+str(j),seq)
        check('other(cell'+str(j)+',oracle'+str(j)+')')
    tests.append('refute covers([cell0,cell1],sign)')
    put('read guard','other(sign,allx)')
    tests+=['refute covers([cell0,cell1],guard)','prove covers([cell0,cell1,sign],guard)']
    # Full membership in seen subsets on n=2,h=1. # is 2. Blank is 3.
    words=[z for n in range(4)for z in it.product(range(3),repeat=n)]
    read('allw',[1]*len(words))
    for t in range(3):
        for i in range(3):read('g'+str(t)+'b'+str(i),[int(t<len(w) and w[t]==i)for w in words])
    for i in range(3):put('read x'+str(i),fold(['g'+str(t)+'b'+str(i)for t in range(3)]))
    put('read count',fold(['x0','x1','x2']))
    put('read ok','change(change(x0,x1),other(count,allw))')
    read('want',[int(sorted(w)==[0,1])for w in words])
    tests+=['prove force(allw,1,other(ok,want),0)','refute covers([x0,x1],want)']
    return '\n'.join(rows+tests)+'\n'
def run():
    path=Path('Joint.obl');src=source()
    if '--write' in sys.argv:path.write_text(src)
    assert path.read_text()==src
    lines=src.splitlines(True);idx=[k for k,a in enumerate(lines)if a.startswith(('prove ','refute '))]
    print('Joint.obl',hashlib.sha256(src.encode()).hexdigest(),src.count('turn('),'turns')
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
            print('original' if j<0 else 'reverse '+str(j),'exit',res.returncode)
if __name__=='__main__':run()
