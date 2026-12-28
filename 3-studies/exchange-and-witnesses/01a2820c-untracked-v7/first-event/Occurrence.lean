import Obelisk.Pairs
import Obelisk.Recovery

/-!
Standalone. The response relation below is a new operational assumption.
Offered endpoints are the two native depths. We impose no order of execution.
-/
namespace FirstEvent
open Obelisk

abbrev Site := Pt Rat Unit

theorem contact (x y : Rat) :
    radialSetpoint (ofPair x y ()) = verticalSetpoint (ofPair x y ()) ↔ x = y := by
  rw [setpoints_coincide_iff, (pair_ofPair x y ()).1, (pair_ofPair x y ()).2.1]

theorem native (a b : Rat) (ha : 0 < a) (hab : a < b) (hb : b ≤ 1) :
    IsCell (ofPair a b ()) ∧ InStrictExterior (ofPair a b ()) ∧
    InStrictInterior (ofPair b a ()) ∧ swap (ofPair a b ()) = ofPair b a () := by
  rw [isCell_ofPair_iff]
  simp only [InStrictExterior,InStrictInterior,ofPair,swap,Pt.mk.injEq]
  grind

theorem frozen {X : Type} (base : X) (premise : X → Prop) (h : premise base)
    (allowed : X → Prop) (ha : allowed base) :
    ∃ off on : X × Bool, premise off.1 ∧ premise on.1 ∧ off.1 = on.1 ∧
      (off.2 = true → allowed off.1) ∧ (on.2 = true → allowed on.1) ∧ off.2 ≠ on.2 := by
  exact ⟨(base,false),(base,true),h,h,rfl,fun _ => ha,fun _ => ha,Bool.false_ne_true⟩

