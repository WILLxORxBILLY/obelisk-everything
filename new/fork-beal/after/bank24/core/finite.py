"""Emit closed Lean XOR identities for the native sign build and attained monomials."""
from pathlib import Path
import sys,json,subprocess
read=lambda name:json.loads(Path(name+'.json').read_text())
x,o=read('cell'),read('orbit')
mask=lambda xs:sum(u<<i for i,u in enumerate(xs))
cols=list(map(mask,o['columns']))
assert [sum(1<<i for i in range(16)if i>>j&1) for j in range(4)]==[43690,52428,61680,65280]
L=['import Std','namespace CellReplay',
   'def sign (a b c d : Nat) : Nat :=',
   '  let g := (65535 ^^^ b) &&& (a ^^^ d)',
   '  let h := (a ^^^ d ^^^ g) &&& (65535 ^^^ a ^^^ c ^^^ d)',
   '  a ^^^ b ^^^ c ^^^ d ^^^ h',
   'def q : Nat := '+str(mask(x['signs'])),
   'theorem emitted : sign 43690 52428 61680 65280 = q := by decide',
   '#print axioms emitted','def pull (n : List Nat) (s : Nat) : Nat :=',
   '  n.foldr (fun j t => 2*t + ((s >>> j) &&& 1)) 0']
for i,n in enumerate(x['actions']):L+=['def t%d := pull %s'%(i,n)]
for j,i in enumerate(o['basis']):
    v='q'
    for k in reversed(o['words'][i]):v='(t%d %s)'%(k,v)
    L+=['def b%d : Nat := %s'%(j,v),
        'theorem hit%d : b%d = %d := by decide'%(j,j,cols[i]),'#print axioms hit%d'%j]
for m,w in enumerate(o['representations'],1):
    terms=' ^^^ '.join('b%d'%i for i in range(14)if w>>i&1)
    mon=' &&& '.join(str(u)for i,u in enumerate([43690,52428,61680,65280]) if m>>i&1)
    L+=['theorem cover%d : (%s) = (%s) := by decide'%(m,terms,mon),'#print axioms cover%d'%m]
L+=['end CellReplay']
body='\n'.join(L)+'\n'
if '--write' in sys.argv:Path('CellReplay.lean').write_text(body)
assert Path('CellReplay.lean').read_text()==body
s=subprocess.check_output(['lean','-j2','-DwarningAsError=true','CellReplay.lean'],text=True)
assert len(s.splitlines())==29 and all(y.endswith(('does not depend on any axioms','depends on axioms: [propext]'))for y in s.splitlines()),s
print(s,end='')
