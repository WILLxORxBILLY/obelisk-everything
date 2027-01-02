import pathlib,sys
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
from setup22 import *
def emit(g):
    L=['model Echo { port [p0,p1,p2,p3,p4,p5,p6,p7] compare = '+str(list(g))+' }',
       'a = turn(p0,p2)','b = turn(a,p6)','d = turn(b,p7)','cold = produce(p7,a)']
    # d is the conditional transvection target. The echo H† P H acts on grades in the order H P H.
    def test(x):return [f'turn(p7,turn(b,turn(p7,{x})))',f'turn(d,{x})',f'turn(b,turn(p7,turn(b,{x})))']
    cases=['a','b','d','cold']+sum((test('p'+str(i)) for i in range(8)),[])
    V=[5,69,197,0]+sum(([act(g,197,1<<i)]*3 for i in range(8)),[])
    L+=['case actions = ['+','.join(cases)+']','read zero = '+str([0]*len(V))]
    for i in range(8):
        L+=[f'read exp{i} = '+str([b(g,1<<i,x)for x in V]),
            f'read diff{i} = other(compare(p{i},actions),exp{i})',f'prove force(zero,0,diff{i},0)']
    def letters(a,x):return ''.join(x if a>>j&1 else 'I' for j in range(8))
    for i in range(8):
        Z=(1<<i)|(g[i]&((1<<i)-1))
        L+=[f'j{i} = word("{letters(1<<i,"X")}","{letters(Z,"Z")}")']
    L+=['ja = enact(j0,j2)','jb = enact(ja,j6)','jd = word(j0,j2,j6,j7)',
        'right = enact(jb,j7)','wrong = enact(j7,jb)','face = enact(enact(j7,"inv"),jb)',
        'read signed = [enact(right,"sign"),enact(wrong,"sign")]',
        'read blind = [0,0]','read truth = [0,1]','refute covers(blind,truth)',
        'prove force(blind,0,truth,"free")','prove force(truth,0,signed,0)','prove force(truth,1,signed,1)',
        'read now = [enact(face,"sign"),enact(jd,"sign")]',
        'prove force(blind,0,now,0)','prove covers(signed,truth)']
    return ('\n'.join(L)+'\n').encode()
if __name__=='__main__':
    for g,k in [(E,'E'),(U,'U')]:
        c=emit(g);p=pathlib.Path(k+'.obl')
        if '--write'in sys.argv:p.write_bytes(c)
        assert p.read_bytes()==c
        print(k,len(c),hashlib.sha256(c).hexdigest())
        if '--run'in sys.argv:
            for bad in [False,True]:run(c,bad)
