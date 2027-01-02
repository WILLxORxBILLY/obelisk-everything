/-! The finite ghost model: exact laws. Lean 4.36.0 core only, no imports, no `sorry`.
Companion to `ghost_model.py` and `turok-obelisk-ghost-model.md`. -/
namespace GhostModel
open Lean.Grind

/-! ## 1. One ghost cell: the three regions decide -/
structure C (α : Type) where
  (re im : α)
structure M (α : Type) where
  (a b c d : C α)
section Ring
variable {α : Type} [CommRing α]
def add (x y : C α) : C α := ⟨x.re+y.re, x.im+y.im⟩
def cm (x y : C α) : C α := ⟨x.re*y.re - x.im*y.im, x.re*y.im + x.im*y.re⟩
def cj (x : C α) : C α := ⟨x.re, -x.im⟩
def neg (x : C α) : C α := ⟨-x.re, -x.im⟩
def mul (A B : M α) : M α :=
  ⟨add (cm A.a B.a) (cm A.b B.c), add (cm A.a B.b) (cm A.b B.d),
   add (cm A.c B.a) (cm A.d B.c), add (cm A.c B.b) (cm A.d B.d)⟩
/-- Krein adjoint for the length diag(1,−1). -/
def dag (A : M α) : M α := ⟨cj A.a, neg (cj A.c), neg (cj A.b), cj A.d⟩
def tr (A : M α) : C α := add A.a A.d
/-- `T = zZ + i(xX + yY)`: the general self-adjoint traceless label operator. -/
def T (z x y : α) : M α := ⟨⟨z,0⟩, ⟨y,x⟩, ⟨-y,x⟩, ⟨-z,0⟩⟩
/-- `a + bT`, `a` and `b` complex: every process on a cell that carries only `T`. -/
def proc (a b : C α) (z x y : α) : M α :=
  ⟨add a (cm b ⟨z,0⟩), cm b ⟨y,x⟩, cm b ⟨-y,x⟩, add a (cm b ⟨-z,0⟩)⟩
/-- Obelisk's form: exterior `q > 0`, boundary `q = 0`, interior `q < 0`. -/
def q (z x y : α) : α := z^2 - x^2 - y^2

theorem T_self_adjoint (z x y : α) : dag (T z x y) = T z x y := by
  simp only [dag, T, cj, neg, M.mk.injEq, C.mk.injEq]; grind
/-- `T² = q · 1`. -/
theorem T_square (z x y : α) :
    mul (T z x y) (T z x y) = ⟨⟨q z x y,0⟩,⟨0,0⟩,⟨0,0⟩,⟨q z x y,0⟩⟩ := by
  simp only [mul, T, cm, add, q, M.mk.injEq, C.mk.injEq]; grind
/-- **The cell law.** `tr(A†A) = 2(|a|² + q|b|²)`. -/
theorem cell_law (a b : C α) (z x y : α) :
    tr (mul (dag (proc a b z x y)) (proc a b z x y)) =
      ⟨2*((a.re^2+a.im^2) + q z x y * (b.re^2+b.im^2)), 0⟩ := by
  simp only [tr, mul, dag, proc, cm, cj, neg, add, q, C.mk.injEq]; grind
/-- Pushed off the boundary point (1,1,0) by ε(z,x,y), the region is set at first order by z − x. -/
theorem off_the_boundary (e z x y : α) :
    q (1+e*z) (1+e*x) (e*y) = 2*e*(z-x) + e^2 * q z x y := by
  simp only [q]; grind
end Ring

/-- Probability of the process `a + bT`, up to the factor 2. -/
def P (a b : C Rat) (z x y : Rat) : Rat := (a.re^2+a.im^2) + q z x y * (b.re^2+b.im^2)

theorem sq_nonneg' (r : Rat) : 0 ≤ r^2 := by
  have h : r^2 = r*r := by grind
  rw [h]
  rcases Std.le_total (a := (0:Rat)) (b := r) with h | h
  · exact Rat.mul_nonneg h h
  · have : r*r = (-r)*(-r) := by grind
    rw [this]; exact Rat.mul_nonneg (by grind) (by grind)

/-- **Safe exactly on the exterior and the boundary.** -/
theorem safe_iff (z x y : Rat) : (∀ a b, 0 ≤ P a b z x y) ↔ 0 ≤ q z x y := by
  constructor
  · intro h; have := h ⟨0,0⟩ ⟨1,0⟩; simp only [P] at this; grind
  · intro h a b
    have h1 := sq_nonneg' a.re; have h2 := sq_nonneg' a.im
    have h3 : 0 ≤ q z x y * (b.re^2+b.im^2) :=
      Rat.mul_nonneg h (by have := sq_nonneg' b.re; have := sq_nonneg' b.im; grind)
    simp only [P]; grind

