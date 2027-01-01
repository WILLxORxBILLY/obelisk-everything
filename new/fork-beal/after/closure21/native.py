"""Emit and audit the joint questions. Test each judgment in both directions at unchanged values."""
import sys,subprocess,tempfile,hashlib,re,json
from pathlib import Path
from itertools import combinations
sys.path.insert(0,str(Path(__file__).resolve().parent))
from search import bank,verify_bank,save,codes,force,conflict
def array(a):return '['+','.join(map(str,a))+']'
def plus(a):
    a=list(a)
    if not a:return 'blank'
    if len(a)==1:return a[0]
    h=len(a)//2
    return 'other('+plus(a[:h])+','+plus(a[h:])+')'
def graph(n,mode):
    E=list(combinations(range(n),2))
    C,gates,Y=verify_bank(n,E,mode)
    S,T,A,X=bank(n,E,mode)
    P=['p'+str(i) for i in range(n)]
    Q=['q'+str(i) for i in range(n)]
    ports=sum(([p,q]for p,q in zip(P,Q)),[])
    rows=['blank']
    if mode=='swap':
        acts=['turn('+p+')' for p in P]
        for p,q in zip(P,Q):rows.extend([q,plus([p,q])])
    else:
        ports+=['a','b']
        acts=['produce(a)']
        for p in P:rows.extend([p,plus(['b',p]),plus(['a','b',p])])
    rows.extend(plus([P[i],P[j]])for i,j in E)
    M=[[int((i^j)==1)for j in range(len(ports))]for i in range(len(ports))]
    out=['model Graph {',' port '+array(ports),' compare = '+str(M),' case '+str(len(rows)),'}',
         'blank = other(p0,p0)','case domain = '+array(rows)]
    def read(k,value):
        out.append('read '+k+' = '+value)
        return k
    raw=[read('x'+str(i),'compare('+q+',domain)')for i,q in enumerate(Q)]
    read('zero',plus([raw[0],raw[0]]))
    # Specification column comes from the admitted event type. It is not in the encoder.
    read('edge',array(T))
    read('one',array([1]*len(rows)))
    def linear(a):
        return plus([x for i,x in enumerate(raw) if a>>i&1])if a else 'zero'
    answers=[read('g'+str(i),'other(change('+linear(a)+','+linear(b)+'),'+linear(a&b)+')')for i,(a,b) in enumerate(gates)]
    packed=array(answers)
    out+=['refute covers(zero,edge)','refute derive([zero],edge)','prove force(zero,0,edge,"free")',
          'prove force(zero,1,edge,"infeasible")','prove covers('+array(raw)+',edge)',
          'refute reuse(domain,'+array(raw)+','+array(acts)+')',
          'prove compile(domain,edge,'+array(acts)+',2)',
          'prove covers('+packed+',edge)','prove derive('+packed+',edge)',
          'prove reuse(domain,'+packed+','+array(acts)+')']
    if mode=='swap':out.append('prove reversible(domain,'+packed+',edge,'+array(acts)+')')
    order=list(dict.fromkeys(codes(Y,len(T))))
    for j,z in enumerate(order):
        out.append('prove force('+packed+','+str(j)+',edge,'+str(int(z!=0))+')')
    if n==3:out.append('prove build('+array(raw)+',[edge],1)')
    return '\n'.join(out)+'\n',(X,T,Y,A)
def ring(n):
    pairs=[(i,(i+d)%n) for i in range(n) for d in (1,2)]
    t=[int((y-x)%n==1)for x,y in pairs]
    lines=['model Joint { case '+str(2*n)+' }']
    def r(k,v):
        lines.append('read '+k+' = '+(v if type(v)==str else array(v)))
        return k
    for j,name in enumerate(['src','dst']):
        r(name,[p[j] for p in pairs])
        r(name+'Bit',[p[j]%2 for p in pairs])
    r('blank','other(srcBit,srcBit)')
    r('ones',[1]*len(t))
    r('first',t)
    r('fused','other(srcBit,dstBit)')
    r('later',[(y+2*(y-x))%n for x,y in pairs])
    r('nextBit',[(y+(y-x))%n%2 for x,y in pairs])
    r('nextFused','other(dstBit,nextBit)')
    lines+=['refute covers(src,first)','refute covers(dst,first)','prove force(blank,0,first,"free")',
            'prove force(blank,1,first,"infeasible")','prove covers([src,dst],first)']
    if n%2:
        raw=[r(k+str(i),[int(p[j]==i) for p in pairs])for j,k in enumerate(['l','r'])for i in range(n)]
        # Seams at 0→1 and 2→0 for n=3 are resolved by a single product with row/col offsets.
        assert n==3
        r('amend','change(l0,r1)')
        r('out','other(amend,other(l1,r0))')
        lines+=['refute covers(fused,first)','refute derive([fused],first)',
                'refute encode('+array(raw)+',first,1,0)','prove encode('+array(raw)+',first,1,1)',
                'prove force(fused,1,first,"free")','prove force(ones,1,other(first,out),0)',
                'prove force(out,0,first,0)','prove force(out,1,first,1)']
    else:
        lines+=['prove covers([srcBit,dstBit],first)','prove derive([srcBit,dstBit],first)',
                'prove force(fused,0,first,0)','prove force(fused,1,first,1)',
                'prove force(ones,1,other(fused,nextFused),0)','refute covers(fused,later)']
    return '\n'.join(lines)+'\n',pairs

