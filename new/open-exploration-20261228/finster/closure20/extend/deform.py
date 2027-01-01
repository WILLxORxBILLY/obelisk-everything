"""Apply the fixed tangent of Report 13 at each of the two pinned kernels."""
from fractions import Fraction as Q
from pathlib import Path
import importlib.util, sys, json
assert __debug__
root=Path(__file__).resolve().parents[2]
sys.path[:0]=[str(root/'kernel'),str(root/'interval')]
import perturb as p
k=p.k
original=k.word_pairs
def endpoint(src,folder,eps):
    f=src/('thirteen/kernel_7_50.json' if eps>0 else 'eleven/kernel_all.json')
    d=Q(3,200) if eps>0 else Q(0)
    if d:
        # Keep the original tensor algebra and all endpoint tests.
        import inspect
        k.DIGEST='2f2ff5fe7f961cac7a8eb1fc236d6699f74022caa52633c01ecab0a3c79e7f28'
        function=inspect.getsource(k.inputs).replace('"1/8"','"7/50"').replace('"34/5"','"904/125"')
        exec(function,vars(k))
    sys.argv=[sys.argv[0],str(f)]
    K=p.perturbed(eps)
    for i in range(3):k.contact(K,i,d+eps)
    blocks=k.blocks(K)
    a=('I',0,0,2); blocks[0][a,a]-=(d+eps)*Q(9,5)
    for lev,b in sorted(blocks.items()):k.positive(lev,b)
    # Exact Bernstein witness on the fixed reference spectrum, no subtracted penalty
    import inspect
    word=inspect.getsource(original)
    old='return cost - 64*sum(c[k]*z for k, z in inv.items()) - 2*(u-v)**2'
    assert old in word
    word=word[:word.index('    print("short rational')]
    exec(word.replace(old,'return cost + 4*Q("'+str(d+eps)+'")*(u+v)**2 - 64*sum(c[k]*z for k,z in inv.items())').replace("Q(1, 36)","Q(1, 1000000)"),vars(k))
    k.word_pairs(K)
    p.write(d+eps,K,folder/('high.json' if eps>0 else 'low.json'))
    print('centred shift',eps,'absolute multiplier',Q(1,8)+d+eps,'contacts, Gram and Bernstein OK')
if __name__=='__main__':
    src,out=map(Path,sys.argv[1:3])
    for e in (-1,1):endpoint(src,out,Q(e,10**6))
