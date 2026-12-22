import Transvection
import Perspective
import Mathlib.FieldTheory.Finiteness

/-! Fixed probe, an arbitrary menu of allowed turns and a bounded
continuation. No linearity assumption on the memory or its decoder. -/
noncomputable section
set_option autoImplicit false
namespace Critical
open Otherness.Return Module Submodule
variable {V : Type} [AddCommGroup V] [Module F V]
variable {B : LinearMap.BilinForm F V}

def reach (B : LinearMap.BilinForm F V) (S : Set V) (j : V) : ℕ → Set V
  | 0 => {j}
  | n+1 => reach B S j n ∪ {q | q ∈ S ∧ ∃ p ∈ reach B S j n, B p q = 1}

def space (B : LinearMap.BilinForm F V) (S : Set V) (j : V) (n : ℕ) :=
  span F (reach B S j n)

/-- Equality for the empty continuation and every possible first turn,
recursively. -/
def same (B : LinearMap.BilinForm F V) (S : Set V) (j : V) : ℕ → V → V → Prop
  | 0, x, y => B j x = B j y
  | n+1, x, y => same B S j n x y ∧
      ∀ q ∈ S, same B S j n (turn B q x) (turn B q y)

theorem step (a : B.IsAlt) (p q x : V) :
    B p (turn B q x) = B p x + B p q * B q x := by
  rw [turn,map_add,map_smul,smul_eq_mul,symm a x q,mul_comm]

theorem propagation (a : B.IsAlt) (S : Set V) (j : V) (n : ℕ) (x y : V) :
    same B S j n x y ↔ ∀ p ∈ reach B S j n, B p x = B p y := by
  induction n generalizing x y with
  | zero => simp [same,reach]
  | succ n ih =>
    rw [same,ih,reach]
    constructor
    · rintro ⟨old,after⟩ q (hq | ⟨hq,p,hp,e⟩)
      · exact old q hq
      · have h := (ih _ _).mp (after q hq) p hp
        rw [step a,step a,e,one_mul,one_mul,old p hp] at h
        exact add_left_cancel h
    · intro h
      have old (p) (hp : p ∈ reach B S j n) := h p (Or.inl hp)
      refine ⟨old,fun q hq => (ih _ _).mpr ?_⟩
      intro p hp
      rw [step a,step a,old p hp]
      rcases binary (B p q) with z | u
      · rw [z,zero_mul,zero_mul]
      · rw [h q (Or.inr ⟨hq,p,hp,u⟩)]

theorem criterion (a : B.IsAlt) (S : Set V) (j : V) (n : ℕ) (x y : V) :
    same B S j n x y ↔ x-y ∈ B.orthogonal (space B S j n) := by
  rw [propagation a,space,LinearMap.BilinForm.mem_orthogonal_iff]
  constructor
  · intro h p hp
    have sub : span F (reach B S j n) ≤ LinearMap.ker (B (x-y)) := by
      apply span_le.mpr
      intro q hq
      rw [SetLike.mem_coe,LinearMap.mem_ker,symm a,map_sub,h q hq,sub_self]
    rw [symm a]
    exact sub hp
  · intro h p hp
    exact sub_eq_zero.mp ((map_sub (B p) x y).symm.trans (h p (subset_span hp)))

def key (B : LinearMap.BilinForm F V) (S : Set V) (j : V) (n : ℕ) (x : V) :
    V ⧸ B.orthogonal (space B S j n) := Submodule.Quotient.mk x

theorem exactly (a : B.IsAlt) (S : Set V) (j : V) (n : ℕ) (x y : V) :
    key B S j n x = key B S j n y ↔ same B S j n x y := by
  rw [key,key,Submodule.Quotient.eq,criterion a]

