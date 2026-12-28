/-! # Bridge: the chain's core theorems, proved about the language's own definitions
(framework session, Dec 24). Everything below uses `ObeliskDictionary.pairD`, `turnProfile`,
`produceProfile`, `otherProfile` and `SignedWord.mul` exactly as `ForceDictionary.lean`
defines them, for every number of ports n and every symmetric D with silent diagonal. -/
namespace ObeliskBridge
open ObeliskDictionary

/-- xor-fold, the shape of `profileAt` and `pairD` -/
def xs {α : Type} (l : List α) (g : α → Bool) : Bool := l.foldl (fun acc i => xor acc (g i)) false

lemma foldl_xor {α : Type} (l : List α) (g : α → Bool) (b : Bool) :
    l.foldl (fun acc i => xor acc (g i)) b = xor b (xs l g) := by
  induction l generalizing b with
  | nil => simp [xs]
  | cons a t ih =>
    simp only [xs, List.foldl_cons, Bool.false_xor]
    rw [ih, ih (g a)]; cases b <;> simp

lemma xs_nil {α : Type} (g : α → Bool) : xs [] g = false := rfl
lemma xs_cons {α : Type} (a : α) (t : List α) (g : α → Bool) : xs (a :: t) g = xor (g a) (xs t g) := by
  simp only [xs, List.foldl_cons, Bool.false_xor]; exact foldl_xor t g (g a)

lemma xs_xor {α : Type} (l : List α) (g h : α → Bool) : xs l (fun i => xor (g i) (h i)) = xor (xs l g) (xs l h) := by
  induction l with
  | nil => rfl
  | cons a t ih => rw [xs_cons, xs_cons, xs_cons, ih]; cases g a <;> cases h a <;> cases xs t g <;> cases xs t h <;> rfl

lemma xs_and_left {α : Type} (l : List α) (c : Bool) (g : α → Bool) : xs l (fun i => c && g i) = (c && xs l g) := by
  induction l with
  | nil => cases c <;> rfl
  | cons a t ih => rw [xs_cons, xs_cons, ih]; cases c <;> simp

lemma xs_and_right {α : Type} (l : List α) (c : Bool) (g : α → Bool) : xs l (fun i => g i && c) = (xs l g && c) := by
  have := xs_and_left l c g
  simp only [Bool.and_comm] at this ⊢; exact this

lemma xs_congr {α : Type} (l : List α) (g h : α → Bool) (hg : ∀ i, g i = h i) : xs l g = xs l h := by
  have : g = h := funext hg
  rw [this]

lemma xs_swap {α β : Type} (l : List α) (m : List β) (F : β → α → Bool) :
    xs l (fun j => xs m (fun i => F i j)) = xs m (fun i => xs l (fun j => F i j)) := by
  induction l with
  | nil => simp only [xs_nil]; induction m with
    | nil => rfl
    | cons b t ih => rw [xs_cons, ← ih]; rfl
  | cons a t ih =>
    rw [xs_cons, ih]
    rw [show (fun i => xs (a :: t) (fun j => F i j)) = (fun i => xor (F i a) (xs t (fun j => F i j))) from
      funext fun i => xs_cons a t _]
    rw [xs_xor]

lemma xs_symm_diag {α : Type} (l : List α) (F : α → α → Bool) (hF : ∀ i j, F i j = F j i) :
    xs l (fun j => xs l (fun i => F i j)) = xs l (fun i => F i i) := by
  induction l with
  | nil => rfl
  | cons a t ih =>
    rw [xs_cons, xs_cons, xs_cons]
    rw [show (fun j => xs (a :: t) (fun i => F i j)) = (fun j => xor (F a j) (xs t (fun i => F i j))) from
      funext fun j => xs_cons a t _]
    rw [xs_xor, ih]
    have hs : xs t (fun i => F i a) = xs t (fun j => F a j) := xs_congr t _ _ (fun i => hF i a)
    rw [hs]
    cases F a a <;> cases xs t (fun j => F a j) <;> cases xs t (fun i => F i i) <;> rfl

variable {n : Nat} (D : Fin n → Fin n → Bool)

