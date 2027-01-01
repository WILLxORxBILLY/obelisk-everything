"""Output transducers. One binary route + 45m bits of spellings. No H input."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from obtain import *
from itertools import combinations
def scan(path):
    C=columns(path)
    return C,Span(bits(C,max(v.bit_length()for v in C))).cols
def effective(z):return cell['signs'][z]
def ingest(path,tape):
    m,_,_=parse(path)
    if len(tape)!=45*m or set(tape)-{'0','1'}:raise ValueError('input')
    Z=[]
    for t in range(0,len(tape),45):
        p=tape[t:t+45];w=''
        for i in range(0,45,5):
            a=p[i:i+5]
            if a.count('1')!=1:raise ValueError('onehot')
            w+=abc[a.index('1')]
        if w not in words:raise ValueError('history')
        z=pack(pair(traces[w][k-1]['post'],h)for k,h in [(2,68),(3,103),(6,103),(7,68)])
        assert z==cell['labels'][words.index(w)]
        Z.append(z)
    return Z
def tape(zs):
    return ''.join(str(int(a==b))for z in zs for a in words[cell['representatives'][z]] for b in abc)
def subsets(C,d):
    # Preorder independent supports, without exploring dead subtrees.
    todo=[()]
    while todo:
        S=todo.pop()
        if S:yield S
        if len(S)<d:
            B=Span(C[i]for i in S)
            for i in range(len(C)-1,S[-1] if S else -1,-1):
                if B.reduce(C[i])[0]:todo.append(S+(i,))
def keys(mode,C,R,d):
    if mode=='now':
        for k in range(1,min(len(R),d)+1):
            for S in combinations(range(len(R)),k):yield sum(1<<i for i in S)
    elif mode=='future':
        for S in subsets(C,d):
            for values in product(range(1,15),repeat=len(S)):
                yield sum(v<<(4*i)for i,v in zip(S,values))
    elif mode=='mixed':
        for m in range(1,1<<(4*len(C))):yield m
    else:raise ValueError('mode')
def terms(mode,path,d):
    # Gate list with named masks. 's' is local input, 'r' is an XOR on signs,
    # 'b' is an index of the answer basis. Remove one raw factor at a time.
    C,R=scan(path)
    for m in keys(mode,C,R,d):
        # For a new last site remove a factor on that site.
        i=m.bit_length()-1;v=m^(1<<i)
        name=('r' if mode=='now' else 'x')+str(i)
        yield m,(('b'+str(v),name) if v else (name,))
def joint(mode,path,Z,d):
    if d<1:raise ValueError('order')
    C,R=scan(path)
    z=sum(v<<(4*i)for i,v in enumerate(Z))
    if mode=='now':
        q=pack(effective(i)for i in Z);z=pack(dot(row,q)for row in R)
    return (int(z&m==m)for m in keys(mode,C,R,d))
def rows(mode,path,d):
    # Stream the opcodes of the actual named product DAG as readable text.
    C,R=scan(path)
    if mode=='now':
        for i in range(len(C)):
            a,b,c,e=['x'+str(4*i+j)for j in range(4)]
            yield f'g{i} = (1+{b}) * ({a}+{e})'
            yield f'h{i} = ({a}+{e}+g{i}) * (1+{a}+{c}+{e})'
            yield f'q{i} = {a}+{b}+{c}+{e}+h{i}'
        for i,r in enumerate(R):yield f'r{i} = '+'+'.join('q%d'%j for j in indices(r))
    for m,parents in terms(mode,path,d):
        yield f'b{m} = '+' * '.join(parents)
def execute(mode,path,Z,d):
    # Validate execution and topological availability of every reference in this DAG.
    C,R=scan(path);w={}
    for i,z in enumerate(Z):
        a,b,c,e=[z>>j&1 for j in range(4)]
        for j,v in enumerate((a,b,c,e)):w['x'+str(4*i+j)]=v
        if mode=='now':
            g=(1^b)&(a^e);h=(a^e^g)&(1^a^c^e)
            w['q'+str(i)]=a^b^c^e^h
    if mode=='now':
        for i,r in enumerate(R):w['r'+str(i)]=reduce(xor,(w['q'+str(j)]for j in indices(r)))
    for m,p in terms(mode,path,d):
        v=reduce(int.__and__,(w[n]for n in p))
        w['b'+str(m)]=v
        yield v
def price(mode,path,d):
    C,R=scan(path)
    if mode=='now':
        import math
        return 2*len(C)+sum(math.comb(len(R),k) for k in range(2,min(d,len(R))+1))
    if mode=='mixed':return (1<<(4*len(C)))-1-4*len(C)
    if mode=='future':return sum(14**len(S) for S in subsets(C,d))-4*len(C)
    raise ValueError('mode')
def query(path,Z,calls):
    # One common local future per site, output actual folds and terminal.
    for i,a in calls:
        if not 0<=i<len(Z)or not 0<=a<5:raise ValueError('action')
        p=cell['states'][Z[i]];u=[1,16,32,4,33][a]
        Z[i]=cell['states'].index(p^(u*pair(u,p)))
    return exchange(path,[effective(z)for z in Z],xor)
def answer(mode,s,d=None):
    if mode not in ('now','future','mixed','query'):raise ValueError('mode')
    if set(s)-{'0','1'}:raise ValueError('alphabet')
    m=s.find('0');n=s.find('0',m+1)-m-1
    if m<1 or n<0:raise ValueError('prefix')
    k=3*m+1+n*(1+(2*m-1).bit_length())
    path=s[:k];Z=ingest(path,s[k:k+45*m]);tail=s[k+45*m:]
    if mode=='query':
        w=max(1,(m-1).bit_length())+3
        if len(tail)%w:raise ValueError('truncated')
        calls=[(int(tail[i:i+w-3],2),int(tail[i+w-3:i+w],2))for i in range(0,len(tail),w)]
        return query(path,Z,calls)
    if tail:raise ValueError('extra')
    return joint(mode,path,Z,m if d is None else d)
if __name__=='__main__':
    sys.set_int_max_str_digits(0)
    task,mode=sys.argv[1:3]
    p=sys.stdin.read().rstrip('\n')
    try:
        if task=='run':
            result=answer(mode,p)
            sys.stdout.write('1')
            for v in result:sys.stdout.write(str(v))
            print()
        elif task in ['compile','price']:
            m=parse(p)[0]
            if task=='price':print('1'+format(price(mode,p,m),'b'))
            else:
                for row in rows(mode,p,m):print(row)
        else:raise ValueError('option')
    except ValueError:print(0)
