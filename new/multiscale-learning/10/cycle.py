"""Turn-only compiler on fixed actors and live grades. No assignment of intermediate truth bits."""
from pathlib import Path
from itertools import combinations,permutations,product
from collections import deque,Counter
import subprocess,json
from search import tab
from native import E
letters='abcdefgh'
basis=(1,2,10,17,63)
def evaluate(w,s,x):
    for c in w:
        i=letters.index(c) if c in letters else x[int(c)]
        s=tab[i][s]
    return s

# All ten letter transpositions as conjugates of an original port.
def change():
    routes={1<<k:(c,'') for k,c in enumerate(letters)}
    todo=deque(routes)
    while todo:
        v=todo.popleft()
        a,w=routes[v]
        for i,c in enumerate(letters):
            z=tab[i][v]
            if z not in routes:
                routes[z]=(a,w+c)
                todo.append(z)
    trans={}
    for i,j in combinations(range(5),2):
        a,w=routes[basis[i]^basis[j]]
        code=w[::-1]+a+w
        assert all(evaluate(code,v,[])==basis[j if k==i else i if k==j else k] for k,v in enumerate(basis))
        trans[i,j]=code
    return trans
def swap(i,j):
    if i==j:return ''
    return changes[tuple(sorted([i,j]))]
changes=change()
def letterword(w):
    return w.replace('X','0').replace('Y','1')
def sub(w,inputs):
    return ''.join(str(inputs[int(z)]) if z.isdigit() else z for z in w)
def pair(i,j,ctrl):
    # Move the two letters to positions 0,1 in whichever order is cheaper.
    opts=[]
    for a,b in [(i,j),(j,i)]:
        s=swap(a,0)+swap(a if b==0 else b,1)
        opts.append(s+sub(short[len(ctrl)],ctrl)+s[::-1])
    return min(opts,key=len)
def comm(s,t):return s+t+s[::-1]+t[::-1]
def three(i,j,k,ctrl):
    if len(ctrl)<=2:
        return pair(i,j,ctrl)+pair(i,k,ctrl)
    h,l=sorted(set(range(5))-{i,j,k})
    m=len(ctrl)//2
    # Determine the order convention by interchange checked on the five letters.
    w=comm(three(i,h,j,ctrl[:m]),three(i,l,k,ctrl[m:]))
    return orient(w,ctrl,{i:j,j:k,k:i})
def orient(w,c,p):
    x=[1]*(max(c)+1)
    expected=[basis[p.get(j,j)] for j in range(5)]
    for u in [w,w[::-1]]:
        if [evaluate(u,v,x) for v in basis]==expected:return u
    raise AssertionError
def toggle(k):
    if k<3:return short[k]
    # Search relabelings of a conditional single and a conditional double swap.
    if k<=4:
        m=k//2
        opts=[]
        for i,j,k1,l in permutations(range(4)):
            w=comm(pair(i,j,list(range(m))),pair(i,k1,list(range(m,k)))+pair(j,l,list(range(m,k))))
            if [evaluate(w,v,[1]*k) for v in basis[:2]]==[2,1]:opts.append(w)
        return min(opts,key=len)
    # Product of two rotations, both conditional on the whole lower prefix.
    c=list(range(k))
    for a,b,d in permutations(range(4),3):
        u=three(0,1,2,c)
        w=u+three(a,b,d,c)
        if [evaluate(w,v,[1]*k) for v in basis[:2]]==[2,1]:return w
    raise AssertionError
def test():
    paths=[]
    for k in range(9):
        w=toggle(k)
        for x in product(range(2),repeat=k):
            out=[evaluate(w,v,x) for v in basis]
            expected=list(basis)
            if all(x):
                expected[:2]=[2,1]
                if k>=3:expected[2:4]=[17,10]
            assert out==expected,(k,x,out)
        paths.append(len(w))
    return paths
def native(n):
    path=Path('Orbit.obl')
    lines=Path('Lift.obl').read_text().splitlines()[:4]
    checks=['read unit = [1]']
    digits=['p0']*n
    state=[1]*n
    names={}
    def emit(op,args,expected):
        z='z'+str(len(names))
        lines.append(f'{z} = {op}({args})')
        names[z]=expected
        return z
    def observe(number):
        for i in range(n):
            v=number>>i&1
            assert state[i]==1<<v
            a=emit('compare',f'[{digits[i]}],[p0]',v)
            checks.extend([f'read q{len(checks)} = [{a}]',f'prove force(unit,1,q{len(checks)},{v})'])
    words=[toggle(i) for i in range(n)]
    def run(wlist,i):
        for c in wlist:
            if c in letters:
                j=letters.index(c);source='p'+str(j);val=j
            else:
                j=int(c);assert j<i
                source=digits[j];val=state[j]-1
            state[i]=tab[val][state[i]]
            digits[i]=emit('turn',source+','+digits[i],state[i])
    # Forward chain is one repeated word. No literal state or feedback selected by a host.
    for j in range(1,2**n+1):
        for i in reversed(range(n)):run(words[i],i)
        observe(j%(2**n))
    # Reverse the whole chain on its own live output.
    for j in range(1,2**n+1):
        for i in range(n):run(words[i][::-1],i)
        observe((-j)%(2**n))
    checks.append('refute force(unit,1,q1,0)')
    path.write_text('\n'.join(lines+checks)+'\n')
    p=subprocess.run(['obelisk-lang','run',path],capture_output=True,text=True)
    assert p.returncode==0,p.stderr[:300]
    result=json.loads(p.stdout)['payload']['result']
    assert result['all_satisfied'] and len(result['judgments'])==len(checks)//2
    for k,v in names.items():
        item=result['values'][k]
        assert (item['coord'] if type(item)==dict else item)==v
    return dict(native_judgments=len(result['judgments']),all_intermediates=len(names),state_words=words,
                turns_per_lap=sum(map(len,words)),registers=n)
if __name__=='__main__':
    short=[letterword(e['word']) for e in json.load(open('words.json'))]
    print(json.dumps(dict(alphabet=basis,transpositions={str(i)+str(j):v for (i,j),v in changes.items()},
                          lengths=test(),**native(4)),indent=2))