lemma profileAt_eq (u : Fin n → Bool) (j : Fin n) : profileAt D u j = xs (List.finRange n) (fun i => u i && D i j) := rfl
lemma pairD_eq (u v : Fin n → Bool) : pairD D u v = xs (List.finRange n) (fun j => profileAt D u j && v j) := rfl

/-- the comparison is bilinear (left, with a scalar) -/
lemma pairD_comb_left (u w v : Fin n → Bool) (c : Bool) :
    pairD D (fun i => xor (u i) (c && w i)) v = xor (pairD D u v) (c && pairD D w v) := by
  have hp : ∀ j, profileAt D (fun i => xor (u i) (c && w i)) j = xor (profileAt D u j) (c && profileAt D w j) := by
    intro j
    rw [profileAt_eq, profileAt_eq, profileAt_eq, ← xs_and_left, ← xs_xor]
    apply xs_congr; intro i; cases u i <;> cases c <;> cases w i <;> cases D i j <;> rfl
  rw [pairD_eq, pairD_eq, pairD_eq, ← xs_and_left, ← xs_xor]
  apply xs_congr; intro j; rw [hp]
  cases profileAt D u j <;> cases c <;> cases profileAt D w j <;> cases v j <;> rfl

/-- the comparison is bilinear (right, with a scalar) -/
lemma pairD_comb_right (u v w : Fin n → Bool) (c : Bool) :
    pairD D u (fun j => xor (v j) (c && w j)) = xor (pairD D u v) (c && pairD D u w) := by
  rw [pairD_eq, pairD_eq, pairD_eq, ← xs_and_left, ← xs_xor]
  apply xs_congr; intro j
  cases profileAt D u j <;> cases c <;> cases v j <;> cases w j <;> rfl

lemma pairD_double (u v : Fin n → Bool) :
    pairD D u v = xs (List.finRange n) (fun j => xs (List.finRange n) (fun i => u i && D i j && v j)) := by
  rw [pairD_eq]; apply xs_congr; intro j; rw [profileAt_eq, ← xs_and_right]

/-- the comparison is symmetric when D is -/
theorem pairD_symm (hD : ∀ i j, D i j = D j i) (u v : Fin n → Bool) : pairD D u v = pairD D v u := by
  rw [pairD_double, pairD_double, xs_swap]
  apply xs_congr; intro i; apply xs_congr; intro j
  rw [hD i j]; cases u i <;> cases D j i <;> cases v j <;> rfl

/-- the comparison is silent on the diagonal when D is symmetric with silent diagonal -/
theorem pairD_self (hD : ∀ i j, D i j = D j i) (hdiag : ∀ i, D i i = false) (u : Fin n → Bool) :
    pairD D u u = false := by
  rw [pairD_double, xs_symm_diag]
  · have : ∀ i, (u i && D i i && u i) = false := fun i => by rw [hdiag]; cases u i <;> rfl
    rw [xs_congr _ _ _ this]
    induction (List.finRange n) with
    | nil => rfl
    | cons a t ih => rw [xs_cons, ih]; rfl
  · intro i j; rw [hD i j]; cases u i <;> cases D j i <;> cases u j <;> rfl

lemma turn_eq (a x : Fin n → Bool) : turnProfile D a x = fun j => xor (x j) (pairD D a x && a j) := by
  funext j; unfold turnProfile otherProfile; cases pairD D a x <;> simp

variable (hD : ∀ i j, D i j = D j i) (hdiag : ∀ i, D i i = false)
include hD hdiag

/-- the turn undoes itself -/
theorem turn_involution (a x : Fin n → Bool) : turnProfile D a (turnProfile D a x) = x := by
  rw [turn_eq D a x, turn_eq, pairD_comb_right, pairD_self D hD hdiag]
  funext j; cases x j <;> cases pairD D a x <;> cases a j <;> rfl

/-- the crossing law T_a T_q T_a = T_{T_a q}, in every size -/
theorem crossing_law (a q x : Fin n → Bool) :
    turnProfile D a (turnProfile D q (turnProfile D a x)) = turnProfile D (turnProfile D a q) x := by
  simp only [turn_eq, pairD_comb_left, pairD_comb_right, pairD_self D hD hdiag]
  rw [pairD_symm D hD q a]
  funext j
  cases x j <;> cases q j <;> cases a j <;> cases pairD D a x <;> cases pairD D a q <;> cases pairD D q x <;> rfl

