import Contact
open Reconstruction
namespace Implicit
variable {V : Type} [DecidableEq V] {G : Graph V}

def cut (p : V → Bool) (x y : V) := p x ^^ p y
def flip (p : V → Bool) (b x : V) := p x ^^ decide (x = b)

theorem update (a b : V) (e : Move G) (ha : e.src = a) (hb : e.dst = b)
    (r : Rel V) (p : V → Bool) (all : ∀ x, x ≠ a → r a x = true)
    (enc : ∀ x y, x ≠ a → y ≠ a → r x y = cut p x y)
    (x y : V) (u : x ≠ a) (v : y ≠ a) :
    turn r e x y = cut (flip p b) x y := by
  by_cases n : x = y
  · simp [turn,n,cut]
  unfold turn
  rw [ha,hb,enc x y u v,all x u,all y v]
  by_cases s : x = b
  · subst x
    simp [n,Ne.symm n,cut,flip]
  by_cases t : y = b <;> simp [s,t,n,cut,flip]

theorem kernel (p q : V → Bool) (a : V) :
    (∀ x y, x ≠ a → y ≠ a → cut p x y = cut q x y) ↔
    (∀ x y, x ≠ a → y ≠ a → (p x ^^ q x) = (p y ^^ q y)) := by
  apply forall_congr'
  intro x
  apply forall_congr'
  intro y
  unfold cut
  cases p x <;> cases q x <;> cases p y <;> cases q y <;> simp

theorem third (e f : Move G) (d : e.dst ≠ f.dst)
    (z : V) (a : z ≠ e.dst) (b : z ≠ f.dst) (link : G.edge e.src z = true) :
    turn G.edge e e.dst z ≠ turn G.edge f e.dst z := by
  simp [turn,Ne.symm a,d,b,link]

omit [DecidableEq V] in
theorem relative (a i j : V) (u : i ≠ a) (v : j ≠ a) :
    Reads (fun p : V → Bool => fun x y : {x // x ≠ a} => cut p x.val y.val)
      (fun p => p i ^^ p j) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro p q eq
  exact congrFun (congrFun eq ⟨i,u⟩) ⟨j,v⟩

omit [DecidableEq V] in
theorem absolute (a i : V) :
    let out := fun p : V → Bool => fun x y : {x // x ≠ a} => cut p x.val y.val
    ¬ Reads out (fun p => p i) ∧
    Reads (fun p => (out p,p i)) (fun p => p i) := by
  intro out
  constructor
  · intro h
    have eq : out (fun _ => false) = out (fun _ => true) := by
      funext x y
      rfl
    have bad : false = true := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ eq
    contradiction
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro p q eq
    exact congrArg Prod.snd eq
end Implicit
#print axioms Implicit.update
#print axioms Implicit.kernel
#print axioms Implicit.third
#print axioms Implicit.relative
#print axioms Implicit.absolute

namespace Implicit
variable {V : Type}
theorem anchor (a i : V) (hi : i ≠ a) :
    Reads (fun p : V → Bool => ((fun x y : {x // x ≠ a} => cut p x.val y.val),p i))
      (fun p => fun x : {x // x ≠ a} => p x.val) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro p q h
  have h1 : p i = q i := congrArg Prod.snd h
  funext x
  have h2 : cut p i x.val = cut q i x.val :=
    congrFun (congrFun (congrArg Prod.fst h) ⟨i,hi⟩) x
  unfold cut at h2
  rw [h1] at h2
  cases hq : q i <;> simp [hq] at h2 <;> exact h2

theorem half (d r : Nat) (hr : 1 ≤ r) (hd : r < d) :
    (r + 1) * (d - (r + 1)) = (r - 1) * (d - (r - 1)) ↔ d = 2*r := by
  have h : r + 1 = r - 1 + 2 := by omega
  have k : d - (r - 1) = d - (r + 1) + 2 := by omega
  rw [k]
  conv => lhs; arg 1; rw [h]
  rw [Nat.add_mul,Nat.mul_add (r - 1) _ 2]
  rw [← h]
  omega
end Implicit
#print axioms Implicit.anchor
#print axioms Implicit.half

namespace Implicit
variable {V : Type} [DecidableEq V] {G : Graph V}
theorem threshold (e f : Move G) (s : e.src = f.src) (d : e.dst ≠ f.dst) :
    turn G.edge e ≠ turn G.edge f ↔ ∃ z, z ≠ e.dst ∧ z ≠ f.dst ∧ G.edge e.src z = true := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro no
    apply h
    apply Endogenous.fork e f s d
    intro z yes
    by_cases a : z = e.dst
    · exact Or.inl a
    by_cases b : z = f.dst
    · exact Or.inr b
    exact False.elim (no ⟨z,a,b,yes⟩)
  · rintro ⟨z,a,b,yes⟩ eq
    exact third e f d z a b yes (congrFun (congrFun eq _) _)

theorem twostep (r : Rel V) (diag : ∀ x, r x x = false) (e : Move G) :
    turn (turn r e) e = r := by
  funext x y
  have n := distinct e
  by_cases a : x = y
  · simp [a,turn,diag]
  by_cases b : x = e.dst
  · subst x
    have c : y ≠ e.dst := Ne.symm a
    by_cases h : e.src = y
    · subst y
      simp [turn,a,diag]
    simp [turn,a,c,n,h]
  by_cases c : y = e.dst
  · subst y
    by_cases h : e.src = x
    · subst x
      simp [turn,n,diag]
    simp [turn,b,n,h]
  simp [turn,a,b,c]
end Implicit
#print axioms Implicit.threshold
#print axioms Implicit.twostep

namespace Implicit

theorem pulse (d k : Nat) (even : d % 2 = 0) (bound : k ≤ d) :
    (d + k * (d - k)) % 2 = k % 2 := by
  have h : (d - k) % 2 = k % 2 := by omega
  rw [Nat.add_mod,even,Nat.mul_mod,h]
  have casesK : k % 2 = 0 ∨ k % 2 = 1 := by omega
  rcases casesK with e|e <;> rw [e] <;> decide

theorem pulseRead (d : Nat) (even : d % 2 = 0) :
    Reads (fun k : {k : Nat // k ≤ d} => d + k.val * (d - k.val))
      (fun k => k.val % 2) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y e
  rw [← pulse d x.val even x.property, ← pulse d y.val even y.property,e]
end Implicit
#print axioms Implicit.pulseRead
