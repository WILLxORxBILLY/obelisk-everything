import Std
set_option autoImplicit false

/- Theorem O, §§1–2. These proofs concern the fusion labels. The analytic
   identification of the upper channel and its type gap is a separate input.
   A true label denotes τ and a false label denotes the vacuum. -/
namespace Grading

def admissible : Bool → Bool → Bool → Bool
  | false, y, z => y == z
  | true, false, z => z
  | true, true, _ => true

def failed (a b c : Bool) : Nat := if a && b && c then 0 else 1

def allowed (a b c d i : Bool) : Bool :=
  admissible a b i && admissible i c d

def loss (a b c d i : Bool) : Nat := failed a b i + failed i c d

-- Order channels by τ first. A list records multiplicities, even for rank zero.
def losses (a b c d : Bool) : List Nat :=
  ([true, false].filter (allowed a b c d)).map (loss a b c d)

theorem rankTwo : ∀ a b c d : Bool,
    (losses a b c d).length = 2 ↔ a ∧ b ∧ c ∧ d := by decide

theorem allPairings : ∀ a b c d : Bool,
    losses a b c d = losses a c b d ∧
    losses a b c d = losses a d b c ∧
    losses a b c d =
      match a.toNat + b.toNat + c.toNat + d.toNat with
      | 0 | 2 => [2]
      | 1 => []
      | 3 => [1]
      | _ => [0, 2] := by decide

-- From ((a b) c) to (a (b c)), with outgoing edge d.
-- This matches the grades, it does not represent the linear F matrix.
def channel (a b c d i : Bool) : Bool :=
  if allowed b c a d true then
    if allowed b c a d false then i else true
  else false

theorem flip : ∀ a b c d i : Bool, allowed a b c d i →
    let k := channel a b c d i
    allowed b c a d k ∧ loss a b c d i = loss b c a d k ∧
    ∀ j : Bool, allowed b c a d j → loss a b c d i = loss b c a d j → j = k := by
  decide

-- Root at one external edge. Each fork stores the label on its output.
inductive Tree where
  | leaf
  | fork (out : Bool) (left right : Tree)

namespace Tree

def label : Tree → Bool
  | leaf => true
  | fork d _ _ => d

def valid : Tree → Prop
  | leaf => True
  | fork d x y => valid x ∧ valid y ∧ admissible x.label y.label d = true

def failures : Tree → Nat
  | leaf => 0
  | fork d x y => x.failures + y.failures + failed x.label y.label d

inductive Move : Tree → Tree → Prop where
  | rotate (a b c : Tree) (d i : Bool) :
      Move (fork d (fork i a b) c)
        (fork d a (fork (channel a.label b.label c.label d i) b c))
  | swap (a b : Tree) (d : Bool) : Move (fork d a b) (fork d b a)
  | left {a b : Tree} (c : Tree) (d : Bool) : Move a b → Move (fork d a c) (fork d b c)
  | right {a b : Tree} (c : Tree) (d : Bool) : Move a b → Move (fork d c a) (fork d c b)
  | refl (a : Tree) : Move a a
  | trans {a b c : Tree} : Move a b → Move b c → Move a c

private theorem symmVertex : ∀ a b c : Bool,
    admissible a b c = admissible b a c ∧ failed a b c = failed b a c := by decide

