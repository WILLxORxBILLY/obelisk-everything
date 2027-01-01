"""Generate actual finite .obl comparisons. Exact signed words are external integer tables."""
from experiment import *
import subprocess,tempfile,os,hashlib
def source():
    def vec(xs):return '['+','.join(map(str,xs))+']'
    def fold(xs,op='other'):
        if len(xs)==1:return xs[0]
        j=len(xs)//2
        return op+'('+fold(xs[:j],op)+','+fold(xs[j:],op)+')'
    b=B[6]+[v<<6 for v in B[8]]+[v<<14 for v in [2,1,8,4,32,16]]
    p=['p'+str(i)for i in range(len(b))]
    def v(x):return fold([s for i,s in enumerate(p) if x>>i&1])if x else 'other(p0,p0)'
    rows=['model Contact {',' port '+vec(p),' compare = '+vec(vec(t>>j&1 for j in range(len(b))) for t in b),'}']
    tests=[]
    def put(tag,body):rows.append(tag+' = '+body);return tag.split()[-1]
    def expr(tag,body):return put('read '+tag,body)
    def read(tag,x):return expr(tag,vec(x))
    def compare(a,tag):return expr('v'+str(len(rows)),'compare('+a+','+tag+')')
    def check(allx,s):tests.append('prove force('+allx+',1,'+s+',0)')
    def equal(a,b):return f'other({a},{b})'
    def anyerr(xs):
        if len(xs)==1:return xs[0]
        n=len(xs)//2;l=anyerr(xs[:n]);r=anyerr(xs[n:])
        return expr('err'+str(len(rows)),f'other(other({l},{r}),change({l},{r}))')
    def hit(s,t):return 'other(turn('+s+','+t+'),'+t+')'
    def chain(a,t):return 'turn('+a+','+t+')'
    # Build the two real banks, Origin hit gate and its rank-eight four-edge return.
    read('one',[1])
    for n in (6,8):
        def g(x):return v(x<<(0 if n==6 else 6))
        base=str(n)
        l=put('l'+base,g(7));y=put('y'+base,chain(g(32),l))
        if n==8:wit=put('wit',chain(g(32),g(3)))
        for j,R in enumerate(rosters(n)):
            k=base+str(j)
            ds=[put('d'+k+'r'+str(i),hit(g(r),l))for i,r in enumerate(R)]
            cs=[put('c'+k+'r'+str(i),hit(d,y))for i,d in enumerate(ds)]
            unit=put('case pool'+k,vec([fold(cs)]))
            reply=compare(fold(ds),unit)
            check('one',reply if j else equal(reply,'one'))
            if n==8:
                errors=[]
                x,z=l,y
                for t,a in enumerate([64,32,64,32]):
                    for i,r in enumerate(R):
                        # Instead select directly using the actual comparison predicate in read space.
                        prev=equal(x,z)
                        case=put('case a'+str(len(rows)),vec([equal(prev,g(r))]))
                        candidate=put('case u'+str(len(rows)),vec([g(r)]))
                        eligible=expr('sel'+str(len(rows)),fold([compare(wit,case),compare(x,candidate),compare(z,candidate)],'change'))
                        errors.append(equal(eligible,'one')if r==a else eligible)
                    new=put('z'+k+'t'+str(t),chain(g(a),z))
                    error=put('case step'+k+'t'+str(t),vec([equal(new,g([103,71,7,39][t]))]))
                    errors.extend(compare(g(e),error)for e in rosters(8)[0])
                    x,z=z,new
                check('one',anyerr(errors))
        X=json.loads(Path('data/packet.json').read_text())['phases']
        cyc=put('case cyc'+base,vec(g(t%(1<<n))for t in X))
        allx=read('every'+base,[1]*512)
        signed=read('want'+base,[dot(51,t)for t in X])
        C=([16,2,14,47]if n==6 else [16,32,111,147])
        observed=compare(fold([g(t)for t in C]),cyc)
        check(allx,equal(signed,observed))
        marks=put('case marks'+base,vec([g(r)for r in C]))
        check(read('allm'+base,[1]*4),anyerr([equal(compare(g(z),marks),read('ideal'+base+'i'+str(i),[int(j!=i)for j in range(4)]))for i,z in enumerate(C)]))
    # Rank-eight Origin 62 positive closure and the common square-law test.
    fourth=chain(g(3),l)
    G=[g(3),wit,fourth,chain(g(64),fourth)]
    stars=put('case star',vec(G))
    check('allm8',anyerr([equal(compare(z,stars),'ideal8i'+str(i)) for i,z in enumerate(G)]))
    Z=list(range(256))
    def parity(t):return sum(dot(v,t&((1<<i)-1))for i,v in enumerate(B[8])if t>>i&1)%2
    def lift(t):return read('sq'+str(t),[parity(t)^dot(t,z)for z in Z])
    read('allz',[1]*256)
    expr('starOK',fold([equal('allz',lift(t))for t in (3,35,4,68)],'change'))
    tests+=['prove force(starOK,1,'+lift(t)+',1)'for t in (39,103,32,64)]
    # All 16 independent models inside one nondegenerate six-dimensional block.
    def u(x):return v(x<<14)
    tab=[]
    for j in range(16):
        a,c,d,e=[j>>i&1 for i in range(4)]
        r=4+2*a+d;s=16+2*c+e+8*(1^(a*e)^(c*d))
        assert mix([2,1,8,4,32,16],1,2,r,s)==j and rank([1,2,r,s])==4
        assert gram([2,1,8,4,32,16],r,s)==1
        tab.append([r,s])
    R,S=[put('case side'+str(i),vec([u(z[i])for z in tab]))for i in (0,1)]
    bits=[compare(u(a),t) for a in (1,2)for t in [R,S]]
    read('allcross',[1]*16)
    check('allcross',anyerr([equal(a,read('exp'+str(i),[j>>i&1 for j in range(16)]))for i,a in enumerate(bits)]))
    check('allcross',equal(fold(bits,'change'),read('minus',[int(j==15)for j in range(16)])))
    # Archived PairFold histories, both ages. Compute the strict cut here.
    H=[(bit,b)for t in (2,3)for bit in (0,1)for a,b in walk(bit)[t]]
    read('world',[bit for bit,b in H]);read('everyh',[1]*len(H))
    for i in (0,1,2):read('bin'+str(i),[b>>i&1 for bit,b in H])
    expr('below','change(other(bin2,everyh),other(everyh,change(bin0,bin1)))')
    check('everyh',equal('below',read('truth',[int(b<3)for bit,b in H])))
    tests.append('refute covers([below],world)')
    # Factual marker tape over U,V,# for both ticks. Same-grade orders in a calibrated chart.
    W=list(it.product(range(3),repeat=2))
    for t in (0,1):
        for a in (0,1):read('tick'+str(t)+'a'+str(a),[int(w[t]==a)for w in W])
    expr('early','change(tick0a0,tick1a1)');expr('late','change(tick0a1,tick1a0)')
    expr('ok','other(early,late)')
    check(read('allw',[1]*9),equal('ok',read('valid',[int(sorted(w)==[0,1])for w in W])))
    tests+=['refute covers([ok],late)','prove covers([ok,early],late)']
    # Exact paired refinements of one ordinary transcript and the same supports.
    read('visible',[0,1,1,1,1,1,1]);read('acted',[0,1,1,1,1,1,0]);read('attached',[0,1,1,1,1,0,0])
    read('signbit',[0,0,1,0,1,0,0]);read('ord',[0,0,0,1,1,0,0])
    tests+=['refute covers([visible,ord],acted)','refute covers([visible,ord,acted,signbit],attached)',
            'refute covers([visible,ord,acted,attached],signbit)','refute covers([visible,signbit,acted,attached],ord)']
    # Actual coefficient table of both order words in the all-one chart, after stripping /2.
    anti=json.loads(Path('data/cross.json').read_text())[15]
    read('plusword',[int(x<0)for x in anti['UV'].values()])
    read('reverseword',[int(x<0)for x in anti['VU'].values()])
    tests.append('prove force(allm8,1,other(plusword,reverseword),1)')
    D=json.loads(Path('data/six.json').read_text())
    for i,t in enumerate(D['W']):read('law'+str(t),[x[i] for x in D['rows']])
    for i in range(3):read('id'+str(i),[j>>i&1 for j in range(6)])
    for i in range(3):
        tests.append('prove covers([law3,law4,law32,law64],id'+str(i)+')')
    # Any one uncovered grade witnesses failure of the three-probe panel.
    key=next(j for j in range(3)if len({(tuple(r[D['W'].index(g)]for g in [3,4,32]),i>>j&1)for i,r in enumerate(D['rows'])})>
             len({tuple(r[D['W'].index(g)]for g in [3,4,32])for r in D['rows']}))
    tests.append('refute covers([law3,law4,law32],id'+str(key)+')')
    return '\n'.join(rows+tests)+'\n'
def run():
    path=Path('Contact.obl');src=source()
    if '--write' in sys.argv:path.write_text(src)
    assert path.read_text()==src
    lines=src.splitlines(True);idx=[k for k,a in enumerate(lines)if a.startswith(('prove ','refute '))]
    print('Contact.obl',hashlib.sha256(src.encode()).hexdigest(),src.count('turn('),'turns')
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
