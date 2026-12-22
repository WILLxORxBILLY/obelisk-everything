from shape import *
G,W,proof,targets=paths()
s="""import Std
/- Generated from sharp57.json. Each word is a product of two involutions.
   The explicit identities are checked by the kernel without native_decide. -/
namespace Boundary
set_option autoImplicit false
set_option maxHeartbeats 8000000
variable {X : Type} [Mul X] (A : Nat → X)

def lines : List (List Nat) := """+str(M)+"""
def valid (x y : Nat) := x != y && lines.any (fun L => L.contains x && L.contains y)
structure Laws : Prop where
  assoc (x y z : X) : (x*y)*z=x*(y*z)
  oneL (x : X) : A 0 * x = x
  oneR (x : X) : x * A 0 = x
  sq (i : Nat) : A i * A i = A 0
  line (i j : Nat) (v : valid i j = true) : A i * A j = A (i ^^^ j)

variable (h : Laws A)
include h
theorem turn (a b c d : Nat) (p : A a * A b = A c * A d) :
    A c * A a = A d * A b := by
  have t := congrArg (fun x => (A c * x) * A b) p
  rw [← h.assoc, ← h.assoc (A c) (A c), h.sq c, h.oneL, h.assoc, h.sq b, h.oneR] at t
  exact t

theorem rev (a b c d : Nat) (p : A a * A b = A c * A d) :
    A b * A a = A d * A c := by
  have t := congrArg (fun x => (A b * A a) * x * (A d * A c)) p
  have u (i j : Nat) : (A j * A i) * (A i * A j) = A 0 := by
    rw [← h.assoc, h.assoc (A j) (A i) (A i), h.sq i, h.oneR, h.sq j]
  rw [u a b, h.oneL, h.assoc, u d c, h.oneR] at t
  exact t.symm

"""
def prod(i):return 'A %d * A %d'%divmod(i,64)
def args(a,b):return '%d %d %d %d'%(*divmod(a,64),*divmod(b,64))
names={}
def ref(p):
    def edge(e):return '('+names[e]+' A h)' if e in names else '('+names[e[::-1]]+' A h).symm'
    v=edge(p[0])
    for e in p[1:]:v='(Eq.trans '+v+' '+edge(e)+')'
    return v
for j,((a,b),why) in enumerate(proof.items()):
    name='w'+str(j);names[a,b]=name
    s+='private theorem '+name+' : '+prod(a)+' = '+prod(b)+' := '
    if why[0]=='sq':s+='(h.sq %d).trans (h.sq 0).symm'%(a//64)
    elif why[0]=='unit':s+='(h.oneL (A %d)).trans (h.oneR (A %d)).symm'%(a,a)
    elif why[0]=='line':s+='(h.line %d %d (by decide)).trans (h.oneL (A %d)).symm'%(*divmod(a,64),b)
    else:
        path=why[1]
        s+=why[0]+' A h '+args(path[0][0],path[-1][1])+' '+ref(path)
    s+='\n'
s+='\ndef seed (i : Nat) : Prop := '+' ∨ '.join('i = '+str(x) for x in G)+'\n'
s+='def comm (a b : X) : Prop := a*b=b*a\n'
s+='theorem clique (i j : Nat) (hi : seed i) (hj : seed j) : comm (A i) (A j) := by\n'
for (a,b),t in zip(combinations(G,2),targets):
    s+=f'  have c{a}_{b} : A {a} * A {b} = A {b} * A {a} := '+ref(t)+'\n'
s+='  unfold comm\n  rcases hi with '+' | '.join('rfl' for _ in G)+' <;> rcases hj with '+' | '.join('rfl' for _ in G)+'\n'
for a in G:
 for b in G:s+='  · exact '+('rfl' if a==b else 'c%d_%d'%(a,b) if a<b else 'c%d_%d.symm'%(b,a))+'\n'
s+='theorem generate (P : X → Prop) (base : ∀ i, seed i → P (A i))\n    (mul : ∀ a b, P a → P b → P (a*b)) (j : Nat) (hj : j < 64) : P (A j) := by\n'
for i in G:s+=f'  have p{i} := base {i} (by unfold seed; decide)\n'
s+=f'  have p0 : P (A 0) := by rw [← h.sq {G[0]}]; exact mul _ _ p{G[0]} p{G[0]}\n'
for a,b,c in W:
    s+=f'  have p{c} : P (A {c}) := (h.line {a} {b} (by decide)) ▸ mul _ _ p{a} p{b}\n'.replace(f'(h.line {a} {b} (by decide)) ▸ mul _ _ p{a} p{b}',f'by have t := mul _ _ p{a} p{b}; rw [h.line {a} {b} (by decide)] at t; exact t')
s+='  have : '+' ∨ '.join('j = '+str(i) for i in range(64))+' := by omega\n'
s+='  rcases this with '+' | '.join('rfl' for i in range(64))+' <;> assumption\n'
s+="""
theorem closed (z a b : X) (x : comm z a) (y : comm z b) : comm z (a*b) := by
  unfold comm at *
  rw [← h.assoc, x, h.assoc, y, ← h.assoc]

theorem full (i j : Nat) (hi : i < 64) (hj : j < 64) :
    A i * A j = A j * A i := by
  apply generate A h (comm (A i)) _ (closed A h _) j hj
  intro k hk
  have g := generate A h (comm (A k)) (fun a ha => clique A h k a hk ha)
    (closed A h _) i hi
  exact Eq.symm g
end Boundary
#print axioms Boundary.full
"""
Path('Full.lean').write_text(s)
