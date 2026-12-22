import Adaptive
import Flat

/-! The Universal Search Theorem. The adaptive bound applies to every
forced difference from partial data, with no monotonicity or state bound.
The evidence window is counted in questions, including the preparation. -/
namespace ChangeQuestion.Adaptive
open Return Record Merge Conflict Boundary Overlap
set_option autoImplicit false

variable {Q S : Type} [DecidableEq Q] {m d : Nat}

def flip : {d : Nat} → Plan Q d → Plan Q d
  | _, .stop => .stop
  | _, .ask w next => .ask w (fun b => flip (next b.swap))

theorem wins_flip (M : Machine Q S) (p q : S) (t : Plan Q d) :
    Wins false M p q t → Wins false M q p (flip t) := by
  induction t with
  | stop => exact fun e => e
  | ask w next ih =>
    rw [flip,Wins,Wins]
    rintro (h|h)
    · exact .inl (fun e => h (fun u i j v a => (e u i j v a).symm))
    · exact .inr (ih _ h)

def Solves (E : Data Q) (u v : List Q) (t : Plan Q d) : Prop :=
  ∀ (T : Type) (M : Machine Q T) (s : T), Reads E M s →
    Wins false M (go M s u) (go M s v) t

variable (E : Data Q) (ok : ∀ w i j, E w i j true → ¬ E w i j false)
variable (depth : Depth E m) (budget : m < 2^d)
include ok depth budget
theorem nested (u r : List Q) (apart : Apart E u (u ++ r)) :
    ∃ t : Plan Q d, Solves E u (u ++ r) t := by
  obtain ⟨w,n,_,o⟩ := (nested_apart E ok u r).mp apart
  have l := (bounds E depth o).2
  have pos : 0 < r.length := by
    apply List.length_pos_iff.mpr
    rintro rfl
    have z : power ([] : List Q) n = [] := List.length_eq_zero_iff.mp (by simp)
    rw [z,List.append_nil] at o
    obtain ⟨i,j,⟨a,b⟩|⟨a,b⟩⟩ := o
    · exact ok _ _ _ a b
    · exact ok _ _ _ b a
  simp only [List.length_append,power_length] at l
  have size := Nat.le_mul_of_pos_right n pos
  obtain ⟨i,j,obs⟩ := o
  have h : ∃ a, E (u ++ w) i j a ∧ E (u ++ power r n ++ w) i j (!a) := by
    rcases obs with a|b
    · exact ⟨true,a⟩
    · exact ⟨false,b⟩
  obtain ⟨a,e,f⟩ := h
  obtain ⟨t,win⟩ := bisect (fun k => power r k ++ w) i j a d 0 n (by omega)
  refine ⟨t,?_⟩
  intro T M s data
  apply win
  · intro k
    simp only [At,← Return.append,power_succ,List.append_assoc]
  · simp only [At,power_zero,List.nil_append,← Return.append]
    exact data _ _ _ _ e
  · simp only [At,← Return.append,← List.append_assoc]
    exact data _ _ _ _ f
  · exact Nat.zero_le _

theorem complete (u v : List Q) (apart : Apart E u v) :
    ∃ t : Plan Q d, Solves E u v t := by
  by_cases a : List.IsPrefix u v
  · obtain ⟨r,rfl⟩ := a
    exact nested E ok depth budget u r apart
  by_cases b : List.IsPrefix v u
  · obtain ⟨r,rfl⟩ := b
    obtain ⟨t,h⟩ := nested E ok depth budget v r (apart_reverse E apart)
    exact ⟨flip t,fun T M s e => wins_flip _ _ _ _ (h T M s e)⟩
  obtain ⟨w,h,small⟩ := single_test E ok a b apart
  have l : 1 ≤ m := (small m depth).1
  cases d with
  | zero => simp at budget; omega
  | succ d =>
    refine ⟨.ask w (fun _ => .stop),?_⟩
    intro T M s e
    obtain ⟨t,mem,r⟩ := h T M s e
    obtain rfl := List.mem_singleton.mp mem
    exact .inl r

omit ok depth budget in
theorem sound {u v : List Q} {t : Plan Q d} (h : Solves E u v t) : Apart E u v := by
  rintro ⟨T,M,s,reads,e⟩
  have dead (a : Plan Q d) : ¬ Wins false M (go M s u) (go M s v) a := by
    clear h t
    induction a with
    | stop => exact fun f => f
    | ask w next ih =>
      rw [Wins]
      exact fun a => a.elim (fun b => b (e w)) (ih _)
  exact dead _ (h T M s reads)

omit ok depth budget in
theorem exact_bound {x z : Q} (ne : x ≠ z) (m d : Nat) :
    (∀ (D : Data Q), (∀ w i j, D w i j true → ¬ D w i j false) → Depth D m →
      ∀ u v, Apart D u v → ∃ t : Plan Q d, Solves D u v t) ↔ m < 2^d := by
  constructor
  · intro all
    by_cases e : m=0
    · subst m; exact Nat.pow_pos (by decide)
    let D : Data Q := fun w i j b => i=z ∧ j=x ∧
      (w=[] ∧ b=false ∨ w=List.replicate m x ∧ b=true)
    have reads (T : Type) (M : Machine Q T) (s : T) :
        Reads D M s ↔ Search.Endpoints x z m M s := by
      constructor
      · intro h
        exact ⟨h [] z x false ⟨rfl,rfl,.inl ⟨rfl,rfl⟩⟩,
          h _ z x true ⟨rfl,rfl,.inr ⟨rfl,rfl⟩⟩⟩
      · rintro h _ _ _ _ ⟨rfl,rfl,⟨rfl,rfl⟩|⟨rfl,rfl⟩⟩
        · exact h.1
        · exact h.2
    have dataok : ∀ w i j, D w i j true → ¬ D w i j false :=
      Flat.local_consistency D ((reads _ _ _).mpr
        (Search.whole ne (⟨0,by omega⟩ : Fin m)).1)
    have size : Depth D m := by
      rintro w _ _ _ ⟨_,_,⟨rfl,_⟩|⟨rfl,_⟩⟩ <;> simp
    have forced : Apart D [] [x] := by
      rintro ⟨T,M,s,r,same⟩
      exact Search.forced x z m ((reads T M s).mp r) same
    obtain ⟨t,win⟩ := all D dataok size [] [x] forced
    exact (optimal ne m d).mp ⟨t,fun T M s h => win T M s ((reads T M s).mpr h)⟩
  · exact fun h D c dep u v g => complete D c dep h u v g

end ChangeQuestion.Adaptive
#print axioms ChangeQuestion.Adaptive.wins_flip
#print axioms ChangeQuestion.Adaptive.nested
#print axioms ChangeQuestion.Adaptive.complete
#print axioms ChangeQuestion.Adaptive.sound
#print axioms ChangeQuestion.Adaptive.exact_bound
