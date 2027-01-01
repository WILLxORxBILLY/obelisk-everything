"""One .obl walk covering all 150 directed requests on the signed target cover."""
from sparse import V,bit,act,totoggle
from gate import Gate,plans,B,match,arr,rows,PROBES
from verify import trial,word,cross,rank,record,dump,bill
import sys
def euler():
    todo={(r,z):list(V) for r in range(1,32) if r.bit_count()%2==0 for z in range(2)}
    ans=[]
    def walk(r,z):
        while todo[r,z]:
            i=todo[r,z].pop()
            walk(act(r,i),z^totoggle(r,i))
            ans.append(i)
    walk(5,0)
    assert len(ans)==150 and not any(todo.values())
    return ans[::-1]
route=euler()
def compile_tour():
    p=next(x for x in plans() if x['label']=='tenE096ABC')
    g=Gate(p)
    g.chart()
    g.phase='install'
    for n,(i,j) in enumerate(p['schedule'][:5],1):g.step(n,i,j)
    g.snapshot('installed',p['installed'])
    g.phase='access'
    for i,b in PROBES.items():
        g.let(f'probe{i}',f'other({g.x[p["slots"][0]]},{g.x[p["slots"][b]]})')
    g.phase='test'
    checks=[]
    for n,l in enumerate(route,6):
        g.step(n,p['slots'][l],7,l)
        checks.append(g.z)
    g.let('lift',arr(checks))
    g.snapshot('beforeUndo',p['installed'])
    g.let('closing',f'enact({g.w[7]},"sign")')
    g.phase='restore'
    for n,(i,j) in enumerate(p['schedule'][-5:],156):g.step(n,i,j,undo=True)
    g.snapshot('home',p['initial'])
    g.let('sections',match([f'enact({x},"sign")' for x in g.w],[0]*9))
    exp=[];hits=[]
    r,z=5,0
    for i in route:
        hits.append(bit(r,i))
        z^=totoggle(r,i)
        r=act(r,i)
        exp.append(z)
    assert (r,z)==(5,0)
    g.lines+=['prove covers([0,0,0,0,0],[1,roots,gram,installed,beforeUndo])',
        'prove force('+arr([0]*150)+',0,other('+arr(g.hits)+','+arr(hits)+'),0)',
        'prove force('+arr([0]*150)+',0,other(lift,'+arr(exp)+'),0)',
        'prove covers([0,0,0,0],[1,home,sections,other(1,closing)])']
    return g,('\n'.join(g.lines)+'\n').encode()
def verify(exe,write):
    g,src=compile_tour()
    record('native/Tour.obl',src,write)
    res,job=trial(exe,src,'Tour')
    v=res['values']
    assert res['space']['rank']==8
    bank=g.p['initial'][:]
    signs=[0]*9
    expected=rows(bank)
    received=set()
    data=[]
    z=0
    for n in range(1,161):
        inside=6<=n<=155
        if inside:
            l=route[n-6]
            i,j=g.p['slots'][l],7
            state=(bank[7],signs[7],l)
            assert state not in received
            received.add(state)
            data.append([bank[7],signs[7],z,l])
        else:i,j=g.p['schedule'][n-1 if n<6 else n-161]
        h=v[f'h{n}']
        assert h==B(bank[i],bank[j])==(expected[i]>>j&1)
        if h:
            signs[j]^=signs[i]^cross(bank[j],bank[i])^(cross(bank[i],bank[i]) if n>=156 else 0)
            bank[j]^=bank[i]
        if inside:
            z=v['lift'][n-6]
            data[-1].extend([h,bank[7],signs[7],z])
        expected=rows(bank)
        assert v[f'G{n}']['adjacency']==expected and rank(expected)==8
        assert v[f'w{j}v{n}']==word(bank[j],signs[j])
        assert v[f'p{j}v{n}']['answers']==[B(bank[j],x) for x in g.p['initial']]
    assert len(received)==150 and not any(signs) and bank==g.p['initial']
    assert len({(x[0],x[2],x[3]) for x in data})==150
    assert sum(x[4] for x in data)==80
    job.update(edges=data,cost=bill(g))
    record('evidence/tour.json',dump(job)+b'\n',write)
    print('Tour.obl covers each actual signed state × actor exactly once. 150 requests, 80 hits, 70 refusals.')
    print('Rank 8 at all 160 transitions including setup and teardown. Signed memory and all nine original slots restored.')
    print('Native verdicts',len(job['flips']),'independent flips. Bytes',len(src))
if __name__=='__main__':verify(sys.argv[1],'--write' in sys.argv)
