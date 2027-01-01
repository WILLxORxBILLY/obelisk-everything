"""Two separate uses of the same three physical addresses, replicated as value tests."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from native import *
def build_live(plan,w,neg):
    name,tag,seed,setup,I,probe,base=plan
    p=next(o for o in banks if o['tag']==tag and o['h']==seed)
    init=tags[tag]+[seed]
    U=['p'+str(i) for i in range(9)]
    lines=header('Live',init)
    def put(expr):
        y='v'+str(len(lines));lines.append(y+' = '+expr);return y
    def cmp(a,b):return put(f'compare({a},{b})')
    def add(a,b):return put(f'other({a},{b})')
    def prod(a,b):return put(f'change({a},{b})')
    def mul(a,b):return put(f'enact({a},{b})')
    def sign(w):return put(f'enact({w},"sign")')
    for a,c in p['ops']+setup:U[c]=put(f'turn({U[a]},{U[c]})')
    slots=[p['final'].index(x) for x in H]
    h=[U[i] for i in slots]
    one=cmp(h[0],h[1])
    def pulse(start,bit):
        d=add(one,bit)
        return put(f'braid({start},[{d},{d},{d}])')
    triple=put(vec([U[i] for i in I]))
    def read(t):return add(cmp(t,U[probe]),one) if base else cmp(t,U[probe])
    # Same address role can carry either the prediction or two signed samples.
    # Native fixtures fan out immutable values for independent comparisons.
    P=triple
    x=U[7]
    minus=put('word("-IIIIIIII")')
    M=put(lit(128))
    if neg:M=mul(minus,M)
    T=pulse(triple,sign(M))
    A=[put(lit(y)) for y in H]
    for e in w[:4]+[4]+w[4:]:
        a=h[e];hit=cmp(a,x)
        # An actor profile is compared with all required roles.
        t=[cmp(x,y) for y in h]
        n=[add(t[1],t[4]),add(one,add(t[2],t[4])),add(t[3],t[4])]
        suffix=[reduce(add,n[i:]) for i in range(3)]
        r=reduce(add,[prod(add(one,cmp(a,h[i])),suffix[i]) for i in range(3)])
        P=pulse(P,prod(hit,r))
        x=put(f'turn({a},{x})')
        if e!=4:M=mul(A[e],M)
    X=mul(minus,M)
    pred=read(P)
    outputs=[P,pulse(T,sign(M)),pulse(T,sign(X))]
    Y=mul(A[3],mul(A[3],M))
    twin=read(pulse(T,sign(Y)))
    bits=[pred]+[read(t) for t in outputs[1:]]
    for j,(v,o) in enumerate(zip(outputs,bits)):
        lines.append(f'back{j} = '+pulse(v,o))
    lines+=['startmeter = '+triple,'read answers = '+vec(bits),'read phase = '+vec(bits[1:]),
            'read ordinary = '+vec([pred,pred]),'read twin = '+vec([bits[1],twin]),
            'read demanded = [0,1]','prove covers(phase,demanded)','refute covers(ordinary,demanded)','refute covers(twin,demanded)']
    return '\n'.join(lines)+'\n'
if __name__=='__main__':
    dig=hashlib.sha256();N=0
    for plan in json.load(open('online.json'))[:10]:
        for j,(w,g,s) in enumerate(words()):
            for neg in [0,1]:
                src=build_live(plan,w,neg);dig.update(src.encode())
                if plan[2]==96 and w==[0,1,2,3,3,0,1,2] and neg:file(plan[1]+'Live',src)
                if len(sys.argv)>1:
                    v,n,c=run(src)
                    assert n==3 and v['answers']==[s,s,s^1]
                    assert v['back0']==v['back1']==v['back2']
                    # Test returned profiles by all comparison coordinates independently.
                    def coord(a):
                        if a['kind']=='port':return a['id']
                        return a['coord']
                    V=tags[plan[1]]+[plan[2]]
                    for l,r in zip(v['startmeter'],v['back0']):
                        if l['kind']=='port':
                            assert r['answers']==[b(V[coord(l)],y) for y in V]
                        else: assert coord(l)==coord(r)
                    N+=1
                    if j==0 and not neg:run(src,True)
        print(plan[1],plan[2],c if len(sys.argv)>1 else 'generated',flush=True)
    print('PASS live source corpus',dig.hexdigest(),N)
