import Std
namespace Act
variable {V : Type} (add : V → V → V) (b : V → V → Bool)
def offer (x y t v : V) : Prop :=
  b v x = true ∧ b v y = true ∧ b t v ≠ b t (add x y)
variable (sym : ∀ x y, b x y = b y x) (alt : ∀ x, b x x = false)
  (lin : ∀ x y z, b x (add y z) = (b x y ^^ b x z))
  (undo : ∀ x y, add x (add x y) = y)
theorem different {x y t v : V} (h : offer add b x y t v) :
    v ≠ add x y := fun e => h.2.2 (congrArg (b t) e)

include lin in
theorem witnessed {x y t v : V} (h : offer add b x y t v) :
    b t (add y v) ≠ b t x := by
  have u := h.2.2
  rw [lin] at u ⊢
  revert u
  cases b t v <;> cases b t x <;> cases b t y <;> decide

include lin sym alt undo in
theorem previousRemains {x y t v : V} (p : b x y = true) (h : offer add b x y t v) :
    offer add b y (add y v) t (add x y) := by
  have e : b (add x y) y = true := by rw [sym,lin,alt,sym y x,p]; rfl
  have s : b (add x y) v = false := by rw [sym,lin,h.1,h.2.1]; rfl
  exact ⟨e,by rw [lin,e,s]; rfl,by rw [undo]; exact Ne.symm h.2.2⟩

-- Guardless continuation still permits immediate undo.
include undo in
theorem restore (x y : V) : add x (add x y) = y := undo x y

-- Why one occurrence can be unique without observing an identifier.
variable {Site C : Type}
theorem equalView (read : Site → C) (f : C → Bool) (v : Site)
    (one : ∀ w, f (read w) = true ↔ w = v) :
    ∀ w, read w = read v → w = v := by
  intro w h
  apply (one w).mp
  rw [h]; exact (one v).mpr rfl

-- A monotone progress promise accepts sets of recurrent boundary observations.
variable {I : Type}
def subset (x y : I → Prop) := ∀ i, x i → y i
def safe (trap : (I → Prop) → Prop) (x : I → Prop) :=
  ∀ m, trap m → ¬ subset x m
theorem upward (trap : (I → Prop) → Prop) (x y : I → Prop)
    (u : subset x y) (h : safe trap x) : safe trap y :=
  fun m t f => h m t (fun i a => f i (u i a))
theorem weakest (trap P : (I → Prop) → Prop)
    (mono : ∀ x y, subset x y → P x → P y) :
    (∀ m, trap m → ¬ P m) ↔ ∀ x, P x → safe trap x := by
  constructor
  · exact fun reject x px m t sub => reject m t (mono x m sub px)
  · exact fun h m t pm => h m pm m t (fun _ f => f)

inductive Side | left | right
def onlyL (x : Side → Prop) := x .left
def onlyR (x : Side → Prop) := x .right
theorem noLeastConjunction :
    ¬ ∃ q : Side → Prop,
      (∀ x, onlyL x → subset q x) ∧
      (∀ x, onlyR x → subset q x) ∧
      ¬ subset q (fun _ => False) := by
  rintro ⟨q,l,r,s⟩
  apply s
  intro i h
  cases i
  · exact Side.noConfusion (r (· = .right) rfl .left h)
  · exact Side.noConfusion (l (· = .left) rfl .right h)
#print axioms different
#print axioms witnessed
#print axioms previousRemains
#print axioms restore
#print axioms equalView
#print axioms upward
#print axioms weakest
#print axioms noLeastConjunction
end Act
