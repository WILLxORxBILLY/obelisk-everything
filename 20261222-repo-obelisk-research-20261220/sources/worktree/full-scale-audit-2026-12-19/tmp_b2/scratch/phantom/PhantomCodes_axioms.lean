import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.Pi
import Mathlib.Tactic.FinCases
import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.Tactic.IntervalCases
import Mathlib.Data.Fin.VecNotation

set_option autoImplicit false
open scoped BigOperators

/-! The seven-site calculation is finite, but the CSS obstruction is not a
finite-length search: the fixed-coordinate type and both stabilizer rowspaces
are arbitrary. The local binary annihilator lemma is decided by exhaustive
kernel reduction. -/

namespace PhantomCodes

abbrev Binary := ZMod 2
abbrev CycleWord := Fin 7 → Binary
abbrev Word (ι : Type*) := ι → Binary

/-- Binary dot product, used for stabilizer commutation. -/
def dot {ι : Type*} [Fintype ι] (a b : Word ι) : Binary := ∑ i, a i * b i

/-- Even parity of the seven moving coordinates. -/
def EvenCycle (a : CycleWord) : Prop := (∑ i, a i) = 0

/-- Cyclic shift of a word on seven sites. -/
def rot (a : CycleWord) (j : Fin 7) : CycleWord := fun i => a (i + j)

private def bit (b : Bool) : Binary := if b then 1 else 0

private theorem bit_injective : Function.Injective bit := by
  intro a b h
  cases a <;> cases b <;> first | rfl | contradiction

private theorem bit_xor (a b : Bool) : bit (a ^^ b) = bit a + bit b := by
  cases a <;> cases b <;> decide

private theorem bit_and (a b : Bool) : bit (a && b) = bit a * bit b := by
  cases a <;> cases b <;> decide

private def bits (a : BitVec 7) : CycleWord := fun i => bit (a.getLsbD i.val)

private theorem bits_zero : bits 0 = 0 := by
  funext i
  simp [bits, bit]

private theorem bits_xor (a b : BitVec 7) : bits (a ^^^ b) = bits a + bits b := by
  funext i
  simp only [bits, BitVec.getLsbD_xor, bit_xor, Pi.add_apply]

private theorem bits_injective : Function.Injective bits := by
  intro a b h
  apply BitVec.eq_of_getLsbD_eq
  intro i hi
  exact bit_injective (congrFun h ⟨i, hi⟩)

