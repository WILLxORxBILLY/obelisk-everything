import Intrinsic
set_option autoImplicit false
noncomputable section
namespace Interior.Perspective
open Interior.Mutual Interior.Witness Interior.Revision

-- A system with a genuine exchange symmetry cannot choose one endpoint.
theorem no_absolute {X : Type} (swap : X → X) (x : X) (fixed : swap x = x)
    (pick : X → Bool) (equivariant : ∀ z, pick (swap z) = !(pick z)) : False := by
  have h := equivariant x
  rw [fixed] at h
  cases e : pick x <;> simp [e] at h

-- Exchange relabels BOTH the reader and the read. The only invariant
-- tables with different answers per row are equality and disagreement.
theorem classification (r : Bool → Bool → Bool) (h : ∀ i j, r (!i) (!j) = r i j)
    (sep : r false false ≠ r false true) :
    ∃ b, ∀ i j, r i j = if i = j then b else !b := by
  refine ⟨r false false,?_⟩
  have l : r false true = !(r false false) := by
    exact (by decide : ∀ a b : Bool, a ≠ b → b = !a) _ _ sep
  have d : r true true = r false false := h false false
  have t : r true false = r false true := h false true
  intro i j
  cases i <;> cases j <;> simp [d,t,l]

-- Opposite choices of a single reader are invisible to an exchange
-- invariant report. One extra bit is necessary and sufficient.
theorem reader_min {X M : Type} [Fintype M] (r : Bool → X)
    (h : ∀ b, r (!b) = r b) :
    (∃ save : Bool → M, Recovers (fun b => (r b,save b)) id) ↔
      2 ≤ Fintype.card M := by
  exact Intrinsic.erased_min r (h false).symm

variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (alt : ∀ v, B v v = 0)
abbrev Tri (V : Type) := V × V × V
def contact (p q : Tri V) : Tri V :=
  (p.1,turn B q.1 p.2.1,turn B q.1 p.2.2)
def meet (w : Tri V × Tri V) := (contact B w.1 w.2,contact B w.2 w.1)
def identity (p : Tri V) := p.1+(p.2.1+p.2.2)

theorem exchangeable (w : Tri V × Tri V) : meet B w.swap = (meet B w).swap := rfl
include alt in
theorem reversible (w : Tri V × Tri V) : meet B (meet B w) = w := by
  simp only [meet,contact,twiceTurn B alt]

-- Triple (x,a,b) has all local edges positive; target y hits all three.
def localTable (p : Tri V) := (B p.1 p.2.1, B p.1 p.2.2, B p.2.1 p.2.2)
def views (p : Tri V) (r : V) := (B p.2.1 r,B p.2.2 r)
theorem total (x a b y : V) (ay : B a y=1) (by' : B b y=1) :
    x+(turn B y a+turn B y b) = x+(a+b) := by
  rw [turn,turn,ay,by',one_smul,add_add_add_comm a y b y,twice,add_zero]

include alt in
theorem localized (x a b y : V) (xy : B x y=1)
    (xa : B x a=1) (xb : B x b=1) (ab : B a b=1)
    (ay : B a y=1) (by' : B b y=1) :
    let p : Tri V := (x,a,b)
    let q : Tri V := (x,turn B y a,turn B y b)
    identity q = identity p ∧ localTable B p = (1,1,1) ∧ localTable B q = (0,0,1) ∧
    views B p x = (1,1) ∧ views B p y = (1,1) ∧
    views B q x = (0,0) ∧ views B q y = (1,1) := by
  have z : (1:F)+1=0 := by decide
  have l : B (turn B y a) x = 0 := by
    rw [response,ay,sym B alt a x,sym B alt y x,xy,xa,one_mul,z]
  have k : B (turn B y b) x = 0 := by
    rw [response,by',sym B alt b x,sym B alt y x,xy,xb,one_mul,z]
  exact ⟨total B x a b y ay by',by simp only [localTable,xa,xb,ab],
    by simp only [localTable,sym B alt x (turn B y a),sym B alt x (turn B y b),l,k,
      common_turn B alt,ab],
    by simp only [views,sym B alt a x,sym B alt b x,xa,xb],
    by simp only [views,ay,by'],by simp only [views,l,k],
    by simp only [views,same_probe B alt,ay,by']⟩

include alt in
theorem cross (a c x y : V) (ac : B a c=0) (ax : B a x=1)
    (ay : B a y=1) (cx : B c x=1) (cy : B c y=1) (xy : B x y=1) :
    B (turn B y a) (turn B x c) = 1 := by
  rw [turn,turn,ay,cx,one_smul,one_smul,map_add B,LinearMap.add_apply,
    map_add (B a),map_add (B y),ac,ax,sym B alt y c,cy,sym B alt y x,xy]
  decide +kernel
#print axioms classification
#print axioms no_absolute
#print axioms reader_min
#print axioms exchangeable
#print axioms reversible
#print axioms localized
#print axioms cross
end Interior.Perspective

namespace Interior.Perspective
open Interior.Mutual Interior.Revision
variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (alt : ∀ v, B v v = 0)
-- A single wing suffices for a probe promised to be one of the two centres.
include alt in
theorem access (x a y : V) (xa : B x a=1) (ay : B a y=1) (xy : B x y=1) :
    let probe := fun b : Bool => if b then y else x
    (¬ Recovers (fun b => B a (probe b)) id) ∧
    Recovers (fun b => B (turn B y a) (probe b)) id := by
  have ax := (sym B alt a x).trans xa
  have l : B (turn B y a) x = 0 := by
    rw [response,ax,ay,sym B alt y x,xy,one_mul]
    decide +kernel
  have k : B (turn B y a) y = 1 := (same_probe B alt a y).trans ay
  dsimp only
  constructor
  · intro h
    have eq := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h false true (ax.trans ay.symm)
    contradiction
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i j e
    cases i <;> cases j <;> simp [l,k] at e ⊢

-- The endpoint-local relational pattern has no equivariant single-charge
-- selector while all local permutations are symmetries.
theorem no_local (pick : Fin 3)
    (fixed : ∀ f : Equiv.Perm (Fin 3), f pick = pick) : False := by
  have e := fixed (Equiv.swap pick (pick+1))
  rw [Equiv.swap_apply_left] at e
  exact (by decide : ∀ i : Fin 3, i+1 ≠ i) _ e

#print axioms access
#print axioms no_local
end Interior.Perspective
