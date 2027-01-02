"""Generate comparison and square checks straight from Research 27 headers."""
import ast, os, json, subprocess, tempfile
from pathlib import Path
from itertools import combinations
from math import comb, log2, sqrt
def rank(rows):
    piv={}
    for x in rows:
        while x:
            i=x.bit_length()
            if i not in piv:
                piv[i]=x
                break
            x^=piv[i]
    return len(piv)
def parity(x): return x.bit_count()%2
def test(path):
    def run(p):
        return subprocess.run([os.environ["B"],"run",p],capture_output=True,text=True)
    r=run(path)
    if r.returncode: raise RuntimeError(r.stderr[:500])
    result=json.loads(r.stdout)['payload']['result']
    assert result['all_satisfied']
    with tempfile.TemporaryDirectory() as parent:
        p=Path(parent)/'bad.obl'
        p.write_text(path.read_text().replace('prove force','refute force',1))
        bad=run(p)
        assert bad.returncode and 'did not match' in (bad.stdout+bad.stderr).lower(),bad.stderr[:400]
    print(path.name,len(result['judgments']),'judgments, reversal rejected')
def compile_panel(name,g):
    n=len(g)
    assert rank(g)==n
    P=[f'p{i}' for i in range(n)]
    L=[f'model Square{name} {{ port [{",".join(P)}] compare = {g} }}']
    # Signed words are in normal order. A doubled axis acts on two of three shares.
    m=8 if n==8 else 24
    base=g if n==8 else [row>>8 for row in g[:8]]
    for i in range(n):
        x=1<<(i%8)
        z=x|(base[i%8]&(x-1))
        if n==16:
            x=(x|(x<<8))<<(8*(i//8))
            z=(z|(z<<8))<<(8*(i//8))
        def letters(a,t):return ''.join(t if a>>j&1 else 'I' for j in range(m))
        L.append(f'j{i} = word("{letters(x,"X")}","{letters(z,"Z")}")')
    # Polar samples, one explicit turn and produce per ordered edge or miss.
    pairs=list(combinations(range(n),2))
    L.append('case basis = ['+','.join(P)+']')
    L.append(f'read zero = {[0]*n}')
    for i in range(n):
        L.extend([f'read row{i} = {[(g[i]>>j)&1 for j in range(n)]}',
                  f'prove force(zero,0,other(row{i},compare(p{i},basis)),0)'])
    checks=[]
    for i,j in [(i,i) for i in range(n)]+pairs:
        hit=(g[i]>>j)&1
        L.append(f'w{i}x{j} = '+(f'j{i}' if i==j else f'enact(j{i},j{j})'))
        w=f'w{i}x{j}'
        checks.append((f'enact(enact({w},{w}),"sign")',int(n==8) if i==j else hit))
        if i!=j:
            # A probe seeing the actor detects the turn. Probe the sum on a hit.
            k=next(k for k in range(n) if g[i]>>k&1)
            checks.append((f'compare(p{k},turn(p{i},p{j}))',hit^((g[j]>>k)&1)))
            checks.append((f'compare(p{i},produce(p{i},p{j}))',hit))
    L+=['read measured = ['+','.join(t for t,v in checks)+']',f'read expected = {[v for t,v in checks]}',
        f'read flat = {[0]*len(checks)}','prove force(flat,0,other(measured,expected),0)']
    if n==8:
        a,b,c,d=(0,1,6,3) if name[0]=='E' else (0,3,0,4)
        events=[];signs=[]
        for x,y,t in __import__('itertools').product((0,1),repeat=3):
            r=(a,b)[x];v=(c,d)[y]
            events.append(f'compare(p{r},p{v})')
            actor=f'enact(j{r},"inv")' if t else f'j{r}'
            signs.append(f'enact(enact({actor},j{v}),"sign")')
        L+=['read events = ['+','.join(events)+']','read products = ['+','.join(signs)+']',
            'read actual = change(events,products)','read expectedHit = [0,0,0,0,0,0,1,1]',
            'read expectedFlip = [0,0,0,0,0,0,0,1]',
            'prove force(zero,0,other(events,expectedHit),0)',
            'prove force(zero,0,other(actual,expectedFlip),0)',
            'prove force(events,1,actual,"free")','refute covers(events,actual)']
    path=Path(name+'.obl')
    path.write_text('\n'.join(L)+'\n')
    test(path)
    # The polar pairing on a cut of the record is the inverse Gram matrix.
    inv=[next(x for x in range(1<<n) if sum(parity(x&r)<<j for j,r in enumerate(g))==1<<i) for i in range(n)]
    cuts=[]
    for k in range(n+1):
        cuts.append(rank([r>>k for r in inv[:k]]))
    print(name,'ordered prefix widths',cuts,'line integral',sum(cuts))
    s=cuts[n//2]
    eps=1/4
    for q in range(1,s+2):
        exact=sum(comb(s,i) for i in range(q))
        from math import ceil
        bound=ceil(max((1-eps**2)*2**k*(q-k/2-log2(1+eps/sqrt(1-eps**2)))/(q+1) for k in range(s+1)))
        print('precision',q,'exact',exact,'robust',bound)
    return cuts
if __name__=='__main__':
    assert __debug__
    for t in 'EU':
        p=Path(os.environ['SRC'])/(t+'.obl')
        test(p)
        g=ast.literal_eval(p.read_text().splitlines()[0].split('compare = ')[1].split('}')[0])
        compile_panel(t+'8',g)
        compile_panel(t+'16',[r<<8 for r in g]+g)
