import Invariant

/-! A finite witness for indistinguishability by every persistent
binary comparison. The pairs generating it have equal future behavior.
The equalities themselves can require reasoning about all continuations. -/
namespace ChangeQuestion.Span
open Return Record Triangle Cut Invariant
set_option autoImplicit false
variable {Q S : Type} {M : Machine Q S} {s : S}

abbrev Pairs (Q : Type) := List (List Q × List Q)
def Valid (M : Machine Q S) (s : S) (P : Pairs Q) :=
  ∀ p ∈ P, Same M (go M s p.1) (go M s p.2)
def tally (f : Q → Bool) : Pairs Q → Bool
  | [] => false
  | (u,v)::P => xor (xor (parity f u) (parity f v)) (tally f P)

theorem join (f : Q → Bool) (P T : Pairs Q) :
    tally f (P ++ T) = xor (tally f P) (tally f T) := by
  induction P with
  | nil => simp [tally]
  | cons p P ih => rcases p with ⟨u,v⟩; simp [tally,ih]

theorem certificate {u v : List Q} (h : Fuse M s u v) :
    ∃ P : Pairs Q, Valid M s P ∧ ∀ f, xor (parity f u) (parity f v) = tally f P := by
  induction h with
  | @observed a b same =>
    refine ⟨[(a,b)],?_,fun f => by simp [tally]⟩
    intro p hp
    simp only [List.mem_singleton] at hp
    subst p
    exact same
  | erase => exact ⟨[],by simp [Valid],fun f => by simp [tally,parity_append]⟩
  | symm _ ih =>
    obtain ⟨P,h,e⟩ := ih
    exact ⟨P,h,fun f => (Bool.xor_comm ..).trans (e f)⟩
  | @trans a b c _ _ left right =>
    obtain ⟨P,h,e⟩ := left
    obtain ⟨T,g,k⟩ := right
    refine ⟨P ++ T,fun p hp => (List.mem_append.mp hp).elim (h p) (g p),fun f => ?_⟩
    rw [join,← e,← k]
    cases parity f a <;> cases parity f b <;> cases parity f c <;> rfl
  | @append a b _ w ih =>
    obtain ⟨P,h,e⟩ := ih
    refine ⟨P,h,fun f => ?_⟩
    rw [parity_append,parity_append,← e]
    cases parity f a <;> cases parity f b <;> cases parity f w <;> rfl

theorem invisible (f : Q → Bool) (h : readable M s f) (P : Pairs Q) (ok : Valid M s P) :
    tally f P = false := by
  induction P with
  | nil => rfl
  | cons p t ih =>
    rcases p with ⟨a,b⟩
    have e := h a b (ok (a,b) (by simp))
    simp [tally,e,ih (fun p hp => ok p (List.mem_cons_of_mem _ hp))]

theorem invariant_iff (u v : List Q) :
    Linked M s u v ↔
      ∃ P : Pairs Q, Valid M s P ∧ ∀ f, xor (parity f u) (parity f v) = tally f P := by
  constructor
  · intro h
    exact certificate (Invariant.complete.mpr h)
  · rintro ⟨P,h,e⟩
    apply (linked_iff u v).mpr
    intro f read
    have eq := (e f).trans (invisible f read P h)
    simpa using eq

end ChangeQuestion.Span
#print axioms ChangeQuestion.Span.join
#print axioms ChangeQuestion.Span.certificate
#print axioms ChangeQuestion.Span.invisible
#print axioms ChangeQuestion.Span.invariant_iff
