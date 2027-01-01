"""Generate Hit.obl directly from the 512 trace. No acceptance table is input."""
import sys
from pathlib import Path

if not __debug__: raise RuntimeError
here = Path(__file__).resolve().parent
B = [36,20,11,4,2,1]
D = [32,16,8,52,10,9]
def arr(t): return '['+','.join(map(str,t))+']'
def add(t):
    if len(t)==1: return t[0]
    k=len(t)//2
    return f'other({add(t[:k])},{add(t[k:])})'
def mul(t):
    if len(t)==1: return t[0]
    return f'change({t[0]},{mul(t[1:])})'
def build():
    t=list(map(int,(here.parents[1]/'cycle/winner.txt').read_text().strip()))
    c=t[:]
    out=['# Hit, return, and two reversible-walk observation tests. Inputs are the current differences.',
         'model Hit {',' port [p0,p1,p2,p3,p4,p5]',
         ' compare = '+arr(arr(v>>k&1 for k in range(6))for v in B),'}']
    goals=[]
    def read(a,b):out.append(f'read {a} = {b}')
    def eq(name,tests):
        u='zero'
        for i in tests:u=f'branch({i},one,{u})'
        read(name,u)
        goals.append(f'prove force(zero,0,{name},0)')
    for i in range(64):
        out.append(f'v{i} = '+(add([f'p{k}'for k in range(6)if i>>k&1])if i else 'other(p0,p0)'))
    for i in range(64):
        out += [f'w{i} = turn(v63,v{i})',f'b{i} = turn(v63,w{i})']
    for k in range(12):
        read(f'j{k}',arr(c))
        c=[i^j for i,j in zip(c,c[1:]+c[:1])]
    read('one',arr([1]*512));read('zero','other(one,one)')
    for k in range(11):read(f'k{k}',f'other(j{k},j{k+1})')
    for n,l in enumerate(['j','k']):
        taps=(0,4,2,8,6,10)
        vals=[sum(t[(i+n+k)%512]<<m for m,k in enumerate(taps))for i in range(512)]
        for letter in 'vwb':
            out.append(f'case {letter}cut{n} = '+arr(letter+str(v)for v in vals))
        errs=[]
        for j,k in enumerate(taps):
            read(f'tap{n}i{j}',add([l+str(a)for a in range(k+1)if a&k==a]))
            errs.append(f'other(tap{n}i{j},compare(v{D[j]},vcut{n}))')
        eq(f'wire{n}',errs)
        for key,actor in zip(['g','h','s','a','c','r','t'],[63,51,32,3,41,35,21]):
            read(key+str(n),f'compare(v{actor},vcut{n})')
        eq(f'move{n}',[f'other(g{n},other(tap{n}i{j},compare(v{D[j]},wcut{n})))'for j in range(6)])
        eq(f'back{n}',[f'other(tap{n}i{j},compare(v{D[j]},bcut{n}))'for j in range(6)])
    for key,a,b,f in [('h','a','c',0),('s','r','t',1)]:
        read(key+'flip',f'other({key}0,{key}1)')
        read(key+'pool',mul(['g0','g1',key+'flip']))
        # Test the positive endpoint for h and the negative endpoint for s.
        for n in [0,1]:read(f'{key}x{n}',f'change({a}{n},{b}{n})')
        for label,i in [('pay',0),('rev',1)]:
            read(key+label,f'branch(branch({key}{i},{key}x{1^i^f},{key}x{i^f}),zero,{key}pool)')
        eq(key+'pair',[f'other({key}pay,{key}rev)'])
        goals += [f'prove force({key}pay,1,{key}pool,1)',f'refute force(g0,1,{key}pool,1)',
                  f'refute covers([g0,g1,{key}0,{key}1],{key}pay)',f'refute covers({key}pay,{key}0)']
    return '\n'.join(out+goals)+'\n'
if __name__=='__main__':
    src=build()
    path=here/'Hit.obl'
    if '--build' in sys.argv:path.write_text(src)
    assert src.encode()==path.read_bytes()
    print('Hit.obl bytes',len(src),'turns',src.count('turn('),'comparisons',src.count('compare('),
          'products',src.count('change('),'branches',src.count('branch('))
