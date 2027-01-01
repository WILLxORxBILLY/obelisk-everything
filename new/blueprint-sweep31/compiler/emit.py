"""Native ordinal source generator. Explicit minimization is relative to the declared input domain."""
from barrier import liberal,optimal
from sweep import sys,json
from pathlib import Path
here=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(here.parent/'blueprint-derive/compiler'))
import tools25 as a
from circuits import Net
def program(inputs,gates,cases,minimize=False):
    t,src,jobs,out,cuts,taps=liberal(inputs,gates)
    assert cases and all(0<=k<1<<inputs for k in cases)
    if minimize:recipe,pivots=optimal(inputs,jobs,cases)
    else:recipe=[1<<i for i in range(inputs+1+len(jobs))];pivots=list(range(len(jobs)))
    net=Net(inputs)
    names=[1]+list(range(2,inputs+2))
    def span(mask):
        ans=0
        while mask:
            k=mask&-mask;mask^=k
            ans=net.gate('other',ans,names[k.bit_length()-1])
        return ans
    for i,(x,y) in enumerate(jobs):
        if i in pivots:w=net.gate('change',span(x),span(y))
        else:w=span(recipe[len(names)])
        names.append(w)
    wires=[span(z) for row in out for z in row]
    lines=a.model('E')
    for i in range(inputs+2):
        l=[i if i<2 else v>>(i-2)&1 for v in cases]
        lines.append(f'read r{i} = '+a.arr(l))
    ans=span(src[-1]);paid=0
    for i,(op,x,y) in enumerate(net.nodes,inputs+2):
        lines.append(f'read r{i} = {op}(r{x},r{y})')
        paid+=op=='change'
    if minimize:assert paid==len(pivots)
    pins=a.arr(f'r{i}' for i in range(2,inputs+2))
    lines+=['route = '+a.arr('r'+str(j) for j in wires),f'answer = [r{ans}]',
            f'prove covers({pins},r{ans})']
    return '\n'.join(lines)+'\n',dict(kept=pivots,paid=paid,other=len(net.nodes)-paid,positions=cuts),t

def verify():
    for j,(n,g) in enumerate([(2,[[0,1],[1,0],[2,3],[2],[4,5]]),
                             (3,[[1],[0,1],[0,3],[4,2],[5,2],[0,2]])]):
        for k in [False,True]:
            cases=list(range(1<<n))
            text,info,t=program(n,g,cases,k)
            name='Optimal' if k else 'Structural'
            print(name,j,len(text),info)
            r=a.lang(name+str(j),text)
            assert len(r['route'])==len(t.ops)*3
            if not k:baseline=r
            else:assert (baseline['route'],baseline['answer'])==(r['route'],r['answer'])
            for row,(x,answer) in enumerate(zip(zip(*r['route']),r['answer'][0])):
                vs=a.bits(row,n)
                for args in g:vs.append((1-vs[args[0]]) if len(args)==1 else vs[args[0]]&vs[args[1]])
                assert vs[-1]==answer
                z=0
                for q,(l,w,m,b) in enumerate(t.ops):
                    d=x[3*q]+2*x[3*q+1]+4*x[3*q+2]
                    assert d<=4
                    z^=((1<<d)-1)<<l
                    assert z&m==b
                assert not z
    a.save('evidence/rank.json',a.native)
    print('PASS structural and minimum products on both full input domains')
if __name__=='__main__':
    if sys.argv[1:]==['--test']:verify()
    else:sys.stdout.write(program(**json.load(sys.stdin))[0])
