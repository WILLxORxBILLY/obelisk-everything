/- Agent-written, 2026-12-26. The algebra behind the axis counts of steps 25 and 26, from `change` alone. A charge's own
change (q, `own` in Obl.lean) and the change between two charges (B, `other`) obey own_add: q(u+v) = q u + q v + B u v,
with + the sum of two answers (xor). A question is a charge with q = false. Mutually other questions: B = true between any
two. These are the facts the Arf invariant is built from; with the classical Arf theory they give the count for every
number of wires (README, "How many axes"). -/
import Init
set_option autoImplicit false
set_option linter.unusedSimpArgs false
namespace Axes
structure Form (V : Type) where
  add : V → V → V
  zero : V
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  zero_add : ∀ a, add zero a = a
  self : ∀ a, add a a = zero
  q : V → Bool
  B : V → V → Bool
  q_zero : q zero = false
  polar : ∀ u v, q (add u v) = xor (xor (q u) (q v)) (B u v)
  B_symm : ∀ u v, B u v = B v u
  B_add : ∀ u v w, B (add u v) w = xor (B u w) (B v w)
variable {V : Type} (F : Form V)
def total : List V → V | [] => F.zero | v :: l => F.add v (total l)
theorem B_zero (w : V) : F.B F.zero w = false := by
  have h := F.B_add F.zero F.zero w; rw [F.zero_add] at h; revert h; cases F.B F.zero w <;> simp
theorem B_total (v : V) (l : List V) (h : ∀ w, w ∈ l → F.B v w = true) :
    F.B v (total F l) = (l.length % 2 == 1) := by
  induction l with
  | nil => simp [total, F.B_symm v, B_zero]
  | cons w l ih =>
    simp only [total]; rw [F.B_symm, F.B_add, F.B_symm w, F.B_symm _ v, h w (List.mem_cons_self ..),
      ih (fun u m => h u (List.mem_cons_of_mem _ m))]
    simp only [List.length_cons]; cases Nat.mod_two_eq_zero_or_one l.length <;> simp_all <;> omega
/-- k (k-1)/2, mod 2, counted up one at a time -/
def tri : Nat → Bool | 0 => false | k + 1 => xor (tri k) (k % 2 == 1)
theorem tri_four (k : Nat) : tri (k + 4) = tri k := by
  simp only [tri]; cases Nat.mod_two_eq_zero_or_one k <;> rename_i h <;>
    simp [h, Nat.add_mod] <;> cases tri k <;> simp_all <;> omega
theorem tri_mod (k : Nat) : tri k = (k % 4 == 2 || k % 4 == 3) := by
  induction k using Nat.strongRecOn with
  | _ k ih =>
    match k with
    | 0 => rfl | 1 => rfl | 2 => rfl | 3 => rfl
    | k + 4 => rw [tri_four, ih k (by omega)]; simp [Nat.add_mod]
/-- **The own change of a sum of mutually other questions is fixed by their number alone**: k (k-1)/2, mod 2 -/
theorem q_total (l : List V) (hq : ∀ v, v ∈ l → F.q v = false) (hp : l.Pairwise (fun u v => F.B u v = true)) :
    F.q (total F l) = tri l.length := by
  induction l with
  | nil => simp [total, F.q_zero, tri]
  | cons v l ih =>
    have hp' := List.pairwise_cons.mp hp
    simp only [total, List.length_cons, tri]
    rw [F.polar, hq v (List.mem_cons_self ..), ih (fun u m => hq u (List.mem_cons_of_mem _ m)) hp'.2, B_total F v l hp'.1]
    simp
/-- **Mutually other questions that add up to nothing are 0 or 1, mod 4, in number.** This is six_cannot (Obl.lean) for any
number: 6 is 2 mod 4 -/
theorem zero_sum_count (l : List V) (hq : ∀ v, v ∈ l → F.q v = false) (hp : l.Pairwise (fun u v => F.B u v = true))
    (z : total F l = F.zero) : l.length % 4 = 0 ∨ l.length % 4 = 1 := by
  have h := q_total F l hq hp; rw [z, F.q_zero, tri_mod] at h
  have h2 : ¬ (l.length % 4 = 2) := by intro e; rw [e] at h; simp at h
  have h3 : ¬ (l.length % 4 = 3) := by intro e; rw [e] at h; simp at h
  omega
/-- **The step of the Arf count** (the projection): from mutually other u, v, w with the same own change c, w turned by
u + v is other to neither u nor v, and its own change is the opposite of c. Two such stay other to each other. So pairs taken
off in turn have own change c, then not c, then c: the Arf invariant of k mutually other questions repeats every 8 -/
theorem step (u v w : V) (c : Bool) (qu : F.q u = c) (qv : F.q v = c) (qw : F.q w = c)
    (uv : F.B u v = true) (uw : F.B u w = true) (vw : F.B v w = true) :
    F.B (F.add w (F.add u v)) u = false ∧ F.B (F.add w (F.add u v)) v = false ∧ F.q (F.add w (F.add u v)) = !c := by
  have uu : F.B u u = false := by have := F.polar u u; rw [F.self, F.q_zero] at this; revert this; cases F.q u <;> cases F.B u u <;> simp
  have vv : F.B v v = false := by have := F.polar v v; rw [F.self, F.q_zero] at this; revert this; cases F.q v <;> cases F.B v v <;> simp
  refine ⟨?_, ?_, ?_⟩
  · rw [F.B_add, F.B_add, uu, F.B_symm w u, uw, F.B_symm v u, uv]; rfl
  · rw [F.B_add, F.B_add, vv, F.B_symm w v, vw, uv]; rfl
  · rw [F.polar, F.polar, F.B_symm w (F.add u v), F.B_add, qu, qv, qw, uv, uw, vw]; cases c <;> rfl
theorem step_other (u v w x : V) (uv : F.B u v = true) (uw : F.B u w = true) (vw : F.B v w = true)
    (ux : F.B u x = true) (vx : F.B v x = true) (wx : F.B w x = true) :
    F.B (F.add w (F.add u v)) (F.add x (F.add u v)) = true := by
  have uu : ∀ y, F.B y y = false := by
    intro y; have := F.polar y y; rw [F.self, F.q_zero] at this; revert this; cases F.q y <;> cases F.B y y <;> simp
  simp only [F.B_add, F.B_symm _ (F.add _ _)]
  simp only [F.B_add, uu, F.B_symm x w, wx, F.B_symm x u, ux, F.B_symm x v, vx, F.B_symm w u, uw, F.B_symm w v, vw,
    F.B_symm v u, uv]
  rfl
end Axes
#print axioms Axes.q_total
#print axioms Axes.zero_sum_count
#print axioms Axes.step
#print axioms Axes.step_other
