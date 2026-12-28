/-
Audit.lean -- the auditor's own check. Own definitions: items are signed 2 x 2 integer matrices.
Lean 4.15.0 core only. No `sorry`, no `native_decide`.
Item codes: n / 2 = 0 is (X), 1 isn't (Z), 2 both (XZ); n % 2 = 1 means a minus sign. "Nothing" is never an item.
-/
set_option maxRecDepth 100000
namespace Audit

/-! ## Sums -/
def sum {α : Type} : List α → (α → Int) → Int
  | [], _ => 0
  | x :: xs, f => f x + sum xs f
theorem sum_congr {α : Type} {f h : α → Int} (e : ∀ x, f x = h x) (l : List α) : sum l f = sum l h := by
  rw [show f = h from funext e]
theorem sum_zero {α : Type} : ∀ l : List α, sum l (fun _ => 0) = 0
  | [] => rfl
  | _ :: xs => by simp [sum, sum_zero xs]
theorem sum_add {α : Type} (f h : α → Int) : ∀ l : List α, sum l (fun x => f x + h x) = sum l f + sum l h
  | [] => rfl
  | x :: xs => by simp only [sum, sum_add f h xs]; omega
theorem sum_neg {α : Type} (f : α → Int) : ∀ l : List α, sum l (fun x => - f x) = - sum l f
  | [] => rfl
  | x :: xs => by simp only [sum, sum_neg f xs]; omega
theorem mul_sum {α : Type} (k : Int) (f : α → Int) : ∀ l : List α, k * sum l f = sum l (fun x => k * f x)
  | [] => by simp [sum]
  | x :: xs => by simp only [sum, Int.mul_add, mul_sum k f xs]
theorem swap {α β : Type} (f : α → β → Int) (k : List β) : ∀ l : List α,
    sum l (fun x => sum k (fun y => f x y)) = sum k (fun y => sum l (fun x => f x y))
  | [] => by simp [sum, sum_zero]
  | x :: xs => by simp only [sum, swap f k xs]; rw [← sum_add]
theorem anti_zero {α : Type} (f : α → α → Int) (a : ∀ x y, f x y = - f y x) (l : List α) :
    sum l (fun x => sum l (fun y => f x y)) = 0 := by
  have h := swap f l l
  rw [sum_congr (fun y => (sum_congr (fun x => a x y) l).trans (sum_neg (fun x => f y x) l)) l, sum_neg] at h
  omega

/-! ## Items as matrices -/
abbrev It := Fin 6
structure Mat where (a b c d : Int)
  deriving DecidableEq
def mul (p q : Mat) : Mat := ⟨p.a*q.a+p.b*q.c, p.a*q.b+p.b*q.d, p.c*q.a+p.d*q.c, p.c*q.b+p.d*q.d⟩
def tr (p : Mat) : Int := p.a + p.d
def X : Mat := ⟨0,1,1,0⟩
def Z : Mat := ⟨1,0,0,-1⟩
def smul (k : Int) (p : Mat) : Mat := ⟨k*p.a, k*p.b, k*p.c, k*p.d⟩
def mean (n : It) : Nat := n.val / 2
def mat (n : It) : Mat :=
  smul (if n.val % 2 = 0 then 1 else -1) (if mean n = 0 then X else if mean n = 1 then Z else mul X Z)
abbrev Other (p q : It) : Prop := mean p ≠ mean q
/-- `Other` really is anticommuting, and items square to plus or minus one. -/
theorem other_is_anticommute : ∀ p q : It, (Other p q ↔ mul (mat p) (mat q) = smul (-1) (mul (mat q) (mat p))) := by decide

/-- trace of maker k against the trace item i*j: zero = right angle -/
def t (k i j : It) : Int := tr (mul (mat k) (mul (mat i) (mat j)))

section
variable {I : Type} (g : I → It) (w : I → I → Nat)
/-- size-form product of the whole R with everything P leaves on Q -/
def along (R P Q : List I) : Int :=
  sum P (fun i => sum Q (fun j => (w i j : Int) * sum R (fun k => t (g k) (g i) (g j))))
