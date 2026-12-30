import Mathlib.Logic.Relation
import Mathlib.Data.Real.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic
/-! # Equal odds, with turns by made kinds only

Agent-written, Dec 30, 2026 (Maldacena session). Lean 4.15.0, Mathlib. For step 146, which is the Pusey session's: if chance picks what is compared next,
and the odds of one comparison against another depend on those comparisons only, read meanings and name nothing, then all odds are even. Billy, Dec 30,
asked "If chance picks what's compared next, should only the two things themselves affect the odds?": "Yes, only those two".
checks/HowReadily.lean shows it when a turn by ANY meaning changes no odds. Here only turns by kinds that are there are asked to change none. That is enough
where all kinds hang together, as steps 132, 140 and 144 ask. K is any set of kinds, finite or not. The odds are between ordered pairs of others in K.
That no record stands in them is Billy's answer; that they are about meanings is decision 4; `even` is decision 3, no names; `chain`: odds multiply.
1. `one_class`: if K is shut and hangs together, turns by kinds of K carry any ordered pair of others in K to any other one.
2. `no_favourite`: so all odds are 1.
3. `each_alike`: so if k comparisons are ready and their chances add up to 1, each has the chance 1/k. -/
namespace EqualOdds
variable {M : Type*} [AddCommGroup M]
/-- a comparison: symmetric, silent to itself, additive, and twice a meaning is nothing -/
structure Frame (M : Type*) [AddCommGroup M] where
  B : M → M → ZMod 2
  add : ∀ a m n, B a (m + n) = B a m + B a n
  self : ∀ a, B a a = 0
  symm : ∀ a b, B a b = B b a
  two : ∀ m : M, m + m = 0
variable (F : Frame M)
/-- the turn by a: what is other to a gets a added -/
def turn (a m : M) : M := if F.B a m = 1 then m + a else m
variable {F}
theorem bit : ∀ a : ZMod 2, a = 0 ∨ a = 1 := by decide
theorem B_add' (F : Frame M) (a b m : M) : F.B (a + b) m = F.B a m + F.B b m := by rw [F.symm, F.add, F.symm m a, F.symm m b]
theorem turn_one {a m : M} (h : F.B a m = 1) : turn F a m = m + a := if_pos h
theorem turn_zero {a m : M} (h : F.B a m = 0) : turn F a m = m := if_neg (by rw [h]; decide)
theorem turn_turn (a m : M) : turn F a (turn F a m) = m := by
  rcases bit (F.B a m) with h | h
  · rw [turn_zero h, turn_zero h]
  · rw [turn_one h, turn_one (by rw [F.add, h, F.self, add_zero]), add_assoc, F.two, add_zero]
