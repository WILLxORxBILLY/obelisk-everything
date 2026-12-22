import Merge
import Record

/-! The Conflicting Changes Theorem. Proposed equalities of complete futures
are jointly realizable exactly when their deterministic closure never
puts two opposite observations on the same ordered pair. -/
namespace ChangeQuestion.Conflict
open Return Record Merge
set_option autoImplicit false
variable {Q : Type}

abbrev Data (Q : Type) := List Q → Q → Q → Bool → Prop
abbrev Links (Q : Type) := List Q → List Q → Prop

def Reads {S : Type} (E : Data Q) (M : Machine Q S) (s : S) : Prop :=
  ∀ u i j b, E u i j b → diff M (go M s u) i j = b

def Fits (E : Data Q) (H : Links Q) : Prop :=
  ∃ (S : Type) (M : Machine Q S) (s : S), Reads E M s ∧
    ∀ u v, H u v → Same M (go M s u) (go M s v)

def Clash (E : Data Q) (H : Links Q) : Prop :=
  ∃ u v i j, Close H u v ∧ E u i j true ∧ E v i j false

theorem future_close {S : Type} {H : Links Q} {M : Machine Q S} {s : S}
    (f : ∀ u v, H u v → Same M (go M s u) (go M s v))
    {u v : List Q} (h : Close H u v) : Same M (go M s u) (go M s v) := by
  induction h with
  | base e => exact f _ _ e
  | refl => exact same_refl _ _
  | symm _ ih => exact same_symm _ ih
  | trans _ _ a b => exact same_trans _ a b
  | step i _ ih => rw [Return.append,Return.append]; exact stable _ ih _

variable (E : Data Q) (H : Links Q)
theorem necessary (ok : Fits E H) : ¬ Clash E H := by
  obtain ⟨S,M,s,r,h⟩ := ok
  rintro ⟨u,v,i,j,c,a,b⟩
  have f := future_close h c [i,j] [] i j [] rfl
  rw [go,go,r _ _ _ _ a,r _ _ _ _ b] at f
  contradiction

noncomputable section
open Classical
def fill (u : List Q) (i j : Q) : Bool :=
  decide (∃ v, Close H u v ∧ E v i j true)

theorem stable_fill {u v : List Q} (h : Close H u v) (i j : Q) :
    fill E H u i j = fill E H v i j := by
  have eq : (∃ w, Close H u w ∧ E w i j true) ↔
            (∃ w, Close H v w ∧ E w i j true) := by
    constructor
    · rintro ⟨w,a,b⟩
      exact ⟨w,.trans (.symm h) a,b⟩
    · rintro ⟨w,a,b⟩
      exact ⟨w,.trans h a,b⟩
  simp only [fill,eq]

theorem respects (ok : ¬ Clash E H) (u : List Q) (i j : Q) (b : Bool)
    (e : E u i j b) : fill E H u i j = b := by
  unfold fill
  cases b with
  | true => exact decide_eq_true ⟨u,.refl _,e⟩
  | false =>
    apply decide_eq_false
    rintro ⟨v,h,f⟩
    exact ok ⟨v,u,i,j,.symm h,f,e⟩

/-- An arbitrary initial answer row works. Store no answer history. -/
abbrev Carrier (Q : Type) := List Q × (Q → Bool)

def instrument : Machine Q (Carrier Q) where
  answer i p := p.2 i
  step i p := (p.1 ++ [i], fun j => xor (p.2 i) (fill E H p.1 i j))

theorem read (p : Carrier Q) (i j : Q) : diff (instrument E H) p i j = fill E H p.1 i j := by
  change xor (p.2 i) (xor (p.2 i) _) = _
  cases p.2 i <;> cases fill E H p.1 i j <;> rfl

theorem path (p : Carrier Q) (w : List Q) : (go (instrument E H) p w).1 = p.1 ++ w := by
  induction w generalizing p with
  | nil => simp [go]
  | cons i w ih => rw [go,ih]; simp [instrument]

