import Routing
open ObeliskUnified ObeliskDictionary ObeliskBridge Preservation
namespace Activity
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
local infixl:65 " +ₒ " => otherProfile
local notation "B" => pairD D
local notation "T" => turnProfile D
local notation "F" => produceProfile D

def Active (p : P n) := ∃ u, B p u = true
def Positive (p : P n) : List (P n) → Prop
  | [] => True
  | a::w => B a p = true ∧ Positive (T a p) w

theorem comm (x y : P n) : x +ₒ y = y +ₒ x := by
  funext j; exact Bool.xor_comm _ _
theorem cancel (x y : P n) : x +ₒ (x +ₒ y) = y := by
  funext j; unfold otherProfile; cases x j <;> cases y j <;> rfl

theorem common {x y : P n} (hx : Active D x) (hy : Active D y) :
    ∃ z, B x z = true ∧ B y z = true := by
  obtain ⟨a,h⟩ := hx
  obtain ⟨b,k⟩ := hy
  cases e : B y a with
  | true => exact ⟨a,h,e⟩
  | false =>
    cases f : B x b with
    | true => exact ⟨b,f,k⟩
    | false => exact ⟨a +ₒ b,by rw [Routing.addR,h,f]; rfl,by rw [Routing.addR,e,k]; rfl⟩

theorem append (x : P n) (w t : List (P n)) :
    run D x (w ++ t) = run D (run D x w) t := by
  induction w generalizing x with
  | nil => rfl
  | cons a l ih => exact ih _

theorem positive_append (x : P n) (w t : List (P n)) :
    Positive D x (w ++ t) ↔ Positive D x w ∧ Positive D (run D x w) t := by
  induction w generalizing x with
  | nil => simp [Positive,run]
  | cons a l ih => simp only [List.cons_append,Positive,run,ih,and_assoc]

theorem backwards (x : P n) (t : List (P n)) : pull D x t = run D x t.reverse := by
  induction t with
  | nil => rfl
  | cons a w ih => rw [pull,ih,List.reverse_cons,append]; rfl

include sym diag
theorem produces_iff (p u v : P n) :
    (B u v = true ∧ F u v = p) ↔ B p u = true ∧ v = T p u := by
  constructor
  · rintro ⟨h,rfl⟩
    have e : B (u +ₒ v) u = true := by
      rw [Routing.add,pairD_self D sym diag,pairD_symm D sym v u,h]; rfl
    simp only [produceProfile,turnProfile,h,↓reduceIte,e,cancel,and_self]
  · rintro ⟨h,rfl⟩
    have e : B u (u +ₒ p) = true := by
      rw [Routing.addR,pairD_self D sym diag,pairD_symm D sym u p,h]; rfl
    simp only [produceProfile,turnProfile,h,↓reduceIte,e,cancel,and_self]

theorem factor (p : P n) :
    Active D p ↔ ∃ u v, B u v = true ∧ F u v = p := by
  simp only [Active,produces_iff D sym diag,exists_and_left,exists_eq,and_true]

theorem step_iff (x y a : P n) :
    (B a x = true ∧ T a x = y) ↔ B x y = true ∧ a = x +ₒ y := by
  constructor
  · rintro ⟨h,rfl⟩
    rw [turnProfile,ite_eq_left h,Routing.addR,pairD_self D sym diag,
      pairD_symm D sym x a,h,cancel]
    exact ⟨rfl,rfl⟩
  · rintro ⟨h,rfl⟩
    have e : B (x +ₒ y) x = true := by
      rw [Routing.add,pairD_self D sym diag,pairD_symm D sym y x,h]; rfl
    exact ⟨e,by rw [turnProfile,ite_eq_left e,cancel]⟩

theorem prepare {x y : P n} (hx : Active D x) (hy : Active D y) :
    ∃ w, w.length ≤ 2 ∧ Positive D x w ∧ run D x w = y := by
  obtain ⟨z,h,k⟩ := common D hx hy
  obtain ⟨a,b⟩ := (step_iff D sym diag x z _).mpr ⟨h,rfl⟩
  obtain ⟨c,d⟩ := (step_iff D sym diag z y _).mpr ⟨(pairD_symm D sym z y).trans k,rfl⟩
  exact ⟨[x +ₒ z,z +ₒ y],by simp,by simp [Positive,a,b,c],by simp [run,b,d]⟩

-- F20/F21 with one fixed start, one fixed observation, all turn labels.
def Q (r : P n) (h t : List (P n)) := B r (run D r (h ++ t))

