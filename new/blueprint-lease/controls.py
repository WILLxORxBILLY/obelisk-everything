"""Original CLI and registered runtime controls. Every scored native job is also inverted."""
from run import *
from cost import policies
from itertools import combinations,permutations,product
def paired(n,mask):
    f=axes(n)
    for k,(i,j) in enumerate(combinations(range(0,n,2),2)):
        if mask>>k&1:
            for u,v in [(i,j),(j,i)]:
                f[u]^=3<<v;f[u+1]^=3<<v
    return f
def events():
    for n in (6,8):
        q=(21,4,8)
        for u in [0,1]:
            f=frame(n,u)
            base='EU'[u]+str(n)
            for name,s,k in list(policies())+[('Strict','stagger','data')]:
                yield base+name+s+k,Bank(n,f).emit(name,s,k),[1,u],True
            yield base+'Origin',Bank(n,f).emit('Origin'),[1,1-u],True
            for z in [1,15,51,60]:
                yield base+'entropy'+str(z),Bank(n,f).emit('Live','stagger','reuse',(31,2**n-1,z)),[1,dot(31,z)],True
        for fault in ['skip','miss','copy','move','swap','duplicate','extra','wrap','permutation','alias','cross','hole','timeout']:
            ok=int(fault in ('move','permutation'))
            yield 'Open'+str(n)+fault,Bank(n).emit(setup=fault,end=fault!='timeout'),[ok,ok],True
            if fault not in ('alias','cross','hole','timeout'):
                yield 'Live'+str(n)+fault,Bank(n).emit('Live','stagger',fault=fault),[ok,ok],True
        for fault,F in [('zero',[0]+axes(n)[1:]),('equal',[2]+axes(n)[1:]),('wrong',[3]+axes(n)[1:])]:
            yield 'Width'+str(n)+fault,Bank(n,F).emit(),[0,0],True
        m=(n//2)*(n//2-1)//2
        for i in range(1<<m):
            F=paired(n,i)
            want=[ref(F,1<<a,2<<a,1<<b) for a,b in combinations(range(0,n,2),2)]
            assert want==[int(i>>j&1) for j in range(m)]
            yield f'Panel{n}m{i}',Bank(n,F).emit('Panel'),[1]+want,i in [0,1,2**m-1]
        yield f'Panel{n}Eorder',Bank(n,axes(n)[2:]+axes(n)[:2]).emit('Panel'),[0]*(1+m),True
        yield f'Panel{n}U',Bank(n).emit('Panel'),[1,1]+[0]*(m-1),True
    for u in (0,1):
        for x in range(64):
            ok=int(x in (0,3,48,51))
            yield 'EU'[u]+'6erase'+str(x),Bank(6,frame(6,u)).emit('Sealed','stagger','reuse',(x,63,0),fault='damage'),[ok,0],x in (0,1,36,51)

def check(exe,case):
    name,(raw,m),expected,save=case
    zero=arr([0]*len(expected))
    tail=(' force('+zero+',0,other(packet,'+arr(expected)+'),0)\n').encode()
    hashes=[]
    with tempfile.TemporaryDirectory() as w:
        f=Path(w)/'control.obl'
        for op,rc in [(b'prove',0),(b'refute',2)]:
            data=raw+op+tail
            f.write_bytes(data)
            result=sp.run([exe,'run',f],capture_output=True)
            assert result.returncode==rc,(name,result.stderr[:200],result.stdout[:200])
            j=json.loads(result.stdout)['payload']
            assert j['input']['source_sha256']==sha(data)
            r=j['result']
            assert r['all_satisfied']==(rc==0) and r['values']['packet']==expected,(name,r['values']['packet'],expected)
            hashes.append(sha(data))
            if save and not rc:
                target=HERE/'native'/(name+'.obl')
                if '--record' in sys.argv:target.write_bytes(data)
                assert data==target.read_bytes()
    return dict(file=name,save=save,expected=expected,hashes=hashes,**m)

def lifecycle(host):
    for n in [6,8]:
        sources=[Bank(n).emit(m,s,k,fault=f)[0] for m,s,k,f in [
            ('Sealed','dual','data',''),('Live','stagger','reuse',''),('Live','stagger','data','copy')]]
        for budget in [0,1,2,3,17,511,512,1761,4095]:
            with session(host,sources[:1],budget) as issue:
                for _ in range(budget):assert issue(0,1,21,4,8)=='11'
                for _ in range(2):assert issue(0,1,21,4,8)=='REFUSED'
        for interrupt in [(0,0,21,4,8),(2,1,21,4,8),(0,1,1<<n,0,0),(8,1,1,1,1)]:
            with session(host,sources,10) as issue:
                assert issue(0,1,21,4,8)==issue(1,1,21,4,8)=='11'
                assert issue(*interrupt)==issue(0,1,21,4,8)=='REFUSED'
        with session(host,[Bank(n).emit(setup='extra')[0]],5,'OPEN 0') as issue:
            assert issue(0,1,21,4,8)=='REFUSED'
    print('Quotas 0 through boundary 4095 sampled on both ranks. Revocation, copied live result, malformed request, setup failure and close are terminal.')
def main(exe,host):
    with ThreadPoolExecutor(3) as pool:rows=list(pool.map(lambda c:check(exe,c),events()))
    archive('controls.jsonl',''.join(map(dump,rows)))
    print(len(rows),'native controls with all inversions,',sum(int(r['save']) for r in rows),'saved programs')
    print('All 72 zero-diagonal paired charts, U orientations and illegal orders. Full damaged return census 128 cases.')
    lifecycle(host)
if __name__=='__main__':main(*sys.argv[1:3])
