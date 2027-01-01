import Chart

namespace Gate
open Axis
set_option maxRecDepth 6000
set_option maxHeartbeats 3000000

variable {α : Type}

def odd (n : Nat) : Bool := n % 2 == 1

theorem next (n : Nat) : odd (n + 1) = !odd n := by
  apply Bool.eq_iff_iff.mpr
  simp [odd]
  omega

-- These lists contain successful hits only. Failed requests are filtered below.
def move (g : α → G) (x : G) : List α → G
  | [] => x
  | i :: w => move g (x ^^^ g i) w

def legal (g : α → G) (x : G) : List α → Prop
  | [] => True
  | i :: w => B x (g i) = true ∧ legal g (x ^^^ g i) w

theorem clock (g : α → G)
    (flip : ∀ i x, B x (g i) = true → q (x ^^^ g i) = !q x)
    (x : G) (w : List α) (ok : legal g x w) :
    q (move g x w) = (q x ^^ odd w.length) := by
  induction w generalizing x with
  | nil => simp [move, odd]
  | cons i w ih =>
    rw [legal] at ok
    rw [move, ih _ ok.2, flip _ _ ok.1, List.length_cons, next]
    cases q x <;> cases odd w.length <;> rfl

variable [DecidableEq α]

theorem track (g : α → G)
    (cross : ∀ i j, B (g i) (g j) = (i != j))
    (x : G) (w : List α) (j : α) :
    B (move g x w) (g j) = (B x (g j) ^^ odd w.length ^^ odd (w.count j)) := by
  induction w generalizing x with
  | nil => simp [move, odd]
  | cons i w ih =>
    rw [move, ih, linear, cross, List.length_cons, next, List.count_cons]
    by_cases h : i = j
    · simp only [h, bne_self_eq_false, beq_self_eq_true, ite_true, next]
      cases B x (g j) <;> cases odd w.length <;> cases odd (w.count j) <;> rfl
    · simp only [bne_iff_ne.mpr h, beq_eq_false_iff_ne.mpr h, Bool.false_eq_true, ite_false, Nat.add_zero]
      cases B x (g j) <;> cases odd w.length <;> cases odd (w.count j) <;> rfl

theorem closed (g : α → G)
    (cross : ∀ i j, B (g i) (g j) = (i != j))
    (flip : ∀ i x, B x (g i) = true → q (x ^^^ g i) = !q x)
    (x : G) (w : List α) (ok : legal g x w) (done : move g x w = x) :
    odd w.length = false ∧ ∀ j, odd (w.count j) = false := by
  have h := clock g flip x w ok
  rw [done] at h
  have e : odd w.length = false := by
    exact Bool.xor_right_inj.mp (h.symm.trans (Bool.xor_false _).symm)
  refine ⟨e, ?_⟩
  intro j
  have p := track g cross x w j
  rw [done, e, Bool.xor_false] at p
  exact Bool.xor_right_inj.mp (p.symm.trans (Bool.xor_false _).symm)

theorem atLeastTwo (x : G) (w : List Axis) (ok : legal H x w)
    (done : move H x w = x) (j : Axis) (hit : j ∈ w) :
    2 ≤ w.count j := by
  have h := (closed H crossH flipsH x w ok done).2 j
  have m := List.count_pos_iff.mpr hit
  simp [odd] at h
  omega

theorem total (w : List Axis) :
    w.count a + w.count b + w.count c + w.count d + w.count e = w.length := by
  induction w with
  | nil => rfl
  | cons i w ih => cases i <;> simp <;> omega

theorem sharp (x : G) (w : List Axis) (ok : legal H x w) (done : move H x w = x)
    (ha : a ∈ w) (hb : b ∈ w) (hc : c ∈ w) (hd : d ∈ w) : 8 ≤ w.length := by
  have ge := atLeastTwo x w ok done
  have ha' := ge _ ha
  have hb' := ge _ hb
  have hc' := ge _ hc
  have hd' := ge _ hd
  rw [← total]
  omega


-- No proposed verdict is an input of issue. Only successful actors enter the word.
def issue (g : Axis → G) (x : G) : List Axis → G × List Axis × List Bool
  | [] => (x, [], [])
  | i :: w =>
    if B x (g i) then
      let z := issue g (x ^^^ g i) w
      (z.1, i :: z.2.1, true :: z.2.2)
    else
      let z := issue g x w
      (z.1, z.2.1, false :: z.2.2)

def ask (negative : Bool) := [a,b,c,d,e,d] ++ (if negative then [a,b,c] else [c,b,a])
def paid (negative : Bool) := [a,b,c,d,d] ++ (if negative then [a,b,c] else [c,b,a])
def receipts := [true,true,true,true,false,true,true,true,true]

def Mask (g : Axis → G) (x : G) :=
  B x (g a) = true ∧ B x (g b) = false ∧ B x (g c) = true ∧
  B x (g d) = false ∧ B x (g e) = false

theorem cancel (x y : G) : (x ^^^ y ^^^ y) = x := by
  rw [BitVec.xor_assoc, BitVec.xor_self, BitVec.xor_zero]

theorem shift (x y z : G) : (x ^^^ y ^^^ z) = x ^^^ z ^^^ y := by
  rw [BitVec.xor_assoc, BitVec.xor_comm y z, BitVec.xor_assoc]

theorem accepted (g : Axis → G)
    (cross : ∀ i j, B (g i) (g j) = (i != j))
    (x : G) (m : Mask g x) (neg : Bool) :
    issue g x (ask neg) = (x, paid neg, receipts) := by
  obtain ⟨ha,hb,hc,hd,he⟩ := m
  cases neg <;> simp +decide [ask, cancel, paid, receipts, issue, linear, cross, ha, hb, hc, hd, he]
  rw [shift _ (g c) (g a), shift (x ^^^ g a) (g b) (g a), cancel,
    shift _ (g c) (g b), cancel, cancel]

theorem required (g : Axis → G)
    (cross : ∀ i j, B (g i) (g j) = (i != j))
    (x : G) (h : (issue g x [a,b,c,d,e]).2.2 = [true,true,true,true,false]) :
    Mask g x := by
  unfold Mask
  cases ha : B x (g a) <;> simp [issue, ha] at h
  cases hb : B x (g b) <;> simp +decide [linear, cross, hb] at h
  cases hc : B x (g c) <;> simp +decide [hc] at h
  cases hd : B x (g d) <;> simp +decide [hd] at h
  cases he : B x (g e) <;> simp +decide [he] at h
  decide

def position : Axis → Nat | a => 0 | b => 1 | c => 2 | d => 3 | e => 4
def phase : List Axis → Bool
  | [] => false
  | i :: w => odd (w.filter (fun j => position j < position i)).length ^^ phase w

theorem literal (neg : Bool) : phase (paid neg) = neg ∧
    [a,b,c,d,e].map (fun i => (paid neg).count i) = [2,2,2,2,0] := by
  cases neg <;> decide

theorem common : Mask H 128 := by
  unfold Mask
  decide

theorem stale : B 128 (H b) = false ∧ B (128 ^^^ H a) (H b) = true ∧
    B 228 (H e) = false ∧ B (228 ^^^ H d) (H a) = true := by decide

end Gate
#print axioms Gate.closed
#print axioms Gate.sharp
#print axioms Gate.accepted
#print axioms Gate.required
#print axioms Gate.literal
#print axioms Gate.common
#print axioms Gate.stale