theorem suffix {u v : List Q} (h : Close H u v) (w : List Q) :
    Close H (u ++ w) (v ++ w) := by
  induction w generalizing u v with
  | nil => simpa using h
  | cons i w ih => simpa using ih (.step i h)

theorem construct (ok : ¬ Clash E H) (b : Q → Bool) :
    Reads E (instrument E H) ([],b) ∧ ∀ u v, Close H u v →
      Same (instrument E H) (go (instrument E H) ([],b) u) (go (instrument E H) ([],b) v) := by
  constructor
  · intro u i j t e
    rw [read,path,List.nil_append]
    exact respects E H ok _ _ _ _ e
  · intro u v h _ w i j _ _
    rw [read,read,path,path,path,path,List.nil_append,List.nil_append]
    exact stable_fill E H (suffix H h w) i j

theorem criterion : Fits E H ↔ ¬ Clash E H := by
  refine ⟨necessary E H,fun ok => ?_⟩
  obtain ⟨a,b⟩ := construct E H ok (fun _ => false)
  exact ⟨_,_,_,a,fun u v h => b u v (.base h)⟩

/-- Exactly which single distinctions are inevitable on partial data? -/
theorem forced (u v : List Q) :
    (∀ (S : Type) (M : Machine Q S) (s : S), Reads E M s →
      ¬ Same M (go M s u) (go M s v)) ↔
    Clash E (fun p q => p = u ∧ q = v) := by
  let h : Links Q := fun p q => p = u ∧ q = v
  constructor
  · intro all
    apply Classical.byContradiction
    intro no
    obtain ⟨S,M,s,r,e⟩ := (criterion E h).mpr no
    exact all S M s r (e u v ⟨rfl,rfl⟩)
  · intro clash S M s r e
    apply necessary E h _ clash
    refine ⟨S,M,s,r,?_⟩
    rintro _ _ ⟨rfl,rfl⟩
    exact e
end
end ChangeQuestion.Conflict
#print axioms ChangeQuestion.Conflict.future_close
#print axioms ChangeQuestion.Conflict.necessary
#print axioms ChangeQuestion.Conflict.stable_fill
#print axioms ChangeQuestion.Conflict.respects
#print axioms ChangeQuestion.Conflict.read
#print axioms ChangeQuestion.Conflict.path
#print axioms ChangeQuestion.Conflict.suffix
#print axioms ChangeQuestion.Conflict.construct
#print axioms ChangeQuestion.Conflict.criterion
#print axioms ChangeQuestion.Conflict.forced

namespace ChangeQuestion.Conflict
open Return Record Merge
set_option autoImplicit false
variable {Q : Type}

/-- With immediate repetition imposed at every state, the only extra
obstruction is an observed change at a repeated question. -/
theorem repeatable (E : Data Q) (H : Links Q) :
    (∃ (S : Type) (M : Machine Q S) (s : S), Reads E M s ∧
      (∀ u v, H u v → Same M (go M s u) (go M s v)) ∧
      ∀ i p, M.answer i (M.step i p) = M.answer i p) ↔
    ¬ Clash E H ∧ ∀ u i, ¬ E u i i true := by
  constructor
  · rintro ⟨S,M,s,r,h,d⟩
    refine ⟨necessary E H ⟨S,M,s,r,h⟩,?_⟩
    intro u i a
    have e := r u i i true a
    rw [diff,d,Bool.xor_self] at e
    contradiction
  · rintro ⟨ok,d⟩
    obtain ⟨a,b⟩ := construct E H ok (fun _ => false)
    refine ⟨_,_,_,a,fun u v h => b u v (.base h),?_⟩
    intro i p
    have f : fill E H p.1 i i = false := by
      classical
      unfold fill
      apply decide_eq_false
      rintro ⟨v,_,e⟩
      exact d v i e
    change xor (p.2 i) (fill E H p.1 i i) = p.2 i
    rw [f,Bool.xor_false]

end ChangeQuestion.Conflict
#print axioms ChangeQuestion.Conflict.repeatable
