import Obelisk
import Mathlib.Tactic


namespace ProfileExistence

inductive Formula : Nat → Type where
  | rel : {n : Nat} → Fin n → Fin n → Formula n
  | neg : {n : Nat} → Formula n → Formula n
  | both : {n : Nat} → Formula n → Formula n → Formula n
  | ex : {n : Nat} → Formula (n+1) → Formula n

def holds {A : Type} (D : A → A → Bool) : {n : Nat} → Formula n → (Fin n → A) → Prop
  | _, .rel i j, e => D (e i) (e j) = true
  | _, .neg φ, e => ¬ holds D φ e
  | _, .both φ ψ, e => holds D φ e ∧ holds D ψ e
  | _, .ex φ, e => ∃ x, holds D φ (Fin.cons x e)

theorem projection {A B : Type} (D : A → A → Bool) (f : B → A)
    (surj : Function.Surjective f) {n : Nat} (φ : Formula n) (e : Fin n → B) :
    holds (fun x y => D (f x) (f y)) φ e ↔ holds D φ (fun i => f (e i)) := by
  induction φ with
  | rel i j => rfl
  | neg φ ih => exact not_congr (ih e)
  | both φ ψ ih₁ ih₂ => exact and_congr (ih₁ e) (ih₂ e)
  | ex φ ih =>
    constructor
    · rintro ⟨x,h⟩
      refine ⟨f x, ?_⟩
      have h' := (ih (Fin.cons x e)).mp h
      have eq : (fun i : Fin _ => f ((Fin.cons x e : Fin _ → B) i)) = Fin.cons (f x) (fun i => f (e i)) := by
        funext i
        refine Fin.cases ?_ (fun j => ?_) i <;> simp
      rw [eq] at h'
      exact h'
    · rintro ⟨x,h⟩
      obtain ⟨y,rfl⟩ := surj x
      refine ⟨y, ?_⟩
      apply (ih (Fin.cons y e)).mpr
      have eq : (fun i : Fin _ => f ((Fin.cons y e : Fin _ → B) i)) = Fin.cons (f y) (fun i => f (e i)) := by
        funext i
        refine Fin.cases ?_ (fun j => ?_) i <;> simp
      rw [eq]
      exact h

def D (a b : Bool) := xor a b
def lifted (a b : Bool × Bool) := D a.1 b.1

theorem same_formulas {n : Nat} (φ : Formula n) (e : Fin n → Bool × Bool) :
    holds lifted φ e ↔ holds D φ (fun i => (e i).1) := by
  apply projection D Prod.fst
  exact fun x => ⟨(x,false),rfl⟩

theorem twins : (false,false) ≠ (false,true) ∧
    (∀ z : Bool × Bool, lifted (false,false) z = lifted (false,true) z) ∧
    D false true = true := by
  constructor
  · intro h; cases h
  constructor
  · intro z; rfl
  · rfl

def recover {X Y Z : Type} (read : X → Y) (target : X → Z) :=
    ∃ f : {y // ∃ x, read x = y} → Z, ∀ x, f ⟨read x,x,rfl⟩ = target x

theorem no_tag : ¬ recover (Prod.fst : Bool × Bool → Bool) Prod.snd := by
  unfold recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have v := h (false,false) (false,true) rfl
  contradiction

theorem repair (q : Bool × Bool → Bool) : recover (fun x => (x.1,q x)) Prod.snd ↔
    ∀ x y, x.1 = y.1 → x.2 ≠ y.2 → q x ≠ q y := by
  unfold recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h x y p v t
    exact v (h x y (Prod.ext p t))
  · intro h x y eq
    by_cases v : x.2 = y.2
    · exact v
    · have pairs : x.1 = y.1 ∧ q x = q y := Prod.mk.inj eq
      exact False.elim ((h x y pairs.1 v) pairs.2)

theorem attained : recover (fun x : Bool × Bool => (x.1,x.2)) Prod.snd := by
  rw [repair]
  exact fun _ _ _ h => h

theorem compiled (a b : Obelisk.BinarySign.Word 1) (x : Obelisk.BinarySign.Mask 1) (p : Fin 4) :
    (a.mul b).act x p = a.act (b.act x p).1 (b.act x p).2 :=
  Obelisk.BinarySign.compiled_action a b x p

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms projection
#print axioms same_formulas
#print axioms twins
#print axioms no_tag
#print axioms repair
#print axioms attained
#print axioms compiled
end ProfileExistence
