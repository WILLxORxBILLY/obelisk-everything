import Third
set_option autoImplicit false
namespace Otherness.Mask
open Third
variable {X : Type} {B : X → X → Bool}
def Full (B : X → X → Bool) := ∀ a x, ∃ y, sum B a x y
def Period (B : X → X → Bool) (a : X) := ∀ x, ∃ y, sum B a x y
def Blind (B : X → X → Bool) (a : X) :=
  ∀ x, ¬ Rec (quiet B a) (fun u => u = x)

theorem fibre (T : Table B) (C : closed B) {a : X} (ac : active B a) (x : X) :
    (¬ Rec (quiet B a) (fun u => u = x)) ↔ ∃ y, sum B a x y := by
  constructor
  · intro f
    obtain ⟨y,h,n⟩ := hidden.mp f
    exact ⟨y,sharp (((characterization T).mp C a).2) h n⟩
  rintro ⟨y,k⟩
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have e : quiet B a x = quiet B a y := by
    apply agree.mpr
    intro p l
    rw [k,l,Bool.false_xor]
  have eq : y = x := (h x y e).mp rfl
  obtain ⟨p,v⟩ := ac
  have z := k p
  rw [eq,v] at z
  cases u : B x p <;> simp [u] at z

theorem transport (T : Table B) (C : closed B) {a : X} (k : Period B a)
    (b : X) (e : B a b = true) : Period B b := by
  intro x
  obtain ⟨y,u⟩ := k x
  cases f : B b x with
  | true =>
    exact C _ _ f
  | false =>
    have r : B b y = true := by rw [T.sym b y,u,e,T.sym x b,f]; rfl
    obtain ⟨z,v⟩ := C _ _ r
    obtain ⟨w,l⟩ := k z
    refine ⟨w,fun p => ?_⟩
    rw [l,v,u]
    cases B a p <;> cases B b p <;> cases B x p <;> rfl

theorem propagate (T : Table B) (C : closed B) {a : X} (ac : active B a)
    (k : Period B a) : Full B := by
  obtain ⟨b,e⟩ := ac
  have m := transport T C k b e
  intro x
  cases f : B b x with
  | true => exact transport T C m x f
  | false =>
    obtain ⟨y,u⟩ := k x
    have r : B b y = true := by rw [T.sym b y,u,T.sym x b,f,e]; rfl
    have n := transport T C m y r
    intro z
    obtain ⟨v,h⟩ := n z
    obtain ⟨w,l⟩ := k v
    refine ⟨w,fun p => ?_⟩
    rw [l,h,u]
    cases B a p <;> cases B x p <;> cases B z p <;> rfl

theorem oneMask (T : Table B) (C : closed B) {a : X} (ac : active B a) :
    Blind B a ↔ Full B := by
  constructor
  · exact fun h => propagate T C ac (fun x => (fibre T C ac x).mp (h x))
  exact fun h x => (fibre T C ac x).mpr (h a x)

theorem exposedGap (T : Table B) (C : closed B) {a : X} (ac : active B a)
    (h : ¬ Full B) :
    ∃ x, B a x = false ∧ Rec (quiet B a) (fun u => u = x) ∧ ¬ ∃ y, sum B a x y := by
  have k := mt (oneMask T C ac).mp h
  unfold Blind at k
  have w := Classical.not_forall.mp k
  obtain ⟨x,t⟩ := w
  have r := Classical.byContradiction t
  have n : ¬ ∃ y, sum B a x y := fun w => (fibre T C ac x).mpr w r
  exact ⟨x,by cases f : B a x with
               | false => rfl
               | true => exact (n (C a x f)).elim,r,n⟩
end Otherness.Mask

namespace Otherness.Mask
open Third
variable {X : Type} {B : X → X → Bool}
theorem exactRepair (T : Table B) (C : closed B) {a p : X} (ac : active B a) :
    Rec (repaired B a p) id ↔ B a p = true := by
  refine ⟨?_,fun e => ((characterization T).mp C a).2 p e⟩
  intro h
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres] at h
  obtain ⟨x,e⟩ := ac
  obtain ⟨y,k⟩ := C a x e
  obtain ⟨q,n⟩ := alt T k e
  cases f : B a p with
  | true => rfl
  | false => exact (n (h x y (Prod.ext q (agree.mp q p f)))).elim

theorem dichotomy (T : Table B) (C : closed B) {a : X} (ac : active B a) :
    Full B ↔ ∀ x, B a x = false → ¬ Rec (quiet B a) (fun u => u = x) := by
  constructor
  · exact fun h x _ => (oneMask T C ac).mpr h x
  intro h
  apply (oneMask T C ac).mp
  intro x
  cases e : B a x with
  | false => exact h x e
  | true => exact ((characterization T).mp C a).1 x e