theorem propagation {x y : Tree} (m : Move x y) (h : x.valid) :
    y.valid ∧ x.label = y.label ∧ x.failures = y.failures := by
  induction m with
  | refl => exact ⟨h, rfl, rfl⟩
  | trans _ _ u v =>
    obtain ⟨hb, he, hf⟩ := u h
    obtain ⟨hc, he', hf'⟩ := v hb
    exact ⟨hc, he.trans he', hf.trans hf'⟩
  | left c d _ u =>
    obtain ⟨hb, he, hf⟩ := u h.1
    exact ⟨⟨hb, h.2.1, he ▸ h.2.2⟩, rfl, by simp only [failures, he, hf]⟩
  | right c d _ u =>
    obtain ⟨hb, he, hf⟩ := u h.2.1
    exact ⟨⟨h.1, hb, he ▸ h.2.2⟩, rfl, by simp only [failures, he, hf]⟩
  | swap a b d =>
    obtain ⟨ha, hb, hab⟩ := h
    obtain ⟨he, hf⟩ := symmVertex a.label b.label d
    exact ⟨⟨hb, ha, he ▸ hab⟩, rfl, by simp only [failures, hf, Nat.add_comm a.failures]⟩
  | rotate a b c d i =>
    obtain ⟨⟨ha, hb, hi⟩, hc, hd⟩ := h
    obtain ⟨hk, hf, _⟩ := flip a.label b.label c.label d i (Bool.and_eq_true_iff.mpr ⟨hi, hd⟩)
    let k := channel a.label b.label c.label d i
    obtain ⟨he, hs⟩ := symmVertex k a.label d
    obtain ⟨hk₁, hk₂⟩ := Bool.and_eq_true_iff.mp hk
    refine ⟨⟨ha, ⟨hb, hc, hk₁⟩, he.symm.trans hk₂⟩, rfl, ?_⟩
    simp only [failures, show ∀ z l r, (fork z l r).label = z from fun _ _ _ => rfl]
    unfold loss at hf
    unfold k at hs
    omega

end Tree

-- A comb with d internal edges has d + 3 external τ labels when out = true.
def comb (out : Bool) : List Bool → Tree
  | [] => .fork out .leaf .leaf
  | a :: xs => .fork out .leaf (comb a xs)

theorem combLabel (out : Bool) (xs : List Bool) : (comb out xs).label = out := by
  cases xs <;> rfl

def separated : Bool → List Bool → Bool
  | _, [] => true
  | out, a :: xs => (out || a) && separated a xs

def vacua : List Bool → Nat
  | [] => 0
  | a :: xs => (!a).toNat + vacua xs

theorem combValid (out : Bool) (xs : List Bool) :
    (comb out xs).valid ↔ separated out xs = true := by
  induction xs generalizing out with
  | nil => cases out <;> simp [comb, Tree.valid, Tree.label, separated, admissible]
  | cons a xs ih =>
    simp only [comb, Tree.valid, combLabel, Tree.label.eq_1, ih, separated]
    cases out <;> cases a <;> simp [admissible]

theorem combFailures (out : Bool) (xs : List Bool) (h : (comb out xs).valid) :
    (comb out xs).failures = 2 * vacua xs + (!out).toNat := by
  induction xs generalizing out with
  | nil => cases out <;> rfl
  | cons a xs ih =>
    have e := ih a h.2.1
    have v := h.2.2
    simp only [combLabel, Tree.label.eq_1] at v
    simp only [comb, Tree.failures, combLabel, Tree.label.eq_1, vacua, e]
    cases out <;> cases a <;> simp [admissible, failed] at v ⊢ <;> omega

-- Every rooted labeling can be normalized. Give priority to reducing
-- the total number of forks, then to reducing the left branch.
namespace Tree

def forks : Tree → Nat
  | leaf => 0
  | fork _ a b => a.forks + b.forks + 1

theorem normalize (d : Bool) (x y : Tree) :
    ∃ xs, Move (fork d x y) (comb d xs) ∧ xs.length = x.forks + y.forks := by
  match x, y with
  | leaf, leaf => exact ⟨[], .refl _, rfl⟩
  | leaf, fork i a b =>
    obtain ⟨xs, hm, hl⟩ := normalize i a b
    exact ⟨i :: xs, .right leaf d hm, by simp [hl, forks]⟩
  | fork i a b, c =>
    obtain ⟨xs, hm, hl⟩ := normalize d a (fork (channel a.label b.label c.label d i) b c)
    exact ⟨xs, .trans (.rotate a b c d i) hm, by simp only [forks] at hl ⊢; omega⟩
termination_by (x.forks + y.forks, x.forks)
decreasing_by
  all_goals simp_wf
  all_goals simp only [forks]
  all_goals first | omega | apply Prod.Lex.right; omega | apply Prod.Lex.left; omega

