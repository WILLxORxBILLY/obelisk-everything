"""Order-free comparison bank and commutator syndrome. Python 3.10+, standard library."""
from itertools import combinations, permutations, product
from pathlib import Path
from hashlib import sha256
import sys,json,subprocess
assert __debug__
exe=Path(sys.argv[1]).resolve()
pins=Path(sys.argv[2]).resolve()
out=Path(sys.argv[3]);out.mkdir(exist_ok=True,parents=True)
sys.path.insert(0,str(pins))
import hosts
h=hosts.Cone3D(4)
edges=sorted((h.y[h.partner[x]],h.y[x]) for x in h.sites if x[0]=='E' and h.y[x]!=h.y[h.partner[x]])
assert edges==list(combinations(range(4),2))
cases=[(perm,k) for perm in permutations(range(4)) for k in range(5)]
def generate(fault):
    # The only addresses supplied are incidence requests. Two paths share each register.
    code=['model AllOrders { port [a,b] compare = [[0,1],[1,0]] }']
    def read(name,x):code.append('read '+name+' = ['+','.join(map(str,x))+']')
    read("one",[1]*len(cases))
    read("zero",[0]*len(cases))
    for e,(i,j) in enumerate(edges):
        code+=[f'r{e}n0 = [a,b]']
        for step in range(1,4):
            code+=[f'r{e}n{step} = braid(r{e}n{step-1},[0])']
        addr=[]
        for p,k in cases:
            s=int(i in p[:k])+int(j in p[:k])
            if fault and e==0:s+=int(i in p[:k])
            addr.append(f'r{e}n{s}')
        for x in 'ab':
            read(f'{x}{e}',[f'compare({x},{r})' for r in addr])
        code+=[f'read v{e} = change(a{e},b{e})']
        read(f'ideal{e}',[int((i in p[:k])!=(j in p[:k])) for p,k in cases])
        code+=[f'prove force(one,1,other(v{e},ideal{e}),0)']
    acc=['zero']*3
    for e in range(6):
        c=f'v{e}'
        for j in range(3):
            u=acc[j];acc[j]=f's{e}b{j}'
            code+=[f'read {acc[j]} = other({u},{c})']
            if j<2:
                code+=[f'read c{e}b{j} = change({u},{c})']
                c=f'c{e}b{j}'
    for j in range(3):
        read(f'w{j}',[k*(4-k)>>j&1 for p,k in cases])
        code.append(f'prove force(one,1,other({acc[j]},w{j}),0)')
    # Can visibility alone certify receipt of both notifications for the final reset?
    # Query is per incident register. Access first slot against a repairs it.
    read('close',[int(0 in p[:k] and 1 in p[:k]) for p,k in cases])
    code+=['refute covers(v0,close)','prove covers([v0,a0],close)']
    return '\n'.join(code)+'\n'
def run(label,source,rc):
    path=out/(label+'.obl');path.write_text(source)
    def once():
        r=subprocess.run([exe,'run',path],capture_output=True)
        assert r.returncode==rc,(r.stderr,r.stdout[:260])
        return r.stdout
    raw=once()
    assert raw==once()
    data=json.loads(raw)['payload']
    assert data['input']['source_sha256']==sha256(path.read_bytes()).hexdigest()
    (out/(label+'.json')).write_bytes(raw)
    js=data['result']['judgments']
    bad=[j['index'] for j in js if not j['satisfied']]
    print(label,'judgments',len(js),'rejected',bad)
    return js,bad
a,bad=run("AllOrders",generate(False),0)
assert len(a)==11 and not bad and a[9]['evidence']['collision']==[0,2]
assert run("Duplicate",generate(True),2)[1]==[0,6,7,8,10]
# Independent exhaustive inverse: all simple graphs through n=6.
for n in range(2,7):
    E=list(combinations(range(n),2))
    total=0
    for w in product((0,1),repeat=len(E)):
        deg=[sum(v for v,e in zip(w,E) if i in e) for i in range(n)]
        if len(set(deg))>1:continue
        if len({deg[i]+deg[j]-2*b for (i,j),b in zip(E,w)})==1:
            assert len(set(w))==1
            total+=1
    assert total==2
print('Order test: 24 permutations x 5 cuts. Singleton/doubleton uniqueness on 33866 simple labelled graphs.')
