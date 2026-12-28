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
/-- **Sharper: a zero sum of mutually other questions has an odd number** (zero_sum_odd): pair one of them with the sum of
all; it is other to each of the rest and not to itself -/
theorem zero_sum_odd (l : List V) (hl : l ≠ []) (hp : l.Pairwise (fun u v => F.B u v = true))
    (z : total F l = F.zero) : l.length % 2 = 1 := by
  cases l with
  | nil => exact absurd rfl hl
  | cons v rest =>
    have hp' := List.pairwise_cons.mp hp
    have hvv : F.B v v = false := by
      have := F.polar v v; rw [F.self, F.q_zero] at this; revert this; cases F.q v <;> cases F.B v v <;> simp
    have h0 : F.B v (total F (v :: rest)) = false := by rw [z, F.B_symm, B_zero]
    simp only [total] at h0
    rw [F.B_symm, F.B_add, hvv, F.B_symm, B_total F v rest hp'.1] at h0
    simp only [List.length_cons]; revert h0; cases Nat.mod_two_eq_zero_or_one rest.length <;> simp_all <;> omega
/-- **So the number is 1 mod 4, or there are none** (zero_sum_one_mod_four) -/
theorem zero_sum_one_mod_four (l : List V) (hl : l ≠ []) (hq : ∀ v, v ∈ l → F.q v = false)
    (hp : l.Pairwise (fun u v => F.B u v = true)) (z : total F l = F.zero) : l.length % 4 = 1 := by
  have h1 := zero_sum_count F l hq hp z; have h2 := zero_sum_odd F l hl hp z; omega
/-! **Charges are such a form.** Obl.lean's definitions, copied word for word (its B is Bc here): a charge on many wires
is a swap and a mark on each; own is its `change` with itself, BB the `change` between two. -/
abbrev C := Bool × Bool
def Bc (u v : C) : Bool := (u.1 && v.2) ^^ (u.2 && v.1)
def plus (u v : C) : C := (u.1 ^^ v.1, u.2 ^^ v.2)
def left (u v : C) : Bool := u.2 && v.1
abbrev Many := Nat → C
def padd (u v : Many) : Many := fun i => plus (u i) (v i)
def own : Nat → Many → Bool
  | 0, _ => false
  | n+1, u => own n u ^^ left (u n) (u n)
def BB : Nat → Many → Many → Bool
  | 0, _, _ => false
  | n+1, u, v => BB n u v ^^ Bc (u n) (v n)
theorem own_add : ∀ n u v, own n (padd u v) = (own n u ^^ own n v ^^ BB n u v)
  | 0, _, _ => rfl
  | n+1, u, v => by
    simp only [own, BB, own_add n u v, padd]
    generalize own n u = a; generalize own n v = b; generalize BB n u v = c
    obtain ⟨p, q⟩ := u n; obtain ⟨r, t⟩ := v n
    revert a b c p q r t; decide
theorem BB_add : ∀ n u v w, BB n (padd u v) w = (BB n u w ^^ BB n v w)
  | 0, _, _, _ => rfl
  | n+1, u, v, w => by
    simp only [BB, BB_add n u v w, padd]
    generalize BB n u w = a; generalize BB n v w = b
    obtain ⟨p, q⟩ := u n; obtain ⟨r, t⟩ := v n; obtain ⟨x, y⟩ := w n
    revert a b p q r t x y; decide
theorem BB_symm : ∀ n u v, BB n u v = BB n v u
  | 0, _, _ => rfl
  | n+1, u, v => by
    simp only [BB, BB_symm n u v]
    generalize BB n v u = a; obtain ⟨p, q⟩ := u n; obtain ⟨r, t⟩ := v n; revert a p q r t; decide
theorem own_zero : ∀ n, own n (fun _ => (false, false)) = false
  | 0 => rfl
  | n+1 => by simp only [own, own_zero n, left]; decide
/-- **The charges on n wires, with own and other, are a form** (charges) -/
def charges (n : Nat) : Form Many where
  add := padd
  zero := fun _ => (false, false)
  assoc := by intro a b c; funext i; simp only [padd, plus]; obtain ⟨p, q⟩ := a i; obtain ⟨r, t⟩ := b i; obtain ⟨x, y⟩ := c i; revert p q r t x y; decide
  comm := by intro a b; funext i; simp only [padd, plus]; obtain ⟨p, q⟩ := a i; obtain ⟨r, t⟩ := b i; revert p q r t; decide
  zero_add := by intro a; funext i; simp only [padd, plus]; obtain ⟨p, q⟩ := a i; revert p q; decide
  self := by intro a; funext i; simp only [padd, plus]; obtain ⟨p, q⟩ := a i; revert p q; decide
  q := own n
  B := BB n
  q_zero := own_zero n
  polar := fun u v => own_add n u v
  B_symm := BB_symm n
  B_add := BB_add n
/-- **For charges** (charges_zero_sum): on any number of wires, mutually other questions whose swaps and marks all cancel
are 1 mod 4 in number, or none. (six_cannot in Obl.lean is stronger for six: there only the swaps need to cancel.) -/
theorem charges_zero_sum (n : Nat) (l : List Many) (hl : l ≠ []) (hq : ∀ v, v ∈ l → own n v = false)
    (hp : l.Pairwise (fun u v => BB n u v = true)) (z : total (charges n) l = fun _ => (false, false)) :
    l.length % 4 = 1 :=
  zero_sum_one_mod_four (charges n) l hl hq hp z
/-- **For charges** (charges_step): the step of the Arf count holds for charges, on any number of wires -/
theorem charges_step (n : Nat) (u v w : Many) (c : Bool) (qu : own n u = c) (qv : own n v = c) (qw : own n w = c)
    (uv : BB n u v = true) (uw : BB n u w = true) (vw : BB n v w = true) :
    BB n (padd w (padd u v)) u = false ∧ BB n (padd w (padd u v)) v = false ∧ own n (padd w (padd u v)) = !c :=
  step (charges n) u v w c qu qv qw uv uw vw
end Axes
#print axioms Axes.q_total
#print axioms Axes.zero_sum_count
#print axioms Axes.step
#print axioms Axes.step_other
#print axioms Axes.zero_sum_odd
#print axioms Axes.zero_sum_one_mod_four
#print axioms Axes.charges_zero_sum
#print axioms Axes.charges_step
