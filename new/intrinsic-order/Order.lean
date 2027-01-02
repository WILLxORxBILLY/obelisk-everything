import First
open Identification
namespace Intrinsic

variable {A : Type} (F : Family A)

def turn (a x : A) := if F.B a x then F.P a x else x

-- Restrict production to a connected family of active profiles as in First.lean.
variable (alt : ∀ x, F.B x x = false)
variable (comm : ∀ a b, F.B a b = true → F.P a b = F.P b a)
include alt comm in
theorem exchange (x y : A) (h : F.B x y = true) :
    turn F (F.P x y) x = y ∧ turn F (F.P x y) y = x := by
  have hx : F.B (F.P x y) x = true := by
    rw [F.sym, F.polar x y x h, alt, h]; rfl
  have hy : F.B (F.P x y) y = true := by
    rw [F.sym, F.polar x y y h, F.sym y x, h, alt]; rfl
  have h' : F.B y x = true := by rw [F.sym, h]
  simp only [turn, hx, hy, if_true]
  constructor
  · rw [comm _ _ hx, F.back x y h]
  · rw [comm _ _ hy, comm x y h, F.back y x h']

include alt in
theorem oneLower (a x y : A) (different : y ≠ x) (silent : F.B x y = false) :
    turn F a x ≠ y := by
  intro e
  cases h : F.B a x with
  | false =>
    simp [turn,h] at e
    exact different e.symm
  | true =>
    simp [turn,h] at e
    rw [←e,F.polar a x x h,F.sym x a,h,alt] at silent
    contradiction

-- Restrictions of ambient linear probes separate profiles, even for a degenerate subfamily.
variable (sep : ∀ x y : A, (∀ r : A → Bool,
    (∀ a b, F.B a b = true → r (F.P a b) = xor (r a) (r b)) → r x = r y) → x = y)
include alt comm sep in
theorem two (x y z : A) (xy : F.B x y = false) (xz : F.B x z = true)
    (zy : F.B z y = true) :
    let p := F.P x z
    let q := F.P y z
    F.B p q = false ∧ turn F q (turn F p x) = y ∧ turn F q (turn F p y) = x ∧
      turn F p (turn F q y) = x ∧ turn F p (turn F q x) = y := by
  have yz : F.B y z = true := by rw [F.sym,zy]
  have py : F.B (F.P x z) y = true := by
    rw [F.sym,F.polar x z y xz,F.sym y x,xy,yz]; rfl
  have ex := exchange F alt comm x z xz
  have ey := exchange F alt comm y z yz
  have qx : F.B (F.P y z) x = true := by
    rw [F.sym,F.polar y z x yz,xy,xz]; rfl
  have yp : F.B y (F.P x z) = true := by rw [F.sym,py]
  have xq : F.B x (F.P y z) = true := by rw [F.sym,qx]
  have rel : F.P y (F.P x z) = F.P x (F.P y z) := by
    apply sep
    intro r hr
    rw [hr _ _ yp,hr _ _ xz,hr _ _ xq,hr _ _ yz]
    cases r x <;> cases r y <;> cases r z <;> rfl
  dsimp only
  have t : turn F (F.P x z) y = turn F (F.P y z) x := by
    simp only [turn,py,qx,if_true]
    rw [comm _ _ py,comm _ _ qx,rel]
  have invol (a b : A) (h : F.B a b = true) : turn F a (turn F a b) = b := by
    have hh : F.B a (F.P a b) = true := by rw [F.polar _ _ _ h,alt,h]; rfl
    simp [turn,h,hh,F.back _ _ h]
  refine ⟨?_,?_,?_,?_,?_⟩
  · rw [F.polar y z _ yz,py,F.sym (F.P x z) z,F.polar x z z xz,F.sym z x,xz,alt]; rfl
  · rw [ex.1,ey.2]
  · rw [t,invol _ _ qx]
  · rw [ey.1,ex.2]
  · rw [←t,invol _ _ py]

include alt comm sep in
theorem noPrecedence (R : A → A → Prop)
    (pres : ∀ a x y, R x y → R (turn F a x) (turn F a y))
    (asym : ∀ x y, R x y → ¬ R y x)
    (x y : A) (path : Path F x y) : ¬ R x y := by
  intro h
  apply asym x y h
  cases xy : F.B x y with
  | true =>
    have w := exchange F alt comm x y xy
    have k := pres (F.P x y) x y h
    rwa [w.1,w.2] at k
  | false =>
    rcases near F x y path with e | e | ⟨z,xz,zy⟩
    · subst y; exact h
    · simp [xy] at e
    · have w := two F alt comm sep x y z xy xz zy
      have k := pres (F.P y z) _ _ (pres (F.P x z) x y h)
      rwa [w.2.1,w.2.2.1] at k

-- Any finite forbidden set can be avoided by both members of a decomposition.
include alt comm in
theorem fresh (x : A) (connected : ∀ z, Path F x z)
    (infinite : ¬ ∃ L : List A, ∀ z : A, z ∈ L) (blocked : List A) :
    ∃ u v : A, u ∉ blocked ∧ v ∉ blocked ∧ F.B u v = true ∧ F.P u v = x := by
  classical
  apply Classical.byContradiction
  intro h
  apply infinite
  apply finiteStar F x connected (blocked ++ blocked.map (F.P x))
  intro a hot
  by_cases ha : a ∈ blocked
  · exact List.mem_append.mpr (Or.inl ha)
  by_cases hb : F.P x a ∈ blocked
  · exact List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨_,hb,F.back _ _ hot⟩))
  have live : F.B a (F.P x a) = true := by
    rw [F.polar _ _ _ hot,F.sym a x,hot,alt]; rfl
  have ax : F.B a x = true := by rw [F.sym,hot]
  have give : F.P a (F.P x a) = x := by rw [comm x a hot,F.back _ _ ax]
  exact False.elim (h ⟨a,_,ha,hb,live,give⟩)

#print axioms exchange
#print axioms oneLower
#print axioms two
#print axioms noPrecedence
#print axioms fresh
end Intrinsic
