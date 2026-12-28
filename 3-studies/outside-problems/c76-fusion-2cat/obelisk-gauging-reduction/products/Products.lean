import Obelisk.Recovery
import Mathlib.Algebra.Module.ZMod
import Mathlib.Algebra.Category.Grp.Injective
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.FieldTheory.Finite.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith
noncomputable section
namespace Products
open Module
abbrev Bit := ZMod 2
def Rec {X Y Z : Type} (r : X → Y) (t : X → Z) :=
  ∃ d : {y // ∃ x, r x = y} → Z, ∀ x, d ⟨r x,x,rfl⟩ = t x

variable {X B : Type} {e : X}
structure Law (X : Type) (e : X) where
  m : X → X → X
  unit : ∀ x, m e x = x
  right : ∀ x, m x e = x
  assoc : ∀ x y z, m (m x y) z = m x (m y z)
  lc : ∀ x, Function.Injective (m x)
  rc : ∀ y, Function.Injective (fun x => m x y)
  div : X → X → X
  solve : ∀ x y, m x (div x y) = y

variable (L M : Law X e)
theorem inverse (x : X) : L.m (L.div x e) x = e := by
  apply L.lc x
  rw [← L.assoc,L.solve,L.unit,L.right]

section Flags
variable [DecidableEq X] [AddCommGroup B]
def edge (x : X) (b : B) (i : X) : B := if x = i then b else 0
def face (F : X → B → B) (g h : X) (b : B) (i : X) :=
  edge g b i + edge h (F g b) i - edge (L.m g h) b i
def Flag (F : X → B → B) (g h t k u : X) (c d : B) :=
  ∀ i, face L F g h c i + face L F t k c i - face L F g u c i - face L F h k d i = 0
def Square (F : X → B → B) (g : X) (c : B) :=
  ∀ i, face L F g g c i + face L F e e c i = 0
def UnitFlag (F : X → B → B) (g : X) (c d : B) :=
  ∀ i, face L F g e c i - face L F e e d i = 0
structure Action (L : Law X e) (B : Type) where
  f : X → B → B
  unit : ∀ c, f e c = c
  prod : ∀ g h c, f (L.m g h) c = f h (f g c)

variable {L M} (F : Action L B) (G : Action M B)
theorem unit_flag (g : X) (c d : B) :
    UnitFlag L F.f g c d ↔ F.f g c = d := by
  have r (i : X) : face L F.f g e c i - face L F.f e e d i =
      edge e (F.f g c) i - edge e d i := by
    simp only [face,L.unit,L.right,F.unit]
    abel
  simp only [UnitFlag,r,sub_eq_zero]
  exact ⟨fun h => by simpa only [edge,ite_true] using h e, fun h i => by rw [h]⟩

theorem valid (g h k : X) (c : B) :
    Flag L F.f g h (L.m g h) k (L.m h k) c (F.f g c) := by
  intro i
  simp only [face,F.prod,L.assoc]
  abel

-- Given agreement on flags and transport, inspect the coefficient at the proposed product.
theorem at_product (tr : F.f = G.f)
    (flags : Flag L F.f = Flag M G.f) (c : B) (g h k : X)
    (ne : M.m g h ≠ L.m g h) (ke : k ≠ e) :
    let t := L.m g h
    let u := L.m h k
    c + edge (M.m g u) c t - edge u (F.f g c) t + edge (M.m h k) (F.f g c) t = 0 := by
  have a := valid F g h k c
  rw [flags] at a
  have b := a (L.m g h)
  have z : M.m (L.m g h) k ≠ L.m g h := fun p =>
    ke (M.lc _ (p.trans (M.right _).symm))
  simp only [face,← tr,F.prod] at b
  rw [show edge (M.m g h) c (L.m g h) = 0 by simp [edge,ne],
      show edge (M.m (L.m g h) k) c (L.m g h) = 0 by simp [edge,z],
      show edge (L.m g h) c (L.m g h) = c by simp [edge]] at b
  dsimp
  rw [← b]
  abel

theorem cover (tr : F.f = G.f) (flags : Flag L F.f = Flag M G.f)
    {c : B} (nz : c ≠ 0) (g h : X) (ne : M.m g h ≠ L.m g h) :
    let t := L.m g h
    ∀ k, k = e ∨ k = L.div h t ∨ k = M.div h t ∨ k = L.div h (M.div g t) := by
  intro t k
  by_cases a : k = e
  · exact .inl a
  by_cases b : L.m h k = t
  · exact .inr (.inl (L.lc h (b.trans (L.solve _ _).symm)))
  by_cases d : M.m h k = t
  · exact .inr (.inr (.inl (M.lc h (d.trans (M.solve _ _).symm))))
  by_cases f : M.m g (L.m h k) = t
  · exact .inr (.inr (.inr (L.lc h ((M.lc g (f.trans (M.solve _ _).symm)).trans
      (L.solve _ _).symm))))
  have w := at_product F G tr flags c g h k ne a
  unfold t at b d f
  exact (nz (by simpa [edge,b,d,f] using w)).elim

theorem involution (tr : F.f = G.f) (flags : Flag L F.f = Flag M G.f)
    (sq : Square L F.f = Square M G.f) {c : B} (nz : c ≠ 0)
    (g : X) (gg : L.m g g = e) : M.m g g = e := by
  by_contra bad
  have ge : g ≠ e := by intro h; subst g; exact bad (M.unit _)
  have ne : M.m g g ≠ L.m g g := gg.symm ▸ bad
  have w := at_product F G tr flags c g g g ne ge
  have fc : F.f g c = c := by
    have h : c - F.f g c = 0 := by simpa [edge,gg,M.right,ge,bad] using w
    exact (sub_eq_zero.mp h).symm
  let k := M.div g e
  have mk : M.m g k = e := M.solve _ _
  have ke : k ≠ e := fun p => ge ((M.right g).symm.trans ((congrArg (M.m g) p.symm).trans mk))
  have u : L.m g k ≠ e := fun p => bad (by
    have h := L.lc g (p.trans gg.symm)
    exact (congrArg (M.m g) h.symm).trans mk)
  have v : M.m g (L.m g k) ≠ e := fun p =>
    ge (L.rc k ((M.lc g (p.trans mk.symm)).trans (L.unit k).symm))
  have cc : c + c = 0 := by
    simpa [edge,gg,mk,u,v,fc] using at_product F G tr flags c g g k ne ke
  have s : Square L F.f g c := by
    intro i
    simp only [face,L.unit,F.unit,gg,fc]
    have r : edge g c i + edge g c i = 0 := by unfold edge; split <;> simp [cc]
    rw [r]
    abel
  rw [sq] at s
  have y := s e
  exact nz (by simpa [face,edge,M.unit,G.unit,← tr,fc,ge,bad] using y)

def Small (X : Type) : Prop := ∀ a b c d : X, a ≠ b → a ≠ c → a ≠ d →
  b ≠ c → b ≠ d → c ≠ d → ∀ x, x = a ∨ x = b ∨ x = c ∨ x = d
theorem small_of_cover (w y z v : X) (all : ∀ x, x = w ∨ x = y ∨ x = z ∨ x = v) :
    Small X := by
  intro a b c d ab ac ad bc bd cd x
  by_contra no
  have q : ({a,b,c,d,x} : Finset X) ⊆ {w,y,z,v} := by
    intro i _
    simpa using all i
  have h := Finset.card_le_card q
  have xa : x ≠ a := by tauto
  have xb : x ≠ b := by tauto
  have xc : x ≠ c := by tauto
  have xd : x ≠ d := by tauto
  have u : ({a,b,c,d,x} : Finset X).card = 5 := by
    simp [ab,ac,ad,bc,bd,cd,xa.symm,xb.symm,xc.symm,xd.symm]
  have r : ({w,y,z,v} : Finset X).card ≤ 4 :=
    (Finset.card_insert_le _ _).trans (Nat.succ_le_succ
      ((Finset.card_insert_le _ _).trans (Nat.succ_le_succ
        ((Finset.card_insert_le _ _).trans (Nat.succ_le_succ (by simp))))))
  omega

omit [DecidableEq X] in
theorem inverse_small (sm : Small X) (same : ∀ x, L.m x x = e ↔ M.m x x = e)
    {g h : X} (gh : L.m g h = e) : M.m g h = e := by
  by_contra ne
  let y := M.div g e
  have gy : M.m g y = e := M.solve _ _
  have yg : M.m y g = e := inverse M _
  have hg : L.m h g = e := by
    have a := L.lc g (gh.trans (L.solve g e).symm)
    rw [a]; exact inverse L _
  have eg : g ≠ e := fun p => ne (by simpa [p,M.unit] using (show h = e from by
    simpa [p,L.unit] using gh))
  have eh : h ≠ e := fun p => eg (by simpa [p,L.right] using gh)
  have ey : y ≠ e := fun p => eg (by simpa [p,M.right] using gy)
  have a : g ≠ h := fun p => ne (by subst h; exact (same g).mp gh)
  have b : g ≠ y := fun p => a (L.lc g (((same g).mpr
    ((congrArg (M.m g) p).trans gy)).trans gh.symm))
  have d : h ≠ y := fun p => ne ((congrArg (M.m g) p).trans gy)
  have sol := L.solve y e
  rcases sm g h y e a b eg d eh ey (L.div y e) with p|p|p|p
  · rw [p] at sol; exact d (L.rc g (hg.trans sol.symm))
  · rw [p] at sol; exact b (L.rc h (gh.trans sol.symm))
  · rw [p] at sol; exact b (M.lc y (yg.trans ((same y).mp sol).symm))
  · rw [p,L.right] at sol; exact ey sol

omit [DecidableEq X] in
theorem square_small (sm : Small X) (g x : X) (nge : g ≠ e)
    (ng : L.m g g ≠ g) (nu : L.m g g ≠ e)
    (xe : x ≠ e) (xg : x ≠ g) (xx : x ≠ L.m g g) : L.m g (L.m g g) ≠ e := by
  intro q
  rcases sm g (L.m g g) x e ng.symm xg.symm nge xx.symm nu xe (L.m g x) with p|p|p|p
  · exact xe (L.lc g (p.trans (L.right _).symm))
  · exact xg (L.lc g p)
  · exact nge (L.rc x (p.trans (L.unit _).symm))
  · exact xx (L.lc g (p.trans q.symm))

omit [DecidableEq X] in
theorem rigidity (sm : Small X) (same : ∀ x, L.m x x = e ↔ M.m x x = e)
    (g h : X) : M.m g h = L.m g h := by
  by_contra ne
  have ge : g ≠ e := by intro p; simp [p,M.unit,L.unit] at ne
  have he : h ≠ e := by intro p; simp [p,M.right,L.right] at ne
  have a : L.m g h ≠ e := fun p => ne ((inverse_small sm same p).trans p.symm)
  have b : M.m g h ≠ e := fun p => ne (p.trans (inverse_small sm (fun x => (same x).symm) p).symm)
  have ag : L.m g h ≠ g := fun p => he (L.lc g (p.trans (L.right _).symm))
  have bg : M.m g h ≠ g := fun p => he (M.lc g (p.trans (M.right _).symm))
  have ah : L.m g h ≠ h := fun p => ge (L.rc h (p.trans (L.unit _).symm))
  have bh : M.m g h ≠ h := fun p => ge (M.rc h (p.trans (M.unit _).symm))
  have all := sm (M.m g h) (L.m g h) g e ne bg b ag a ge
  have eq : h = g := by have t := all h; grind
  subst h
  have sol := L.solve g e
  rcases all (L.div g e) with p|p|p|p
  · rw [p] at sol
    exact square_small (L := M) sm g _ ge bg b a ag (Ne.symm ne) (inverse_small sm same sol)
  · rw [p] at sol; exact square_small (L := L) sm g _ ge ag a b bg ne sol
  · rw [p] at sol; exact a sol
  · rw [p,L.right] at sol; exact ge sol

abbrev World (X B : Type) (e : X) := Σ l : Law X e, Action l B
def tests (w : World X B e) :=
  (UnitFlag w.1 w.2.f, Square w.1 w.2.f, Flag w.1 w.2.f)
theorem recover_both (e : X) {c : B} (nz : c ≠ 0) :
    Rec (tests (X := X) (B := B) (e := e)) (fun w => (w.1.m,w.2.f)) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  rintro ⟨L,F⟩ ⟨M,G⟩ h
  obtain ⟨un,sq,fl⟩ := (show UnitFlag L F.f = UnitFlag M G.f ∧
      Square L F.f = Square M G.f ∧ Flag L F.f = Flag M G.f from by simpa [tests] using h)
  have tr : F.f = G.f := by
    funext g b
    apply (unit_flag F _ _ _).mp
    rw [un,unit_flag]
  refine Prod.ext ?_ tr
  funext g h
  change L.m g h = M.m g h
  by_contra ne
  have sm := small_of_cover _ _ _ _ (cover F G tr fl nz g h (Ne.symm ne))
  exact ne (rigidity sm (fun x => ⟨involution F G tr fl sq nz x,
    involution G F tr.symm fl.symm sq.symm nz x⟩) g h).symm
end Flags
end Products
-- Axiom audit
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Products.inverse
#print axioms Products.unit_flag
#print axioms Products.valid
#print axioms Products.at_product
#print axioms Products.cover
#print axioms Products.involution
#print axioms Products.small_of_cover
#print axioms Products.inverse_small
#print axioms Products.square_small
#print axioms Products.rigidity
#print axioms Products.recover_both