digest=lambda x:hashlib.sha256(x).hexdigest()
def run(exe,name,src):
    file=Path(name+'.obl')
    if '--write' in sys.argv:file.write_text(src)
    assert file.read_text()==src
    with tempfile.TemporaryDirectory() as d:
        f=Path(d)/file.name
        def invoke(body,mode='run',exitcode=0):
            f.write_text(body)
            p=subprocess.run([exe,mode,f],capture_output=True)
            assert p.returncode==exitcode,(name,p.returncode,p.stderr[:150],p.stdout[:300])
            z=json.loads(p.stdout)['payload']
            assert z['input']['source_sha256']==digest(body.encode())
            return z['result']
        meta=invoke(src,'check')
        result=invoke(src)
        assert result['all_satisfied']
        def twin(m):
            return m[0]+'\n'+('prove'if m[1]=='refute'else 'refute')+m[2]
        q=invoke(re.sub(r'^(prove|refute)( .*)$',twin,src,flags=re.M),exitcode=2)
        assert not q['all_satisfied'] and q['values']==result['values']
        goals=result['judgments']
        assert len(q['judgments'])==len(goals)*2
        for i,r in enumerate(q['judgments']):
            assert r['satisfied']==(i%2==0)
            for k in ('goal','evidence'):assert r[k]==goals[i//2][k]
        count={k:src.count(k+'(')for k in ['other','compare','change','turn','produce']}
        count['checker']=sum(meta['paid_change_costs'].values())
        count['bytes']=len(src.encode())
        out=dict(sha256=digest(src.encode()),cost=count,judgments=goals)
        print(file,len(goals),'holds and failed reversals',count,out['sha256'])
        return result['values'],out
def suite():
    exe=Path(sys.argv[1]).resolve()
    print('interpreter',digest(exe.read_bytes()))
    bundle={}
    f=Path('Five.obl')
    v,bundle['five']=run(exe,'Five',f.read_text())
    assert v['x']==[0,0,0,1,1] and v['y']==[0,0,1,0,1]
    assert v['hit']==v['live']==v['qBoth']==[0,0,0,0,1]
    assert v['ty']==[0,1,0,0,1] and v['qNext']==[0]*5
    four="""model Static { case 4 }
read x = [0,0,1,1]
read y = [0,1,0,1]
read blank = other(x,x)
read ask = change(x,y)
refute covers(blank,ask)
prove force(blank,0,ask,"free")
prove force(blank,1,ask,"infeasible")
refute covers(x,ask)
refute covers(y,ask)
refute covers(other(x,y),ask)
refute encode([x,y],ask,1,0)
prove encode([x,y],ask,2,0)
prove encode([x,y],ask,1,1)
prove derive([x,y],ask)
prove force(ask,0,ask,0)
prove force(ask,1,ask,1)
"""
    _,bundle['static']=run(exe,'Static',four)
    for n in [3,4]:
        for mode in ['swap','collapse']:
            name='K'+str(n)+mode
            s,(X,T,Y,A)=graph(n,mode)
            v,bundle[name]=run(exe,name,s)
            for pref,L in [('x',X),('g',Y)]:
                for j,c in enumerate(L):assert v[pref+str(j)]==list(codes([c],len(T)))
            assert v['edge']==T
            q=next(q for q in bundle[name]['judgments']if q['head']=='compile')
            assert q['evidence']['class_of']==T
    for n in [3,52]:
        s,pairs=ring(n)
        name='Rim'+str(n)
        v,bundle[name]=run(exe,name,s)
        assert list(zip(v['src'],v['dst']))==pairs
        assert v['first']==v['out' if n==3 else 'fused']
        got=[int((j-i)%n==1) for i,j in pairs]
        assert v['first']==got
        for i,j in pairs:
            d=(j-i)%n
            assert all((((j+d*h)%n-(i+d*h)%n)%n==1)==(d==1) for h in range(n))
        bundle[name]['force']={k:force(v[k],got)for k in ['src','dst','fused']}
    print('PASS',sum(len(q['judgments'])for q in bundle.values()),'originals plus equally many polarity controls')
    save('native.json',bundle)
if __name__=='__main__':suite()
