"""No physical identity inference. Replays a declared installation on the native CLI."""
from slices import *
import tempfile,subprocess
sys.path.insert(0,str(LIB/'source/blueprint-transport'))
import transport
from split import embed,coord
from hashlib import sha256
def product(A,x,y):return embed(A,coord(A,x)&coord(A,y))
def session(path,n,u,method,flips,move=False):
    F=transport.m.frame(n,u);G=transport.m.frame(n,1-u)
    log=[]
    setup=transport.call(path,F,[0,0,0],'setup')
    with subprocess.Popen([sys.executable,'-B','service.py',str(n),'2',method],text=True,stdin=subprocess.PIPE,stdout=subprocess.PIPE) as c:
        result=None
        for line in c.stdout:
            if line.startswith('result '):
                result=json.loads(line[7:]);break
            j=len(log)
            q=list(map(int,line.split()))
            assert len(q)==3 and all(0<=x<1<<n for x in q)
            if method=='slice':assert weight(q,4)<=1
            blind=method=='slice' and j>=11
            if blind:
                assert not (q[0]&15) and product(F,*q[:2])==product(G,*q[:2])
            bank=G if move and blind else F
            a=transport.call(path,bank,q,'data')
            data=a['packet'][1]^int(j in flips)
            a.update(native_sha=a['source'],slot=j,visible=data,source='EU'[u^(move and blind)],blind=blind)
            log.append(a)
            print(data,file=c.stdin,flush=True)
        assert c.wait()==0 and result['frame']==sorted(F)
    if method=='slice':
        assert result['prefix']==11 and result['coefficients']==(15 if u else 0)
        for call in result['logical']:
            j,k=call['span']
            assert call['value']==cube(F,*call['q'])^(sum(j<=i<k for i in flips)%2)
    return dict(n=n,F=F,design=method,u=u,flips=flips,moved=move,
        turns=setup['turns']+sum(a['turns'] for a in log),setup=setup,data=log,out=result)
def run():
    runs=[];ctrl=[];charts=[]
    with tempfile.TemporaryDirectory() as td:
        w=Path(td)/'Shot.obl'
        for n in (6,8):
            for u in (0,1):
                from receiver import correct_chart
                F=transport.m.frame(n,u)
                c=transport.call(w,F,[0]*3,'chart')
                noisy=pack(c['packet'][1:])^5
                assert correct_chart(n,2,[noisy])==sorted(F)
                charts.append(dict(n=n,u=u,released=noisy,**c))
                direct=session(w,n,u,'direct',[0,2])
                pre=session(w,n,u,'slice',[0,2])
                switched=session(w,n,u,'slice',[0,2],True)
                assert pre['out']==switched['out']
                assert [(a['q'],a['packet']) for a in pre['data']]==[(a['q'],a['packet']) for a in switched['data']]
                assert any(a['source']!=b['source'] for a,b in zip(pre['data'],switched['data']))
                runs.extend((direct,pre,switched))
                print(n,'EU'[u],'calls direct, slice, after slice, logical',len(direct['data']),len(pre['data']),len(pre['data'])-11,len(pre['out']['logical']))
            runs.append(session(w,n,1,'slice',[0,11]))
            for mode in ('ok','skip','clone','move','damage'):
                a=transport.call(w,transport.m.frame(n,1),[1,2,4],'data',mode)
                assert a['packet']==([1,1] if mode in ('ok','move') else [0,0])
                ctrl.append(dict(n=n,mode=mode,**a))
    # Exhaust every switch word of the four-call Observer 42 control.
    obs={}
    for u in (0,1):
        R=[transport.m.frame(6,i) for i in range(2)]
        possible=[]
        for m in range(16):
            L=[R[u^(m>>i&1)] for i in range(4)]
            a=product(L[0],1,2);b=product(L[1],1,a)
            if a==product(R[u],1,2)==b:
                for x in range(64):
                    p=product(L[2],x,63)
                    assert p==product(L[3],x,p)==x
                possible.append(m)
        assert len(possible)==(4 if u else 8)
        obs['EU'[u]]=possible
    print('observer switches',obs,'normal+adverse service jobs',sum(1+len(v['data']) for v in runs)+len(ctrl))
    Path('data/service.json').write_text(json.dumps(dict(runs=runs,charts=charts,controls=ctrl,observer=obs),separators=(',',':'))+'\n')
if __name__=='__main__':run()
