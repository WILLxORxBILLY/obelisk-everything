import Obelisk
import Minimum

namespace Second
open Obelisk.One PortPairs PortChoice Anonymous Blind Classical Universal Forcing.Progression
noncomputable section
variable {P : Type} {H : Op P} {a b c : P}

/-- One indexed chain furnishes both rational subdivisions and a path of length three. -/
theorem indexed (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    (n : ℕ) (pos : 0 < n) :
    ∃ u : ℕ → P, Function.Injective u ∧ u 0 = b ∧ u n = c ∧ (∀ i, a ≠ u i) ∧
      (∀ i j, s H a (u (i+j)) (u i) = u (i+j+j)) ∧
      s H (u 3) (s H a b (u 3)) (u 1) = u 9 := by
  let A := {p : P // p ≠ a}
  let _ : Zero A := ⟨⟨b,ab.symm⟩⟩
  let x : A := ⟨c,ac.symm⟩
  have xn : x ≠ 0 := fun k => bc (congrArg Subtype.val k.symm)
  let f := name a
  let law := transfer_law f ((axiom_iff H).mp h)
  let L := law.exchange (room xn)
  obtain ⟨z,root,_⟩ := L.individual_roots x n (law.free x xn) pos
  have free : Free L.T z := free_of_multiple L.generated (n := n)
    (root.symm ▸ (show Free L.T x from law.free x xn))
  let v (i : ℕ) := some (N L.T i z)
  have inj : Function.Injective v := fun _ _ p =>
    index_injective L.generated z free (Option.some.inj p)
  refine ⟨fun i => f (v i),f.injective.comp inj,rfl,?_,fun i => f.injective.ne (show none ≠ v i by simp [v]),?_,?_⟩
  · change f (some (N L.T n z)) = c
    rw [root]
    rfl
  · intro i j
    have eq : s (transfer f H) none (v (i+j)) (v i) = v (i+j+j) := by
      change L.s none (v (i+j)) (v i) = _
      unfold v
      rw [L.point,progression]
    exact (transfer_s f H none _ _).symm.trans (congrArg f eq)
  · have nz := nonzero L.generated free
    have t : N L.T 3 z ≠ 0 := free _ (by decide)
    have d := scale L.generated (N L.T 3 z) z 3 t free (by decide)
    rw [L.vf t,nest L.generated] at d
    have eq : L.s (v 3) (L.s none (some 0) (v 3)) (v 1) = v 9 := by
      unfold v
      rw [L.point,Forcing.Progression.one L.generated]
      change L.D (N L.T 3 z) (some z) = _
      rw [L.dp t nz,← d]
    have e := congrArg f eq
    change f (s (transfer f H) (v 3) (s (transfer f H) none (some 0) (v 3)) (v 1)) = _ at e
    rw [transfer_s,transfer_s] at e
    exact e

theorem three (h : Axiom H) (m : Room P) (x y : Act H) (xy : Blind.one x y) :
    ∃ v w, OrderFree x v ∧ OrderFree v w ∧ OrderFree w y := by
  obtain ⟨a,xa,ya,ne⟩ := stationary h x y xy
  obtain ⟨b,ab,rfl⟩ := rebase h m x xa
  obtain ⟨c,ac,rfl⟩ := rebase h m y ya
  have bc : b ≠ c := by rintro rfl; exact ne rfl
  obtain ⟨u,inj,e0,e5,out,step,sq⟩ := indexed h ab ac bc 5 (by decide)
  have away : b ≠ u 3 := e0 ▸ inj.ne (show 0 ≠ 3 by decide)
  have v : u 3 ≠ s H a b (u 3) := Ne.symm (h.fourth a b _ ab (out _) away).2.2.1
  have w := inj.ne (show 1 ≠ 9 by decide)
  refine ⟨pair H v,pair H w,(switch h m _ v).mpr rfl,(switch h m _ w).mpr sq,
    (PortChoice.reverse _ _).mpr ((switch h m _ w).mpr ?_)⟩
  change s H a c (u 1) = u 9
  rw [← e5]
  exact step 1 4

theorem subdivide (h : Axiom H) (m : Room P) (x y : Act H) (xy : Blind.one x y)
    (n : ℕ) (pos : 0 < n) :
    ∃ u : ℕ → Act H, u 0 = x ∧ u n = y ∧ ∀ i, turn h (u (i+1)) (u i) = u (i+2) := by
  obtain ⟨a,xa,ya,ne⟩ := stationary h x y xy
  obtain ⟨b,ab,rfl⟩ := rebase h m x xa
  obtain ⟨c,ac,rfl⟩ := rebase h m y ya
  have bc : b ≠ c := by rintro rfl; exact ne rfl
  obtain ⟨u,_,e0,en,out,step,_⟩ := indexed h ab ac bc n pos
  refine ⟨fun i => pair H (out i),Subtype.ext (congrArg (s H a) e0),
    Subtype.ext (congrArg (s H a) en),?_⟩
  intro i
  rw [turn_pair]
  apply Subtype.ext
  change s H (s H a (u (i+1)) a) (s H a (u (i+1)) (u i)) = s H a (u (i+2))
  rw [((axiom_iff H).mp h).anchor m a _ (out _),step i 1]

theorem relate {B : Type} (h : Axiom H) (m : Room P) (f : Act H → B)
    (same : ∀ x y, Blind.one x y → f x = f y) (x y : Act H) : f x = f y := by
  have join (u v : Act H) (p : P) (up : u.val p = p) (vp : v.val p = p) : f u = f v := by
    by_cases e : u = v
    · rw [e]
    exact same _ _ ((shared h m _ _).mpr ⟨⟨p,up,vp⟩,e⟩)
  obtain ⟨a,b,ab,l⟩ := x.property
  obtain ⟨c,d,cd,r⟩ := y.property
  have xa := ((fixes_both h m x ab).mpr (Subtype.ext l)).1
  have yc := ((fixes_both h m y cd).mpr (Subtype.ext r)).1
  by_cases ac : a = c
  · subst c
    exact join _ _ _ xa yc
  have t := (fixes_both h m (pair H ac) ac).mpr rfl
  exact (join _ _ _ xa t.1).trans (join _ _ _ t.2 yc)

theorem connected {B : Type} (h : Axiom H) (m : Room P) (f : Act H → B)
    (same : ∀ x y, OrderFree x y → f x = f y) (x y : Act H) : f x = f y := by
  apply relate h m f _ x y
  intro a b ab
  obtain ⟨i,j,u,v,w⟩ := three h m _ _ ab
  exact (same _ _ u).trans ((same _ _ v).trans (same _ _ w))
end
end Second
#print axioms Obelisk.recovery_iff_constant_on_fibres
-- AUDIT
#print axioms Second.indexed
#print axioms Second.three
#print axioms Second.subdivide
#print axioms Second.relate
#print axioms Second.connected
