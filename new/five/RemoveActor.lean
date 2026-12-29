import Necessity
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
namespace Five
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {w v : List (P n)} {x y a b : P n}
local notation "B" => pairD D
local notation "T" => turnProfile D
local infixl:65 " +ₒ " => otherProfile
open Activity
variable {M : P n → Prop}
-- A condition on a supplied set. It does not grant permission to use a query.
def Closed (M : P n → Prop) :=
  ∀ x a, M x → M a → B a x = true → M (x +ₒ a)

include sym diag
theorem alternate (h : B a x = true) :
    let y := T a x
    Positive D x [y,x] ∧ T y x = a ∧ run D x [y,x] = y ∧
    ¬ Row D y a ∧ ¬ Row D x a := by
  have t : T a x = x +ₒ a := by rw [turnProfile,ite_eq_left h]
  have ax := (pairD_symm D sym x a).trans h
  have e : B (T a x) x = true := by
    rw [t,Routing.add,pairD_self D sym diag,h];rfl
  have l : T (T a x) x = a := by
    rw [turnProfile,ite_eq_left e,t,cancel]
  have k : T x a = T a x := by
    rw [turnProfile,ite_eq_left ax,t,comm a x]
  have s : B (T a x) a = true := by
    rw [t,Routing.add,ax,pairD_self D sym diag];rfl
  refine ⟨⟨e,by rw [l]; exact ⟨ax,trivial⟩⟩,l,by rw [run,run,run,l,k],?_,?_⟩
  · intro q
    have bad := q (T a x)
    rw [pairD_self D sym diag,s] at bad;contradiction
  · intro q
    have bad := q x
    rw [pairD_self D sym diag,ax] at bad;contradiction

-- Each originally silent turn can be dropped. Each positive occurrence
-- of the specified row can be replaced with two different actor rows.
theorem remove (z : P n) (cl : Closed D M) (u : Uses M w) (start : M x) :
    ∃ v, Uses M v ∧ Positive D x v ∧ run D x v = run D x w ∧
      (∀ b ∈ v, ¬ Row D b z) ∧ v.length ≤ 2 * w.length := by
  classical
  induction w generalizing x with
  | nil => exact ⟨[],by simp [Uses],trivial,rfl,by simp,by simp⟩
  | cons a w ih =>
    have m := u a List.mem_cons_self
    have tail : Uses M w := fun b i => u b (List.mem_cons_of_mem _ i)
    cases h : B a x with
    | false =>
      have t : T a x = x := by simp [turnProfile,h]
      obtain ⟨v,k,f,s,l,q⟩ := ih tail start
      exact ⟨v,k,f,by rw [run,t,s],l,by rw [List.length_cons];omega⟩
    | true =>
      have g : M (T a x) := by rw [turnProfile,ite_eq_left h]; exact cl x a start m h
      obtain ⟨v,k,f,s,l,q⟩ := ih tail g
      by_cases ez : Row D a z
      · obtain ⟨p,_,r,n1,n2⟩ := alternate D sym diag h
        have away {b} (no : ¬ Row D b a) : ¬ Row D b z :=
          fun e => no (fun j => (e j).trans (ez j).symm)
        refine ⟨[T a x,x] ++ v,?_,?_,?_,?_,?_⟩
        · simp only [Uses,List.forall_mem_cons,List.cons_append,List.nil_append]
          exact ⟨g,start,k⟩
        · rw [positive_append,r]; exact ⟨p,f⟩
        · rw [append,r,s];rfl
        · simp only [List.forall_mem_cons,List.cons_append,List.nil_append]
          exact ⟨away n1,away n2,l⟩
        · simp only [List.length_append,List.length_cons,List.length_nil];omega
      · refine ⟨a::v,?_,⟨h,f⟩,s,?_,?_⟩
        · rw [Uses,List.forall_mem_cons];exact ⟨m,k⟩
        · rw [List.forall_mem_cons];exact ⟨ez,l⟩
        · rw [List.length_cons,List.length_cons];omega

theorem unrestricted (w : List (P n)) (x z : P n) :
    ∃ v, Positive D x v ∧ run D x v = run D x w ∧
      (∀ b ∈ v, ¬ Row D b z) ∧ v.length ≤ 2 * w.length := by
  obtain ⟨v,_,p⟩ := remove D sym diag (x:=x) (w:=w) (M:=fun _ => True)
    z (fun _ _ _ _ _ => trivial) (fun _ _ => trivial) trivial
  exact ⟨v,p⟩

end Five
#print axioms Five.alternate
#print axioms Five.remove
#print axioms Five.unrestricted
