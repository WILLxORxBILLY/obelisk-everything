import Price

/-! A realization with n+3 reachable internal states and precisely three
futures on n names. No order or labeling of the questions is used. -/
namespace ChangeQuestion.Witness
open Return Record Layer
set_option autoImplicit false

variable {Q : Type} [DecidableEq Q]
inductive State (Q : Type) where
  | origin
  | named (i : Q)
  | sink (label : Bool)
  deriving DecidableEq
open State

def machine (Q : Type) [DecidableEq Q] : Machine Q (State Q) where
  answer i p := match p with
    | origin => false
    | named j => decide (i ≠ j)
    | sink b => b
  step i p := match p with
    | origin => named i
    | named j => sink (decide (i = j))
    | sink b => sink b

def phase : State Q → Fin 3
  | origin => 0
  | named _ => 1
  | sink _ => 2

theorem questions : Data (machine Q) origin := by
  constructor
  · intro i
    simp [machine,diff]
  · intro i j k ij _ _
    simp [machine,diff,one,two,Ne.symm ij]

theorem all_live (i j : Q) (ij : i ≠ j) (p : State Q) :
    ∃ u, go (machine Q) origin u = p := by
  cases p with
  | origin => exact ⟨[],rfl⟩
  | named k => exact ⟨[k],rfl⟩
  | sink b =>
    cases b
    · exact ⟨[i,j],by simp [machine,go,Ne.symm ij]⟩
    · exact ⟨[i,i],by simp [machine,go]⟩

theorem readings (p : State Q) (i j : Q) :
    diff (machine Q) p i j =
    match phase p with
    | 0 => decide (i ≠ j)
    | 1 => true
    | _ => false := by
  cases p with
  | origin => by_cases h : i=j <;> simp [diff,machine,h,Ne.symm,phase]
  | named k => by_cases h : i=k <;> simp [diff,machine,h,phase]
  | sink b => simp [diff,machine,phase]

theorem advance {p t : State Q} (e : phase p = phase t) (i : Q) :
    phase ((machine Q).step i p) = phase ((machine Q).step i t) := by
  cases p <;> cases t <;> simp_all [machine,phase]

theorem blind {p t : State Q} (e : phase p = phase t) : Same (machine Q) p t := by
  intro _ u i j _ discarded
  have h : phase (go (machine Q) p u) = phase (go (machine Q) t u) := by
    clear discarded
    induction u generalizing p t with
    | nil => exact e
    | cons q u ih => exact ih (advance e q)
  rw [readings,readings,h]

theorem identified (i j : Q) (ij : i ≠ j) (p t : State Q) :
    Same (machine Q) p t ↔ phase p = phase t := by
  refine ⟨fun h => ?_,blind⟩
  have f := ThreeBits i i
  have g := ThreeBits i j
  rw [readings,readings] at f g
  cases p <;> cases t <;> simp_all [phase]
  where
    ThreeBits (a b : Q) (h : Same (machine Q) p t := by assumption) :
        diff (machine Q) p a b = diff (machine Q) t a b := h [a,b] [] a b [] rfl

theorem cover (i : Q) (p : State Q) : Same (machine Q) p origin ∨
    Same (machine Q) p (named i) ∨ Same (machine Q) p (sink false) := by
  cases p with
  | origin => exact .inl (blind rfl)
  | named j => exact .inr (.inl (blind rfl))
  | sink b => exact .inr (.inr (blind rfl))

theorem three : Three.AtMost (machine (Fin 3)) origin :=
  ⟨origin,named 0,sink false,fun _ => cover 0 _⟩

theorem merge (i j : Q) (p t : State Q) :
    Same (machine Q) (go (machine Q) p [i,j]) (go (machine Q) t [i,j]) := by
  apply blind
  cases p <;> cases t <;> rfl

theorem not_raw (w : List Q) :
    go (machine Q) (sink true) w ≠ go (machine Q) (sink false) w := by
  induction w with
  | nil => simp [go]
  | cons _ _ ih => exact ih

def pack : State Q → Option (Option (Option Q))
  | origin => none
  | named i => some (some (some i))
  | sink false => some none
  | sink true => some (some none)

omit [DecidableEq Q] in theorem size : Function.Injective (@pack Q) ∧ Function.Surjective (@pack Q) := by
  constructor
  · rintro (_|i|(_|_)) (_|j|(_|_)) h <;> simp_all [pack]
  · rintro (_|(_|(_|i)))
    · exact ⟨origin,rfl⟩
    · exact ⟨sink false,rfl⟩
    · exact ⟨sink true,rfl⟩
    · exact ⟨named i,rfl⟩

theorem contrast :
    Data (machine (Fin 3)) origin ∧ Three.AtMost (machine (Fin 3)) origin ∧
    diff (machine (Fin 3)) (named 0) 0 0 = true ∧
    diff Sharp.native (some 0) 0 0 = false := by
  exact ⟨questions,three,by decide,by decide⟩

end ChangeQuestion.Witness
#print axioms ChangeQuestion.Witness.questions
#print axioms ChangeQuestion.Witness.all_live
#print axioms ChangeQuestion.Witness.readings
#print axioms ChangeQuestion.Witness.advance
#print axioms ChangeQuestion.Witness.blind
#print axioms ChangeQuestion.Witness.identified
#print axioms ChangeQuestion.Witness.cover
#print axioms ChangeQuestion.Witness.three
#print axioms ChangeQuestion.Witness.merge
#print axioms ChangeQuestion.Witness.not_raw
#print axioms ChangeQuestion.Witness.size
#print axioms ChangeQuestion.Witness.contrast
