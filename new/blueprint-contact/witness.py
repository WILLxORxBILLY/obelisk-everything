"""Literal and role controls and six arithmetic services."""
from access import *
def examples():
    t=Tree()
    def model(labels):
        M=[[t.B(x,y) for y in labels] for x in labels]
        return 'model Bridge {\n port ['+','.join('t'+str(x) for x in labels)+']\n compare = '+json.dumps(M,separators=(',',':'))+'\n}\n'
    left="""line ab = line(t2,t3)
line bc = line(t3,t1)
line ac = compose(ab,bc)
prove compose(ab,bc)
case first = [t3,turn(t1,t2),turn(t2,t3),t1]
read saw = compare(t1,first)
"""
    right="""line ad = line(t2,t7)
line dc = line(t7,t1)
line otherac = compose(ad,dc)
prove compose(ad,dc)
refute compose(ab,dc)
case junction = [t3,turn(t1,t2),t7,turn(t5,t2)]
case answer = [turn(t1,t2),turn(t5,t6)]
read reveal = compare(t8,junction)
read agree = compare(t8,answer)
case parent = [ac,otherac]
read lost = compare(t8,parent)
case mid = [t3,t7]
read revealPair = compare(t8,mid)
refute covers(lost,revealPair)
"""
    yield 'Cherry.obl',(model([1,2,3])+left).encode(),{'saw':[1,1,0,0]}
    yield 'Junction.obl',(model([1,2,3,5,6,7,8])+left+right).encode(),{
        'saw':[1,1,0,0],'reveal':[0,0,1,1],'agree':[0,0],'lost':[0,0],'revealPair':[0,1]}
    yield 'Cast.obl.reject',(model([1,2,3])+'generated = turn(t1,t2)\nline bad = line(generated,t1)\n').encode(),{}
    n=Native(Tree(*ALT))
    n.rails('acquire',n.params,digits(ALT[0],15)+digits(ALT[1],6))
    yield 'Probe.obl',n.payload(),n.checks
    n=Native(t)
    v=n.put('payload',n.turn('t1','t2'))
    f=n.put('reader',n.turn('t1','p1'))
    n.expect('send',[v,f,n.turn('t1',v),n.turn('t1',f)],[3,193,66,128])
    rho='p1'
    for i in [1,4,5]:rho=n.auto(n.turn(f't{i}',rho))
    before=rho
    for i in [5,4,1]:rho=n.auto(n.turn(f't{i}',rho))
    n.expect('shadow',[before,rho],[192,128])
    n.instrument+=['case probeView = [t2,payload]\nread staticRead = compare(p1,probeView)\nread dynamicRead = compare(reader,probeView)\n']
    n.checks.update(staticRead=[1,0],dynamicRead=[0,1])
    yield 'Reference.obl',n.payload(),n.checks
    for op,want in [('Load',1),('Join',36),('Split',1+(2<<45)),('Open',3+64),('Pack',0),('Expand',STD)]:
        raw=(ROOT/'native'/(op+'.obl')).read_bytes()
        _,m=shape('Typed',op)
        taps=[row.split()[1] for row in raw.decode().splitlines()[-m-1:]]
        yield op+'.obl',raw,{k:[x] for k,x in zip(taps,[1]+digits(want,m))}
def main(exe,record):
    for file,raw,expected in examples():
        p=ROOT/'native'/file
        if record and not p.exists():p.write_bytes(raw)
        assert p.read_bytes()==raw,file
        msg='cannot implicitly cast Profile to Port' if file.endswith('.reject') else sha(json.dumps(expected,sort_keys=True).encode())
        if exe!='-':
            with tempfile.TemporaryDirectory() as tmp:
                test=Path(tmp)/'Test.obl';test.write_bytes(raw)
                r=sp.run([exe,'run',test],capture_output=True)
                if file.endswith('.reject'):
                    assert r.returncode!=0 and msg in (r.stdout+r.stderr).decode()
                else:
                    assert r.returncode==0,(file,r.stderr[:400])
                    rec=json.loads(r.stdout)['payload']
                    assert rec['input']['source_sha256']==sha(raw)
                    z=rec['result']
                    assert z['all_satisfied']
                    for key,x in expected.items():
                        assert z['values'][key]==x,(file,key,z['values'][key][:5],x[:5])
        print(file,sha(raw),msg)
if __name__=='__main__':main(sys.argv[1],'--record' in sys.argv)
