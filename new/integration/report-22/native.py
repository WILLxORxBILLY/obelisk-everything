"""Finite .obl semantics. Emit grade/rail equations and check individual judgment reversals."""
from gate import *
import carrier as c,os,subprocess,tempfile,hashlib
def vec(xs):return '['+','.join(map(str,xs))+']'
def fold(xs,op='other'):
    if len(xs)==1:return xs[0]
    j=len(xs)//2
    return op+'('+fold(xs[:j],op)+','+fold(xs[j:],op)+')'
def phase():
    R=['model Rail { port [a,b] compare = [[0,1],[1,0]] }','c = other(a,b)',
       'start = [a,b,a,a,b,c]','twin = [b,a,b,c,b,a]','af = [a,a,a,a,a,a]','bf = [b,b,b,b,b,b]']
    def front(x,i):
        return 'braid('+x+','+vec([j for j in reversed(range(i))for _ in range(2)])+')'if i else x
    def bit(x):return 'compare('+x+','+front(x,3)+')'
    first=[];last=[];p=[];tau=[];answers=[];grade=[];before=[];after=[]
    # Both input orientations, all legal histories, and independent central intervention.
    for j,r in enumerate(W):
        for seed in ['start','twin']:
            f='a'+str(len(p));R.append(f+' = braid('+seed+','+vec(c.word(r['w']))+')')
            for e in (0,1):
                y=f if not e else 'braid('+f+','+vec(c.central)+')'
                t='b'+str(len(p));R.append(t+' = '+y)
                # The inverse correction is a branch of the validated read table.
                v='c'+str(len(p));R.append(v+' = braid(read(['+t+',braid('+t+',[1,0,3,4])],other('+bit(seed)+','+bit(t)+')),[])')
                first.append(bit(seed));last.append(bit(t));p.append(r['p']);tau.append(e);answers.append(r['p']^e);grade.append(j)
                before.append(seed);after.append(v)
    for name,col in [('allx',[1]*len(p)),('entry',first),('exitbit',last),('literal',p),('slip',tau),('expected',answers)]:
        R.append('read '+name+' = '+vec(col))
    R+=['read live = other(entry,exitbit)']
    for j in range(6):R.append('read track'+str(j)+' = '+vec([i>>j&1 for i in grade]))
    # Each of six restored positions compared with two spanning references.
    A=[]
    for i in range(6):
        for f in ['af','bf']:
            n='same'+f+str(i)
            for k,col in enumerate([before,after]):
                R.append('read '+n+str(k)+' = '+vec(['compare('+front(t,i)+','+f+')'for t in col]))
            A.append('other('+n+'0,'+n+'1)')
    R+=['prove force(allx,1,other(live,expected),0)',
        'prove force(allx,1,other(live,other(literal,slip)),0)',
        'refute covers([track0,track1,track2,track3,track4,track5,entry],live)',
        'refute covers([exitbit],live)','refute covers([live],literal)']
    R+=['prove force(allx,1,'+a+',0)'for a in A]
    return '\n'.join(R)+'\n'
def grade():
    p=['p'+str(i)for i in range(8)]
    V=lambda x:fold([s for i,s in enumerate(p)if x>>i&1]) if x else 'other(p0,p0)'
    R=['model Gate { port '+vec(p),'compare = '+vec(vec(a>>i&1 for i in range(8))for a in M)+' }']
    def put(tag,b):R.append(tag+' = '+b);return tag.split()[-1]
    def comp(a,b):return 'compare('+a+','+b+')'
    def col(k,A):return put('read '+k,vec(A))
    def act(v,i,j):
        hits.append(comp(v[i],v[j]))
        v[j]=put('v'+str(len(R)),'turn('+v[i]+','+v[j]+')')
    hits=[];exp=[];pairs=[];one=[];two=[];a=[];b=[];order=[];cases=[]
    for layout0,tail in it.product(L,('ABC','CBA')):
        v=list(map(V,begin(layout0)));init=v.copy()
        for i,j in layout0['ops']:act(v,i,j);exp.append(1)
        f=layout0['final'];slots=[f.index(t) for t in H]
        pairs.extend(zip(v,list(map(V,f))))
        for k,i in enumerate(numbers('ABCDED'+tail)):
            act(v,slots[i],7);exp.append(int(k!=4))
            if k==1:one.append(comp(v[4],v[7]))
            if k==6:two.append(comp(v[4],v[7]))
        for i,j in layout0['ops'][::-1]:act(v,i,j);exp.append(1)
        pairs.extend(zip(v,init));order.append(int(tail=='ABC'))
    col('bits',hits);col('truth',exp);col('allt',[1]*len(hits))
    col('middle',one);col('later',two);col('route',order);col('allr',[1]*len(order))
    put('case diffs',vec('other('+a+','+b+')'for a,b in pairs))
    col('alld',[1]*len(pairs))
    for i in range(8):put('read err'+str(i),comp('p'+str(i),'diffs'))
    # Explicit numerical snapshots for the 160 source tests.
    for r,z in it.product(L,Z):
        v=layout(r,z)
        cases.append([comp(V(a^z),V(v[j]))for a,j in ((36,1),(36,4),(96,3),(99,2),(36,7))]+[int(z==0)])
    for name,A in zip(('u','t','right','left','firsthit','real'),zip(*cases)):col(name,A)
    col('allz',[1]*len(cases))
    put('read chosen','other(left,change(u,other(left,right)))')
    put('read predicted','change(change(t,firsthit),other(allz,chosen))')
    # All moving grades from 44 successful histories. Include and omit the refused transvection.
    obs=[];flip=[];labels=[]
    for r in W:
        for inserted in ('','E'):
            t=V(64)
            for i in numbers(r['w'][:4]+inserted+r['w'][4:]):t='turn('+V(H[i])+','+t+')'
            obs.append(comp(V(64),t));flip.append(int(bool(inserted)));labels.append(r['p'])
    col('shadow',obs);col('included',flip);col('expected',labels);col('allh',[1]*len(obs))
    col('surface',[0,0,0,0]);col('occurs',[1,1,1,0]);col('proper',[1,1,0,0]);col('signed',[1,0,1,0])
    R+=['prove force(allt,1,other(bits,truth),0)','prove force(allr,1,other(route,other(middle,later)),0)',
        'prove force(allz,1,other(predicted,real),0)','refute covers([firsthit],real)',
        'prove force(allh,1,other(expected,other(shadow,included)),0)',
        'refute covers([surface],occurs)','refute covers([surface,occurs,signed],proper)',
        'refute covers([surface,occurs,proper],signed)']
    R+=['prove force(alld,1,err'+str(i)+',0)'for i in range(8)]
    return '\n'.join(R)+'\n'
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
if __name__=='__main__':
    run('Gate.obl',grade())
    run('Rail.obl',phase())