private theorem reverseChannel : ∀ a b c d i : Bool, allowed a b c d i →
    channel c b a d (channel a b c d i) = i := by decide

theorem back {x y : Tree} (m : Move x y) (h : x.valid) : Move y x := by
  induction m with
  | refl => exact .refl _
  | swap => exact .swap _ _ _
  | left c d _ u => exact .left c d (u h.1)
  | right c d _ u => exact .right c d (u h.2.1)
  | trans s _ u v => exact .trans (v (propagation s h).1) (u h)
  | rotate a b c d i =>
    let k := channel a.label b.label c.label d i
    have hi := reverseChannel a.label b.label c.label d i
      (Bool.and_eq_true_iff.mpr ⟨h.1.2.2, h.2.2⟩)
    have r := Move.rotate c b a d k
    unfold k at r
    rw [hi] at r
    exact .trans (.swap _ _ _) (.trans (.left _ _ (.swap _ _ _))
      (.trans r (.trans (.right _ _ (.swap _ _ _)) (.swap _ _ _))))

theorem reachable (x y : Tree) (h : (fork true x y).valid) :
    ∃ xs, separated true xs ∧ xs.length = x.forks + y.forks ∧
      Move (comb true xs) (fork true x y) := by
  obtain ⟨xs, hm, hl⟩ := normalize true x y
  exact ⟨xs, (combValid true xs).mp (propagation hm h).1, hl, back hm h⟩

end Tree

theorem fromComb (xs : List Bool) (y : Tree) (h : separated true xs)
    (m : Tree.Move (comb true xs) y) :
    y.valid ∧ y.label = true ∧ y.failures = 2 * vacua xs := by
  have v := (combValid true xs).mpr h
  obtain ⟨hy, hl, hf⟩ := Tree.propagation m v
  exact ⟨hy, hl.symm.trans (combLabel _ _), hf.symm.trans (combFailures _ _ v)⟩

theorem treeGrade (x y : Tree) (h : (Tree.fork true x y).valid) :
    ∃ xs, xs.length = x.forks + y.forks ∧ separated true xs ∧
      Tree.Move (comb true xs) (.fork true x y) ∧
      (Tree.fork true x y).failures = 2 * vacua xs := by
  obtain ⟨xs, hs, hl, hm⟩ := Tree.reachable x y h
  exact ⟨xs, hl, hs, hm, (fromComb xs _ hs hm).2.2⟩

-- Enumerate all binary strings, including those violating vertex admissibility.
def words : Nat → List (List Bool)
  | 0 => [[]]
  | d+1 => (words d).map (true :: ·) ++ (words d).map (false :: ·)

theorem wordsComplete (d : Nat) (xs : List Bool) : xs ∈ words d ↔ xs.length = d := by
  induction d generalizing xs with
  | zero => simp [words]
  | succ d ih =>
    cases xs with
    | nil => simp [words]
    | cons a xs => cases a <;> simp [words, ih]

theorem wordsUnique (d : Nat) : (words d).Nodup := by
  induction d with
  | zero => decide
  | succ d ih =>
    rw [words, List.nodup_append]
    refine ⟨?_, ?_, ?_⟩
    · exact List.pairwise_map.mpr (List.Pairwise.imp (fun h e => h (List.cons.inj e).2) ih)
    · exact List.pairwise_map.mpr (List.Pairwise.imp (fun h e => h (List.cons.inj e).2) ih)
    · intro a ha b hb
      obtain ⟨_, _, rfl⟩ := List.mem_map.mp ha
      obtain ⟨_, _, rfl⟩ := List.mem_map.mp hb
      simp

def atGrade (j : Nat) (xs : List Bool) := separated true xs && (vacua xs == j)
def rank (d j : Nat) := (words d).countP (atGrade j)

theorem atGradeSpec (j : Nat) (xs : List Bool) :
    atGrade j xs ↔ (comb true xs).valid ∧ (comb true xs).failures = 2 * j := by
  rw [atGrade, Bool.and_eq_true_iff, beq_iff_eq, ← combValid]
  constructor
  · rintro ⟨h, rfl⟩
    exact ⟨h, combFailures true xs h⟩
  · rintro ⟨h, e⟩
    have f : (comb true xs).failures = 2 * vacua xs := combFailures true xs h
    exact ⟨h, by omega⟩