/-- the turn by the target moves every enabled actor a to a + x (steps 46, 47) -/
theorem turn_by_target (a x : Fin n → Bool) (h : pairD D a x = true) :
    turnProfile D x a = otherProfile a x := by
  unfold turnProfile; rw [pairD_symm D hD x a, h]; rfl

/-- produce is B(a, x)·(a + x), and it is symmetric -/
theorem produce_symm (a x : Fin n → Bool) : produceProfile D a x = produceProfile D x a := by
  unfold produceProfile otherProfile; rw [pairD_symm D hD a x]
  funext j; cases pairD D x a <;> simp [Bool.xor_comm]
omit hD hdiag

/-! Signed words, every number of cells -/
lemma dot_eq {m : Nat} (u v : Fin m → Bool) : SignedWord.dotBits u v = xs (List.finRange m) (fun i => u i && v i) := rfl
lemma dot_xor_left {m : Nat} (u u' v : Fin m → Bool) :
    SignedWord.dotBits (fun i => xor (u i) (u' i)) v = xor (SignedWord.dotBits u v) (SignedWord.dotBits u' v) := by
  rw [dot_eq, dot_eq, dot_eq, ← xs_xor]; apply xs_congr; intro i; cases u i <;> cases u' i <;> cases v i <;> rfl
lemma dot_xor_right {m : Nat} (u v v' : Fin m → Bool) :
    SignedWord.dotBits u (fun i => xor (v i) (v' i)) = xor (SignedWord.dotBits u v) (SignedWord.dotBits u v') := by
  rw [dot_eq, dot_eq, dot_eq, ← xs_xor]; apply xs_congr; intro i; cases u i <;> cases v i <;> cases v' i <;> rfl

/-- the word product is associative, so its sign is a cocycle (step 39), every number of cells -/
theorem mul_assoc {m : Nat} (w1 w2 w3 : SignedWord m) :
    SignedWord.mul (SignedWord.mul w1 w2) w3 = SignedWord.mul w1 (SignedWord.mul w2 w3) := by
  unfold SignedWord.mul
  simp only [dot_xor_left, dot_xor_right]
  congr 1
  · funext i; cases w1.x i <;> cases w2.x i <;> cases w3.x i <;> rfl
  · funext i; cases w1.z i <;> cases w2.z i <;> cases w3.z i <;> rfl
  · apply Fin.ext
    simp only
    have h1 := w1.phase.isLt; have h2 := w2.phase.isLt; have h3 := w3.phase.isLt
    cases SignedWord.dotBits w1.z w2.x <;> cases SignedWord.dotBits w1.z w3.x <;>
      cases SignedWord.dotBits w2.z w3.x <;> simp <;> omega

/-- the finite core of the sign law: 4 × 4 phases and two dot bits, decided by the kernel -/
lemma sign_core : ∀ (a b : Fin 4) (d e : Bool),
    (decide (2 ≤ (a.val + b.val + (if d then 2 else 0)) % 4) ≠
      decide (2 ≤ (b.val + a.val + (if e then 2 else 0)) % 4)) ↔ (d ≠ e) := by decide

/-- two words' signs in opposite orders differ exactly when the words anticommute,
i.e. when their comparison ⟨z₁, x₂⟩ ⊕ ⟨z₂, x₁⟩ is 1 (steps 8 and 26), every number of cells -/
theorem sign_antisymmetry {m : Nat} (w1 w2 : SignedWord m) :
    (SignedWord.signBit (SignedWord.mul w1 w2) ≠ SignedWord.signBit (SignedWord.mul w2 w1)) ↔
      (SignedWord.dotBits w1.z w2.x ≠ SignedWord.dotBits w2.z w1.x) :=
  sign_core w1.phase w2.phase (SignedWord.dotBits w1.z w2.x) (SignedWord.dotBits w2.z w1.x)
end ObeliskBridge

#print axioms ObeliskBridge.pairD_symm
#print axioms ObeliskBridge.pairD_self
#print axioms ObeliskBridge.turn_involution
#print axioms ObeliskBridge.crossing_law
#print axioms ObeliskBridge.turn_by_target
#print axioms ObeliskBridge.produce_symm
#print axioms ObeliskBridge.mul_assoc
#print axioms ObeliskBridge.sign_antisymmetry
