import Obelisk.Recovery

/-!
# Obelisk Fundamental Kernel

Certifies the combinatorial foundation of the Obelisk language:
1. Recursive comparison terms (`atom`, `other`), symmetric silent-diagonal extension (`pair`),
   profile equivalence (`Same`), item-vs-profile separation, canonical local `turn`, and
   effect-preserving factor crossing (`turn a ∘ turn x = turn (turn a x) ∘ turn a`).
2. Fibre recovery (`Obelisk.recovery_iff_constant_on_fibres`), collision refutation, and
   permission-aware operational reuse (`Reusable`) across action words.
3. Subset parity cancellation (`cancels`), uniting 2-case recovery collisions, free affine
   closure obstructions (`build` at budget 0), and the 4-case charge pairing `u₁v₂ ⊕ u₂v₁`.
-/

set_option autoImplicit false

namespace ObeliskFundamental

/-! ## 1. Recursive Comparison -/

inductive Term (U : Type) where
  | atom (u : U)
  | other (s t : Term U)
  deriving DecidableEq, Repr

def Sym {U : Type} (D : U → U → Bool) : Prop := ∀ a b, D a b = D b a
def SilentDiag {U : Type} (D : U → U → Bool) : Prop := ∀ a, D a a = false

theorem only_xor (b : Bool → Bool → Bool) (hs : Sym b) (hd : SilentDiag b)
    (hit : ∃ x y, b x y = true) : b = xor := by
  have h01 : b false true = true := by
    obtain ⟨x, y, h⟩ := hit
    cases x <;> cases y
    · rw [hd] at h; contradiction
    · exact h
    · rw [hs]; exact h
    · rw [hd] at h; contradiction
  funext x y
  cases x <;> cases y
  · exact hd false
  · exact h01
  · exact (hs true false).trans h01
  · exact hd true

def evalAt {U : Type} (probe : U → Bool) : Term U → Bool
  | .atom u => probe u
  | .other s t => xor (evalAt probe s) (evalAt probe t)

def pair {U : Type} (D : U → U → Bool) (s t : Term U) : Bool :=
  evalAt (fun u => evalAt (D u) t) s

theorem pair_atom {U : Type} (D : U → U → Bool) (a b : U) :
    pair D (.atom a) (.atom b) = D a b := rfl

theorem pair_left {U : Type} (D : U → U → Bool) (s t w : Term U) :
    pair D (.other s t) w = xor (pair D s w) (pair D t w) := rfl

theorem pair_right {U : Type} (D : U → U → Bool) (s t w : Term U) :
    pair D s (.other t w) = xor (pair D s t) (pair D s w) := by
  induction s with
  | atom u => rfl
  | other x y ix iy =>
    rw [pair_left, ix, iy, pair_left, pair_left]
    cases pair D x t <;> cases pair D x w <;> cases pair D y t <;> cases pair D y w <;> rfl

theorem pair_sym {U : Type} {D : U → U → Bool} (hs : Sym D) : Sym (pair D) := by
  intro s t
  induction s with
  | atom a =>
    induction t with
    | atom b => exact hs a b
    | other x y ix iy => rw [pair_right, pair_left, ix, iy]
  | other x y ix iy => rw [pair_left, pair_right, ix, iy]

theorem pair_diag {U : Type} {D : U → U → Bool} (hs : Sym D) (hd : SilentDiag D) :
    SilentDiag (pair D) := by
  intro s
  induction s with
  | atom a => exact hd a
  | other x y ix iy =>
    rw [pair_left, pair_right, pair_right, ix, iy, pair_sym hs y x]
    cases pair D x y <;> rfl

/-- Two terms have the same profile iff they agree on every original item probe. -/
def Same {U : Type} (D : U → U → Bool) (s t : Term U) : Prop :=
  ∀ u : U, pair D s (.atom u) = pair D t (.atom u)

