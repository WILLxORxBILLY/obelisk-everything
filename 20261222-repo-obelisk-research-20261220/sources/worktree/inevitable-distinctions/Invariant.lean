import Flat

/-! The Complete Invariant Theorem. Exactly the forced differences are
needed to reconstruct every yes/no answer about joint future mergers. -/
namespace ChangeQuestion.Invariant
open Return Record Merge Conflict Boundary
set_option autoImplicit false
variable {Q : Type} (E F : Data Q) (H : Links Q)

theorem admissible : Fits E H ↔ ∀ u v, Close H u v → ¬ Apart E u v := by
  constructor
  · rintro ⟨T,M,s,r,h⟩ u v c d
    exact d ⟨T,M,s,r,future_close h c⟩
  · intro no
    apply (criterion _ _).mpr
    rintro ⟨u,v,i,j,c,a,b⟩
    exact no u v c (Overlap.forced E (.base ⟨rfl,rfl⟩) ⟨i,j,.inl ⟨a,b⟩⟩)

theorem singleton (u v : List Q) : Fits E (Overlap.Pair u v) ↔ Can E u v := by
  constructor
  · rintro ⟨T,M,s,r,h⟩
    exact ⟨T,M,s,r,h u v ⟨rfl,rfl⟩⟩
  · rintro ⟨T,M,s,r,h⟩
    refine ⟨T,M,s,r,?_⟩
    rintro _ _ ⟨rfl,rfl⟩
    exact h

theorem order : (∀ u v, Apart E u v → Apart F u v) ↔
    (∀ G, Fits F G → Fits E G) := by
  constructor
  · intro sub G ok
    rw [admissible] at ok ⊢
    exact fun u v eq d => ok u v eq (sub u v d)
  · intro sub u v d h
    exact d ((singleton E u v).mp (sub _ ((singleton F u v).mpr h)))

theorem complete : (∀ u v, Apart E u v ↔ Apart F u v) ↔
    (∀ G, Fits E G ↔ Fits F G) := by
  constructor
  · intro same G
    simp only [admissible,same]
  · intro same u v
    exact ⟨(order E F).mpr (fun G => (same G).mpr) u v,
      (order F E).mpr (fun G => (same G).mp) u v⟩

/-- All comparison rows, including after future updates, are the
canonical states of an online record of forced otherness. -/
def profile (u : List Q) : List Q → List Q → Prop :=
  fun w v => Apart E (u ++ w) v

def push (f : List Q → List Q → Prop) (i : Q) : List Q → List Q → Prop :=
  fun w v => f (i::w) v

theorem update (u : List Q) (i : Q) : profile E (u ++ [i]) = push (profile E u) i := by
  funext w v
  simp [profile,push]

theorem read (u v : List Q) : profile E u [] v ↔ Apart E u v := by simp [profile]

theorem factor {C : Type} (store : List Q → C) (step : C → Q → C) (test : C → C → Prop)
    (move : ∀ u i, store (u ++ [i]) = step (store u) i)
    (correct : ∀ u v, Apart E u v ↔ test (store u) (store v)) {u v : List Q}
    (e : store u = store v) : profile E u = profile E v := by
  have after (w : List Q) : store (u ++ w) = store (v ++ w) := by
    induction w generalizing u v with
    | nil => simpa using e
    | cons i w ih =>
      have h : store (u ++ [i]) = store (v ++ [i]) := by rw [move,move,e]
      simpa using ih h
  funext w t
  exact propext (by rw [profile,profile,correct,correct,after])

end ChangeQuestion.Invariant
#print axioms ChangeQuestion.Invariant.admissible
#print axioms ChangeQuestion.Invariant.singleton
#print axioms ChangeQuestion.Invariant.order
#print axioms ChangeQuestion.Invariant.complete
#print axioms ChangeQuestion.Invariant.update
#print axioms ChangeQuestion.Invariant.read
#print axioms ChangeQuestion.Invariant.factor
