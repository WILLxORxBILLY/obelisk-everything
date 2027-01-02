import FirstContact
namespace Cut
open Register Spectrum Extension
variable (S : ℤ → Prop)
def tight := ∀ a b c : ℤ, a ≤ b → b ≤ c → (S a ↔ S c) → (S a ↔ S b)
def up := ∀ a b : ℤ, a ≤ b → S a → S b
def down := ∀ a b : ℤ, a ≤ b → S b → S a
def nontrivial := ∃ x y, S x ∧ ¬S y
-- Unit variation on a binary label, with no preferred direction.
noncomputable def distance (a b : Prop) : ℕ := by classical exact if a ↔ b then 0 else 1
theorem triangle (a b c : Prop) :
    distance a c = distance a b + distance b c ↔ ((a ↔ c) → (a ↔ b)) := by
  by_cases ha : a <;> by_cases hb : b <;> by_cases hc : c <;> simp [distance,ha,hb,hc]
theorem cost :
    (∀ a b c : ℤ, a ≤ b → b ≤ c →
      distance (S a) (S c) = distance (S a) (S b) + distance (S b) (S c)) ↔ tight S := by
  simp only [triangle,tight]
theorem straight : tight S ↔ up S ∨ down S := by
  constructor
  · intro h
    by_cases a : up S
    · exact Or.inl a
    right
    unfold up at a
    push Not at a
    obtain ⟨i,j,le,u,v⟩ := a
    intro r s b e
    by_contra d
    by_cases k : r ≤ i
    · by_cases l : j ≤ s
      · exact v ((h i j s le l (iff_of_true u e)).mp u)
      · exact d ((h r i j k le (iff_of_false d v)).mpr u)
    · by_cases l : s ≤ j
      · exact d ((h i r s (by omega) b (iff_of_true u e)).mp u)
      · exact v ((h i j s le (by omega) (iff_of_true u e)).mp u)
  · rintro (a|a) i j k l r e
    · exact ⟨a i j l,fun g => e.mpr (a j k r g)⟩
    · exact ⟨fun g => a j k r (e.mp g),a i j l⟩
theorem ascend : up S ↔ closed S 1 := by
  constructor
  · exact fun a t => a t _ (by omega)
  · intro c i j h p
    have t (n : ℕ) : S (i+n) := by
      induction n with
      | zero => simpa using p
      | succ n ih => rw [Nat.cast_succ,← add_assoc];exact c _ ih
    simpa [Int.toNat_of_nonneg (by omega : 0 ≤ j-i)] using t (j-i).toNat
theorem descend : down S ↔ closed S (-1) := by
  constructor
  · exact fun a t => a _ t (by omega)
  · intro c i j h p
    have t (n : ℕ) : S (j-n) := by
      induction n with
      | zero => simpa using p
      | succ n ih =>
        rw [Nat.cast_succ,show j-((n:ℤ)+1)=j-n+ -1 by omega];exact c _ ih
    simpa [Int.toNat_of_nonneg (by omega : 0 ≤ j-i)] using t (j-i).toNat
variable [DecidablePred S]
theorem derive :
    tight S ↔ safe S 1 ∨ safe S (-1) := by
  rw [straight,ascend,descend,safeIff,safeIff]
theorem forced (u : tight S) (v : nontrivial S) :
    (native S 1 ∧ ¬Return.solve (F S 1) id ∧ Function.Injective (F S (-1))) ∨
    (native S (-1) ∧ ¬Return.solve (F S (-1)) id ∧ Function.Injective (F S 1)) := by
  obtain ⟨i,j,a,b⟩ := v
  have ne (p : up S) (q : down S) : False := by
    rcases le_total i j with e|e
    · exact b (p i j e a)
    · exact b (q j i e a)
  have t := balance S (-1)
  rw [neg_neg] at t
  rw [(repair _ _).2,(repair _ (-1)).2,neg_neg,nativeIff,nativeIff,← t,
      ← balance S 1,safeIff,safeIff,← ascend,← descend]
  rcases (straight S).mp u with p|q
  · exact Or.inl ⟨p,ne p,p⟩
  · exact Or.inr ⟨q,fun p => ne p q,q⟩
omit [DecidablePred S] in
theorem unique (h : tight S) (x : ℤ) (l : ¬S (x-1)) (r : S x) :
    ∀ t, S t ↔ x ≤ t := by
  have a : up S := ((straight S).mp h).resolve_right (fun d => l (d _ _ (by omega) r))
  exact fun t => ⟨fun e => by exact le_of_not_gt (fun n => l (a t _ (by omega) e)), fun q => a x t q r⟩
theorem allDelays (h : tight S) (x : ℤ) (l : ¬S (x-1)) (r : S x) (k : ℤ) :
    (native S k ↔ 0 ≤ k) ∧ (safe S k ↔ 0 ≤ k) ∧
    (Function.Injective (F S k) ↔ k ≤ 0) := by
  have c (d : ℤ) : closed S d ↔ 0 ≤ d := by
    constructor
    · intro a;have := (unique S h x l r _).mp (a _ r);omega
    · intro e t p;rw [unique S h x l r] at p ⊢;omega
  have j := balance S (-k)
  rw [neg_neg] at j
  rw [nativeIff,← j,safeIff,safeIff,c,c]
  simp
-- Two individual observations at infinity need not determine the position of the cut.
def ray (a : ℤ) (t : ℤ) := a ≤ t
instance (a : ℤ) : DecidablePred (ray a) := fun t => inferInstanceAs (Decidable (a ≤ t))
theorem minimal (a : ℤ) : tight (ray a) ∧ nontrivial (ray a) :=
  ⟨(straight _).mpr (Or.inl (by unfold up ray;intros;omega)),
    ⟨a,a-1,le_rfl,by unfold ray;omega⟩⟩
theorem phase {Y : Type} (tag : ℤ → Y) :
    Return.solve (fun a => (J,tag a)) ray ↔ Function.Injective tag := by
  unfold Return.solve
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h i j e
    have u := h i j (Prod.ext rfl e)
    have k := congrFun u i
    have t := congrFun u j
    exact le_antisymm ((iff_of_eq t).mpr le_rfl) ((iff_of_eq k).mp le_rfl)
  · exact fun h _ _ e => congrArg _ (h (Prod.mk.inj e).2)
theorem timeless :
    safe (fun _ => False) 1 ∧ Function.Injective (F (fun _ => False) 1) ∧
    ¬∃ y, marked (run (fun _ => False) 1) y := by
  have s (k) : safe (fun _ => False) k := (safeIff _ _).mpr fun _ a => a
  have h := (balance _ (-1)).mp (s (-1));rw [neg_neg] at h
  exact ⟨s _,h,by rintro ⟨z,e⟩;exact ((event _ _ _).mp e).2⟩
theorem blink : ¬safe (fun t => t=0) 1 ∧
    run (fun t => t=0) 1 (z (-1),blank) = (z 0,hot) ∧
    ¬Return.solve (F (fun t => t=0) 1) id := by
  have g := sameFirst (fun t => t=0) rfl (by decide +kernel)
  refine ⟨?_,g.2.1,g.2.2.2⟩
  intro h;exact (by decide +kernel : (0:ℤ)+1≠0) ((safeIff _ _).mp h 0 rfl)