theorem noDecoder (f : Bool → Bool) (constant : f false = f true) :
    ¬ ∃ d : {v // ∃ b, f b = v} → Bool, ∀ b, d ⟨f b,b,rfl⟩ = b := by
  intro h
  have g := (recovery_iff_constant_on_fibres f id).mp h
  exact Bool.false_ne_true (g false true constant)

variable {V : Type}
def Selects (f : V → V → V) (E : V → V → Prop) : Prop :=
  ∀ x y, E x y → f x y = x ∨ f x y = y

def Local (E : V → V → Prop) : Prop :=
  ∃ f g : V → V → V, Selects f E ∧ Selects g E ∧
    ∀ x y u v, E x y → E u v → f x y ≠ g u v

def Split (E : V → V → Prop) : Prop :=
  ∃ C : V → Prop, ∀ x y, E x y → (C x ∧ ¬ C y) ∨ (C y ∧ ¬ C x)

theorem local_iff (E : V → V → Prop) : Local E ↔ Split E := by
  classical
  constructor
  · rintro ⟨f,g,hf,hg,sep⟩
    let C := fun a => ∃ x y, E x y ∧ f x y = a
    refine ⟨C,fun x y h => ?_⟩
    have a : C x ∨ C y := (hf x y h).imp (fun t => ⟨x,y,h,t⟩) (fun t => ⟨x,y,h,t⟩)
    have b : ¬ C (g x y) := by
      rintro ⟨i,j,he,t⟩
      exact sep i j x y he h t
    rcases hg x y h with t|t <;> rw [t] at b <;> grind
  · rintro ⟨C,h⟩
    refine ⟨(fun x y => if C x then x else y),(fun x y => if C x then y else x),?_,?_,?_⟩
    · intro x y _; dsimp only; split <;> simp
    · intro x y _; dsimp only; split <;> simp
    · intro x y u v he hf eq
      have a := h x y he
      have b := h u v hf
      dsimp only at eq
      split at eq <;> split at eq <;> grind

theorem triangle (E : V → V → Prop) (x y z : V) (xy : E x y) (yz : E y z) (zx : E z x) :
    ¬ Local E := by
  rw [local_iff]
  rintro ⟨C,h⟩
  have a := h x y xy
  have b := h y z yz
  have c := h z x zx
  grind

theorem anchor (answer : V → V → V → V)
    (pick : ∀ a x y, x ≠ y → answer a x y = x ∨ answer a x y = y)
    (strict : ∀ a x y, x ≠ y → answer a x y ≠ a) (x y : V) (h : x ≠ y) :
    answer x x y = y ∧ answer y x y = x := by
  exact ⟨(pick x x y h).resolve_left (strict x x y h),
    (pick y x y h).resolve_right (strict y x y h)⟩

theorem signal_injective {M : Type} (code : V → M) (read : M → V → V → V)
    (pick : ∀ a x y, x ≠ y → read (code a) x y = x ∨ read (code a) x y = y)
    (strict : ∀ a x y, x ≠ y → read (code a) x y ≠ a) :
    Function.Injective code := by
  intro x y eq
  by_cases h : x = y
  · exact h
  · have t := anchor (fun a => read (code a)) pick strict x y h
    rw [eq] at t
    exact t.2.symm.trans t.1

theorem one_way {M : Type} (code : V → V → M) (f : V → V → V)
    (g : M → V → V → V)
    (pick : ∀ m x y, x ≠ y → g m x y = x ∨ g m x y = y)
    (strict : ∀ a b x y, a ≠ b → x ≠ y → g (code a b) x y ≠ f a b)
    (a b c d : V) (h : a ≠ b) (k : c ≠ d) (eq : code a b = code c d) :
    f a b = f c d := by
  by_cases e : f a b = f c d
  · exact e
  · have s := strict a b _ _ h e
    rw [eq] at s
    exact False.elim ((pick (code c d) _ _ e).elim s (strict c d _ _ k e))

theorem no_nonsignal (p l r : Rat) (fixed : l = r) (both : 1-p ≤ l ∧ r ≤ p) :
    1 ≤ 2*p := by grind

-- A static, independently composable side. Every pair from a product can occur.
theorem rectangle (r : V → V → Prop) (localProduct : ∀ a b c d, r a b → r c d → r a d)
    (symm : ∀ a b, r a b → r b a) (strict : ∀ a, ¬ r a a) :
    ¬ ∃ a b, r a b := by
  rintro ⟨a,b,h⟩
  exact strict a (localProduct a b b a h (symm a b h))

-- No unused names: restricting to each pair already determines the possible outputs.
theorem endpoints (x y : V) (F : V)
    (small : ∀ C : V → Prop, C x → C y → C F) :
    F = x ∨ F = y :=
  small (fun a => a = x ∨ a = y) (Or.inl rfl) (Or.inr rfl)

-- A difference in a well-founded dependency structure has a minimal cause.
theorem first_difference {I : Type} {pre : I → I → Prop} (wf : WellFounded pre)
    (diff : I → Prop) (out : I) (h : diff out) :
    ∃ i, diff i ∧ ∀ j, pre j i → ¬ diff j := by
  classical
  induction out using wf.induction with
  | h i ih =>
    by_cases t : ∃ j, pre j i ∧ diff j
    · obtain ⟨j,hj,dj⟩ := t
      exact ih j hj dj
    · exact ⟨i,h,fun j hj dj => t ⟨j,hj,dj⟩⟩

-- Parity potential on a signed comparison triangle.
theorem triangle_residual (a b c : Bool) :
    (a == b) || (b == c) || (c == a) = true := by
  cases a <;> cases b <;> cases c <;> decide

-- The input record is allowed to disappear. No total successful response is assumed.
theorem fork (read : V → Option V) (a b : V) (seen : read a = some b) :
    read b = some b ∨ read b ≠ read a := by
  rw [seen]
  exact Classical.em _

theorem only_silence (read : V → Option V)
    (fixed : ∀ a b, read a = read b) (avoid : ∀ v, read v ≠ some v) (a : V) :
    read a = none := by
  cases h : read a with
  | none => rfl
  | some b => exact False.elim (avoid b ((fixed b a).trans h))

-- The receiver's nodes are indexed by I. Channel changes are external incoming
-- differences at those nodes. With fixed local inputs all other changes propagate.
theorem first_crossing {I : Type} {pre : I → I → Prop} (wf : WellFounded pre)
    (read : V → Option V) (a b : V) (seen : read a = some b) (strict : read b ≠ some b)
    (diff cross : I → Prop) (out : I) (observe : read b ≠ read a → diff out)
    (propagate : ∀ i, diff i → cross i ∨ ∃ j, pre j i ∧ diff j) :
    ∃ i, cross i ∧ diff i ∧ ∀ j, pre j i → ¬ diff j := by
  have d := observe ((fork read a b seen).resolve_left strict)
  obtain ⟨i, hi, first⟩ := first_difference wf diff out d
  refine ⟨i, ?_, hi, first⟩
  rcases propagate i hi with h | ⟨j,hj,dj⟩
  · exact h
  · exact False.elim (first j hj dj)

-- A finite record lists its positive premises. Its validity persists wherever they hold.
theorem certificate {D : Type} (available : V → D → Prop) (produces : V → V → Prop)
    (a b : V) (support : List D) (actual : ∀ d ∈ support, available a d)
    (sound : ∀ x, (∀ d ∈ support, available x d) → produces x b)
    (avoid : ¬ produces b b) :
    ∃ d ∈ support, available a d ∧ ¬ available b d := by
  classical
  by_cases h : ∃ d ∈ support, available a d ∧ ¬ available b d
  · exact h
  · apply False.elim
    apply avoid
    apply sound
    intro d hd
    by_cases t : available b d
    · exact t
    · exact False.elim (h ⟨d,hd,actual d hd,t⟩)

-- A common input-independent component of a strict response is silent.
theorem common_part (p : V → V → Rat) (common : V → Rat)
    (nonneg : ∀ b, 0 ≤ common b) (part : ∀ a b, common b ≤ p a b)
    (strict : ∀ a, p a a = 0) (b : V) : common b = 0 := by
  have h := part b b
  have k := strict b
  have hn := nonneg b
  grind

-- For each anchor, list the other possible visible outputs once to get the sharp
-- row bound. No normalization needed, so this also holds for subprobabilities.
theorem sharp_cost (p : V → V → Rat) (c s : Rat)
    (collision : ∀ b, p b b ≤ c) (variation : ∀ a b, p a b - p b b ≤ s)
    (a : V) (others : List V) :
    p a a + (others.map (p a)).sum ≤ c + (others.length : Rat) * (c+s) := by
  induction others with
  | nil => simpa [Rat.add_zero] using collision a
  | cons b l ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons, Rat.natCast_add]
    have h := collision b
    have v := variation a b
    rw [Rat.add_mul]; change _ ≤ c + ((_ : Rat) + 1 * (c+s))
    grind

