"""Emit the signed decision in native Force Logic and a Lean verifier."""
from pathlib import Path
import json,os,subprocess,tempfile
from functools import reduce
tree=json.loads(Path('decision.json').read_text())
def port(i):return 'v'+'abcdefg'[i//2]
def op(a,b):return f'other({a},{b})'
def native(name):
    header=Path('../oriented-contact/'+name+'8.obl').read_text().splitlines()[0]
    lines=[header.replace('Square','Triangle')]
    for j in range(7):
        lines.append(f'read {port(2*j)} = {[(x>>j)&1 for x in range(128)]}')
    lines.append(f'read one = {[1]*128}')
    lines.extend(['read okA = other(one,change(va,vb))','read okB = other(one,change(vc,vd))',
                  'read okC = other(one,change(ve,change(vf,vg)))','read good = change(okA,change(okB,okC))'])
    def emit(q,path):
        if q[0]=='keep':
            return [port(i) if not b else op('one',port(i)) for i,b in zip(q[1],q[2])]
        a,b=emit(q[1],path+'0'),emit(q[2],path+'1')
        cond=reduce(op,map(port,q[0]))
        lines.append(f'read split{path} = {cond}')
        for j in range(2):
            lines.append(f'read out{path}b{j} = other({a[j]},change(split{path},other({a[j]},{b[j]})))')
        return [f'out{path}b{j}' for j in range(2)]
    u,v=emit(tree,'R')
    lines.extend([f'prove force(good,1,{u},0)',f'prove force(good,1,{v},0)',
                  f'read miss = other(other({u},{v}),change({u},{v}))'])
    for a,b in ['AB','BC','AC']:
        lines.extend([f'read test{a}{b} = change(ok{a},ok{b})',
                      f'prove force(test{a}{b},1,miss,"free")'])
    return '\n'.join(lines)+'\n'

def lean():
    def code(q):
        if q[0]=='keep':
            i,j=q[1]
            a,b=q[2]
            return f'(.keep {i} {j} {str(bool(a)).lower()} {str(bool(b)).lower()})'
        return f'(.ask {q[0]}\n {code(q[1])}\n {code(q[2])})'
    return '''import Std
namespace Tri
inductive Tree where
| keep (i j : Nat) (a b : Bool)
| ask (q : List Nat) (left right : Tree)

def tree : Tree :=
'''+code(tree)+'''

def port (w j : Nat) := w.testBit (j / 2)
def check (w : Nat) (live : List Nat) : Tree → Bool
| .keep i j a b =>
  i != j && live.contains i && live.contains j &&
    port w i == a && port w j == b
| .ask q l r =>
  let next := live.filter (fun i => !(q.contains i))
  let x := q.foldl (fun b i => xor b (port w i)) false
  q.all (fun i => live.contains i) && q.length == q.eraseDups.length &&
    (if x then check w next r else check w next l)

def admitted (w : Nat) :=
  !(port w 0 && port w 2) && !(port w 4 && port w 6) &&
  !(port w 8 && port w 10 && port w 12)

set_option maxRecDepth 10000
set_option maxHeartbeats 8000000
theorem decoder : ∀ w : Fin 128, admitted w.val = true →
    check w.val (List.range 14) tree = true := by decide +kernel

theorem capacity (p t : Nat) (h : 14*p + 10*t < 38) :
    2 * 3^p * 7^t > 4^p * 8^t := by
  have hp : p = 0 ∨ p = 1 ∨ p = 2 := by omega
  have ht : t = 0 ∨ t = 1 ∨ t = 2 ∨ t = 3 := by omega
  rcases hp with h0|h0|h0 <;> rcases ht with h1|h1|h1|h1 <;>
    subst p <;> subst t <;> first | decide | omega
#print axioms decoder
#print axioms capacity
end Tri
'''
Path('Decision.lean').write_text(lean())
for name in ['E','U']:
    data=native(name)
    f=Path(name+'.obl');f.write_text(data)
    def run(p):
        return subprocess.run([os.environ['B'],'run',p],capture_output=True,text=True)
    result=run(f)
    assert not result.returncode,result.stderr[:500]
    d=json.loads(result.stdout)['payload']['result']
    assert d['all_satisfied']
    with tempfile.TemporaryDirectory() as tmp:
        p=Path(tmp)/'bad.obl'
        p.write_text(data.replace('splitR = other(other(va,vc),ve)','splitR = other(va,vc)'))
        r=run(p)
        assert r.returncode and 'did not match' in (r.stdout+r.stderr).lower()
    print(name,len(d['judgments']),'judgments, omitted triangle input rejected')