private theorem headTau (j : Nat) : atGrade j ∘ (true :: ·) = atGrade j := by
  funext xs
  simp [atGrade, separated, vacua]

private theorem headVac (j : Nat) :
    (atGrade (j+1) ∘ (false :: ·)) ∘ (true :: ·) = atGrade j := by
  funext xs
  simp [atGrade, separated, vacua, Nat.add_comm 1]

private theorem onlyTau (d : Nat) : rank d 0 = 1 := by
  induction d with
  | zero => rfl
  | succ d ih =>
    unfold rank at *
    rw [words, List.countP_append, List.countP_map, headTau, ih,
      (List.countP_eq_zero.mpr ?_)]
    intro a ha
    obtain ⟨xs, _, rfl⟩ := List.mem_map.mp ha
    simp [atGrade, vacua, Nat.add_comm 1]

theorem rankRec (d j : Nat) :
    rank (d+2) (j+1) = rank (d+1) (j+1) + rank d j := by
  unfold rank
  rw [words, List.countP_append, List.countP_map, headTau, List.countP_map]
  congr 1
  rw [words, List.countP_append, List.countP_map, headVac,
      Nat.add_eq_left, List.countP_eq_zero]
  intro a ha
  obtain ⟨xs, _, rfl⟩ := List.mem_map.mp ha
  simp [atGrade, separated]

-- Binomial coefficients by Pascal's rule.
def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n (k+1) + choose n k

private theorem chooseLarge (n k : Nat) (h : k > n) : choose n k = 0 := by
  induction n generalizing k with
  | zero => cases k with
    | zero => omega
    | succ => rfl
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k => rw [choose, ih (k+1) (by omega), ih k (by omega)]

theorem combRank (d j : Nat) : rank d j = choose (d+1-j) j := by
  match d, j with
  | _, 0 => rw [onlyTau, choose]
  | 0, j+1 =>
    rw [chooseLarge _ _ (by omega)]
    simp [rank, words, atGrade, vacua]
  | 1, 1 => rfl
  | 1, j+2 =>
    rw [chooseLarge _ _ (by omega)]
    simp [rank, words, atGrade, vacua, separated]
  | d+2, j+1 =>
    rw [rankRec, combRank (d+1), combRank d,
      show d+1+1-(j+1) = d+1-j by omega]
    by_cases h : j ≤ d+1
    · rw [show d+2+1-(j+1) = d+1-j+1 by omega, choose]
    · rw [chooseLarge (d+1-j) (j+1) (by omega), chooseLarge (d+1-j) j (by omega),
        chooseLarge _ _ (by omega)]

theorem cutoff (d j : Nat) (hd : d ≤ 6) (hj : 4 ≤ j) : rank d j = 0 := by
  rw [combRank, chooseLarge _ _ (by omega)]

theorem dimensions :
    (List.range 4).map (rank 3) = [1,3,1,0] ∧
    (List.range 4).map (rank 4) = [1,4,3,0] ∧
    (List.range 4).map (rank 5) = [1,5,6,1] ∧
    (List.range 4).map (rank 6) = [1,6,10,4] ∧ rank 7 4 = 1 := by
  simp only [funext (combRank 3), funext (combRank 4), funext (combRank 5),
    funext (combRank 6), combRank 7]
  decide

#print axioms rankTwo
#print axioms allPairings
#print axioms flip
#print axioms Tree.propagation
#print axioms combValid
#print axioms combFailures
#print axioms Tree.normalize
#print axioms Tree.back
#print axioms Tree.reachable
#print axioms fromComb
#print axioms treeGrade
#print axioms atGradeSpec
#print axioms wordsComplete
#print axioms wordsUnique
#print axioms rankRec
#print axioms combRank
#print axioms cutoff
#print axioms dimensions
end Grading