def Lift : Prop := ∀ P Q : List I, along g w P P Q = 0 ∧ along g w Q P Q = 0
/-- entry e of everything a collection leaves on itself -/
def onSelf (e : Mat → Int) (L : List I) : Int :=
  sum L (fun i => sum L (fun j => (w i j : Int) * e (mul (mat (g i)) (mat (g j)))))
def Keeps : Prop := ∀ L : List I, onSelf g w Mat.a L = 0 ∧ onSelf g w Mat.b L = 0 ∧ onSelf g w Mat.c L = 0 ∧ onSelf g w Mat.d L = 0
/-- every positive comparison counts the same -/
def Same : Prop := ∀ i j i' j', Other (g i) (g j) → Other (g i') (g j') → w i j = w i' j'
def AllOccur : Prop := ∀ m : Fin 3, ∃ i, mean (g i) = m.val
/-- the run is closed: a positive pair that leaves a trace has an item of the third meaning -/
def Closed : Prop := ∀ i j, Other (g i) (g j) → w i j ≠ 0 → ∃ k, Other (g k) (g i) ∧ Other (g k) (g j)

/-! ## Finite facts, over all 6^3 triples of signed items -/
theorem f1 : ∀ k i j : It, Other i j → t i i j = 0 ∧ t j i j = 0 := by decide
theorem f2 : ∀ k i j : It, Other i j → Other k i → Other k j →
    (t k i j = - t i k j ∧ t k i j = - t j i k) ∧ (t k i j = 2 ∨ t k i j = -2) := by decide
theorem f3 : ∀ k i j : It, ¬ (Other i j ∧ Other k i ∧ Other k j) → t k i j = 0 := by decide
theorem f4 : ∀ i j : It, mean i = mean j →
    tr (mul (mat i) (mat j)) = tr (mul (mat j) (mat i)) ∧ (tr (mul (mat i) (mat j)) = 2 ∨ tr (mul (mat i) (mat j)) = -2) := by decide
theorem f5 : ∀ i j : It, Other i j → tr (mul (mat i) (mat j)) = 0 := by decide

/-! ## 1. On one pair the lift is the conclusion in other words -/
theorem actor (h : Lift g w) {i j k : I} (a : Other (g i) (g j)) (b : Other (g k) (g i)) (c : Other (g k) (g j)) : w i j = w k j := by
  have e := (h [i, k] [j]).1
  have p := (f1 (g k) _ _ a).1
  have q := (f1 (g i) _ _ c).1
  obtain ⟨⟨r, _⟩, s⟩ := f2 _ _ _ a b c
  simp only [along, sum, Int.add_zero, p, q, Int.zero_add] at e
  rw [show t (g i) (g k) (g j) = - t (g k) (g i) (g j) by omega] at e
  rcases s with s | s <;> rw [s] at e <;> omega
theorem target (h : Lift g w) {i j k : I} (a : Other (g i) (g j)) (b : Other (g k) (g i)) (c : Other (g k) (g j)) : w i j = w i k := by
  have e := (h [i] [j, k]).2
  have p := (f1 (g k) _ _ a).2
  have q := (f1 (g j) _ _ (fun x => b x.symm : Other (g i) (g k))).2
  obtain ⟨⟨_, r⟩, s⟩ := f2 _ _ _ a b c
  simp only [along, sum, Int.add_zero, p, q, Int.zero_add] at e
  rw [show t (g j) (g i) (g k) = - t (g k) (g i) (g j) by omega] at e
  rcases s with s | s <;> rw [s] at e <;> omega