private theorem bits_surjective : Function.Surjective bits := by
  let e : Fin (2 ^ 7) ≃ BitVec 7 :=
    ⟨BitVec.ofFin, BitVec.toFin, BitVec.toFin_ofFin, BitVec.ofFin_toFin⟩
  let inst : Fintype (BitVec 7) := Fintype.ofEquiv _ e
  have h := Fintype.card_congr e
  have h' : Fintype.card CycleWord = 2 ^ 7 := by
    simp [CycleWord, Fintype.card_pi, ZMod.card]
  exact ((Fintype.bijective_iff_injective_and_card _).mpr
    ⟨bits_injective, h.symm.trans (by simpa only [Fintype.card_fin] using h'.symm)⟩).2

private theorem bits_rot (a : BitVec 7) (j : Fin 7) :
    bits (a.rotateRight j.val) = rot (bits a) j := by
  funext i
  fin_cases i <;> fin_cases j <;> rw [bits, BitVec.getLsbD_rotateRight] <;> rfl

private def parity (a : BitVec 7) : Bool :=
  a.getLsbD 0 ^^ a.getLsbD 1 ^^ a.getLsbD 2 ^^ a.getLsbD 3 ^^
    a.getLsbD 4 ^^ a.getLsbD 5 ^^ a.getLsbD 6

private theorem parity_spec (a : BitVec 7) : EvenCycle (bits a) ↔ parity a = false := by
  unfold EvenCycle
  rw [Fin.sum_univ_seven]
  have H : bit (parity a) = bits a 0 + bits a 1 + bits a 2 + bits a 3 +
      bits a 4 + bits a 5 + bits a 6 := by
    simp only [parity, bit_xor, bits]
    rfl
  rw [← H]
  exact bit_injective.eq_iff (a := parity a) (b := false)

private theorem dot_bits (a b : BitVec 7) :
    dot (bits a) (bits b) = bit (parity (a &&& b)) := by
  simp only [dot, Fin.sum_univ_seven, parity, bits, bit_xor, BitVec.getLsbD_and, bit_and]
  rfl

private def cyclicOrth (a b : BitVec 7) : Prop :=
  parity (a &&& b) = false ∧
  parity (a &&& b.rotateRight 1) = false ∧
  parity (a &&& b.rotateRight 2) = false ∧
  parity (a &&& b.rotateRight 3) = false ∧
  parity (a &&& b.rotateRight 4) = false ∧
  parity (a &&& b.rotateRight 5) = false ∧
  parity (a &&& b.rotateRight 6) = false

private theorem cyclicOrth_of_dot (a b : BitVec 7)
    (h : ∀ j, dot (bits a) (rot (bits b) j) = 0) : cyclicOrth a b := by
  have H (j : Fin 7) : parity (a &&& b.rotateRight j.val) = false := by
    apply bit_injective
    rw [← dot_bits, bits_rot]
    exact h j
  have Hz : b.rotateRight 0 = b := by
    apply bits_injective
    rw [show b.rotateRight 0 = b.rotateRight (0 : Fin 7).val from rfl, bits_rot]
    funext i
    simp [rot]
  exact ⟨by simpa only [show (0 : Fin 7).val = 0 from rfl, Hz] using H 0,
    H 1, H 2, H 3, H 4, H 5, H 6⟩

/-- Finite calculation: two nonzero, even, cyclically orthogonal words force the
    even annihilator of the second word's shifts into the first word's cyclic span. -/
private def inSpan (a w : BitVec 7) : Prop :=
    w = 0 ∨ w = a ∨ w = a.rotateRight 1 ∨ w = a.rotateRight 2 ∨
    w = a ^^^ a.rotateRight 1 ∨ w = a ^^^ a.rotateRight 2 ∨
    w = a.rotateRight 1 ^^^ a.rotateRight 2 ∨
    w = a ^^^ a.rotateRight 1 ^^^ a.rotateRight 2

private instance (b : BitVec 7) : Decidable (parity b = false) := inferInstance

private instance (a b : BitVec 7) : Decidable (cyclicOrth a b) := by
  unfold cyclicOrth
  infer_instance

private instance (a w : BitVec 7) : Decidable (inSpan a w) := by
  unfold inSpan
  infer_instance

set_option maxRecDepth 4096 in
set_option maxHeartbeats 0 in
private theorem checkAll : ∀ b : Fin 128,
    BitVec.ofFin (w := 7) b ≠ 0 → parity (BitVec.ofFin (w := 7) b) = false → ∀ a : Fin 128,
    BitVec.ofFin (w := 7) a ≠ 0 → parity (BitVec.ofFin (w := 7) a) = false →
    cyclicOrth (BitVec.ofFin (w := 7) a) (BitVec.ofFin (w := 7) b) → ∀ w : Fin 128,
    parity (BitVec.ofFin (w := 7) w) = false → cyclicOrth (BitVec.ofFin (w := 7) w) (BitVec.ofFin (w := 7) b) →
    inSpan (BitVec.ofFin (w := 7) a) (BitVec.ofFin (w := 7) w) := by
  -- Test the outer hypotheses before enumerating the next word.
  decide +kernel

private theorem cyclicBits (a b w : BitVec 7) (ha : a ≠ 0) (hb : b ≠ 0)
    (ea : parity a = false) (eb : parity b = false) (ew : parity w = false)
    (hab : cyclicOrth a b) (hwb : cyclicOrth w b) : inSpan a w :=
  checkAll b.toFin hb eb a.toFin ha ea hab w.toFin ew hwb

/-- The local cyclic annihilator lemma, in the binary vector-space model. -/
theorem cyclic_annihilator (U : Submodule Binary CycleWord) (u v w : CycleWord)
    (hu : u ≠ 0) (hv : v ≠ 0) (eu : EvenCycle u) (ev : EvenCycle v) (ew : EvenCycle w)
    (hU : ∀ j, rot u j ∈ U)
    (huv : ∀ j, dot u (rot v j) = 0) (hwv : ∀ j, dot w (rot v j) = 0) : w ∈ U := by
  obtain ⟨a, rfl⟩ := bits_surjective u
  obtain ⟨b, rfl⟩ := bits_surjective v
  obtain ⟨c, rfl⟩ := bits_surjective w
  have ha : a ≠ 0 := fun h => hu (h ▸ bits_zero)
  have hb : b ≠ 0 := fun h => hv (h ▸ bits_zero)
  have rzero : rot (bits a) 0 = bits a := by
    funext i
    simp [rot]
  have h0 : bits a ∈ U := rzero ▸ hU 0
  have h1 : bits (a.rotateRight 1) ∈ U := (bits_rot a 1).symm ▸ hU 1
  have h2 : bits (a.rotateRight 2) ∈ U := (bits_rot a 2).symm ▸ hU 2
  rcases cyclicBits a b c ha hb ((parity_spec _).mp eu) ((parity_spec _).mp ev)
      ((parity_spec _).mp ew) (cyclicOrth_of_dot _ _ huv) (cyclicOrth_of_dot _ _ hwv)
    with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · rw [bits_zero]; exact U.zero_mem
  · exact h0
  · exact h1
  · exact h2
  · rw [bits_xor]; exact U.add_mem h0 h1
  · rw [bits_xor]; exact U.add_mem h0 h2
  · rw [bits_xor]; exact U.add_mem h1 h2
  · rw [bits_xor, bits_xor]; exact U.add_mem (U.add_mem h0 h1) h2

section Coordinates

variable {ι : Type*} [Fintype ι]

/-- The binary normalizer with respect to a rowspace: words orthogonal to every row. -/
def OrthogonalTo (S : Submodule Binary (Word ι)) (a : Word ι) : Prop :=
  ∀ z ∈ S, dot a z = 0

/-- A word whose support is contained in at most two sites, with repetitions allowed. -/
def AtMostTwo (a : Word ι) : Prop :=
  ∃ i j, ∀ k, k ≠ i → k ≠ j → a k = 0

/-- The two binary distance conditions for a CSS code of distance at least three. -/
structure DistanceThree (X Z : Submodule Binary (Word ι)) : Prop where
  x : ∀ a, AtMostTwo a → OrthogonalTo Z a → a ∈ X
  z : ∀ a, AtMostTwo a → OrthogonalTo X a → a ∈ Z

private theorem dot_comm (a b : Word ι) : dot a b = dot b a := by
  unfold dot
  congr 1
  funext i
  exact mul_comm _ _

private theorem dot_sub_left (a b c : Word ι) : dot (a - b) c = dot a c - dot b c := by
  simp only [dot, Pi.sub_apply, sub_mul, Finset.sum_sub_distrib]

end Coordinates

section Split

variable {α : Type*}

/-- Extend a moving word by zero on the fixed sites. -/
def extend : CycleWord →ₗ[Binary] Word (Fin 7 ⊕ α) where
  toFun u := Sum.elim u (fun _ => 0)
  map_add' a b := by funext i; cases i <;> simp
  map_smul' c a := by funext i; cases i <;> simp

/-- Restriction to the moving sites. -/
def moving (a : Word (Fin 7 ⊕ α)) : CycleWord := fun i => a (Sum.inl i)

/-- The permutation rotating the seven sites and fixing all other sites. -/
def cyclePerm (α : Type*) (j : Fin 7) : Equiv.Perm (Fin 7 ⊕ α) :=
  (Equiv.addRight j).sumCongr (Equiv.refl α)

/-- Pullback of a word along the indicated rotation. -/
def shift (a : Word (Fin 7 ⊕ α)) (j : Fin 7) : Word (Fin 7 ⊕ α) := a ∘ cyclePerm α j

@[simp] private theorem extend_left (a : CycleWord) (i : Fin 7) :
    (extend (α := α) a) (Sum.inl i) = a i := rfl

@[simp] private theorem extend_right (a : CycleWord) (i : α) :
    (extend a) (Sum.inr i) = 0 := rfl

@[simp] private theorem shift_left (a : Word (Fin 7 ⊕ α)) (j i : Fin 7) :
    shift a j (Sum.inl i) = a (Sum.inl (i + j)) := rfl

@[simp] private theorem shift_right (a : Word (Fin 7 ⊕ α)) (j : Fin 7) (i : α) :
    shift a j (Sum.inr i) = a (Sum.inr i) := rfl

private theorem extend_rot (u : CycleWord) (j : Fin 7) :
    extend (α := α) (rot u j) = shift (extend u) j := by
  funext i
  cases i <;> rfl

private theorem shift_zero (a : Word (Fin 7 ⊕ α)) : shift a 0 = a := by
  funext i
  cases i <;> simp

private theorem shift_add (a : Word (Fin 7 ⊕ α)) (j k : Fin 7) :
    shift a (j + k) = shift (shift a k) j := by
  funext i
  cases i <;> simp [add_assoc]

private theorem shift_mem (S : Submodule Binary (Word (Fin 7 ⊕ α)))
    (h : ∀ a ∈ S, shift a 1 ∈ S) {a : Word (Fin 7 ⊕ α)} (ha : a ∈ S)
    (j : Fin 7) : shift a j ∈ S := by
  have step (k : Fin 7) (hk : shift a k ∈ S) : shift a (1 + k) ∈ S := by
    rw [shift_add]
    exact h _ hk
  have h1 := h _ ha
  have h2 : shift a 2 ∈ S := step 1 h1
  have h3 : shift a 3 ∈ S := step 2 h2
  have h4 : shift a 4 ∈ S := step 3 h3
  have h5 : shift a 5 ∈ S := step 4 h4
  have h6 : shift a 6 ∈ S := step 5 h5
  fin_cases j
  · change shift a 0 ∈ S
    rwa [shift_zero]
  · exact h1
  · exact h2
  · exact h3
  · exact h4
  · exact h5
  · exact h6

private def delta (i : Fin 7) : CycleWord := fun j => if j = i then 1 else 0
private def pair (i j : Fin 7) : CycleWord := delta i - delta j

private theorem sum_delta (i : Fin 7) : ∑ j, delta i j = 1 := by
  simp [delta]

private theorem even_pair (i j : Fin 7) : EvenCycle (pair i j) := by
  simp only [EvenCycle, pair, Pi.sub_apply, Finset.sum_sub_distrib, sum_delta, sub_self]

private theorem pair_small (i j : Fin 7) : AtMostTwo (extend (α := α) (pair i j)) := by
  refine ⟨Sum.inl i, Sum.inl j, ?_⟩
  intro k hi hj
  cases k with
  | inl k =>
    simp [pair, delta, show k ≠ i from fun h => hi (congrArg Sum.inl h),
      show k ≠ j from fun h => hj (congrArg Sum.inl h)]
  | inr k => rfl

variable [Fintype α]

private theorem dot_extend (a : Word (Fin 7 ⊕ α)) (u : CycleWord) :
    dot a (extend u) = dot (moving a) u := by
  simp [dot, Fintype.sum_sum_type, moving]

private theorem dot_pair (a : Word (Fin 7 ⊕ α)) (i j : Fin 7) :
    dot a (extend (pair i j)) = moving a i - moving a j := by
  rw [dot_extend]
  simp [dot, pair, delta, mul_sub, Finset.sum_sub_distrib, mul_ite]

omit [Fintype α] in
private theorem difference (a : Word (Fin 7 ⊕ α)) (j : Fin 7) :
    shift a j - a = extend (rot (moving a) j - moving a) := by
  funext k
  cases k <;> simp [rot, moving]

private theorem even_difference (a : CycleWord) (j : Fin 7) : EvenCycle (rot a j - a) := by
  simp only [EvenCycle, Pi.sub_apply, Finset.sum_sub_distrib, sub_eq_zero, rot]
  exact Equiv.sum_comp (Equiv.addRight j) a

private def movingEven (S : Submodule Binary (Word (Fin 7 ⊕ α))) : Prop :=
  ∃ u : CycleWord, u ≠ 0 ∧ EvenCycle u ∧ extend u ∈ S

omit [Fintype α] in
private theorem constant_of_no_movingEven (S : Submodule Binary (Word (Fin 7 ⊕ α)))
    (h : ∀ a ∈ S, shift a 1 ∈ S) (hS : ¬ movingEven S)
    (a : Word (Fin 7 ⊕ α)) (ha : a ∈ S) (i j : Fin 7) : moving a i = moving a j := by
  let k := j - i
  have H : extend (rot (moving a) k - moving a) ∈ S := by
    rw [← difference]
    exact S.sub_mem (shift_mem S h ha k) ha
  have hz : rot (moving a) k - moving a = 0 := by
    by_contra hn
    exact hS ⟨_, hn, even_difference _ _, H⟩
  have he := congrFun (sub_eq_zero.mp hz) i
  simpa only [rot, k, add_sub_cancel] using he.symm

private theorem pair_of_no_movingEven (S T : Submodule Binary (Word (Fin 7 ⊕ α)))
    (h : ∀ a ∈ S, shift a 1 ∈ S) (hS : ¬ movingEven S)
    (hT : ∀ a, AtMostTwo a → OrthogonalTo S a → a ∈ T) (i j : Fin 7) :
    extend (pair i j) ∈ T := by
  apply hT _ (pair_small i j)
  intro a ha
  rw [dot_comm, dot_pair, sub_eq_zero]
  exact constant_of_no_movingEven S h hS a ha i j

private theorem even_eq_sum_pairs (a : CycleWord) (ha : EvenCycle a) :
    a = ∑ i, a i • pair i 0 := by
  funext j
  have hz : (∑ i, a i) = 0 := ha
  simp [Finset.sum_apply, pair, smul_eq_mul, mul_sub, Finset.sum_sub_distrib,
    hz, delta, mul_ite]

omit [Fintype α] in
private theorem extend_even_mem (S : Submodule Binary (Word (Fin 7 ⊕ α)))
    (hS : ∀ i j, extend (pair i j) ∈ S) (a : CycleWord) (ha : EvenCycle a) : extend a ∈ S := by
  rw [even_eq_sum_pairs a ha, map_sum]
  apply S.sum_mem
  intro i _
  rw [map_smul]
  exact S.smul_mem (a i) (hS i 0)

private theorem shifted_orthogonal (S : Submodule Binary (Word (Fin 7 ⊕ α)))
    (hS : ∀ a ∈ S, shift a 1 ∈ S) (a : Word (Fin 7 ⊕ α)) (ha : OrthogonalTo S a)
    (j : Fin 7) : OrthogonalTo S (shift a j) := by
  intro z hz
  have H := Equiv.sum_comp (cyclePerm α j) (fun i => a i * shift z (-j) i)
  have he (i : Fin 7 ⊕ α) : shift z (-j) (cyclePerm α j i) = z i := by
    cases i with
    | inl k => change z (Sum.inl (k + j + -j)) = _; simp
    | inr k => rfl
  have h0 := ha _ (shift_mem S hS hz (-j))
  change (∑ i, a i * shift z (-j) i) = 0 at h0
  change (∑ i, a (cyclePerm α j i) * z i) = 0
  simpa only [he, h0] using H

/-- A single seven-cycle preserving both CSS rowspaces of distance at least three
    acts trivially on logical X words. Coordinates are split into the seven moving
    sites and an arbitrary finite type of fixed sites. -/
theorem single_cycle_trivial_X (X Z : Submodule Binary (Word (Fin 7 ⊕ α)))
    (commute : ∀ x ∈ X, OrthogonalTo Z x) (distance : DistanceThree X Z)
    (hX : ∀ a ∈ X, shift a 1 ∈ X) (hZ : ∀ a ∈ Z, shift a 1 ∈ Z)
    (a : Word (Fin 7 ⊕ α)) (ha : OrthogonalTo Z a) (j : Fin 7) : shift a j - a ∈ X := by
  let w := rot (moving a) j - moving a
  have ew : EvenCycle w := even_difference _ _
  have hw : shift a j - a = extend w := difference _ _
  rw [hw]
  by_cases hZE : movingEven Z
  · by_cases hXE : movingEven X
    · obtain ⟨u, hu, eu, hU⟩ := hXE
      obtain ⟨v, hv, ev, hV⟩ := hZE
      let U := X.comap (extend (α := α))
      have hV' (k : Fin 7) : extend (rot v k) ∈ Z := by
        rw [extend_rot]; exact shift_mem Z hZ hV k
      have hU' (k : Fin 7) : rot u k ∈ U := by
        change extend (rot u k) ∈ X
        rw [extend_rot]; exact shift_mem X hX hU k
      have hdot (y t : CycleWord) : dot (extend (α := α) y) (extend t) = dot y t :=
        dot_extend _ _
      change w ∈ U
      apply cyclic_annihilator U u v w hu hv eu ev ew hU'
      · intro k
        rw [← hdot]; exact commute _ hU _ (hV' k)
      · intro k
        rw [← hdot, ← hw, dot_sub_left, shifted_orthogonal Z hZ a ha j _ (hV' k),
          ha _ (hV' k), sub_self]
    · have pairZ (i k : Fin 7) : extend (pair i k) ∈ Z :=
        pair_of_no_movingEven X Z hX hXE distance.z i k
      have hconst (i k : Fin 7) : moving a i = moving a k := by
        apply sub_eq_zero.mp
        rw [← dot_pair]
        exact ha _ (pairZ i k)
      have hzero : w = 0 := by
        funext i
        exact sub_eq_zero.mpr (hconst (i + j) i)
      rw [hzero, map_zero]
      exact X.zero_mem
  · exact extend_even_mem X (pair_of_no_movingEven Z X hZ hZE distance.x) w ew

/-- The same conclusion for logical Z words. -/
theorem single_cycle_trivial_Z (X Z : Submodule Binary (Word (Fin 7 ⊕ α)))
    (commute : ∀ x ∈ X, OrthogonalTo Z x) (distance : DistanceThree X Z)
    (hX : ∀ a ∈ X, shift a 1 ∈ X) (hZ : ∀ a ∈ Z, shift a 1 ∈ Z)
    (a : Word (Fin 7 ⊕ α)) (ha : OrthogonalTo X a) (j : Fin 7) : shift a j - a ∈ Z := by
  apply single_cycle_trivial_X Z X ?_ ⟨distance.z, distance.x⟩ hZ hX a ha j
  intro z hz x hx
  rw [dot_comm]
  exact commute x hx z hz

end Split

section Relabel

variable {ι α : Type*} [Fintype ι] [Fintype α]

/-- A permutation is a single seven-cycle when, after relabeling, it is one
    cyclic rotation on seven sites and fixes every other site. -/
def SingleSeven (s : Equiv.Perm ι) (e : Fin 7 ⊕ α ≃ ι) : Prop :=
  ∀ i, s (e i) = e (cyclePerm α 1 i)

/-- Coordinate-independent form: a physical single seven-cycle induces the
    identity on the logical X quotient. The conclusion expresses equality of
    the two logical cosets by membership of their difference in the rowspace. -/
theorem single_seven_logical_X (X Z : Submodule Binary (Word ι))
    (commute : ∀ x ∈ X, OrthogonalTo Z x) (distance : DistanceThree X Z)
    (s : Equiv.Perm ι) (e : Fin 7 ⊕ α ≃ ι) (hs : SingleSeven s e)
    (hX : ∀ x ∈ X, x ∘ s ∈ X) (hZ : ∀ z ∈ Z, z ∘ s ∈ Z)
    (a : Word ι) (ha : OrthogonalTo Z a) : a ∘ s - a ∈ X := by
  let L := LinearEquiv.funCongrLeft Binary Binary e
  have apply_L (b : Word ι) (i : Fin 7 ⊕ α) : L b i = b (e i) := rfl
  let X' := X.comap L.symm.toLinearMap
  let Z' := Z.comap L.symm.toLinearMap
  have orbit (b : Word ι) : L (b ∘ s) = shift (L b) 1 := by
    funext i
    exact congrArg b (hs i)
  have memX (b : Word ι) : L b ∈ X' ↔ b ∈ X := by
    change L.symm (L b) ∈ X ↔ b ∈ X
    rw [L.symm_apply_apply]
  have memZ (b : Word ι) : L b ∈ Z' ↔ b ∈ Z := by
    change L.symm (L b) ∈ Z ↔ b ∈ Z
    rw [L.symm_apply_apply]
  have hdot (b c : Word ι) : dot (L b) (L c) = dot b c :=
    Equiv.sum_comp e (fun i => b i * c i)
  have aux {S : Submodule Binary (Word ι)} {T : Submodule Binary (Word (Fin 7 ⊕ α))}
      (mem : ∀ b, L b ∈ T ↔ b ∈ S) (b : Word ι) :
      OrthogonalTo T (L b) ↔ OrthogonalTo S b := by
    constructor
    · intro H c hc
      rw [← hdot]; exact H _ ((mem _).mpr hc)
    · intro H c hc
      obtain ⟨d, rfl⟩ := L.surjective c
      rw [hdot]; exact H _ ((mem _).mp hc)
  have small (b : Word ι) (hb : AtMostTwo (L b)) : AtMostTwo b := by
    obtain ⟨i, j, H⟩ := hb
    refine ⟨e i, e j, ?_⟩
    intro k hi hj
    obtain ⟨l, rfl⟩ := e.surjective k
    exact H l (fun h => hi (congrArg e h)) (fun h => hj (congrArg e h))
  have hd : DistanceThree X' Z' := by
    constructor
    · intro b hb hc
      obtain ⟨c, rfl⟩ := L.surjective b
      exact (memX _).mpr (distance.x _ (small _ hb) ((aux memZ _).mp hc))
    · intro b hb hc
      obtain ⟨c, rfl⟩ := L.surjective b
      exact (memZ _).mpr (distance.z _ (small _ hb) ((aux memX _).mp hc))
  apply (memX _).mp
  rw [map_sub, orbit]
  apply single_cycle_trivial_X X' Z' ?_ hd ?_ ?_ _ ((aux memZ _).mpr ha) 1
  · intro b hb
    obtain ⟨c, rfl⟩ := L.surjective b
    exact (aux memZ _).mpr (commute _ ((memX _).mp hb))
  · intro b hb
    obtain ⟨c, rfl⟩ := L.surjective b
    rw [← orbit]; exact (memX _).mpr (hX _ ((memX _).mp hb))
  · intro b hb
    obtain ⟨c, rfl⟩ := L.surjective b
    rw [← orbit]; exact (memZ _).mpr (hZ _ ((memZ _).mp hb))

end Relabel

section Length

variable {ι : Type*} [Fintype ι]

private theorem split_of_order_seven [DecidableEq ι] (s : Equiv.Perm ι)
    (hord : orderOf s = 7) (hn : Fintype.card ι < 14) :
    ∃ e : Fin 7 ⊕ {i : ι // i ∉ s.support} ≃ ι, SingleSeven s e := by
  classical
  have hp : (orderOf s).Prime := hord ▸ Nat.prime_seven
  have hs : s.IsCycle := Equiv.Perm.isCycle_of_prime_order hp (by
    rw [hord]; exact lt_of_le_of_lt s.support.card_le_univ hn)
  have hcard : s.support.card = 7 := hs.orderOf.symm.trans hord
  obtain ⟨a, ha⟩ := Finset.card_pos.mp (hcard ▸ (by decide : 0 < 7))
  have hc : s.IsCycleOn (s.support : Set ι) := by
    simpa only [Equiv.Perm.coe_support_eq_set_support] using hs.isCycleOn
  let f : Fin 7 → {i : ι // i ∈ s.support} := fun i =>
    ⟨(s ^ i.val) a, hc.1.mapsTo.perm_pow _ ha⟩
  have hbij : Function.Bijective f := by
    constructor
    · intro i j hij
      apply Fin.ext
      apply hc.injOn_pow_apply ha (show i.val < s.support.card by simpa only [hcard] using i.isLt)
        (show j.val < s.support.card by simpa only [hcard] using j.isLt)
      exact congrArg Subtype.val hij
    · intro b
      obtain ⟨n, hn', he⟩ := hc.exists_pow_eq ha b.property
      exact ⟨⟨n, hcard ▸ hn'⟩, Subtype.ext he⟩
  let ef := Equiv.ofBijective f hbij
  let e := (ef.sumCongr (Equiv.refl {i : ι // i ∉ s.support})).trans
    (Equiv.sumCompl (fun i => i ∈ s.support))
  refine ⟨e, ?_⟩
  intro i
  cases i with
  | inr i =>
    change s i.val = i.val
    simpa only [Equiv.Perm.mem_support, not_not] using i.property
  | inl i =>
    change s ((s ^ i.val) a) = (s ^ (i + 1 : Fin 7).val) a
    have he : s ((s ^ i.val) a) = (s ^ (i.val + 1)) a := by
      rw [pow_succ']; rfl
    rw [he]
    apply (hc.pow_apply_eq_pow_apply ha).mpr
    rw [hcard, Nat.ModEq, Fin.val_add, Nat.mod_mod]
    rfl

/-- Each possible cycle length below fourteen divides 360360; that exponent
    contains exactly one factor of seven. -/
private theorem short_perm_power (s : Equiv.Perm ι) (hn : Fintype.card ι < 14) :
    s ^ (51480 * 7 : ℕ) = 1 := by
  classical
  apply orderOf_dvd_iff_pow_eq_one.mp
  rw [← Equiv.Perm.lcm_cycleType, Multiset.lcm_dvd]
  intro m hm
  have hpos : 1 < m := Equiv.Perm.one_lt_of_mem_cycleType hm
  have hlt : m < 14 := calc
    m ≤ m + (s.cycleType.erase m).sum := Nat.le_add_right _ _
    _ = s.cycleType.sum := by rw [← Multiset.sum_cons, Multiset.cons_erase hm]
    _ = s.support.card := s.sum_cycleType
    _ ≤ Fintype.card ι := s.support.card_le_univ
    _ < 14 := hn
  interval_cases m <;> decide

omit [Fintype ι] in
private theorem preserve_pow (S : Submodule Binary (Word ι)) (s : Equiv.Perm ι)
    (h : ∀ a ∈ S, a ∘ s ∈ S) (m : ℕ) : ∀ a ∈ S, a ∘ (s ^ m) ∈ S := by
  induction m with
  | zero =>
    intro a ha
    simpa only [pow_zero, Equiv.Perm.coe_one, Function.comp_id] using ha
  | succ m hm =>
    intro a ha
    rw [pow_succ]
    exact h _ (hm a ha)

/-- A distance-three CSS code with a physical permutation whose induced logical
    X action has order seven has at least fourteen coordinates. `logicalOrder`
    states the needed half of exact order: any identity power is divisible by 7. -/
theorem length_ge_fourteen (X Z : Submodule Binary (Word ι))
    (commute : ∀ x ∈ X, OrthogonalTo Z x) (distance : DistanceThree X Z)
    (s : Equiv.Perm ι) (hX : ∀ a ∈ X, a ∘ s ∈ X) (hZ : ∀ a ∈ Z, a ∘ s ∈ Z)
    (logicalOrder : ∀ m : ℕ, (∀ a, OrthogonalTo Z a → a ∘ (s ^ m) - a ∈ X) → 7 ∣ m) :
    14 ≤ Fintype.card ι := by
  classical
  by_contra! hn
  let t := s ^ (51480 : ℕ)
  have ht : t ^ 7 = 1 := by
    rw [show t ^ 7 = s ^ (51480 * 7 : ℕ) from (pow_mul s 51480 7).symm]
    exact short_perm_power s hn
  have htne : t ≠ 1 := by
    intro he
    have hd := logicalOrder 51480 (by
      intro a _
      change a ∘ t - a ∈ X
      rw [he, Equiv.Perm.coe_one, Function.comp_id, sub_self]
      exact X.zero_mem)
    exact (by decide : ¬ 7 ∣ 51480) hd
  let inst : Fact (Nat.Prime 7) := ⟨Nat.prime_seven⟩
  obtain ⟨e, he⟩ := split_of_order_seven t (orderOf_eq_prime ht htne) hn
  have hd := logicalOrder 51480 (fun a ha => single_seven_logical_X X Z commute distance t e he
    (preserve_pow X s hX 51480) (preserve_pow Z s hZ 51480) a ha)
  exact (by decide : ¬ 7 ∣ 51480) hd

private theorem perm_orthogonal (S : Submodule Binary (Word ι))
    (s : Equiv.Perm ι) (hS : ∀ a ∈ S, a ∘ s ∈ S)
    (a : Word ι) (ha : OrthogonalTo S a) : OrthogonalTo S (a ∘ s) := by
  intro z hz
  have hpos : 0 < orderOf s := orderOf_pos s
  have hh : s ^ (orderOf s - 1) * s = 1 := by
    rw [← pow_succ, Nat.sub_add_cancel hpos]
    exact pow_orderOf_eq_one s
  have hi : s ^ (orderOf s - 1) = s⁻¹ := eq_inv_of_mul_eq_one_left hh
  have hz' : z ∘ (s⁻¹ : Equiv.Perm ι) ∈ S := by
    rw [← hi]
    exact preserve_pow S s hS _ z hz
  have hzero := ha _ hz'
  have he := Equiv.sum_comp s (fun i => a i * z (s.symm i))
  change (∑ i, a i * z (s.symm i)) = 0 at hzero
  change (∑ i, a (s i) * z i) = 0
  simpa only [Equiv.symm_apply_apply, hzero] using he

/-- An order-seven logical linear automorphism suffices if it has a physical
    lift. `decode` represents the logical X quotient: it kills stabilizers and
    is onto when restricted to words in the normalizer. -/
theorem length_ge_fourteen_of_lift {V : Type*} [AddCommGroup V] [Module Binary V]
    (X Z : Submodule Binary (Word ι)) (commute : ∀ x ∈ X, OrthogonalTo Z x)
    (distance : DistanceThree X Z) (decode : Word ι →ₗ[Binary] V)
    (kills : ∀ x ∈ X, decode x = 0)
    (onto : ∀ v, ∃ a, OrthogonalTo Z a ∧ decode a = v)
    (g : V ≃ₗ[Binary] V) (hg : orderOf g = 7)
    (s : Equiv.Perm ι) (hX : ∀ a ∈ X, a ∘ s ∈ X) (hZ : ∀ a ∈ Z, a ∘ s ∈ Z)
    (lift : ∀ a, OrthogonalTo Z a → decode (a ∘ s) = g (decode a)) :
    14 ≤ Fintype.card ι := by
  apply length_ge_fourteen X Z commute distance s hX hZ
  intro m hm
  have action (n : ℕ) (a : Word ι) (ha : OrthogonalTo Z a) :
      decode (a ∘ (s ^ n : Equiv.Perm ι)) = (g ^ n) (decode a) := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [pow_succ, pow_succ']
      have hn := perm_orthogonal Z (s ^ n) (preserve_pow Z s hZ n) a ha
      change decode ((a ∘ (s ^ n : Equiv.Perm ι)) ∘ s) = g ((g ^ n) (decode a))
      rw [lift _ hn, ih]
  have hp : g ^ m = 1 := by
    apply LinearEquiv.ext
    intro v
    obtain ⟨a, ha, rfl⟩ := onto v
    have he := kills _ (hm a ha)
    rw [map_sub, action m a ha, sub_eq_zero] at he
    exact he
  rw [← hg]
  exact orderOf_dvd_of_pow_eq_one hp

end Length

def threeRotation : Word (Fin 3) ≃ₗ[Binary] Word (Fin 3) where
  toFun a := ![a 2, a 0 + a 2, a 1]
  invFun a := ![a 1 - a 0, a 2, a 0]
  left_inv a := by funext i; fin_cases i <;> simp
  right_inv a := by funext i; fin_cases i <;> simp
  map_add' a b := by funext i; fin_cases i <;> simp [add_add_add_comm]
  map_smul' c a := by funext i; fin_cases i <;> simp [mul_add, smul_eq_mul]

private theorem threeRotation7 : threeRotation ^ (7 : ℕ) = 1 := by
  ext a i
  have h : ∀ a : Word (Fin 3), ∀ i, ((threeRotation ^ (7 : ℕ)) a) i = a i := by decide +kernel
  exact h a i

private theorem threeRotationNotOne : threeRotation ≠ 1 := by
  intro h
  have e := congrArg (fun (f : Word (Fin 3) ≃ₗ[Binary] Word (Fin 3)) => f ![0, 1, 0] 2) h
  exact (by decide : (1 : Binary) ≠ 0) e

theorem gl_three_has_order_seven : orderOf threeRotation = 7 := by
  let inst : Fact (Nat.Prime 7) := ⟨Nat.prime_seven⟩
  exact orderOf_eq_prime threeRotation7 threeRotationNotOne

theorem gl_has_order_seven (k : ℕ) (hk : 3 ≤ k) :
    ∃ g : Word (Fin k) ≃ₗ[Binary] Word (Fin k), orderOf g = 7 := by
  let e : Fin 3 ⊕ Fin (k - 3) ≃ Fin k :=
    finSumFinEquiv.trans (finCongr (Nat.add_sub_of_le hk))
  let F := (LinearEquiv.funCongrLeft Binary Binary e).trans
    (LinearEquiv.sumArrowLequivProdArrow (Fin 3) (Fin (k - 3)) Binary Binary)
  let lift (h : Word (Fin 3) ≃ₗ[Binary] Word (Fin 3)) := F.trans
    ((h.prodCongr (LinearEquiv.refl Binary (Word (Fin (k - 3))))).trans F.symm)
  let ρ : (Word (Fin 3) ≃ₗ[Binary] Word (Fin 3)) →* (Word (Fin k) ≃ₗ[Binary] Word (Fin k)) :=
    { toFun := lift
      map_one' := by
        apply LinearEquiv.ext
        intro a
        change F.symm ((1 : Word (Fin 3) ≃ₗ[Binary] Word (Fin 3)) (F a).1, (F a).2) = a
        exact F.symm_apply_apply a
      map_mul' := by
        intro g h
        apply LinearEquiv.ext
        intro a
        change F.symm (g (h (F a).1), (F a).2) =
          F.symm (g (F (F.symm (h (F a).1, (F a).2))).1,
            (F (F.symm (h (F a).1, (F a).2))).2)
        rw [F.apply_symm_apply] }
  have inj : Function.Injective ρ := by
    intro g h H
    apply LinearEquiv.ext
    intro a
    have ha := congrArg (fun (l : Word (Fin k) ≃ₗ[Binary] Word (Fin k)) =>
      F (l (F.symm (a, 0)))) H
    change F (F.symm (g (F (F.symm (a, 0))).1, (F (F.symm (a, 0))).2)) =
      F (F.symm (h (F (F.symm (a, 0))).1, (F (F.symm (a, 0))).2)) at ha
    simp only [F.apply_symm_apply] at ha
    exact congrArg Prod.fst ha
  exact ⟨ρ threeRotation, (orderOf_injective ρ inj _).trans gl_three_has_order_seven⟩

/-- If all logical X linear automorphisms of a distance-three binary CSS code
    with at least three logical qubits have coordinate-permutation lifts,
    then the code has at least fourteen physical coordinates. -/
theorem universal_css_length {ι : Type*} [Fintype ι] (k : ℕ) (hk : 3 ≤ k)
    (X Z : Submodule Binary (Word ι)) (commute : ∀ x ∈ X, OrthogonalTo Z x)
    (distance : DistanceThree X Z) (decode : Word ι →ₗ[Binary] Word (Fin k))
    (kills : ∀ x ∈ X, decode x = 0)
    (onto : ∀ v, ∃ a, OrthogonalTo Z a ∧ decode a = v)
    (lifts : ∀ g : Word (Fin k) ≃ₗ[Binary] Word (Fin k), ∃ s : Equiv.Perm ι,
      (∀ a ∈ X, a ∘ s ∈ X) ∧ (∀ a ∈ Z, a ∘ s ∈ Z) ∧
      (∀ a, OrthogonalTo Z a → decode (a ∘ s) = g (decode a))) :
    14 ≤ Fintype.card ι := by
  obtain ⟨g, hg⟩ := gl_has_order_seven k hk
  obtain ⟨s, hX, hZ, h⟩ := lifts g
  exact length_ge_fourteen_of_lift X Z commute distance decode kills onto g hg s hX hZ h

end PhantomCodes

#print axioms PhantomCodes.cyclic_annihilator
#print axioms PhantomCodes.single_cycle_trivial_X
#print axioms PhantomCodes.single_cycle_trivial_Z
#print axioms PhantomCodes.single_seven_logical_X
#print axioms PhantomCodes.length_ge_fourteen
#print axioms PhantomCodes.length_ge_fourteen_of_lift
#print axioms PhantomCodes.gl_has_order_seven
#print axioms PhantomCodes.universal_css_length


#print axioms PhantomCodes.cyclic_annihilator
#print axioms PhantomCodes.single_cycle_trivial_X
#print axioms PhantomCodes.single_cycle_trivial_Z
#print axioms PhantomCodes.single_seven_logical_X
#print axioms PhantomCodes.length_ge_fourteen
#print axioms PhantomCodes.length_ge_fourteen_of_lift
#print axioms PhantomCodes.gl_three_has_order_seven
#print axioms PhantomCodes.gl_has_order_seven
#print axioms PhantomCodes.universal_css_length