theorem same_iff_all {U : Type} (D : U → U → Bool) (s t : Term U) :
    Same D s t ↔ ∀ w : Term U, pair D s w = pair D t w := by
  constructor
  · intro h w
    induction w with
    | atom u => exact h u
    | other x y ix iy => rw [pair_right, pair_right, ix, iy]
  · exact fun h u => h (.atom u)

theorem same_pair_congr {U : Type} {D : U → U → Bool} (hs : Sym D)
    {s₁ s₂ t₁ t₂ : Term U} (h₁ : Same D s₁ s₂) (h₂ : Same D t₁ t₂) :
    pair D s₁ t₁ = pair D s₂ t₂ := by
  rw [(same_iff_all D s₁ s₂).mp h₁ t₁, pair_sym hs s₂ t₁,
      (same_iff_all D t₁ t₂).mp h₂ s₂, pair_sym hs t₂ s₂]

/-- Canonical local turn `Tₐ(x) = x ⊕ B(a, x) a` on comparison terms. -/
def turn {U : Type} (D : U → U → Bool) (a x : Term U) : Term U :=
  if pair D a x then .other x a else x

theorem turn_preserves {U : Type} {D : U → U → Bool} (hs : Sym D) (hd : SilentDiag D)
    (a x y : Term U) :
    pair D (turn D a x) (turn D a y) = pair D x y := by
  unfold turn
  have haa : pair D a a = false := pair_diag hs hd a
  have hxa : pair D x a = pair D a x := pair_sym hs x a
  have hay : pair D y a = pair D a y := pair_sym hs y a
  split <;> split
  · rename_i hax hay'
    rw [pair_left, pair_right, pair_right, hxa, hax, hay', haa]
    cases pair D x y <;> rfl
  · rename_i hax hay'
    have h0 : pair D a y = false := Bool.eq_false_iff.mpr hay'
    rw [pair_left, h0]
    cases pair D x y <;> rfl
  · rename_i hax hay'
    have h0 : pair D a x = false := Bool.eq_false_iff.mpr hax
    rw [pair_right, hxa, h0]
    cases pair D x y <;> rfl
  · rfl

theorem turn_involutive {U : Type} {D : U → U → Bool} (hs : Sym D) (hd : SilentDiag D)
    (a x : Term U) :
    Same D (turn D a (turn D a x)) x := by
  intro u
  unfold turn
  have haa : pair D a a = false := pair_diag hs hd a
  by_cases hax : pair D a x = true
  · simp only [hax, ↓reduceIte, pair_right, haa]
    have hstill : xor true false = true := rfl
    simp only [hstill, ↓reduceIte, pair_left]
    cases pair D x (.atom u) <;> cases pair D a (.atom u) <;> rfl
  · have h0 : pair D a x = false := Bool.eq_false_iff.mpr hax
    simp [h0]

theorem pair_turn {U : Type} (D : U → U → Bool) (a x w : Term U) :
    pair D (turn D a x) w = xor (pair D x w) (pair D a x && pair D a w) := by
  unfold turn
  cases hax : pair D a x
  · simp only [Bool.false_eq_true, ↓reduceIte, Bool.false_and, Bool.xor_false]
  · simp only [↓reduceIte, pair_left, Bool.true_and]

/-- Effect-preserving factor crossing: `Tₐ(Tₓ(z))` has the same profile as `T_{Tₐ(x)}(Tₐ(z))`. -/
theorem crossing_preserves {U : Type} {D : U → U → Bool} (hs : Sym D) (hd : SilentDiag D)
    (a x z : Term U) :
    Same D (turn D a (turn D x z)) (turn D (turn D a x) (turn D a z)) := by
  intro u
  have hpres : pair D (turn D a x) (turn D a z) = pair D x z := turn_preserves hs hd a x z
  have hxa : pair D a (turn D x z) = xor (pair D a z) (pair D x z && pair D a x) := by
    rw [pair_sym hs a (turn D x z), pair_turn, pair_sym hs z a, pair_sym hs x a]
  rw [pair_turn, pair_turn, hxa,
      pair_turn D (turn D a x) (turn D a z) (.atom u), hpres,
      pair_turn D a z (.atom u), pair_turn D a x (.atom u)]
  cases pair D a x <;> cases pair D a z <;> cases pair D x z <;>
    cases pair D a (.atom u) <;> cases pair D x (.atom u) <;> cases pair D z (.atom u) <;> rfl

/-! ### Inhabited two-item world: four profiles, two without item representatives, order sensitivity -/

inductive TwoItem where
  | a
  | b
  deriving DecidableEq, Repr

def twoD : TwoItem → TwoItem → Bool
  | .a, .b => true
  | .b, .a => true
  | _, _ => false

theorem twoD_sym : Sym twoD := by
  intro x y; cases x <;> cases y <;> rfl

theorem twoD_diag : SilentDiag twoD := by
  intro x; cases x <;> rfl

def profile2 (t : Term TwoItem) : Bool × Bool :=
  (pair twoD t (.atom .a), pair twoD t (.atom .b))

theorem four_profiles_emerge :
    profile2 (.other (.atom .a) (.atom .a)) = (false, false) ∧
    profile2 (.atom .a) = (false, true) ∧
    profile2 (.atom .b) = (true, false) ∧
    profile2 (.other (.atom .a) (.atom .b)) = (true, true) := by
  decide

theorem neutral_has_no_item_rep :
    ¬ ∃ u : TwoItem, Same twoD (.atom u) (.other (.atom .a) (.atom .a)) := by
  rintro ⟨u, hu⟩
  cases u
  · have h := hu .b; revert h; decide
  · have h := hu .a; revert h; decide

theorem both_has_no_item_rep :
    ¬ ∃ u : TwoItem, Same twoD (.atom u) (.other (.atom .a) (.atom .b)) := by
  rintro ⟨u, hu⟩
  cases u
  · have h := hu .a; revert h; decide
  · have h := hu .b; revert h; decide

theorem turn_order_matters :
    ¬ Same twoD
        (turn twoD (.atom .b) (turn twoD (.atom .a) (.atom .a)))
        (turn twoD (.atom .a) (turn twoD (.atom .b) (.atom .a))) := by
  intro h
  have hb := h .b
  revert hb
  decide

/-! ## 2. Fibre Recovery and Permission-Aware Operational Reuse -/

def Reads {X Z Y : Type} (r : X → Z) (q : X → Y) : Prop :=
  ∃ d : {z // ∃ x, r x = z} → Y, ∀ x, d ⟨r x, x, rfl⟩ = q x

theorem fibre_iff {X Z Y : Type} (r : X → Z) (q : X → Y) :
    Reads r q ↔ ∀ x y, r x = r y → q x = q y :=
  Obelisk.recovery_iff_constant_on_fibres r q

theorem collision_refutes {X Z Y : Type} {r : X → Z} {q : X → Y}
    {x y : X} (hsame : r x = r y) (hdiff : q x ≠ q y) :
    ¬ Reads r q := by
  intro hr
  exact hdiff ((fibre_iff r q).mp hr x y hsame)

/-- Permission-aware operational reuse under reported action labels `L`. -/
structure Machine (S A : Type) where
  enabled : S → A → Bool
  step : S → A → S

def Machine.apply {S A : Type} (m : Machine S A) (s : S) (a : A) : S :=
  if m.enabled s a then m.step s a else s

def Machine.run {S A : Type} (m : Machine S A) (s : S) (w : List A) : S :=
  w.foldl m.apply s

def Reusable {S A Z L : Type} (m : Machine S A) (r : S → Z) (label : A → L) : Prop :=
  ∀ s t a b, r s = r t → label a = label b →
    m.enabled s a = m.enabled t b ∧ r (m.apply s a) = r (m.apply t b)

theorem reusable_along {S A Z L : Type} {m : Machine S A} {r : S → Z} {label : A → L}
    (h : Reusable m r label) (w : List A) {s t : S} (heq : r s = r t) :
    r (m.run s w) = r (m.run t w) := by
  induction w generalizing s t with
  | nil => exact heq
  | cons a rest ih =>
    exact ih (h s t a a heq rfl).2

theorem separating_word_refutes_reuse {S A Z L : Type} {m : Machine S A}
    {r : S → Z} {label : A → L} {q : S → Bool}
    (hnow : Reads r q) (w : List A) {s t : S}
    (hsame : r s = r t) (hsep : q (m.run s w) ≠ q (m.run t w)) :
    ¬ Reusable m r label := by
  intro hreuse
  have hlater : r (m.run s w) = r (m.run t w) := reusable_along hreuse w hsame
  exact hsep ((fibre_iff r q).mp hnow _ _ hlater)

/-! ## 3. Subset Parity Cancellation and the 4-Case Charge Bridge -/

def cancels {X : Type} (S : List X) (q : X → Bool) : Bool :=
  S.foldl (fun acc x => xor acc (q x)) false

private theorem foldl_xor_init (xs : List Bool) (init : Bool) :
    xs.foldl xor init = xor init (xs.foldl xor false) := by
  induction xs generalizing init with
  | nil => cases init <;> rfl
  | cons b rest ih =>
    simp only [List.foldl_cons]
    rw [ih (xor init b), ih (xor false b)]
    cases init <;> cases b <;> cases rest.foldl xor false <;> rfl

theorem two_case_cancels_iff {X : Type} (x y : X) (q : X → Bool) :
    cancels [x, y] q = false ↔ q x = q y := by
  unfold cancels
  simp only [List.foldl_cons, List.foldl_nil]
  cases q x <;> cases q y <;> decide

theorem xor_preserves_cancels {X : Type} (S : List X) {p q : X → Bool}
    (hp : cancels S p = false) (hq : cancels S q = false) :
    cancels S (fun x => xor (p x) (q x)) = false := by
  have hgen : ∀ L : List X,
      cancels L (fun x => xor (p x) (q x)) = xor (cancels L p) (cancels L q) := by
    intro L
    induction L with
    | nil => rfl
    | cons x rest ih =>
      unfold cancels at *
      simp only [List.foldl_cons]
      have h1 := foldl_xor_init (rest.map (fun z => xor (p z) (q z))) (xor false (xor (p x) (q x)))
      -- Direct structural induction via map
      clear h1
      rw [show List.foldl (fun acc z => xor acc (xor (p z) (q z))) (xor false (xor (p x) (q x))) rest =
            xor (xor false (xor (p x) (q x))) (List.foldl (fun acc z => xor acc (xor (p z) (q z))) false rest) from ?_,
          show List.foldl (fun acc z => xor acc (p z)) (xor false (p x)) rest =
            xor (xor false (p x)) (List.foldl (fun acc z => xor acc (p z)) false rest) from ?_,
          show List.foldl (fun acc z => xor acc (q z)) (xor false (q x)) rest =
            xor (xor false (q x)) (List.foldl (fun acc z => xor acc (q z)) false rest) from ?_,
          ih]
      · cases p x <;> cases q x <;>
          cases List.foldl (fun acc z => xor acc (p z)) false rest <;>
          cases List.foldl (fun acc z => xor acc (q z)) false rest <;> rfl
      all_goals {
        generalize (xor false _) = init
        clear ih hp hq S
        induction rest generalizing init with
        | nil => cases init <;> rfl
        | cons y ys ihy =>
          simp only [List.foldl_cons]
          rw [ihy (xor init _), ihy (xor false _)]
          cases init <;> cases (p y) <;> cases (q y) <;>
            try cases List.foldl (fun acc z => xor acc (p z)) false ys <;>
            try cases List.foldl (fun acc z => xor acc (q z)) false ys <;>
            try cases List.foldl (fun acc z => xor acc (xor (p z) (q z))) false ys <;> rfl
      }
  rw [hgen S, hp, hq]
  rfl

/-- Free affine closure over a bank `V`: constants, members of `V`, and `xor`. -/
inductive InAffine {X : Type} (V : (X → Bool) → Prop) : (X → Bool) → Prop where
  | zero : InAffine V (fun _ => false)
  | one : InAffine V (fun _ => true)
  | base {v} (hv : V v) : InAffine V v
  | add {p q} (hp : InAffine V p) (hq : InAffine V q) : InAffine V (fun x => xor (p x) (q x))

theorem const_false_cancels {X : Type} (S : List X) :
    cancels S (fun _ => false) = false := by
  induction S with
  | nil => rfl
  | cons _ rest ih =>
    unfold cancels at *
    simp only [List.foldl_cons]
    exact ih

theorem affine_cancels_on_even {X : Type} {V : (X → Bool) → Prop}
    (S : List X) (heven : cancels S (fun _ => true) = false)
    (hbank : ∀ v, V v → cancels S v = false)
    {t : X → Bool} (ht : InAffine V t) :
    cancels S t = false := by
  induction ht with
  | zero => exact const_false_cancels S
  | one => exact heven
  | base hv => exact hbank _ hv
  | add _ _ ihp ihq => exact xor_preserves_cancels S ihp ihq

theorem cancellation_refutes_free_build {X : Type} {V : (X → Bool) → Prop}
    (S : List X) (heven : cancels S (fun _ => true) = false)
    (hbank : ∀ v, V v → cancels S v = false)
    {t : X → Bool} (hfail : cancels S t = true) :
    ¬ InAffine V t := by
  intro ht
  have h0 := affine_cancels_on_even S heven hbank ht
  rw [h0] at hfail
  contradiction

/-- On 4 cases, breaking an even cancellation by `p ∧ q` equals the charge pairing `u₁v₂ ⊕ u₂v₁`. -/
theorem four_case_charge_bridge (p₀ p₁ p₂ p₃ q₀ q₁ q₂ q₃ : Bool)
    (hp : xor (xor (xor p₀ p₁) p₂) p₃ = false)
    (hq : xor (xor (xor q₀ q₁) q₂) q₃ = false) :
    xor (xor (xor (p₀ && q₀) (p₁ && q₁)) (p₂ && q₂)) (p₃ && q₃) =
      xor ((xor p₀ p₁) && (xor q₀ q₂)) ((xor p₀ p₂) && (xor q₀ q₁)) := by
  revert hp hq
  cases p₀ <;> cases p₁ <;> cases p₂ <;> cases p₃ <;>
    cases q₀ <;> cases q₁ <;> cases q₂ <;> cases q₃ <;> decide

/-! ## 4. Kernel Reflection Helpers for Emitted Finite Certificates -/

def allFin : (n : Nat) → (Fin n → Bool) → Bool
  | 0, _ => true
  | n + 1, p => p ⟨0, Nat.zero_lt_succ n⟩ && allFin n (fun i => p ⟨i.1 + 1, Nat.succ_lt_succ i.2⟩)

theorem allFin_sound {n : Nat} {p : Fin n → Bool} (h : allFin n p = true) :
    ∀ i : Fin n, p i = true := by
  induction n with
  | zero => intro i; exact Fin.elim0 i
  | succ n ih =>
    unfold allFin at h
    have ⟨h0, hrest⟩ := Bool.and_eq_true_iff.mp h
    intro ⟨k, hk⟩
    cases k with
    | zero => exact h0
    | succ m => exact ih hrest ⟨m, Nat.lt_of_succ_lt_succ hk⟩

def checkSymDiag (n : Nat) (D : Fin n → Fin n → Bool) : Bool :=
  allFin n (fun i => !D i i && allFin n (fun j => D i j == D j i))

theorem checkSymDiag_sound {n : Nat} {D : Fin n → Fin n → Bool}
    (h : checkSymDiag n D = true) : Sym D ∧ SilentDiag D := by
  have hall := allFin_sound h
  refine ⟨?_, ?_⟩
  · intro i j
    have hi := Bool.and_eq_true_iff.mp (hall i)
    exact eq_of_beq (allFin_sound hi.2 j)
  · intro i
    have hi := (Bool.and_eq_true_iff.mp (hall i)).1
    cases hii : D i i
    · rfl
    · rw [hii] at hi; contradiction

def checkFibre (n : Nat) (r q : Fin n → Nat) : Bool :=
  allFin n (fun i => allFin n (fun j => !(r i == r j) || (q i == q j)))

theorem checkFibre_sound {n : Nat} {r q : Fin n → Nat}
    (h : checkFibre n r q = true) : Reads r q := by
  apply (fibre_iff r q).mpr
  intro i j hij
  have hcell := allFin_sound (allFin_sound h i) j
  have hrij : (r i == r j) = true := beq_iff_eq.mpr hij
  rw [hrij] at hcell
  exact eq_of_beq hcell

def checkReusable (S A : Nat) (m : Machine (Fin S) (Fin A))
    (r : Fin S → Nat) (label : Fin A → Nat) : Bool :=
  allFin S (fun s => allFin S (fun t =>
    !(r s == r t) || allFin A (fun a => allFin A (fun b =>
      !(label a == label b) ||
        ((m.enabled s a == m.enabled t b) && (r (m.apply s a) == r (m.apply t b)))))))

theorem checkReusable_sound {S A : Nat} {m : Machine (Fin S) (Fin A)}
    {r : Fin S → Nat} {label : Fin A → Nat}
    (h : checkReusable S A m r label = true) : Reusable m r label := by
  intro s t a b hrs hlab
  have hst := allFin_sound (allFin_sound h s) t
  have hrs_b : (r s == r t) = true := beq_iff_eq.mpr hrs
  rw [hrs_b] at hst
  have hab := allFin_sound (allFin_sound hst a) b
  have hlab_b : (label a == label b) = true := beq_iff_eq.mpr hlab
  rw [hlab_b] at hab
  have ⟨h1, h2⟩ := Bool.and_eq_true_iff.mp hab
  exact ⟨eq_of_beq h1, eq_of_beq h2⟩

theorem reusable_not_of_witness {S A : Nat} {m : Machine (Fin S) (Fin A)}
    {r : Fin S → Nat} {label : Fin A → Nat}
    (s t : Fin S) (a b : Fin A)
    (hrs : r s = r t) (hlab : label a = label b)
    (hbad : (m.enabled s a == m.enabled t b && (r (m.apply s a) == r (m.apply t b))) = false) :
    ¬ Reusable m r label := by
  intro hreuse
  have ⟨he, hr'⟩ := hreuse s t a b hrs hlab
  have hb1 : (m.enabled s a == m.enabled t b) = true := beq_iff_eq.mpr he
  have hb2 : (r (m.apply s a) == r (m.apply t b)) = true := beq_iff_eq.mpr hr'
  rw [hb1, hb2] at hbad
  contradiction

def checkBoolEq (n : Nat) (f g : Fin n → Bool) : Bool :=
  allFin n (fun i => f i == g i)

theorem checkBoolEq_sound {n : Nat} {f g : Fin n → Bool}
    (h : checkBoolEq n f g = true) : f = g := by
  funext i
  exact eq_of_beq (allFin_sound h i)

#print axioms only_xor
#print axioms pair_sym
#print axioms pair_diag
#print axioms same_iff_all
#print axioms same_pair_congr
#print axioms turn_preserves
#print axioms turn_involutive
#print axioms crossing_preserves
#print axioms four_profiles_emerge
#print axioms neutral_has_no_item_rep
#print axioms both_has_no_item_rep
#print axioms turn_order_matters
#print axioms fibre_iff
#print axioms collision_refutes
#print axioms reusable_along
#print axioms separating_word_refutes_reuse
#print axioms two_case_cancels_iff
#print axioms cancellation_refutes_free_build
#print axioms four_case_charge_bridge
#print axioms checkSymDiag_sound
#print axioms checkFibre_sound
#print axioms checkReusable_sound
#print axioms reusable_not_of_witness
#print axioms checkBoolEq_sound

end ObeliskFundamental
