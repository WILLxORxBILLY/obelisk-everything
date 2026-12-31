import Machine
namespace Sparse
set_option autoImplicit false

/- Abstraction of a committed list of finite commands. Each issued
   command can have arbitrary state-dependent effects. The abstraction
   contains no constructor that adds a command on its own. -/
namespace Fixed
variable {S : Type}
abbrev Op (S : Type) := S → S
def run : List (Op S) → S → S
  | [], s => s
  | f::fs, s => run fs (f s)
/-- Only an actual instruction can advance the program. -/
inductive Steps : Nat → List (Op S) → S → List (Op S) → S → Prop
  | refl {p : List (Op S)} {s : S} : Steps 0 p s p s
  | next {p q : List (Op S)} {s u : S} {n : Nat} {f : Op S}
      (more : Steps n p (f s) q u) : Steps (n+1) (f::p) s q u

theorem exactBudget {n : Nat} {p q : List (Op S)} {s u : S}
    (h : Steps n p s q u) : n + q.length = p.length ∧ run p s = run q u := by
  induction h with
  | refl => simp
  | next _ ih => rw [List.length_cons, run]; exact ⟨by omega,ih.2⟩
theorem noContinuation (s : S) (n : Nat) :
    ¬∃ q u, Steps (n+1) [] s q u := by
  rintro ⟨q,u,h⟩
  cases h
theorem noInfinite (p : List (Op S)) (s : S) :
    ¬∀ n : Nat, ∃ q u, Steps n p s q u := by
  intro h
  obtain ⟨q,u,k⟩ := h (p.length+1)
  have b := (exactBudget k).1
  omega
theorem prepared (p : List (Op S)) (s : S) :
    Steps p.length p s [] (run p s) := by
  induction p generalizing s with
  | nil => exact .refl
  | cons f p ih => exact .next (ih (f s))
theorem extend (p q : List (Op S)) (s : S) :
    Steps p.length (p++q) s q (run p s) := by
  induction p generalizing s with
  | nil => exact .refl
  | cons f p ih => exact .next (ih (f s))
theorem sameReturn (p : List (Op S)) (s : S) (f : Op S) :
    Steps p.length p s [] (run p s) ∧
    Steps p.length (p++[f]) s [f] (run p s) ∧
    Steps 1 [f] (run p s) [] (f (run p s)) ∧
    ¬∃ q u, Steps 1 [] (run p s) q u :=
  ⟨prepared _ _,extend _ _ _,.next .refl,noContinuation _ 0⟩

/-- Any property reading just that state has one value across these
    two program cuts. Even arbitrary extra pure computation cannot
    distinguish the two when the pending program is omitted. -/
theorem dataAlone {A : Type} (visible : S → A) (s : S) (f : Op S) :
    ¬∃ rule : A → Bool,
        (rule (visible s) = true ↔ ∃ q u, Steps 1 [] s q u) ∧
        (rule (visible s) = true ↔ ∃ q u, Steps 1 [f] s q u) := by
  rintro ⟨_,r,t⟩
  exact noContinuation s 0 (r.mp (t.mpr ⟨[],f s,.next .refl⟩))

/-- Only the fixture's post-reply cut and second target are needed for
    the witness. The other fields are already fixed by Machine.fixture. -/
structure Returned where
  bit : V
  next : V
  r27 : V
  log : Nat
def after : Returned := ⟨response 3 true, add 26 (response 3 true),1,0⟩
def follow (s : Returned) : Returned :=
  {s with log := receipt 26 (pulse 83 (decide (s.next=27))) s.r27}
theorem stoppedOrIssued :
    after.bit = 1 ∧ after.next = 27 ∧ after.log = 0 ∧
    (¬∃ q u, Steps 1 [] after q u) ∧
    Steps 1 [follow] after [] (follow after) ∧
    (follow after).log = 837 ∧ (follow after).r27 = after.r27 := by
  exact ⟨by decide,by decide,rfl,noContinuation _ 0,.next .refl,by decide,rfl⟩

#print axioms exactBudget
#print axioms noContinuation
#print axioms noInfinite
#print axioms sameReturn
#print axioms dataAlone
#print axioms stoppedOrIssued
end Fixed
end Sparse
