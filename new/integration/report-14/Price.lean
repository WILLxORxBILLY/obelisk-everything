import Std
namespace Price14

theorem erasure {A K Z : Type} (f : A → K) (d : K → Z) (t : A → Z)
    (x y : A) (same : f x = f y) (split : t x ≠ t y) :
    ¬ (∀ a, d (f a) = t a) := by
  intro eq
  exact split ((eq x).symm.trans ((congrArg d same).trans (eq y)))

theorem transport {A B : Type} (dot : A → A → B) (u v : A → A)
    (hu : ∀ x y, dot (u x) (u y) = dot x y)
    (hv : ∀ x y, dot (v x) (v y) = dot x y) (x y : A) :
    dot (u x) (u y) = dot (v x) (v y) := (hu x y).trans (hv x y).symm

theorem leafBalance (a b r : Int) (edge : a + b = 0) (vertex : a + r = 0)
    (children : r = 0) : b = 0 := by omega

theorem commonSwap (a b x : Bool) : (a != b) = true →
    ((a != x) = true ∨ (b != x) = true) := by
  cases a <;> cases b <;> cases x <;> decide

theorem trade (s t : Int) (h : s*s+t*t ≤ 1000000) : (s+t)*(s+t) ≤ 2000000 := by
  have k : 0 ≤ (s-t)*(s-t) := by
    rcases Int.le_total 0 (s-t) with p|p
    · exact Int.mul_nonneg p p
    · simpa only [Int.neg_mul_neg] using Int.mul_nonneg (Int.neg_nonneg_of_nonpos p) (Int.neg_nonneg_of_nonpos p)
  simp only [Int.sub_mul, Int.mul_sub, Int.add_mul, Int.mul_add] at k ⊢
  omega

theorem bits4 : 2^20 < 1075200 ∧ 1075200 ≤ 2^21 := by decide
theorem bits6 : 2^43 < 16862860541952 ∧ 16862860541952 ≤ 2^44 := by decide
theorem role4 : 2^8 < 2*6*28 ∧ 2^10-1 ≤ 280*14 := by decide
theorem role6 : 2^19 < 2*20*13888 ∧ 2^21-1 ≤ 499968*16 := by decide
theorem joint4 : 560*22 ≤ 2^14 ∧ 2^13 < 560*22 ∧ 560*28 ≤ 2^14 := by decide
theorem joint6 : 2^24 < 999936*25 ∧ 999936*32 ≤ 2^25 := by decide

set_option maxRecDepth 6400
set_option maxHeartbeats 3000000
def matchTest (pairs edges : List (Nat × Nat)) : Bool :=
    pairs.zipIdx.all fun ((_,x),i) => pairs.zipIdx.all fun ((_,y),j) =>
      let a := edges[i]!
      let b := edges[j]!
      i == j || x != y ||
       (a.1 != b.1 && a.1 != b.2 && a.2 != b.1 && a.2 != b.2)
def actors4 : List (Nat × Nat) := [(3, 1), (3, 7), (10, 7), (10, 1), (10, 4), (3, 11), (14, 4), (14, 1), (15, 4), (14, 11), (14, 7), (3, 9), (15, 1), (10, 9)]
def columns4 : List Nat := [1574, 16047, 10784, 1366, 34, 6179, 2080, 258, 1540, 13964, 8704, 1364, 1536, 5760, 512, 1344]
def scripts4 : List (List Nat) := [[1, 3, 6, 9, 11], [3, 11], [0, 4, 12], [0, 2, 4, 6, 9, 12, 13, 14], [0, 4, 11, 12, 15], [3, 4, 11], [3, 7, 11, 12, 14, 15], [1, 5, 9, 12, 13], [3, 7, 11], [14], [12, 14], [3, 4, 6, 11], [1, 5, 9], [2, 6, 14]]
theorem selector4 :
    (scripts4.zipIdx.all fun (w,i) =>
      w.foldl (fun r j => r ^^^ columns4[j]!) 0 == 2^i) = true := by decide
theorem contact4 : matchTest actors4 [(0, 1), (1, 2), (0, 3), (3, 4), (0, 5), (0, 6), (1, 7), (2, 8), (2, 9), (3, 10), (4, 11), (4, 12), (5, 13), (5, 14)] = true := by decide
theorem high4 : matchTest actors4 [(0, 1), (0, 3), (1, 5), (6, 7), (0, 2), (7, 11), (1, 4), (12, 13), (6, 8), (12, 15), (6, 9), (7, 10), (18, 19), (12, 14)] = true := by decide
def actors6 : List (Nat × Nat) := [(14, 52), (14, 1), (35, 1), (35, 52), (14, 7), (62, 52), (14, 4), (35, 7), (63, 52), (62, 7), (62, 4), (62, 1), (63, 4), (35, 3), (63, 1), (63, 3)]
def columns6 : List Nat := [41616, 60054, 0, 6137, 297, 297, 41088, 57476, 0, 4488, 264, 264, 33296, 51730, 0, 6001, 289, 289, 33296, 51730, 0, 6001, 289, 289, 41600, 60036, 0, 6056, 296, 296, 33280, 51712, 0, 5920, 288, 288]
def scripts6 : List (List Nat) := [[4, 28], [0, 1, 24, 25], [0, 1, 12, 13], [4, 16], [0, 24], [10, 28], [0, 3, 4, 24, 27, 28], [3, 4, 15, 16], [4, 10, 16], [6, 24], [6, 9, 10, 24, 27, 28], [6, 7, 24, 25], [3, 4, 9, 10, 15, 16], [0, 3, 4, 12, 15, 16], [0, 1, 6, 7, 12, 13], [0, 6, 12]]
theorem selector6 :
    (scripts6.zipIdx.all fun (w,i) =>
      w.foldl (fun r j => r ^^^ columns6[j]!) 0 == 2^i) = true := by decide
theorem contact6 : matchTest actors6 [(0, 1), (1, 2), (0, 3), (3, 4), (0, 5), (5, 6), (0, 7), (1, 8), (2, 9), (2, 10), (3, 11), (4, 12), (4, 13), (5, 14), (6, 15), (6, 16)] = true := by decide
theorem high6 : matchTest actors6 [(6, 9), (0, 1), (6, 7), (7, 11), (7, 10), (12, 15), (0, 3), (12, 14), (13, 17), (13, 16), (1, 5), (12, 13), (6, 8), (0, 2), (18, 19), (1, 4)] = true := by decide
theorem returnOverlap :
    ([(0,1),(0,3),(1,0),(1,3),(3,0),(3,1)] : List (Nat × Nat)).map
       (fun (x,y) => (x+7-y)%7) = [6,4,1,5,3,2] := by decide
theorem balancedRead : 11 - 9 = 2 ∧ 9*2 = 2*9 ∧ 2*4 ≤ 11 := by decide
theorem paidPhases : 6*3 = 18 ∧ 6*7 = 42 := by decide
theorem cover10 : (List.range 11).all (fun i => (List.range 11).all fun j =>
  (List.range 11).all fun k => decide (0 < i ∧ i < j ∧ j < k ∧ i+j+k ≤ 10 →
    i*j ≤ 10)) = true := by decide
end Price14
