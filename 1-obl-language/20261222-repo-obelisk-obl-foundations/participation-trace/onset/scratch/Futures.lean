import Native
import Mathlib.Data.Fintype.Option
import Mathlib.Data.Fintype.Prod
namespace Futures
open Native
set_option autoImplicit false

-- A history is queried only through possible strings of subsequent changes.
-- false means unchanged, true means changed. No slot name is reported.
def changed (g h : G) := vs.any fun i => vs.any fun j => g i j != h i j
def showG : Option V → G
  | none => triangle
  | some c => path c
def admissible (t change : Bool) := t = false ∨ change = true
def next (t change : Bool) := t ^^ change

-- The unlabelled one-step experiment evaluated directly on all four tables.
theorem stepLaw :
    (∀ i : Option V, ∀ u : Move, legal (showG i) u = true →
      ∃ j : Option V, (∀ a b, turn (showG i) u a b = showG j a b) ∧
      admissible i.isNone (changed (showG i) (turn (showG i) u)) ∧
      j.isNone = next i.isNone (changed (showG i) (turn (showG i) u))) ∧
    (∀ i : Option V, ∀ c : Bool, admissible i.isNone c →
      ∃ u : Move, legal (showG i) u = true ∧ changed (showG i) (turn (showG i) u) = c) := by
  unfold admissible
  decide +kernel

def possible (g : G) : List Bool → Prop
  | [] => True
  | c::w => ∃ u, legal g u = true ∧ changed g (turn g u) = c ∧ possible (turn g u) w
def lang (t : Bool) : List Bool → Prop
  | [] => True
  | c::w => admissible t c ∧ lang (next t c) w

theorem exactLanguage (i : Option V) (w : List Bool) :
    possible (showG i) w ↔ lang i.isNone w := by
  induction w generalizing i with
  | nil => rfl
  | cons c w ih =>
    rw [possible,lang]
    constructor
    · rintro ⟨u,e,r,k⟩
      obtain ⟨j,f,h,p⟩ := stepLaw.1 i u e
      rw [r] at h p
      rw [show turn (showG i) u = showG j from funext fun a => funext (f a)] at k
      exact ⟨h,p ▸ (ih j).mp k⟩
    · rintro ⟨h,k⟩
      obtain ⟨u,e,r⟩ := stepLaw.2 i c h
      obtain ⟨j,f,_,p⟩ := stepLaw.1 i u e
      rw [r] at p
      refine ⟨u,e,r,?_⟩
      rw [show turn (showG i) u = showG j from funext fun a => funext (f a),ih,p]
      exact k

theorem quotient (i j : Option V) :
    possible (showG i) = possible (showG j) ↔ i.isNone = j.isNone := by
  constructor
  · intro eq
    have f := (exactLanguage i [false]).symm.trans
      ((Iff.of_eq (congrFun eq [false])).trans (exactLanguage j [false]))
    cases i <;> cases j <;> simp_all [lang,admissible]
  · intro eq
    funext w
    exact propext ((exactLanguage i w).trans (by rw [eq,exactLanguage]))

-- A visible history represented by changes from the path.
def finish : Bool → List Bool → Bool
  | t,[] => t
  | t,c::w => finish (next t c) w
theorem concat (t : Bool) (h w : List Bool) :
    lang t (h ++ w) ↔ lang t h ∧ lang (finish t h) w := by
  induction h generalizing t with
  | nil => simp [lang,finish]
  | cons c h ih => simp [lang,finish,ih,and_assoc]

def future (h w : List Bool) := lang false (h ++ w)
theorem histories {h k : List Bool} (u : lang false h) (v : lang false k) :
    future h = future k ↔ finish false h = finish false k := by
  have e (x : List Bool) (a : lang false x) : future x = lang (finish false x) := by
    funext z
    apply propext
    simp [future,concat,a]
  rw [e h u,e k v]
  generalize finish false h = i
  generalize finish false k = j
  constructor
  · intro eq
    have w := Iff.of_eq (congrFun eq [false])
    cases i <;> cases j <;> simp_all [lang,admissible]
  exact fun p => congrArg lang p

-- Any sufficient summary must also determine precisely this state.
theorem minimal {Y : Type} (r : List Bool → Y)
    (suff : ∀ h k, lang false h → lang false k → r h = r k → future h = future k) :
    Rec (fun h : {w // lang false w} => r h.val) (fun h => finish false h.val) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  exact fun h k e => (histories h.property k.property).mp (suff _ _ h.property k.property e)

-- Retaining persistent contact handles changes the answer.
theorem named (g h : G) : words g = words h ↔ g = h := by
  constructor
  · intro e
    funext a b
    simpa [words,legal] using congrFun e [(a,b)]
  exact fun e => congrArg words e

#print axioms stepLaw
#print axioms exactLanguage
#print axioms quotient
#print axioms histories
#print axioms minimal
#print axioms named
end Futures
