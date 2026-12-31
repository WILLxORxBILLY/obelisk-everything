import Std
set_option autoImplicit false

namespace Progress
variable {X : Type}

-- R x y denotes one actual step failing to pay the specified debt.
-- A finite terminal path is padded with its terminal state for the proof.
inductive Must (stop : X → Prop) (R : X → X → Prop) : X → Prop where
  | intro (x : X) (live : ¬stop x) (tail : ∀ y, R x y → Must stop R y) : Must stop R x

def Avoid (stop : X → Prop) (R : X → X → Prop) (x : X) : Prop :=
  ∃ p : Nat → X, p 0 = x ∧
    ∀ i, (stop (p i) ∧ p (i+1) = p i) ∨ R (p i) (p (i+1))

variable {stop : X → Prop} {R : X → X → Prop}

theorem excludes {x : X} (ok : Must stop R x) : ¬Avoid stop R x := by
  induction ok with
  | intro x live _ ih =>
    rintro ⟨p,z,h⟩
    rcases h 0 with a|a
    · exact live (z ▸ a.1)
    · rw [z] at a
      exact ih _ a ⟨fun n => p (n+1),rfl,fun n => h (n+1)⟩

theorem exact_test (x : X) : Must stop R x ↔ ¬Avoid stop R x := by
  classical
  refine ⟨excludes,?_⟩
  intro ok
  apply Classical.byContradiction; intro bad
  let D := {y : X // ¬ Must stop R y}
  have step : ∀ a : D, ∃ b : D, (stop a.val ∧ b.val = a.val) ∨ R a.val b.val := by
    intro a
    by_cases h : stop a.val
    · exact ⟨a,.inl ⟨h,rfl⟩⟩
    apply Classical.byContradiction; intro h'
    apply a.property
    apply Must.intro _ h
    intro y u
    apply Classical.byContradiction; intro b
    exact h' ⟨⟨y,b⟩,.inr u⟩
  let p : Nat → D := Nat.rec (motive := fun _ => D) ⟨x,bad⟩
    (fun _ a => Classical.choose (step a))
  exact ok ⟨fun i => (p i).val,rfl,fun i => Classical.choose_spec (step (p i))⟩

theorem reversible (back : ∀ a b, R a b → R b a) (x : X) :
    Must stop R x ↔ ¬ stop x ∧ ∀ y, ¬ R x y := by
  constructor
  · intro u
    have no : ∀ a, Must stop R a → ∀ b, ¬ R a b := by
      intro a h
      induction h with
      | intro a _ _ ih =>
        intro b e
        exact ih b e a (back a b e)
    exact ⟨by cases u with | intro _ live _ => exact live, no x u⟩
  · rintro ⟨live,empty⟩
    exact .intro x live (fun y e => False.elim (empty y e))

theorem decreasing (score : X → Nat) (pending : X → Prop)
    (active : ∀ a, pending a → ¬ stop a)
    (dec : ∀ a b, pending a → R a b → pending b ∧ score b < score a)
    (x : X) (h : pending x) : Must stop R x := by
  suffices ∀ n a, pending a → score a < n → Must stop R a from
    this (score x + 1) x h (Nat.lt_succ_self _)
  intro n
  induction n with
  | zero => intro a _ l; omega
  | succ n ih =>
    intro a d l
    apply Must.intro a (active _ d)
    intro b e
    have u := dec _ _ d e
    exact ih b u.1 (by omega)

-- Tracking pending sites by a list is only a proof abstraction.
-- A nonpaying move deletes some other site.
variable {I : Type}
def other (site : I) (before after : List I) : Prop :=
  ∃ u v : List I, ∃ i, i ≠ site ∧ before = u ++ i :: v ∧ after = u ++ v

theorem exhaust (site : I) (X : List I) (h : site ∈ X) :
    Must (fun z => z = []) (other site) X := by
  apply decreasing List.length (fun z => site ∈ z) _ _ X h
  · intro a live
    rintro rfl
    exact List.not_mem_nil live
  · rintro a b ha ⟨u,v,i,ne,rfl,rfl⟩
    simp only [List.mem_append,List.mem_cons] at ha
    refine ⟨?_,by simp⟩
    rw [List.mem_append]
    rcases ha with hu|same|hv
    · exact .inl hu
    · exact False.elim (ne same.symm)
    · exact .inr hv

-- Common memoryless arming needs disjoint before and after payloads.
theorem arming {P : Type} (before after : P → X) :
    (∃ guard : X → Prop, (∀ i, guard (before i)) ∧ (∀ i, ¬guard (after i))) ↔
    ∀ i j, before i ≠ after j := by
  constructor
  · rintro ⟨_,ready,spent⟩ i j eq
    exact spent j (eq ▸ ready i)
  · intro ok
    exact ⟨fun x => ∃ i, x = before i,fun i => ⟨i,rfl⟩,
      fun j ⟨i,h⟩ => ok i j h.symm⟩

#print axioms excludes
#print axioms exact_test
#print axioms reversible
#print axioms decreasing
#print axioms exhaust
#print axioms arming
end Progress
