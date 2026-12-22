import Sharp
/-! The same flat decoder checks both arbitrary lines and two-by-two
rectangles. Finite checks concern per-letter rules. Induction handles
arbitrarily long words. -/
namespace Otherness.Sharp
set_option maxHeartbeats 0
set_option maxRecDepth 20000

def axis (b : Bool) (e : Int) : Int :=
  let n := if b then (5:Int) else 1
  if e = n then 1 else if e = -n then -1 else 0

def total (b : Bool) : List Int → Int
  | [] => 0
  | e :: es => axis b e + total b es

def silent (l : List Int) : Prop := total false l = 0 ∧ total true l = 0

theorem bounds : ∀ (c : Choice) (i j : Letter),
    let e := entry c i j
    (-1 ≤ axis false e ∧ axis false e ≤ 1) ∧
    e = axis false e + 5 * axis true e := by decide +kernel

def grid (c : Choice) (t : Test) : List Int :=
  [entry c t.i t.k, entry c t.i t.l, entry c t.j t.k, entry c t.j t.l]

theorem square_exact (c : Choice) (t : Test) : dark c t = true ↔ silent (grid c t) := by
  have h₁ := bounds c t.i t.k
  have h₂ := bounds c t.i t.l
  have h₃ := bounds c t.j t.k
  have h₄ := bounds c t.j t.l
  simp only [dark,beq_iff_eq,silent,grid,total]
  omega

def line (c : Choice) (row : Bool) (i j : Letter) :=
  if row then entry c i j else entry c j i

theorem orientations : ∀ (c : Choice) (r : Bool) (i : Letter) (b : Bool),
    ∃ f : Bool, ∀ j : Letter,
    axis b (line c r i j) =
      if f then -axis b (line target r i j) else axis b (line target r i j) := by
  decide +kernel

theorem line_axis (c : Choice) (r : Bool) (i : Letter) (b : Bool) (w : List Letter) :
    total b (w.map (line c r i)) = 0 ↔ total b (w.map (line target r i)) = 0 := by
  obtain ⟨f,h⟩ := orientations c r i b
  have eq : total b (w.map (line c r i)) =
      if f then -total b (w.map (line target r i)) else total b (w.map (line target r i)) := by
    induction w with
    | nil => cases f <;> simp [total]
    | cons x xs ih =>
      simp only [List.map_cons,total,h,ih]
      cases f <;> simp <;> omega
  rw [eq]
  cases f <;> simp

theorem every_line (c : Choice) (r : Bool) (i : Letter) (w : List Letter) :
    silent (w.map (line c r i)) ↔ silent (w.map (line target r i)) :=
  and_congr (line_axis c r i false w) (line_axis c r i true w)

theorem range_at_a : ∀ (c : Choice) (i j : Letter), ∃ k : Letter,
    entry c i j = entry c 0 k := by decide +kernel

theorem anchored : ∀ (c : Choice) (k : Letter), entry c 0 k = entry target 0 k := by decide +kernel

theorem separated : ∀ c d : Choice,
    (entry c 1 0 = entry d 1 0 ∧ entry c 2 1 = entry d 2 1 ∧
     entry c 2 3 = entry d 2 3 ∧ entry c 3 2 = entry d 3 2) → c = d := by decide +kernel

theorem no_renaming {c d : Choice} (e : Int → Int)
    (h : ∀ i j : Letter, e (entry c i j) = entry d i j) : c = d := by
  have eq (i j : Letter) : entry c i j = entry d i j := by
    obtain ⟨k,hk⟩ := range_at_a c i j
    rw [← h i j,hk,h 0 k,anchored c,anchored d]
  exact separated c d ⟨eq _ _,eq _ _,eq _ _,eq _ _⟩

end Otherness.Sharp
#print axioms Otherness.Sharp.square_exact
#print axioms Otherness.Sharp.every_line
#print axioms Otherness.Sharp.no_renaming
