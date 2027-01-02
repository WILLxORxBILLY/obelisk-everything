import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from checks import *
from octa import rows as boundary
def sides(k):
 L,bases,r,support=cut(k)
 A=upper(x for p in r for x in p)
 def express(x):
    v=0
    for j,h in enumerate(sorted(A,reverse=True)):
        if x>>h&1:x^=A[h];v^=1<<j
    assert not x
    return v
 return [[express(x)for x in p]for p in r],len(A)
def parityrows():
 p=upper((v<<len(boundary))^(1<<i)for i,v in enumerate(boundary))
 chosen=list(bits(p[len(boundary)]^(1<<len(boundary))))
 assert len(chosen)==15 and parity(boundary[i]for i in chosen)==1
 return [boundary[i]for i in chosen]
if __name__=='__main__':
 print('import Std\nimport Std.Tactic.BVDecide\nset_option maxHeartbeats 5000000\nnamespace Forced')
 def expr(n):
    return '(x != x)' if not n else __import__('functools').reduce(lambda a,b:'('+a+' != '+b+')',['b'+str(i) for i in bits(n)])
 for k in range(3):
    if k<2:
        r,n=sides(k)
        terms=[f'({expr(a)} || {expr(b)})'for a,b in r]
    else:
        n=30
        terms=[f'({expr(p>>1)} == {(p&1)})' for p in parityrows()]
    print('theorem collision'+str(k)+' ('+' '.join(v for v in ['x']+['b'+str(i)for i in range(n)] if __import__('re').search(r'\b'+v+r'\b',' '.join(terms)))+' : Bool) :')
    if k==2:terms=[x.replace('== 0','== false').replace('== 1','== true')for x in terms]
    print('    ('+' &&\n      '.join(terms)+') = false := by bv_decide')
    print('#print axioms collision'+str(k))
 print('end Forced')