theorem turn_B (a m n : M) : F.B (turn F a m) (turn F a n) = F.B m n := by
  rcases bit (F.B a m) with h | h <;> rcases bit (F.B a n) with k | k
  · rw [turn_zero h, turn_zero k]
  · rw [turn_zero h, turn_one k, F.add, F.symm m a, h, add_zero]
  · rw [turn_one h, turn_zero k, B_add' F, k, add_zero]
  · rw [turn_one h, turn_one k, B_add' F, F.add, F.add, F.self, k, F.symm m a, h, add_zero, add_assoc]
    have : (1 : ZMod 2) + 1 = 0 := by decide
    rw [this, add_zero]
/-- K is shut: what two others in K make is in K -/
def Shut (F : Frame M) (K : Set M) : Prop := ∀ a ∈ K, ∀ b ∈ K, F.B a b = 1 → a + b ∈ K
/-- K hangs together -/
def Joined (F : Frame M) (K : Set M) : Prop := ∀ a ∈ K, ∀ b ∈ K, Relation.ReflTransGen (fun a b => a ∈ K ∧ b ∈ K ∧ F.B a b = 1) a b
theorem turn_in {K : Set M} (sh : Shut F K) {a m : M} (ha : a ∈ K) (hm : m ∈ K) : turn F a m ∈ K := by
  rcases bit (F.B a m) with h | h
  · rw [turn_zero h]; exact hm
  · rw [turn_one h]; exact sh m hm a ha (by rw [F.symm]; exact h)
theorem move {m m' : M} (h : F.B m m' = 1) : turn F (m + m') m = m' := by
  rw [turn_one (by rw [B_add' F, F.self, zero_add, F.symm]; exact h), ← add_assoc, F.two, zero_add]
/-- **One class.** Turns by kinds that are there are enough. -/
theorem one_class {K : Set M} (sh : Shut F K) (jo : Joined F K) (P : M → M → Prop) (step : ∀ a ∈ K, ∀ m ∈ K, ∀ n ∈ K, F.B m n = 1 → P m n → P (turn F a m) (turn F a n))
    {m n m' n' : M} (hm : m ∈ K) (hn : n ∈ K) (hm' : m' ∈ K) (hn' : n' ∈ K) (h : F.B m n = 1) (h' : F.B m' n' = 1) (p : P m n) : P m' n' := by
  -- the first of the two, along a chain of others
  have first : ∀ {x}, Relation.ReflTransGen (fun a b => a ∈ K ∧ b ∈ K ∧ F.B a b = 1) m x → ∃ k ∈ K, F.B x k = 1 ∧ P x k := by
    intro x c; induction c with
    | refl => exact ⟨n, hn, h, p⟩
    | @tail x y _ e ih =>
      obtain ⟨k, kK, xk, pk⟩ := ih
      have aK : x + y ∈ K := sh x e.1 y e.2.1 e.2.2
      have q := step _ aK x e.1 k kK xk pk; have b := turn_B (F := F) (x + y) x k
      rw [move e.2.2] at q b; exact ⟨_, turn_in sh aK kK, b.trans xk, q⟩
  obtain ⟨k, kK, mk, pk⟩ := first (jo m hm m' hm')
  -- the second, with the first held
  have second : ∀ k ∈ K, F.B m' k = 1 → F.B k n' = 1 → P m' k → P m' n' := by
    intro k kK mk kn q
    have aK : k + n' ∈ K := sh k kK n' hn' kn
    have hold : F.B (k + n') m' = 0 := by rw [B_add' F, F.symm k, F.symm n', mk, h']; decide
    have := step _ aK m' hm' k kK mk q; rwa [turn_zero hold, move kn] at this
  rcases bit (F.B k n') with z | z
  · have q := step m' hm' m' hm' k kK mk pk
    rw [turn_zero (F.self m'), turn_one mk] at q
    exact second _ (sh k kK m' hm' (by rw [F.symm]; exact mk)) (by rw [F.add, mk, F.self, add_zero]) (by rw [B_add' F, z, h', zero_add]) q
  · exact second k kK mk z pk
/-- an ordered pair of others in K -/
structure Pair (F : Frame M) (K : Set M) where
  u : M
  v : M
  hu : u ∈ K
  hv : v ∈ K
  other : F.B u v = 1
def Pair.turn {K : Set M} (sh : Shut F K) (a : M) (ha : a ∈ K) (p : Pair F K) : Pair F K := ⟨EqualOdds.turn F a p.u, EqualOdds.turn F a p.v, turn_in sh ha p.hu, turn_in sh ha p.hv, (turn_B a p.u p.v).trans p.other⟩
/-- **No favourite.** All odds are 1. -/
theorem no_favourite {K : Set M} (sh : Shut F K) (jo : Joined F K) (odds : Pair F K → Pair F K → ℝ) (pos : ∀ p q, 0 < odds p q) (chain : ∀ p q r, odds p q * odds q r = odds p r)
    (even : ∀ a (ha : a ∈ K) p q, odds (p.turn sh a ha) (q.turn sh a ha) = odds p q) (p q : Pair F K) : odds p q = 1 := by
  have self : ∀ p, odds p p = 1 := fun p => by have := chain p p p; have := pos p p; nlinarith
  have back : ∀ p q, odds p q * odds q p = 1 := fun p q => by rw [chain, self]
  -- a turn changes no odds against itself
  have one : ∀ a (ha : a ∈ K) p, odds p (p.turn sh a ha) = 1 := by
    intro a ha p
    have tt : (p.turn sh a ha).turn sh a ha = p := by cases p; simp only [Pair.turn, turn_turn]
    have e := even a ha p (p.turn sh a ha); rw [tt] at e
    have b := back p (p.turn sh a ha); rw [e] at b
    have := pos p (p.turn sh a ha); nlinarith
  let P : M → M → Prop := fun m n => ∃ (hm : m ∈ K) (hn : n ∈ K) (h : F.B m n = 1), odds p ⟨m, n, hm, hn, h⟩ = 1
  have : P q.u q.v := one_class sh jo P (fun a ha m hm n hn h ⟨_, _, _, e⟩ => ⟨turn_in sh ha hm, turn_in sh ha hn, (turn_B a m n).trans h, by
    have := one a ha ⟨m, n, hm, hn, h⟩; rw [← chain p ⟨m, n, hm, hn, h⟩, e, one_mul]; exact this⟩) p.hu p.hv q.hu q.hv p.other q.other ⟨p.hu, p.hv, p.other, self p⟩
  exact this.choose_spec.choose_spec.choose_spec
/-- **Each alike.** Ready comparisons, each with its pair of meanings, and chances whose ratios are the odds. -/
theorem each_alike {K : Set M} (sh : Shut F K) (jo : Joined F K) (odds : Pair F K → Pair F K → ℝ) (pos : ∀ p q, 0 < odds p q) (chain : ∀ p q r, odds p q * odds q r = odds p r)
    (even : ∀ a (ha : a ∈ K) p q, odds (p.turn sh a ha) (q.turn sh a ha) = odds p q) {ι : Type*} [Fintype ι] (what : ι → Pair F K) (chance : ι → ℝ)
    (ratio : ∀ i j, chance i = odds (what i) (what j) * chance j) (all : ∑ i, chance i = 1) (i : ι) : chance i = 1 / Fintype.card ι := by
  have same : ∀ j, chance j = chance i := fun j => by rw [ratio j i, no_favourite sh jo odds pos chain even, one_mul]
  rw [Finset.sum_congr rfl fun j _ => same j, Finset.sum_const, Finset.card_univ, nsmul_eq_mul] at all
  have : (Fintype.card ι : ℝ) ≠ 0 := by intro h; rw [h, zero_mul] at all; exact zero_ne_one all
  field_simp; linarith
end EqualOdds
#print axioms EqualOdds.one_class
#print axioms EqualOdds.no_favourite
#print axioms EqualOdds.each_alike