theorem two_squares_neg (u v : Rat) (h : ¬(u = 0 ∧ v = 0)) : (0:Rat)^2 - u^2 - v^2 < 0 := by
  have pz : ∀ r : Rat, r^2 = 0 → r = 0 := by
    intro r hr; have : r*r = 0 := by grind
    rcases Rat.mul_eq_zero.mp this with h | h <;> exact h
  have h1 := sq_nonneg' u; have h2 := sq_nonneg' v
  have h3 : ¬(u^2 = 0 ∧ v^2 = 0) := fun e => h ⟨pz u e.1, pz v e.2⟩
  have h0 : (0:Rat)^2 = 0 := by grind
  rw [h0]; generalize u^2 = U at *; generalize v^2 = V at *; clear pz h
  by_cases hU : U = 0
  · have : V ≠ 0 := fun e => h3 ⟨hU, e⟩
    grind
  · grind

/-- **One cell carries one question.** Any two label operators that are not parallel have a
combination in the interior, so some process has negative probability. -/
theorem two_axes_fail (z x y z' x' y' : Rat)
    (h : ∀ s t : Rat, s*z+t*z' = 0 → s*x+t*x' = 0 → s*y+t*y' = 0 → s = 0 ∧ t = 0) :
    ∃ s t, q (s*z+t*z') (s*x+t*x') (s*y+t*y') < 0 := by
  have key : ∀ s t : Rat, s*z+t*z' = 0 → ¬(s = 0 ∧ t = 0) →
      q (s*z+t*z') (s*x+t*x') (s*y+t*y') < 0 := by
    intro s t h0 hne
    simp only [q, h0]
    exact two_squares_neg _ _ (fun e => hne (h s t h0 e.1 e.2))
  by_cases hz : z = 0 ∧ z' = 0
  · exact ⟨1, 0, key 1 0 (by rw [hz.1, hz.2]; grind) (fun e => absurd e.1 (by decide))⟩
  · exact ⟨z', -z, key z' (-z) (by grind) (fun e => hz ⟨by have := e.2; grind, e.1⟩)⟩

/-! ## 2. Turn against push, and words -/
/-- A word other to ghost parity does not turn (c²+s²=1); it pushes (c²−s²=1). The total is still 1,
so the word's own share is negative and the "nothing happened" share is above 1. -/
theorem push_total (c s : Rat) (h : c^2 - s^2 = 1) (hs : s ≠ 0) :
    c^2 + (-(s^2)) = 1 ∧ -(s^2) < 0 ∧ 1 < c^2 := by
  have h0 := sq_nonneg' s
  have h1 : s^2 ≠ 0 := by
    intro e; have : s*s = 0 := by grind
    rcases Rat.mul_eq_zero.mp this with h | h <;> exact hs h
  refine ⟨by grind, by grind, by grind⟩

abbrev Word := List (Bool × Bool)
/-- Obelisk's comparison of words. -/
def B : Word → Word → Bool
  | (a,b)::u, (c,d)::v => ((a && d) ^^ (b && c)) ^^ B u v
  | _, _ => false
/-- Signed weight of an operator given by its real amounts on words. -/
def weight (k : Word) : List (Word × Rat) → Rat
  | [] => 0
  | (w, r) :: l => (if B w k then -(r^2) else r^2) + weight k l
/-- **A family of words is safe exactly when every word in it is silent to the ghost parity.** -/
theorem words_safe_iff (k : Word) (V : Word → Prop) :
    (∀ l : List (Word × Rat), (∀ p ∈ l, V p.1) → 0 ≤ weight k l) ↔ ∀ w, V w → B w k = false := by
  constructor
  · intro h w hw
    have := h [(w, 1)] (by simpa using hw)
    cases hb : B w k
    · rfl
    · simp only [weight, hb, if_true] at this; exfalso; grind
  · intro h l
    induction l with
    | nil => intro _; simp [weight]
    | cons p l ih =>
      intro hl
      have h1 := h p.1 (hl p (by simp))
      have h2 := ih (fun p' hp' => hl p' (by simp [hp']))
      have h3 := sq_nonneg' p.2
      simp only [weight, h1]; simp; grind

/-! ## 3. Turok's field: `(p²)² − b p² + c` -/
/-- Traceless part of the companion mass matrix, doubled: `2C − b`. Its square is `b² − 4c`. -/
theorem field_region (b c : Rat) :
    let t : Rat × Rat × Rat × Rat := (-b, 2, -2*c, b)
    (t.1*t.1+t.2.1*t.2.2.1, t.1*t.2.1+t.2.1*t.2.2.2,
     t.2.2.1*t.1+t.2.2.2*t.2.2.1, t.2.2.1*t.2.1+t.2.2.2*t.2.2.2) = (b^2-4*c, 0, 0, b^2-4*c) := by
  simp only [Prod.mk.injEq]; refine ⟨by grind, by grind, by grind, by grind⟩
/-- With shift symmetry there is no term `c`, and the field is never in the interior. -/
theorem shift_symmetry_protects (b : Rat) : 0 ≤ b^2 - 4*0 := by have := sq_nonneg' b; grind
/-- At `b = 0` it is on the boundary, and any `c > 0` puts it in the interior. -/
theorem box_squared_is_boundary : (0:Rat)^2 - 4*0 = 0 ∧ ∀ c : Rat, 0 < c → (0:Rat)^2 - 4*c < 0 := by
  constructor
  · grind
  · intro c h; grind

/-! ## 4. A ghost sector performs transposition -/
abbrev G := Int × Int
def gm (x y : G) : G := (x.1*y.1 - x.2*y.2, x.1*y.2 + x.2*y.1)
def ga (x y : G) : G := (x.1+y.1, x.2+y.2)
/-- Entry of a word on four cells (cell 3 = the seen place, cells 2,1,0 = labels). `x`, `z` are bit
masks; the entry of X^x Z^z at (i,j) is (−1)^{z·j} when i = j xor x. -/
def par (n : Nat) : Bool := (n.testBit 0 ^^ n.testBit 1) ^^ (n.testBit 2 ^^ n.testBit 3)
def w (x z i j : Nat) : Int := if i = j ^^^ x then (if par (z &&& j) then -1 else 1) else 0
/-- √2·S = 1⊗X₁ + X⊗Z₁ + Z⊗Z₁Z₃ + Y⊗X₁Z₂, with Y = i·XZ. -/
def S (i j : Nat) : G := (w 4 0 i j + w 8 4 i j + w 0 13 i j, w 12 10 i j)
/-- Krein adjoint for ghost parity X₂ (flip of bit 1). -/
def Sd (i j : Nat) : G := let s := S (j ^^^ 2) (i ^^^ 2); (s.1, -s.2)
def sum (n : Nat) (f : Nat → G) : G := (List.range n).foldl (fun a k => ga a (f k)) (0,0)
/-- S is Krein-unitary: (√2S)†(√2S) = 2. -/
theorem S_unitary : ((List.range 16).all fun i => (List.range 16).all fun j =>
    sum 16 (fun k => gm (Sd i k) (S k j)) == (if i = j then (2,0) else (0,0))) = true := by
  decide +kernel
/-- What is seen: a ↦ aᵀ. On the matrix unit E_ab the answer at (c,d) is 16·δ(c=b)δ(d=a),
where 16 = 2 (from √2·√2) × 8 (label states). -/
theorem ghosts_transpose : ((List.range 2).all fun a => (List.range 2).all fun b =>
    (List.range 2).all fun c => (List.range 2).all fun d =>
      sum 8 (fun l => sum 8 (fun l' => gm (S (8*c+l) (8*a+l')) (Sd (8*b+l') (8*d+l)))) ==
        (if c = b ∧ d = a then (16,0) else (0,0))) = true := by
  decide +kernel
/-- With an entangled reference, transposition gives the singlet the value −2/4 = −1/2. -/
theorem singlet_negative :
    let v : Nat → Nat → Int := fun c r => if c = r then 0 else if c = 0 then 1 else -1
    ((List.range 2).foldl (fun s c => (List.range 2).foldl (fun s r => (List.range 2).foldl
      (fun s d => (List.range 2).foldl (fun s t =>
        s + v c r * (if c = t ∧ d = r then 1 else 0) * v d t) s) s) s) 0) = -2 := by decide
end GhostModel
#print axioms GhostModel.T_self_adjoint
#print axioms GhostModel.T_square
#print axioms GhostModel.cell_law
#print axioms GhostModel.off_the_boundary
#print axioms GhostModel.sq_nonneg'
#print axioms GhostModel.safe_iff
#print axioms GhostModel.two_squares_neg
#print axioms GhostModel.two_axes_fail
#print axioms GhostModel.push_total
#print axioms GhostModel.words_safe_iff
#print axioms GhostModel.field_region
#print axioms GhostModel.shift_symmetry_protects
#print axioms GhostModel.box_squared_is_boundary
#print axioms GhostModel.S_unitary
#print axioms GhostModel.ghosts_transpose
#print axioms GhostModel.singlet_negative