theorem mean_lt (p : It) : mean p < 3 := by unfold mean; omega
theorem lift_same (h : Lift g w) (all : AllOccur g) : Same g w := by
  -- step 1: change only the actor, or only the target, among items of any meaning and history
  have get : ∀ i j, Other (g i) (g j) → ∃ k, Other (g k) (g i) ∧ Other (g k) (g j) := by
    intro i j o
    have hi := mean_lt (g i); have hj := mean_lt (g j)
    obtain ⟨k, hk⟩ := all ⟨3 - mean (g i) - mean (g j), by unfold Other at o; omega⟩
    exact ⟨k, by unfold Other at *; simp only at hk; omega, by unfold Other at *; simp only at hk; omega⟩
  have A : ∀ i i' j, Other (g i) (g j) → Other (g i') (g j) → w i j = w i' j := by
    intro i i' j a b
    obtain ⟨k, k1, k2⟩ := get i j a
    by_cases s : mean (g i) = mean (g i')
    · rw [actor g w h a k1 k2]; exact (actor g w h b (by unfold Other at *; omega) k2).symm
    · exact actor g w h a (by unfold Other at *; omega) b
  have T : ∀ i j j', Other (g i) (g j) → Other (g i) (g j') → w i j = w i j' := by
    intro i j j' a b
    obtain ⟨k, k1, k2⟩ := get i j a
    by_cases s : mean (g j) = mean (g j')
    · rw [target g w h a k1 k2]; exact (target g w h b k1 (by unfold Other at *; omega)).symm
    · exact target g w h a (by unfold Other at *; omega) (by unfold Other at *; omega)
  intro i j i' j' o o'
  by_cases s : mean (g i') = mean (g j)
  · obtain ⟨k, k1, k2⟩ := get i j o
    have ik : Other (g i) (g k) := by unfold Other at *; omega
    have i'k : Other (g i') (g k) := by unfold Other at *; omega
    rw [T i j k o ik, A i i' k ik i'k, T i' k j' i'k o']
  · rw [A i i' j o s, T i' j j' s o']
/-- The converse, which the files under test do not state: "every positive comparison counts the same" gives the lift. -/
theorem same_lift (h : Same g w) : Lift g w := by
  have flip1 : ∀ i j k, (w i j : Int) * t (g k) (g i) (g j) = - ((w k j : Int) * t (g i) (g k) (g j)) := by
    intro i j k
    by_cases c : Other (g i) (g j) ∧ Other (g k) (g i) ∧ Other (g k) (g j)
    · rw [h i j k j c.1 c.2.2, (f2 _ _ _ c.1 c.2.1 c.2.2).1.1, Int.mul_neg]
    · rw [f3 _ _ _ c, f3 (g i) (g k) (g j) (fun x => c ⟨x.2.2, fun y => x.2.1 y.symm, x.1⟩)]; simp
  have flip2 : ∀ i j k, (w i j : Int) * t (g k) (g i) (g j) = - ((w i k : Int) * t (g j) (g i) (g k)) := by
    intro i j k
    by_cases c : Other (g i) (g j) ∧ Other (g k) (g i) ∧ Other (g k) (g j)
    · rw [h i j i k c.1 (fun y => c.2.1 y.symm), (f2 _ _ _ c.1 c.2.1 c.2.2).1.2, Int.mul_neg]
    · rw [f3 _ _ _ c, f3 (g j) (g i) (g k) (fun x => c ⟨fun y => x.2.1 y.symm, fun y => x.1 y.symm, fun y => x.2.2 y.symm⟩)]; simp
  intro P Q
  constructor
  · unfold along
    rw [swap]
    refine (sum_congr (h := fun _ => 0) (fun j => ?_) Q).trans (sum_zero Q)
    rw [sum_congr (fun i => mul_sum _ _ _)]
    exact anti_zero (fun i k => (w i j : Int) * t (g k) (g i) (g j)) (fun i k => flip1 i j k) P
  · unfold along
    refine (sum_congr (h := fun _ => 0) (fun i => ?_) P).trans (sum_zero P)
    rw [sum_congr (fun j => mul_sum _ _ _)]
    exact anti_zero (fun j k => (w i j : Int) * t (g k) (g i) (g j)) (fun j k => flip2 i j k) Q
/-- **Premise = conclusion.** On one pair, once all three meanings occur, the lift and
"every positive comparison counts the same" are one statement. -/
theorem lift_iff_same (all : AllOccur g) : Lift g w ↔ Same g w := ⟨fun h => lift_same g w h all, same_lift g w⟩

/-! ## 2. The hypothesis "every meaning occurs" can be replaced by "traces are items" -/
theorem lift_same_closed (h : Lift g w) (cl : Closed g w) : Same g w := by
  intro i j i' j' o o'
  have key : ∀ a b, Other (g a) (g b) → w a b ≠ 0 → AllOccur g := by
    intro a b oa nz m
    obtain ⟨k, k1, k2⟩ := cl a b oa nz
    have := mean_lt (g a); have := mean_lt (g b); have := mean_lt (g k); have := m.isLt
    unfold Other at *
    by_cases e1 : mean (g a) = m.val
    · exact ⟨a, e1⟩
    · by_cases e2 : mean (g b) = m.val
      · exact ⟨b, e2⟩
      · exact ⟨k, by omega⟩
  by_cases z : w i j = 0
  · by_cases z' : w i' j' = 0
    · omega
    · exact lift_same g w h (key _ _ o' z') i j i' j' o o'
  · exact lift_same g w h (key _ _ o z) i j i' j' o o'

/-- **The corrected main statement, one pair.** The law gives a fixed count to each ordered pair of items (it may read their
signs and histories, not what else is present); no item means nothing; traces are items. Then the lift and
"the whole keeps its total" hold exactly when, for one number n, every positive comparison leaves n traces and every silent one none. -/
theorem main (cl : Closed g w) :
    (Lift g w ∧ Keeps g w) ↔ ∃ n : Nat, ∀ i j, w i j = if Other (g i) (g j) then n else 0 := by
  constructor
  · rintro ⟨h, kp⟩
    have same := lift_same_closed g w h cl
    have sil : ∀ i j, mean (g i) = mean (g j) → w i j = 0 := by
      have self : ∀ i, w i i = 0 := by
        intro i
        obtain ⟨a, _, _, d⟩ := kp [i]
        obtain ⟨_, s⟩ := f4 (g i) (g i) rfl
        simp only [onSelf, sum, Int.add_zero] at a d
        have : (w i i : Int) * tr (mul (mat (g i)) (mat (g i))) = 0 := by unfold tr; rw [Int.mul_add]; omega
        rcases s with s | s <;> rw [s] at this <;> omega
      intro i j e
      obtain ⟨a, _, _, d⟩ := kp [i, j]
      obtain ⟨c, s⟩ := f4 (g i) (g j) e
      simp only [onSelf, sum, Int.add_zero, self, Int.ofNat_zero, Int.zero_mul, Int.zero_add] at a d
      have : (w i j : Int) * tr (mul (mat (g i)) (mat (g j))) + (w j i : Int) * tr (mul (mat (g j)) (mat (g i))) = 0 := by
        unfold tr; rw [Int.mul_add, Int.mul_add]; omega
      rw [← c] at this
      rcases s with s | s <;> rw [s] at this <;> omega
    by_cases ex : ∃ a b, Other (g a) (g b)
    · obtain ⟨a, b, o⟩ := ex
      refine ⟨w a b, fun i j => ?_⟩
      by_cases c : Other (g i) (g j)
      · rw [if_pos c]; exact same i j a b c o
      · rw [if_neg c]; exact sil i j (Decidable.of_not_not c)
    · refine ⟨0, fun i j => ?_⟩
      have c : ¬ Other (g i) (g j) := fun c => ex ⟨i, j, c⟩
      rw [if_neg c]; exact sil i j (Decidable.of_not_not c)
  · rintro ⟨n, hn⟩
    refine ⟨same_lift g w (fun i j i' j' o o' => by rw [hn, hn, if_pos o, if_pos o']), fun L => ?_⟩
    have ac : ∀ p q : It, Other p q →
        (mul (mat p) (mat q)).a = - (mul (mat q) (mat p)).a ∧ (mul (mat p) (mat q)).b = - (mul (mat q) (mat p)).b ∧
        (mul (mat p) (mat q)).c = - (mul (mat q) (mat p)).c ∧ (mul (mat p) (mat q)).d = - (mul (mat q) (mat p)).d := by decide
    have go : ∀ e : Mat → Int, (∀ p q : It, Other p q → e (mul (mat p) (mat q)) = - e (mul (mat q) (mat p))) → onSelf g w e L = 0 := by
      intro e he
      refine anti_zero (fun i j => (w i j : Int) * e (mul (mat (g i)) (mat (g j)))) (fun i j => ?_) L
      show (w i j : Int) * _ = - ((w j i : Int) * _)
      rw [hn i j, hn j i]
      by_cases c : Other (g i) (g j)
      · rw [if_pos c, if_pos (fun y => c y.symm : Other (g j) (g i)), he _ _ c, Int.mul_neg]
      · rw [if_neg c, if_neg (fun y => c (fun z => y z.symm) : ¬ Other (g j) (g i))]; simp
    exact ⟨go _ (fun p q o => (ac p q o).1), go _ (fun p q o => (ac p q o).2.1), go _ (fun p q o => (ac p q o).2.2.1), go _ (fun p q o => (ac p q o).2.2.2)⟩
