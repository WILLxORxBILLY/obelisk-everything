"""From the full mass fibre to a reversible two-bit affine gate for each arriving number."""
from fold import *
from native import replay
from itertools import permutations
def source():
    lines=['model Evidence {',' port [a,b]',' compare = [[0,1],[1,0]]','}',
           'z = other(a,a)','positive = other(a,b)',
           'case inside = [turn(positive,a),a]','case outside = [a,a]',
           'case undo = [turn(positive,turn(positive,a)),a]',
           'read claimed = [1,1]','read paid = [1,0]',
           'refute covers([claimed,compare(a,undo),compare(b,undo)],paid)',
           'prove covers([compare(a,inside)],paid)',
           'prove force(paid,1,compare(a,inside),1)',
           'prove force(paid,0,compare(a,inside),0)',
           'prove covers([claimed],[compare(a,undo),compare(b,undo)])',
           'read steps = [0,1,1,0]','read visible = [1,1,1,1]',
           'refute covers([visible],steps)']
    data=sorted(set(zip(O[:,3]//16,O[:,4]//16,O[:,9],H[:,3]>0)))
    f,g=json.loads(Path('certificates/sign.json').read_text())
    R=dict(f);Z={(u,v):i for u,v,i in g}
    gates={}
    for v in set(t[1] for t in data):
        gates[v]=next(p for p in permutations(range(4)) if
                      all(p[R[x]]==Z[x,v] for x,y,t,z in data if y==v))
    out={}
    for k in set(t[2] for t in data):
        out[k]=next(p for p in permutations(range(4)) if
                  all((p[Z[x,v]]==0)==z for x,v,t,z in data if t==k))
    def put(n,f):
        lines.append('read '+n+' = ['+','.join(str(int(f(*r))) for r in data)+']')
    put('blank',lambda *args:0)
    put('want',lambda u,v,t,z:z)
    for h in range(2):put('u'+str(h),lambda u,v,t,z:R[u]>>h&1)
    for name,ctrl,pre in [('v',lambda v,t:gates[v],'u'),('w',lambda v,t:out[t],'v')]:
        for j in range(2):
            k=name+str(j)
            for b in [0,1,2]:
                put(k+'m'+str(b),lambda u,v,t,z:(ctrl(v,t)[b]^(ctrl(v,t)[0] if b else 0))>>j&1)
            lines.append(f'read {k} = other({k}m0,other(change({pre}0,{k}m1),change({pre}1,{k}m2)))')
            put(k+'check',lambda u,v,t,z:(Z[u,v] if name=='v' else out[t][Z[u,v]])>>j&1)
            lines.append(f'prove force(blank,0,other({k},{k}check),0)')
    put('one',lambda *args:1)
    lines.extend(['read yes = change(other(one,w0),other(one,w1))',
        'prove force(blank,0,other(yes,want),0)','refute covers([blank],want)',
        'prove covers([w0,w1],want)','refute covers([v0,v1],want)'])
    return ('\n'.join(lines)+'\n').encode()
if __name__=='__main__':
    p=Path('Evidence.obl')
    if '--write' in sys.argv:p.write_bytes(source())
    assert p.read_bytes()==source()
    replay(p)
