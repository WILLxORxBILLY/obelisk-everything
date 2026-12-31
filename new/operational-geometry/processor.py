"""Run Blueprint 12's actual key and service words. No changes to the issuer."""
import sys,subprocess,hashlib,lzma,tempfile
from core import *
sys.path.insert(0,str(Path('source/blueprint').resolve()))
from echo import setup,service,Tree
assert __debug__
t=Tree()
def B(x,y):return t.B(x&63,y&63)^((x>>6)&(y>>7)&1)^((x>>7)&(y>>6)&1)
def q(x):return t.Q(x&63)^((x>>6&1)&(1^(x>>7)))
def T(a,x):return x^(a if B(a,x) else 0)
def verify():
    assert len(set(chart))==256 and chart[30]==128
    assert [chart[p] for p in P]==[3,65,79,68,28] and chart[D[21]]==80
    for x in range(256):
        assert Q[x]==q(chart[x])
        for a in range(256):
            assert polar(A,a,x)==B(chart[a],chart[x])
            assert chart[turn(A,a,x)]==T(chart[a],chart[x])
    assert {chart[x] for x in S if chart[x]<128}=={v|((1^t.Q(v))<<6) for v in range(64)}
    assert all(qd(x)==t.Q(chart[x]&63) for x in S if chart[x]<128)
    print('Blueprint lift: 256 charges and 65536 pairings and turns agree')
def build(reply):
    n,keys=setup(t)
    raw=n.expect
    tap={}
    def capture(key,exprs,want):
        tap[key]=exprs
        raw(key,exprs,want)
    n.expect=capture
    addr=n.prepare(6,[(0,16,6)])
    assert service(n,keys,addr,16,reply<<15)==reply
    print('Blueprint service',reply,n.groups,'F18 turns',n.turns,'other',n.other)
    # All 63 responses are included with no host-selected active slot.
    c=n.put('delivered',n.sum([n.xor(g,r) for g,r in zip(tap['pulse'],tap['response'])]))
    pins=['t3','t1','t15','t4','t28']
    pi=n.put('pathsum',n.sum(pins[::2]))
    raw('sites',pins,[chart[p] for p in P])
    raw('coupling',[c,pi,n.xor(c,pi)],[80,80,0])
    # Inverse polarization recovers every profile via the supplied lift.
    # Prepare all inputs once. Use the delivered ACTOR directly.
    def prepare(x):
        a=[*n.axes,'p3','p1']
        return n.auto(n.sum([a[i] for i in ones(x)]))
    inputs=list(map(prepare,chart))
    moved=[n.auto(n.turn(c,x)) for x in inputs]
    back=[n.auto(n.turn(c,x)) for x in moved]
    raw('oldbank',inputs,chart)
    raw('newbank',moved,[chart[turn(A,97,x)] for x in range(256)])
    raw('backbank',back,chart)
    carry=n.auto(n.turn(c,'p1'))
    raw('reader',[carry,n.turn(c,carry)],[208,128])
    # Role triangle x=t16, y=t33, z=t49. The fixed f sees the third edge.
    n.instrument+=['case roleIn = [delivered,t33,t49]\n',
      'case roleOut = [turn(delivered,delivered),turn(delivered,t33),turn(delivered,t49)]\n',
      'read oldSign = compare(p1,roleIn)\n','read newSign = compare(p1,roleOut)\n',
      'read carriedSign = compare('+carry+',roleOut)\n','read blank = [0,0,0]\n',
      'prove force(blank,0,other(oldSign,carriedSign),0)\n',
      'refute force(blank,0,other(oldSign,newSign),0)\n']
    n.checks.update(oldSign=[1,1,0],newSign=[1,0,1],carriedSign=[1,1,0])
    # Seven anonymous interaction probes over exactly the same bank.
    # The final calibration is the only available reader in this pass.
    for j in panels['unique']:
        a=n.auto(n.sum([pins[i] for i in ones(j)]))
        r=n.auto(n.turn(a,'p1'))
        trial=[n.auto(n.turn(a,x)) for x in inputs]
        n.instrument+=[f'case panel{j} = ['+','.join(trial)+']\n',
            f'read fixed{j} = other(compare(p1,panel{j}),compare(p1,cutoldbank))\n',
            f'read paired{j} = other(compare({r},panel{j}),compare(p1,cutoldbank))\n']
        n.checks[f'fixed{j}']=[polar(A,D[j],x) for x in range(256)]
        n.checks[f'paired{j}']=[0]*256
    return n
def execute(n,reply,exe,write):
    data=n.payload()
    file=Path(f'native/Processor{reply}.obl.xz')
    if write:file.write_bytes(lzma.compress(data,preset=1))
    assert lzma.decompress(file.read_bytes())==data
    with tempfile.TemporaryDirectory() as d:
        src=Path(d)/'Processor.obl'
        src.write_bytes(data)
        sha=hashlib.sha256(data).hexdigest()
        for verb in ('check','run'):
            a=subprocess.run([exe,verb,src],text=True,capture_output=True,timeout=90)
            assert a.returncode==0,a.stderr[:480]
            res=json.loads(a.stdout)['payload']
            assert res['input']['source_sha256']==sha
        actual=res['result']
        assert actual['all_satisfied'] and len(actual['judgments'])==2
        vals=actual['values']
        for key,row in n.checks.items():assert vals[key]==row,(key,vals[key][:9],row[:9])
        for F in (cubeF,twin):
            seen=[sum(vals[f'fixed{j}'][i] for i in F[5:]) for j in panels['unique']]
            assert seen==[volume(outside(F),j) for j in panels['unique']]
            print('Replayed on supplied exterior',F[5:],seen)
        print(file.name,sha,'checked bits',sum(map(len,n.checks.values())))
    return n
if __name__=='__main__':
    verify()
    machines=[execute(build(b),b,sys.argv[1],'--write' in sys.argv) for b in range(2)]
    for k in ['pulse','delta','response','returned','coupling','newbank','backbank']:
        for j in range(8):
            assert machines[0].checks[k+'r'+str(j)]==machines[1].checks[k+'r'+str(j)]
    assert machines[0].checks['exportr0'][-1]==0 and machines[1].checks['exportr0'][-1]==1
    print('Same route and returned actor, independent private reply, both restored')