#print axioms certificate
#print axioms common_part
#print axioms fork
#print axioms only_silence
#print axioms first_crossing
#print axioms sharp_cost
#print axioms rectangle
#print axioms endpoints
#print axioms first_difference
#print axioms triangle_residual

#print axioms contact
#print axioms native
#print axioms frozen
#print axioms noDecoder
#print axioms local_iff
#print axioms triangle
#print axioms anchor
#print axioms signal_injective
#print axioms one_way
#print axioms no_nonsignal

-- The following conditional algebraic statements do not posit any measurement.
-- z is the central sign, T the normalized i W, and S the recorded involution.
section Signs
variable (z S T A B : V → V)
theorem replacement_product (zz : ∀ v, z (z v) = v)
    (square : ∀ v, T (T v) = z v)
    (cross : ∀ v, A (T v) = z (T (A v))) :
    (T ∘ A) ∘ (T ∘ B) = A ∘ B := by
  have central : ∀ v, T (z v) = z (T v) := by
    intro v
    exact (congrArg T (square v).symm).trans (square (T v))
  funext v
  simp only [Function.comp_apply]
  rw [cross, central, square, zz]

theorem replacement_preserves (zz : ∀ v, z (z v) = v)
    (central : ∀ v, T (z v) = z (T v))
    (st : ∀ v, S (T v) = z (T (S v)))
    (sa : ∀ v, S (A v) = z (A (S v))) :
    S ∘ (T ∘ A) = (T ∘ A) ∘ S := by
  funext v
  simp only [Function.comp_apply]
  rw [st, sa, central, zz]

theorem replacement_involution (zz : ∀ v, z (z v) = v)
    (square : ∀ v, T (T v) = z v)
    (cross : ∀ v, A (T v) = z (T (A v)))
    (sharp : ∀ v, A (A v) = v) :
    (T ∘ A) ∘ (T ∘ A) = id := by
  rw [replacement_product z T A A zz square cross]
  funext v
  exact sharp v

theorem original_flips (sa : ∀ v, S (A v) = z (A (S v)))
    (v : V) (plus : S v = v) : S (A v) = z (A v) := by
  rw [sa, plus]

-- The central odd product J commutes with unused questions and squares to one.
theorem odd_product (J : V → V)
    (square : ∀ v, J (J v) = v) (central : ∀ v, A (J v) = J (A v)) :
    (J ∘ A) ∘ (J ∘ B) = A ∘ B := by
  funext v
  simp only [Function.comp_apply]
  rw [central, square]
end Signs

-- Operator triangle identity over an arbitrary additive group of vectors.
open Lean.Grind in
theorem triangle_cross {X : Type} [AddCommGroup X] (A B : X → X)
    (la : ∀ x y, A (x+y) = A x + A y) (lb : ∀ x y, B (x+y) = B x + B y)
    (a : ∀ x, A (A x) = x) (b : ∀ x, B (B x) = x)
    (c : ∀ x, A (A x+B x) + B (A x+B x) = x) (v : X) :
    A (B v) + B (A v) = -v := by
  have h := c v
  rw [la, lb, a, b] at h
  have j := congrArg (fun x => -v + x) h
  simp only [← AddCommMonoid.add_assoc, AddCommGroup.neg_add_cancel,
    AddCommMonoid.zero_add] at j
  have k := congrArg (fun x => x + -v) j
  simpa only [AddCommMonoid.add_assoc, AddCommGroup.add_neg_cancel,
    AddCommMonoid.add_zero, AddCommMonoid.zero_add] using k

#print axioms replacement_product
#print axioms replacement_preserves
#print axioms replacement_involution
#print axioms original_flips
#print axioms odd_product
#print axioms triangle_cross
end FirstEvent
