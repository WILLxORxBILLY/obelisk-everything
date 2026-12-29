from six import examples, lifts, dot, run, col, D
from native import replay, Path
import sys
def generate():
    def data(it):
        return '['+','.join(map(str,it))+']'
    def word(w):return data(ord(s)-65 for s in w)
    lean = ['''import Std
namespace Six
abbrev M := BitVec 8
abbrev W := List Nat
def rows : List M := ''' + str(D),'''
def act (x : M) : W → W × M
  | [] => ([],0)
  | i :: w =>
    if x.getLsbD i then
      let z := act (x ^^^ rows[i]!) w
      (i :: z.1, z.2 ^^^ (1 <<< i))
    else act x w

def twin (S : List M) (u v : W) (f : M) : Bool :=
  (S.all fun x => (act x u).1 == (act x v).1) &&
    ((act f u).2 != (act f v).2)
set_option maxRecDepth 8192
set_option maxHeartbeats 4000000
''']
    for i,T,u,v in examples():
        S=[col(lifts[e][0]) for e in T]
        f=next(1<<k for k in range(8) if run(u,1<<k)!=run(v,1<<k))
        lean.extend([f'theorem fails{i} : twin {data(S)} {word(u)} {word(v)} {f} = true := by decide',f'#print axioms fails{i}'])
    lean.append('end Six')
    # Six bank readings are the ordered lists on the two words. Each
    # list pair is constant, encoded by zero. Compute the joint separating
    # reading on two actual new ports, which are never input to the bank.
    matrix = [D[i]+((i==0)<<8)+((i==4)<<9) for i in range(8)]+[1,16]
    src = ['model Six {','  port [A,B,C,D,E,F,G,H,X,Y]',
           '  compare = '+str([[d>>j&1 for j in range(10)] for d in matrix]),'}']
    src += ['read same = [0,0]']
    for i,T,u,v in examples():
        if not dot(run(u,1)^run(v,1),16):continue
        for j,w in enumerate((u,v)):
            z='X'
            for a in w:
                z=f'turn({a},{z})'
            src.append(f'z{i}r{j} = {z}')
        src.extend([f'case end{i} = [z{i}r0,z{i}r1]',
                    f'read ans{i} = compare(Y,end{i})',
                    f'refute derive([same],ans{i})',
                    f'prove force(same,0,ans{i},"free")'])
    return {'Six.lean':'\n'.join(lean)+'\n','Six.obl':'\n'.join(src)+'\n'}
if __name__=='__main__':
    for f,s in generate().items():
        if '--write' in sys.argv: Path(f).write_text(s)
        assert Path(f).read_text()==s
    replay(Path('Six.obl'))