theorem sufficient (a : B.IsAlt) (S : Set V) (j : V) (n : ℕ)
    {M : Type} (m : V → M) :
    (∀ x y, m x = m y → same B S j n x y) ↔
    ∃ f : {v // ∃ x, m x = v} → V ⧸ B.orthogonal (space B S j n),
      ∀ x, f ⟨m x,x,rfl⟩ = key B S j n x := by
  simp only [Obelisk.recovery_iff_constant_on_fibres,exactly a]


/-- An exact equivalence between the recursion and all allowed words.
The first element of the list acts first. -/
def run (B : LinearMap.BilinForm F V) (x : V) (w : List V) :=
  w.foldl (fun y q => turn B q y) x

theorem all_words (B : LinearMap.BilinForm F V) (S : Set V) (j : V) (n : ℕ) (x y : V) :
    same B S j n x y ↔ ∀ w : List V, w.length ≤ n → (∀ q ∈ w, q ∈ S) →
      B j (run B x w) = B j (run B y w) := by
  induction n generalizing x y with
  | zero =>
    constructor
    · intro e w l _
      have z : w = [] := List.eq_nil_of_length_eq_zero (Nat.eq_zero_of_le_zero l)
      subst w
      exact e
    · intro e
      exact e [] (by simp) (by simp)
  | succ n ih =>
    rw [same]
    constructor
    · rintro ⟨old,after⟩ (_ | ⟨q,w⟩) l good
      · exact (ih _ _).mp old [] (by simp) good
      · exact (ih _ _).mp (after q (good q (by simp))) w
          (Nat.le_of_succ_le_succ l) (fun s hs => good s (List.mem_cons_of_mem q hs))
    · intro e
      refine ⟨(ih _ _).mpr (fun w l ok => e w (Nat.le_succ_of_le l) ok), ?_⟩
      intro q hq
      apply (ih _ _).mpr
      intro w l ok
      apply e (q :: w) (Nat.succ_le_succ l)
      intro z hz
      rcases List.mem_cons.mp hz with rfl|h
      · exact hq
      · exact ok z h

/-- Reuse of an answer under every allowed next turn is sufficient.
No individual list of all questions has to be supplied. -/
theorem reuse (S : Set V) (j : V) {M : Type} (m : V → M)
    (now : ∀ x y, m x = m y → B j x = B j y)
    (next : ∀ x y, m x = m y → ∀ q ∈ S, m (turn B q x) = m (turn B q y))
    (n : ℕ) (x y : V) (e : m x = m y) : same B S j n x y := by
  induction n generalizing x y with
  | zero => exact now _ _ e
  | succ n ih =>
    rw [same]
    exact ⟨ih x y e,fun q hq => ih _ _ (next x y e q hq)⟩

variable [FiniteDimensional F V]

theorem size (nd : B.Nondegenerate) (U : Submodule F V) :
    Nat.card (V ⧸ B.orthogonal U) = 2 ^ finrank F U := by
  have h := Submodule.finrank_quotient_add_finrank (B.orthogonal U)
  rw [LinearMap.BilinForm.finrank_orthogonal nd] at h
  have u := Submodule.finrank_le U
  have eq : finrank F (V ⧸ B.orthogonal U) = finrank F U := by omega
  rw [Module.natCard_eq_pow_finrank (K := F),eq,Nat.card_eq_fintype_card,ZMod.card]

/-- Count the labels actually used. Any memory function at all is allowed. -/
theorem lower (a : B.IsAlt) (nd : B.Nondegenerate) (S : Set V) (j : V) (n : ℕ)
    {M : Type} (m : V → M) (ok : ∀ x y, m x = m y → same B S j n x y) :
    2 ^ finrank F (space B S j n) ≤ Nat.card (Set.range m) := by
  let : Finite V := Module.finite_of_finite F
  obtain ⟨f,hf⟩ := (sufficient a S j n m).mp ok
  have onto : Function.Surjective f := by
    intro z
    obtain ⟨x,rfl⟩ := Submodule.Quotient.mk_surjective _ z
    exact ⟨⟨m x,x,rfl⟩,hf x⟩
  rw [← size nd]
  exact Nat.card_le_card_of_surjective f onto

theorem attains (a : B.IsAlt) (nd : B.Nondegenerate) (S : Set V) (j : V) (n : ℕ) :
    (∀ x y, key B S j n x = key B S j n y ↔ same B S j n x y) ∧
    Function.Surjective (key B S j n) ∧
    Nat.card (V ⧸ B.orthogonal (space B S j n)) = 2 ^ finrank F (space B S j n) :=
  ⟨exactly a S j n, Submodule.Quotient.mk_surjective _, size nd _⟩

#print axioms step
#print axioms propagation
#print axioms criterion
#print axioms exactly
#print axioms sufficient
#print axioms all_words
#print axioms reuse
#print axioms size
#print axioms lower
#print axioms attains
end Critical
