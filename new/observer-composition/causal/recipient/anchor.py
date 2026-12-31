"""Verify a public claim by remeasurement at a fixed predeclared list of sites.
The source specimen only affects its comparison block, never the verifier.
"""
from native import *
from audit import B,direct
def anchored(g,bad):
    n=g.n;law,R=fixture(n)
    prefix=R[:1 if n==4 else 5]
    h=next(k for k in direct(n,prefix) if not B(n,k,2,1<<(n-2))) if bad else law
    N=['p1','p3','p5','p8']+['d'+str(i) for i in range(n)]
    vals=[1,3,5,8]+[16<<i for i in range(n)]
    def test(x,y):return B(4,33,x&15,y&15)^B(n,h,x>>4,y>>4)
    grid=[[test(x,y) for y in vals] for x in vals]
    head=['model Actual {',' port ['+','.join(N)+']',' compare = '+json.dumps(grid,separators=(',',':')),'}']
    rows=[]
    def new(op,l,r):
        key='u'+str(len(rows))
        rows.append(f'{key} = {op}({l},{r})')
        return key
    def turn(a,t):return new('turn',a,t)
    two=turn('p3','p1');assert two=='u0'
    tag=new('other','p3','p8')
    bitsA=[];answers=[];names=[];before=[];restored=[];L=0
    def tagged(x,t):
        for j in range(n):
            if x>>j&1:t=new('other',t,'d'+str(j))
        return t
    for a,v in R:
        l=tagged(a,tag);r=tagged(v,'p3');before.append(r)
        for b in bits(a,n)+bits(v,n):
            names.append(turn('p3','p1') if b else 'p1')
            bitsA.append(b);L+=b
        z=turn(l,r)
        t='p1'
        for act in [z,two,z,'p1']:t=turn(act,t)
        restored.append(turn(l,z))
        names.extend([t,turn('p3','p1')])
        b=B(n,h,a,v);bitsA.extend([b,1]);answers.append(b)
    post=['case leftBefore = ['+','.join(before)+']','case leftAfter = ['+','.join(restored)+']']
    for p in N:
        post.extend([f'read pre{p} = compare({p},leftBefore)',f'read post{p} = compare({p},leftAfter)'])
    header='\n'.join(head+rows+['p2 = u0']+post)+'\n'
    A=num(bitsA);P=tape(n,R)
    x=call(g,A,P,2,1<<(n-2),1)
    y=call(g,A,P,2,1<<(n-2),1,int(not bad),int(not bad))
    source=emit(g,'hit',anchor=(header,names,y))
    source+=('\n'.join('read end'+d+' = compare('+d+',end)' for d in N[4:])+'\n').encode()
    i=sum(' = turn(' in op for op in rows)
    j=sum(' = other(' in op for op in rows)
    assert i==1+L+len(R)*7 and j==1+L
    W=n+4;reserve=g.size+W+j+1
    return source,y,N,dict(n=n,h=h,expected=law,admitted=not bad,reply=answers,
       setupAndRemeasure=i,logicalMeasurements=len(R),specimenTurns=2*len(R),
       sums=j,sourceNames=W,namedLawEntries=W*(W-1)//2,
       totalTurns=i+len(g.ops),reserveSlots=reserve,coordinateBits=W*reserve,
       turnROM=2*(reserve-1).bit_length()*(i+len(g.ops)),addROM=3*(reserve-1).bit_length()*j,
       positionBits=(i+j+len(g.ops)).bit_length(),opBits=i+j+len(g.ops),
       readbacks=2*len(R)*W+4*(len(edges(n))+3)+2+g.size*W,
       sha256=hashlib.sha256(source).hexdigest())
def run(n,bad):
    g=Graph(n)
    source,y,N,d=anchored(g,bad)
    with tempfile.TemporaryDirectory() as td:
        f=Path(td)/'Bind.obl';f.write_bytes(source)
        cmd=subprocess.run([os.environ['B'],'run',str(f)],capture_output=True)
        if cmd.returncode:raise ValueError(cmd.returncode,cmd.stdout[:700],cmd.stderr[:500])
        payload=json.loads(cmd.stdout)['payload'];res=payload['result'];v=res['values']
        assert payload['input']['source_sha256']==d['sha256']
        assert len(res['judgments'])==1 and res['judgments'][0]['satisfied']
        assert all(v['pre'+p]==v['post'+p] for p in N)
        assert v['rend1']==bits(y,g.size) and all(v['rend3']) and v['rend5']==v['rend1'] and not any(v['rend8'])
        assert all(not any(v['end'+p]) for p in N[4:])
        assert [v['rsite'+s][0] for s in '1358']==[1,int(bad),1,0]
        print('Independent remeasurement',n,d['h'],d['reply'],d['admitted'],d['totalTurns'],flush=True)
        return d
if __name__=='__main__':
    if len(sys.argv)>1:Path(sys.argv[3]).write_bytes(anchored(Graph(int(sys.argv[1])),bool(int(sys.argv[2])))[0])
    else:
        d=[run(n,k) for n in [4,6] for k in [False,True]]
        Path('anchor.json').write_text(json.dumps(d,indent=2)+'\n')
