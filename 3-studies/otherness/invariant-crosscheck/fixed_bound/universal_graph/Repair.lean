import OneCell

namespace Blind
open Obelisk.One PortPairs PortChoice Anonymous Classical
noncomputable section
variable {V : Type} {G R T : Graph V}

def Realized (G R : Graph V) :=
  ∃ (P : Type) (H : Op P) (_ : Axiom H) (e : V ≃ Act H),
    (∀ x y, G x y ↔ OrderFree (e x) (e y)) ∧ (∀ x y, R x y ↔ one (e x) (e y))

theorem classification (r : Realized G R) : Subsingleton V ∨ Represents G R := by
  obtain ⟨P,H,h,e,g,i⟩ := r
  by_cases room : Room P
  · cases subsingleton_or_nontrivial P with
    | inr nt => exact .inr ⟨P,H,h,room,nt,e,g,i⟩
    | inl sm =>
      left
      constructor
      intro x y
      obtain ⟨a,b,d,_⟩ := (e x).property
      exact (d (sm.elim a b)).elim
  left
  constructor
  intro x y
  obtain ⟨a,b,ab,p⟩ := (e x).property
  obtain ⟨c,d,cd,q⟩ := (e y).property
  have m : ∀ z, z = a ∨ z = b := by
    intro z
    by_contra no
    exact room (of_triple ab (fun eq => no (.inl eq.symm)) (fun eq => no (.inr eq.symm)))
  apply e.injective
  apply Subtype.ext
  rw [p,q]
  rcases m c with rfl|rfl <;> rcases m d with rfl|rfl
  all_goals first | contradiction | rfl | exact funext (((axiom_iff H).mp h).sym _ _)

theorem trivial_answer [Subsingleton V] (r : Realized G R) : R = fun _ _ => False := by
  obtain ⟨_,_,_,e,_,i⟩ := r
  funext x y
  apply propext
  rw [i,Subsingleton.elim x y,one,PortPairs.diag]
  simp

theorem forget (r : Represents G R) : Realized G R := by
  obtain ⟨_,_,h,_,_,e,g,i⟩ := r
  exact ⟨_,_,h,e,g,i⟩

theorem all_cases (r : Realized G R) :
    (∀ U W, Realized G U → Realized G W → U = W) ↔ Thin G := by
  rcases subsingleton_or_nontrivial V with sm|nm
  · have t : Thin G := fun _ _ _ _ _ _ _ => Equiv.ext (fun _ => sm.elim _ _)
    exact ⟨fun _ => t,fun _ _ _ a b => (trivial_answer a).trans (trivial_answer b).symm⟩
  have big {A} (p : Realized G A) : Represents G A := (classification p).resolve_left
    (fun sm => let ⟨a,b,d⟩ := nm.exists_pair_ne; d (sm.elim a b))
  rw [← criterion (big r)]
  exact ⟨fun f _ _ a b => f _ _ (forget a) (forget b),fun f _ _ a b => f _ _ (big a) (big b)⟩

abbrev Answers (G : Graph V) := {R // Realized G R}
def rec (G : Graph V) (_ : Answers G) := G
def goal (G : Graph V) (x : Answers G) := x.val

theorem fibre (r : Realized G R) :
    (∃ d : {g // ∃ w, rec G w = g} → Graph V, ∀ w, d ⟨rec G w,w,rfl⟩ = goal G w) ↔ Thin G := by
  rw [Obelisk.recovery_iff_constant_on_fibres (rec G) (goal G),← all_cases r]
  exact ⟨fun f _ _ a b => f ⟨_,a⟩ ⟨_,b⟩ rfl,fun f a b _ => f _ _ a.property b.property⟩

theorem minimum {A : Type} (G : Graph V) (tag : Answers G → A) :
    (∃ d : {g // ∃ w, (rec G w,tag w) = g} → Graph V,
      ∀ w, d ⟨(rec G w,tag w),w,rfl⟩ = goal G w) ↔ Function.Injective tag := by
  rw [Obelisk.recovery_iff_constant_on_fibres (fun w => (rec G w,tag w)) (goal G)]
  exact ⟨fun f _ _ e => Subtype.ext (f _ _ (Prod.ext rfl e)),
    fun f x y e => congrArg _ (f (Prod.mk.inj e).2)⟩

theorem no_bit (r : Represents G R) (t : Represents G T) (ne : R ≠ T)
    (bit : Answers G → Bool) :
    ¬ ∃ d : {g // ∃ w, (rec G w,bit w) = g} → Graph V,
      ∀ w, d ⟨(rec G w,bit w),w,rfl⟩ = goal G w := by
  rw [minimum]
  obtain ⟨U,u,ur,ut⟩ := not_binary r t ne
  let a : Answers G := ⟨_,forget r⟩
  let b : Answers G := ⟨_,forget t⟩
  let c : Answers G := ⟨_,forget u⟩
  intro inj
  have ab : bit a ≠ bit b := fun e => ne (congrArg Subtype.val (inj e))
  have ca : bit c ≠ bit a := fun e => ur (congrArg Subtype.val (inj e))
  have cb : bit c ≠ bit b := fun e => ut (congrArg Subtype.val (inj e))
  have small (p q z : Bool) : p = q ∨ z = p ∨ z = q := by
    cases p <;> cases q <;> cases z <;> decide
  exact ((small _ _ _).resolve_left ab).elim ca cb

theorem exact_question (x y : V) {A : Type} (tag : Answers G → A) :
    (∃ d : {g // ∃ w, (rec G w,tag w) = g} → Bool,
      ∀ w, d ⟨(rec G w,tag w),w,rfl⟩ = decide (w.val x y)) ↔
    ∀ a b, tag a = tag b → (a.val x y ↔ b.val x y) := by
  rw [Obelisk.recovery_iff_constant_on_fibres (fun w => (rec G w,tag w))
    (fun w => decide (w.val x y))]
  simp only [rec,Prod.mk.injEq,true_and,decide_eq_decide]

theorem all_or_countable :
    (∀ (V : Type) (G R : Graph V), Realized G R → Thin G) ↔
    (∀ (V : Type) [Countable V] [Infinite V] (G R : Graph V), Represents G R → Thin G) := by
  constructor
  · exact fun k V _ _ g q p => k V g q (forget p)
  intro k V g q p
  rw [← all_cases p]
  intro A B a b
  by_contra d
  rcases classification a with sm|u
  · exact d ((trivial_answer a).trans (trivial_answer b).symm)
  rcases classification b with sm|v
  · exact d ((trivial_answer a).trans (trivial_answer b).symm)
  obtain ⟨W,small,big,i,j,ne⟩ := smaller_collision u v d
  let _ : Countable W := small
  let _ : Infinite W := big.to_subtype
  exact ne ((criterion i).mpr (k W _ _ i) _ _ i j)
end
end Blind
#print axioms Obelisk.recovery_iff_constant_on_fibres
-- AUDIT
#print axioms Blind.classification
#print axioms Blind.trivial_answer
#print axioms Blind.forget
#print axioms Blind.all_cases
#print axioms Blind.fibre
#print axioms Blind.minimum
#print axioms Blind.no_bit
#print axioms Blind.exact_question
#print axioms Blind.all_or_countable