end Otherness.Mask

namespace Otherness.Mask
open Third
variable {X : Type} {B : X → X → Bool}
def Gap (B : X → X → Bool) (a x : X) := ¬ ∃ y, sum B a x y

theorem two (T : Table B) (C : closed B) {a x b z : X} (n : Gap B a x) (ax : B a x = false) (ab : B a b = false)
    (e : B x b = true) (u : sum B x b z) : Gap B a b ∧ Gap B a z := by
  constructor
  · rintro ⟨w,l⟩
    have r : B w z = true := by
      rw [l,T.sym a z,T.sym b z,u,u,T.sym x a,T.sym b a,ax,ab,e,T.diag]; rfl
    obtain ⟨v,k⟩ := C w z r
    apply n
    refine ⟨v,fun p => ?_⟩
    rw [k,l,u]
    cases B a p <;> cases B b p <;> cases B x p <;> rfl
  rintro ⟨w,l⟩
  have r : B w b = true := by
    rw [l,u,ab,e,T.diag]; rfl
  obtain ⟨v,k⟩ := C w b r
  apply n
  refine ⟨v,fun p => ?_⟩
  rw [k,l,u]
  cases B a p <;> cases B b p <;> cases B x p <;> rfl

theorem through (T : Table B) (C : closed B) {a : X}
    (zero : ∃ o, ∀ p, B o p = false) {x : X} (n : Gap B a x) :
    ∃ b z, Gap B a x ∧ Gap B a b ∧ Gap B a z ∧
      B x b = true ∧ B x z = true ∧ B b z = true ∧ sum B x b z := by
  have ax : B a x = false := by
    cases l : B a x with
    | false => rfl
    | true => exact (n (C a x l)).elim
  obtain ⟨o,d⟩ := zero
  have diff : quiet B a x ≠ quiet B a a := by
    intro eq
    by_cases f : x = a
    · subst x
      apply n
      refine ⟨o,fun p => ?_⟩
      rw [d]; cases B a p <;> rfl
    have w := sharp (((characterization T).mp C a).2) eq f
    exact n ⟨a,w⟩
  have ex : ∃ b, B a b = false ∧ B x b = true := by
    apply Classical.byContradiction
    intro k
    apply diff
    apply agree.mpr
    intro p u
    cases l : B x p with
    | false => exact u.symm
    | true => exact (k ⟨p,u,l⟩).elim
  obtain ⟨b,ab,e⟩ := ex
  obtain ⟨z,u⟩ := C x b e
  obtain ⟨m,l⟩ := two T C n ax ab e u
  exact ⟨b,z,n,m,l,e,by rw [T.sym x z,u,T.diag,T.sym b x,e];rfl,
    by rw [T.sym b z,u,e,T.diag];rfl,u⟩
end Otherness.Mask

namespace Otherness.Mask
open Third
variable {X : Type} {B : X → X → Bool}
theorem gapClosed (T : Table B) (C : closed B) {a x b : X}
    (n : Gap B a x) (m : Gap B a b) (e : B x b = true) :
    ∃ z, sum B x b z ∧ Gap B a z := by
  have off (v : X) (k : Gap B a v) : B a v = false := by
    cases f : B a v with
    | false => rfl
    | true => exact (k (C a v f)).elim
  obtain ⟨z,u⟩ := C x b e
  exact ⟨z,u,(two T C n (off x n) (off b m) e u).2⟩

theorem threshold (T : Table B) (C : closed B) {a : X} (ac : active B a)
    (zero : ∃ o, ∀ p, B o p = false) :
    Full B ↔ ¬ ∃ x b z, B x b = true ∧ B x z = true ∧ B b z = true ∧
       Rec (quiet B a) (fun u => u = x) ∧ Rec (quiet B a) (fun u => u = b) ∧
       Rec (quiet B a) (fun u => u = z) := by
  constructor
  · rintro h ⟨x,_,_,_,_,_,r,_⟩
    exact (oneMask T C ac).mpr h x r
  intro h
  apply Classical.byContradiction
  intro k
  obtain ⟨x,_,r,n⟩ := exposedGap T C ac k
  obtain ⟨b,z,_,m,l,e,i,j,_⟩ := through T C zero n
  have dec (v : X) (w : Gap B a v) : Rec (quiet B a) (fun u => u = v) :=
    Classical.byContradiction fun f => w ((fibre T C ac v).mp f)
  exact h ⟨x,b,z,e,i,j,r,dec b m,dec z l⟩
end Otherness.Mask
