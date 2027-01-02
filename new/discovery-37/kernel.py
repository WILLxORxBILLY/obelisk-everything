"""Pure propositional proof objects. Axis numbers are the original grade indices."""
from blocks import *
header="""import Init
set_option maxHeartbeats 4000000
set_option maxRecDepth 4096
namespace Fibre
def one (P : Nat → Prop) (axes : List Nat) : Prop :=
  axes.foldr (fun i r => P i ∨ r) False ∧
  ∀ a b : Nat, axes.contains a = true → axes.contains b = true → a ≠ b → P a → P b → False
"""
def proof(r,B):
    count=0
    def visit(P):
        nonlocal count
        count+=1
        killed={i:(j,t) for t,b in enumerate(B) for j in sorted(b&P) for i in b if i!=j}
        t,b=min(((i,b) for i,b in enumerate(B) if not b&P),key=lambda z:len(z[1]-killed.keys()))
        term='bad'
        for i in sorted(b,reverse=True):
            if i in killed:
                j,k=killed[i]
                nxt=f'h{k}.2 {j} {i} (by decide) (by decide) (by decide) a{j} a{i}'
            else:nxt=visit(P|{i})
            term=f'Or.elim bad (fun a{i} => {nxt}) (fun bad => {term})'
        return f'(let bad := h{t}.1; {term})'
    body=visit(set())
    print('seed',r,'nodes',count)
    inputs='\n'.join(f'  (h{j} : one P {sorted(b)})' for j,b in enumerate(B))
    return f'\ntheorem obstruction{r} (P : Nat → Prop)\n{inputs} : False :=\n  {body}\n#print axioms obstruction{r}\n'
s=header
for r,R in enumerate(json.load(open('blocks.json'))):
    s+=proof(r,[{outer[i] for i in range(64) if b[0]>>i&1} for b in R])
Path(os.environ['OUT'],'Fibre.lean').write_text(s.replace('; Or.elim bad',';\n  Or.elim bad')+'end Fibre\n')
