import Exterior
/- Matrix-free kernel closure for jointly attainable trials. -/
namespace Trial
open Exterior
set_option autoImplicit false
variable {P X I K Y : Type} (D : Diagram P X I K Y)
abbrev Reln (S : Type) := S → S → Prop
def Incl (E F : Reln P) := ∀ p q, E p q → F p q
def Cell (E : Reln P) (i j : I) :=
  D.key i = D.key j ∧ E (D.left i) (D.left j) ∧ E (D.right i) (D.right j)
def visible (E : Reln P) (v : P → Rat) : Prop := Incl E (kernel v)
def leak (v : P → Rat) (i j : I) : Rat := v (D.target i) - v (D.target j)
def safe (E : Reln P) (v : P → Rat) :=
  visible E v ∧ ∀ i j, Cell D E i j → leak D v i j = 0
def descend (E : Reln P) (p q : P) :=
  ∀ v, safe D E v → v p = v q

theorem descend_equiv (E : Reln P) : Equivalence (descend D E) :=
  ⟨fun _ _ _ => rfl,fun a v h => (a v h).symm,fun a b v h => (a v h).trans (b v h)⟩
theorem extend (E : Reln P) : Incl E (descend D E) :=
  fun p q h _ k => k.1 p q h
theorem propagate {E : Reln P} {i j : I} (h : Cell D E i j) :
    descend D E (D.target i) (D.target j) := by
  intro v k
  have z := k.2 i j h
  unfold leak at z
  grind
theorem nullspace (E : Reln P) (v : P → Rat) :
    visible (descend D E) v ↔ safe D E v := by
  constructor
  · intro h
    refine ⟨fun p q a => h p q (extend D E p q a),?_⟩
    intro i j a
    have k := h _ _ (propagate D a)
    unfold kernel at k
    unfold leak
    rw [k]
    grind
  · exact fun h _ _ k => k v h
theorem upper {E F : Reln P} (sub : Incl E F) (eq : Equivalence F)
    (rows : ∀ i j, Cell D E i j → F (D.target i) (D.target j)) :
    Incl (descend D E) F := by
  classical
  intro p q h
  let v := fun t => if F p t then (1 : Rat) else 0
  have l (x y : P) (e : F x y) : v x = v y := by
    unfold v
    simp only [show F p x ↔ F p y from ⟨fun t => eq.trans t e,fun t => eq.trans t (eq.symm e)⟩]
  have k := h v ⟨fun x y a => l x y (sub x y a),by
    intro i j a
    unfold leak
    rw [l _ _ (rows i j a)]
    grind⟩
  apply Classical.byContradiction
  intro n
  simp [v,eq.refl p,n] at k

theorem zero_iff {E : Reln P} (eq : Equivalence E) :
    descend D E = E ↔ transfer D E := by
  constructor
  · intro h i j k a b
    have d : descend D E (D.target i) (D.target j) := propagate D ⟨k,a,b⟩
    rwa [h] at d
  · intro t
    funext p q
    exact propext ⟨upper D (fun _ _ h => h) eq (fun i j l => t i j l.1 l.2.1 l.2.2) p q,
      extend D E p q⟩

variable (J : Nat)
def seed (p q : P) : Prop :=
  ∀ F : Reln P, Equivalence F → (∀ x y, D.tie x y → F x y) →
    (∀ x y, (∀ i, i < J → D.read x i = D.read y i) → F (D.start x) (D.start y)) → F p q
def level : Nat → Reln P
  | 0 => seed D J
  | n+1 => descend D (level n)
theorem rising {i j : Nat} (h : i ≤ j) : Incl (level D J i) (level D J j) := by
  intro p q t
  induction h with
  | refl => exact t
  | step _ ih => exact extend D _ p q ih
theorem bounds (n : Nat) : Incl (level D J n) (forced D J) := by
  have f := least D J
  induction n with
  | zero => exact fun p q a => a _ f.eq f.ties f.initial
  | succ n ih =>
    exact upper D ih f.eq (fun i j h => f.rows i j h.1 (ih _ _ h.2.1) (ih _ _ h.2.2))
theorem converge (p q : P) : forced D J p q ↔ ∃ n, level D J n p q := by
  refine ⟨fun a => a (fun x y => ∃ n, level D J n x y) ?_,?_⟩
  · have eq (n : Nat) : Equivalence (level D J n) := by
      cases n with
      | zero =>
        exact ⟨fun x F e _ _ => e.refl x, fun u F e s l => e.symm (u F e s l),
          fun u v F e s l => e.trans (u F e s l) (v F e s l)⟩
      | succ n => exact descend_equiv D _
    refine ⟨⟨fun x => ⟨0,(eq 0).refl x⟩,?_,?_⟩,
      fun x y k => ⟨0,fun _ _ _ l => l x y k⟩,
      fun x y k => ⟨0,fun _ _ t _ => t x y k⟩,?_⟩
    · rintro _ _ ⟨n,t⟩
      exact ⟨n,(eq n).symm t⟩
    · rintro _ _ _ ⟨n,t⟩ ⟨m,u⟩
      exact ⟨max n m,(eq _).trans (rising D J (Nat.le_max_left n m) _ _ t)
        (rising D J (Nat.le_max_right n m) _ _ u)⟩
    · rintro i j k ⟨n,t⟩ ⟨m,u⟩
      exact ⟨max n m+1,propagate D ⟨k,rising D J (Nat.le_max_left n m) _ _ t,
        rising D J (Nat.le_max_right n m) _ _ u⟩⟩
  · rintro ⟨n,t⟩
    exact bounds D J n p q t
theorem implementation [Nonempty Y] :
    (∃ (E : Type) (c : P → E), free D c) ↔
    ∃ k, ∀ n p q, level D k n p q → D.want p = D.want q := by
  rw [saturation]
  constructor
  · rintro ⟨k,h⟩
    exact ⟨k,fun n p q a => h p q ((converge D k p q).mpr ⟨n,a⟩)⟩
  · rintro ⟨k,h⟩
    refine ⟨k,fun p q e => ?_⟩
    obtain ⟨n,u⟩ := (converge D k p q).mp e
    exact h n p q u
end Trial
#print axioms Trial.descend_equiv
#print axioms Trial.extend
#print axioms Trial.propagate
#print axioms Trial.nullspace
#print axioms Trial.upper
#print axioms Trial.zero_iff
#print axioms Trial.rising
#print axioms Trial.bounds
#print axioms Trial.converge
#print axioms Trial.implementation