omit diag in
theorem residual (r : P n) (h t : List (P n)) :
    Q D r h t = B (run D r h) (run D r t.reverse) := by
  rw [Q,append,pull_read D sym,backwards,pairD_symm D sym]

theorem realize {r p : P n} (hr : Active D r) (hp : Active D p) :
    ∃ h, h.length ≤ 2 ∧ Positive D r h ∧
      ∀ t, Q D r h t = B p (run D r t.reverse) := by
  obtain ⟨h,b,l,e⟩ := prepare D sym diag hr hp
  exact ⟨h,b,l,fun t => by rw [residual D sym,e]⟩

theorem equivalent {r : P n} (hr : Active D r) (h k : List (P n)) :
    Q D r h = Q D r k ↔ ∀ x, B (run D r h) x = B (run D r k) x := by
  constructor
  · intro e x
    by_cases hx : Active D x
    · obtain ⟨w,_,_,s⟩ := prepare D sym diag hr hx
      have v := congrFun e w.reverse
      rwa [residual D sym,residual D sym,List.reverse_reverse,s] at v
    · simp only [Active,not_exists,Bool.not_eq_true] at hx
      rw [pairD_symm D sym _ x,pairD_symm D sym (run D r k) x,hx,hx]
  · intro e; funext t; rw [residual D sym,residual D sym,e]

theorem cycles {x a : P n} (h : B x a = true) :
    let b := x +ₒ a
    (Positive D x [a,a] ∧ run D x [a,a] = x) ∧
    (Positive D x [a,x,b] ∧ run D x [a,x,b] = x) := by
  let b := x +ₒ a
  have xb : B x b = true := by rw [show b = _ from rfl,Routing.addR,pairD_self D sym diag,h];rfl
  have ba : B b a = true := by rw [show b = _ from rfl,Routing.add,pairD_self D sym diag,h];rfl
  have ax := (pairD_symm D sym a x).trans h
  have ab := (pairD_symm D sym a b).trans ba
  have one : T a x = b := by rw [turnProfile,ite_eq_left ax]
  have two : T a b = x := by rw [turnProfile,ite_eq_left ab,comm b a,show b = x +ₒ a from rfl,comm x a,cancel]
  have three : T x b = a := by rw [turnProfile,ite_eq_left xb,comm b x]; exact cancel x a
  have four : T b a = x := by rw [turnProfile,ite_eq_left ba,show b = x +ₒ a from rfl,comm x a,cancel]
  change (_ ∧ _) ∧ (Positive D x [a,x,b] ∧ run D x [a,x,b] = x)
  simp only [run,Positive,one,two,three,four,ax,ab,xb,ba,and_self]

theorem return_lengths {x : P n} (hx : Active D x) (m : Nat) :
    (∃ w, w.length = m ∧ Positive D x w ∧ run D x w = x) ↔ m ≠ 1 := by
  constructor
  · rintro ⟨w,rfl,l,e⟩ size
    obtain ⟨a,rfl⟩ := List.length_eq_one_iff.mp size
    have bad := ((step_iff D sym diag x x a).mp ⟨l.1,e⟩).1
    exact Bool.noConfusion ((pairD_self D sym diag x).symm.trans bad)
  · intro hm
    obtain ⟨a,ha⟩ := hx
    obtain ⟨p,q⟩ := cycles D sym diag ha
    induction m using Nat.strongRecOn with
    | ind m ih =>
      match m with
      | 0 => exact ⟨[],rfl,trivial,rfl⟩
      | 1 => contradiction
      | 2 => exact ⟨_,rfl,p⟩
      | 3 => exact ⟨_,rfl,q⟩
      | m+4 =>
        obtain ⟨w,b,l,e⟩ := ih (m+2) (by omega) (by omega)
        exact ⟨[a,a] ++ w,by simp only [List.length_append,List.length_cons,List.length_nil,b]; omega,(positive_append D _ _ _).mpr
          ⟨p.1,by rw [p.2]; exact l⟩,by rw [append,p.2,e]⟩
end Activity
#print axioms Activity.common
#print axioms Activity.append
#print axioms Activity.positive_append
#print axioms Activity.backwards
#print axioms Activity.produces_iff
#print axioms Activity.factor
#print axioms Activity.step_iff
#print axioms Activity.prepare
#print axioms Activity.residual
#print axioms Activity.realize
#print axioms Activity.equivalent
#print axioms Activity.cycles
#print axioms Activity.return_lengths
