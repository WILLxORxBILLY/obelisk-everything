from itertools import combinations,product
from collections import deque,Counter
from fractions import Fraction
from pathlib import Path
import sys,json,subprocess,tempfile,hashlib
V=tuple(range(4))
edges=list(combinations(V,2))
start=tuple(x+1 for x in V)
def step(x,e,positive=True):
    i,j=e
    return tuple((1 if v*(1 if positive else -1)>0 else -1)*(i+j+2-abs(v)) if abs(v)-1 in e else -v for v in x)
def bfs(positive):
    W={start:()};q=deque([start])
    while q:
        x=q.popleft()
        for k,e in enumerate(edges):
            y=step(x,e,positive)
            assert step(y,e,positive)==x
            if y not in W:
                W[y]=W[x]+(k,);q.append(y)
    return W
def program(W):
    pins='a b c d'.split()
    lines=['model Carrier { port [a,b,c,d] compare = [[0,1,1,1],[1,0,1,1],[1,1,0,1],[1,1,1,0]] }']
    def op(s):
        key='v'+str(len(lines));lines.append(key+' = '+s);return key
    axes=[op('other('+pins[i]+','+pins[j]+')') for i,j in edges]
    out=[]
    for w in W:
        active=pins[:]
        for k in w:
            active=[op(f'turn({axes[k]},{x})') for x in active]
        for x in active:
            out.extend(op(f'compare([{x}],[{y}])') for y in pins)
    return '\n'.join(lines+['read observed = ['+','.join(out)+']'])+'\n'
def main():
    W=bfs(True)
    assert len(W)==192 and len(bfs(False))==24
    code={tuple((-1)**(b^u*q^v*p)*(i+1) for i,(p,q) in enumerate(product(range(2),repeat=2))):(b,u,v)
          for b,u,v in product(range(2),repeat=3)}
    pure={x:w for x,w in W.items() if tuple(map(abs,x))==start}
    assert set(pure)==set(code)
    for x,w in pure.items():print(code[x],''.join('+' if v>0 else '-' for v in x),len(w),w)
    print('pure histogram',sorted(Counter(map(len,pure.values())).items()))
    prog=program(pure.values())
    if '--write' in sys.argv:Path('Carrier.obl').write_text(prog)
    assert Path('Carrier.obl').read_text()==prog
    if len(sys.argv)>1:
        data=json.loads(subprocess.check_output([sys.argv[1],'run','Carrier.obl']))['payload']
        z=list(map(int,data['result']['values']['observed']))
        assert data['input']['source_sha256']==hashlib.sha256(prog.encode()).hexdigest()
        assert z==[int(i!=j) for _ in range(8) for i in V for j in V]
        print('PASS 128 native grade readings identical')
    # Optimal worst-case score c=(1+sqrt(1/2))/2, p=1-c, pc=1/8
    # Represent a+b*sqrt(2) by the pair (a,b).
    def mul(x,y):
        a,b=x;c,d=y
        return (a*c+2*b*d,a*d+b*c)
    p=(Fraction(1,2),Fraction(-1,4))
    c=(Fraction(1,2),Fraction(1,4))
    assert mul(p,c)==(Fraction(1,8),0)
    assert mul((c[0]-p[0],c[1]-p[1]),(c[0]-p[0],c[1]-p[1]))==(Fraction(1,2),0)
    for n in range(8):
        sig=[(-1)**((n&v).bit_count()%2) for v in [1,3,5,7]]
        W=[sum(z*(-1)**((j&k).bit_count()%2) for j,z in enumerate(sig)) for k in V]
        assert W[n//2]==4*(-1)**(n%2) and sum(z*z for z in W)==16
    print('Walsh readout 8 labels and exact quadratic score identity')
    S={0,1,3,5,7};assert len({a^b for a,b in product(S,repeat=2)})==8
if __name__=='__main__':main()