end

/-! ## 3. Where it fails -/
/-- The project's minimal start: one `is`, one `isn't`. "is acts on isn't, never the reverse" obeys the lift. -/
def g2 : Bool → It := fun b => if b then 2 else 0
def w2 : Bool → Bool → Nat := fun i j => if i = false ∧ j = true then 1 else 0
theorem minimal_start_allows_priority : Lift g2 w2 ∧ Other (g2 false) (g2 true) ∧ w2 false true ≠ w2 true false := by
  refine ⟨?_, by decide, by decide⟩
  have z : ∀ i j k : Bool, (w2 i j : Int) * t (g2 k) (g2 i) (g2 j) = 0 := by decide
  have a : ∀ R P Q, along g2 w2 R P Q = 0 := by
    intro R P Q
    unfold along
    refine (sum_congr (h := fun _ => 0) (fun i => ?_) P).trans (sum_zero P)
    refine (sum_congr (h := fun _ => 0) (fun j => ?_) Q).trans (sum_zero Q)
    rw [mul_sum]
    exact (sum_congr (h := fun _ => 0) (fun k => z i j k) R).trans (sum_zero R)
  exact fun P Q => ⟨a _ _ _, a _ _ _⟩
/-- A law that also reads how many items are present. At every stage it obeys the lift and keeps the total,
it performs while fewer than four are present, and then it stops. -/
def few {I : Type} (g : I → It) (S : List I) : I → I → Nat := fun i j => if Other (g i) (g j) ∧ S.length < 4 then 1 else 0
theorem counting_law_stops {I : Type} (g : I → It) (S : List I) :
    Lift g (few g S) ∧ (S.length < 4 → ∀ i j, Other (g i) (g j) → few g S i j = 1) ∧ (4 ≤ S.length → ∀ i j, few g S i j = 0) := by
  refine ⟨same_lift g _ (fun i j i' j' o o' => ?_), fun h i j o => ?_, fun h i j => ?_⟩ <;> unfold few
  · by_cases s : S.length < 4 <;> simp [s, o, o']
  · simp [h, o]
  · simp [show ¬ S.length < 4 by omega]
/-- The whole as the register defines it (F4, F8): its meaning is the XOR of its parts, here coded 0 to 3.
P = {is, isn't} and Q = {is} are other. Everything they leave under "every positive comparison" is one `both`,
which is silent to P. So "a trace is other to both its makers" does not carry over to those wholes. -/
def cmp (u v : Nat) : Nat := ((u / 2) * (v % 2) + (u % 2) * (v / 2)) % 2
theorem register_whole_breaks_C1 :
    let P := [1, 2]; let Q := [1]
    let p := 1 ^^^ 2; let q := 1
    let trace := (P.map fun u => (Q.map fun v => if cmp u v = 1 then u ^^^ v else 0).foldl (· ^^^ ·) 0).foldl (· ^^^ ·) 0
    cmp p q = 1 ∧ trace = 3 ∧ cmp p trace = 0 := by decide
/-- Two pairs: c silent to a and b. The trace a + b is silent to c, although c is part of the maker {a, c}. Any size. -/
theorem silent_part_stays_silent {V : Type} (add : V → V → V) (B : V → V → Bool)
    (lin : ∀ x y z, B x (add y z) = xor (B x y) (B x z)) (a b c : V) (h1 : B c a = false) (h2 : B c b = false) :
    B c (add a b) = false := by rw [lin, h1, h2]; rfl

#print axioms lift_iff_same
#print axioms main
#print axioms minimal_start_allows_priority
#print axioms counting_law_stops
#print axioms register_whole_breaks_C1
end Audit
