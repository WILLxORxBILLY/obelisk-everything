"""Run the structural learner against actual binary evaluator replies.
The fixture provider owns the literal Port headers. The learner receives one bit."""
from pathlib import Path
from tempfile import TemporaryDirectory
from subprocess import check_output
import sys,json
root=Path(__file__).resolve().parent
sys.path[:0]=[str(root),str(root/'native')]
from scalar import Board,fixtures,scalar_source,sha
from wiring import inspect,certify_network
from receiver import source,receive
from acquire import oracle,units,dot,meet

def trial(binary,key,residents):
    b=Board(*fixtures[0])
    residents=tuple(residents)
    m=len(residents)
    b.indices=list(range(m))
    path=[]
    bodies=set()
    with TemporaryDirectory() as temp:
        file=Path(temp)/'Query.obl'
        def call(x,y,z):
            head,body=scalar_source(b,list(residents),b.indices,x,y,z)
            bodies.add(sha(body.encode()))
            s=(head+body).encode()
            assert inspect(s,b,residents,(x,y,z))==m
            if not path:
                for wrong in (s.replace(b'w0 = v0',b'w0 = v1'),s.replace(b'turn(w0,',b'turn(w1,',1),
                              s.replace(b'compare(reader,',b'compare(idle,',1),s+b'aux = compare(a,b)\n'):
                    try:inspect(wrong,b,residents,(x,y,z))
                    except ValueError:continue
                    raise AssertionError('source substitution')
            file.write_bytes(s)
            out=check_output([binary,'run',file.name],cwd=temp)
            data=json.loads(out)['payload']
            assert data['input']['source_sha256']==sha(s)
            v=data['result']['values']
            assert all(v['b'+str(i)]==[0]*m for i in b.indices)
            bit=v['scalar']
            path.append([x,y,z,bit,len(s),sha(s),sha(out)])
            return bit
        F,cost=receive(6,call,m-6,True)
        assert len(path)==sum(cost)
        if F is not None:
            # No access to resident data for the choices below.
            a=meet(F,2,1)
            for y in (1,a):
                for z in units(6):assert oracle(F)(2,y,z)==call(2,y,z)
        assert len(bodies)==1
    true=source([(v,v,v) for v in residents])
    assert all(true(*q[:3])==q[3] for q in path)
    assert F==(sorted(residents) if m==6 else None)
    charged=dict(calls=len(path),sourceBytes=sum(q[4] for q in path),turns=len(path)*(6*m+3),
                 compare=len(path)*(1+m*m))
    print(key,F,cost,charged)
    return dict(key=key,m=m,result=F,path=path,cost=cost,charged=charged,body=bodies.pop())

if __name__=='__main__':
    net=[('a','input','x',1),('b','input','y',0),('c','input','z',1),
         ('d','input','x',0),('w','xor','a','d'),('p','product','w','c'),
         ('q','product','p','b'),('o','release','q')]
    assert certify_network(net,2)==1
    for bad in [net+[('leak','release','q')], net[:4]+[('w','xor','a','b')]+net[5:],
                net[:6]+[('q','product','p','d')]+net[7:]]:
        try:certify_network(bad,2)
        except ValueError:continue
        raise AssertionError('independent leg grammar')
    binary=Path(sys.argv[1]).resolve()
    assert sha(binary.read_bytes())=='b22ccb27b1bec7737ba31a36884b184b3ae9c62c18ac21b091aa79e704750606'
    d=json.loads((root/'tester/audit.json').read_text())
    p=Board(*fixtures[0])
    cases=[('E',p.E),('U',p.U),('D',d['eight']['factors']),('H',d['positive']['factors'])]
    result=[trial(binary,k,v) for k,v in cases]
    assert result[0]['body']==result[1]['body'] and result[2]['body']==result[3]['body']
    here=root/'install.json'
    val=json.dumps(result,separators=(',',':'))+'\n'
    if '--write' in sys.argv:here.write_text(val)
    assert here.read_text()==val
    print('PASS closed grammar, 16 source substitutions, projected-leg dataflow and three rejections')
    print('PASS true installations, overcomplete refusals and continuations')
