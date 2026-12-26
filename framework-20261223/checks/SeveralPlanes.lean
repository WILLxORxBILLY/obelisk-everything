/-! # Several charge planes (step 66). Lean 4.15.0 core, no Mathlib.
F8: "The four-charge plane is its r = 2 building block." A profile on several planes is a list of meanings, one for each plane: neither 00,
u 10, v 01, u+v 11 (F5). Different planes are silent to each other. -/
set_option autoImplicit false
set_option linter.unusedVariables false
set_option maxRecDepth 100000
namespace SeveralPlanes
abbrev M := Bool × Bool
def add1 (x y : M) : M := (xor x.1 y.1, xor x.2 y.2)
def B1 (x y : M) : Bool := xor (x.1 && y.2) (x.2 && y.1)
/-- the meaning is something, not "neither" -/
def some1 (x : M) : Bool := x.1 || x.2
def add : List M → List M → List M
  | x :: xs, y :: ys => add1 x y :: add xs ys
  | _, _ => []
def B : List M → List M → Bool
  | x :: xs, y :: ys => xor (B1 x y) (B xs ys)
  | _, _ => false
/-- the profile is not neither on an odd number of planes -/
def oddPlanes : List M → Bool
  | [] => false
  | x :: xs => xor (some1 x) (oddPlanes xs)

/-- **1. Charge counts planes by twos.** "Not neither on an odd number of planes" is a charge of step 23, for any number of planes: it obeys
q(x + y) = q x + q y + B x y, and it is 1 on every started item. -/
theorem odd_planes_is_the_charge : ∀ x y : List M, x.length = y.length →
    oddPlanes (add x y) = xor (xor (oddPlanes x) (oddPlanes y)) (B x y)
  | [], [], _ => rfl
  | [], _ :: _, h => by simp at h
  | _ :: _, [], h => by simp at h
  | (a, b) :: xs, (c, d) :: ys, h => by
      have ih := odd_planes_is_the_charge xs ys (by simpa using h)
      show xor (some1 (add1 (a, b) (c, d))) (oddPlanes (add xs ys)) = _
      rw [ih]
      show xor (some1 (add1 (a, b) (c, d))) _ = xor (xor (xor (some1 (a, b)) (oddPlanes xs)) (xor (some1 (c, d)) (oddPlanes ys)))
        (xor (B1 (a, b) (c, d)) (B xs ys))
      generalize oddPlanes xs = p; generalize oddPlanes ys = q; generalize B xs ys = r
      cases a <;> cases b <;> cases c <;> cases d <;> cases p <;> cases q <;> cases r <;> rfl

/-- **2.** A profile on exactly one plane is charged. -/
theorem one_plane_alone_is_charged (x : M) (n : Nat) (h : some1 x = true) :
    oddPlanes (x :: List.replicate n (false, false)) = true := by
  have z : ∀ n, oddPlanes (List.replicate n (false, false)) = false := by
    intro n; induction n with
    | zero => rfl
    | succ n ih => show xor (some1 (false, false)) _ = false; rw [ih]; rfl
  show xor (some1 x) _ = true; rw [h, z]; rfl
/-- With two planes, every uncharged profile except neither is on both. -/
theorem uncharged_needs_both_planes : ∀ a b c d : Bool, oddPlanes [(a, b), (c, d)] = false →
    (a || b || c || d) = true → some1 (a, b) = true ∧ some1 (c, d) = true := by decide
/-- Two planes give two independent profiles for a silent set. -/
theorem two_planes_hold_two : B [(true, false), (true, false)] [(false, true), (false, true)] = false ∧
    oddPlanes [(true, false), (true, false)] = false ∧ oddPlanes [(false, true), (false, true)] = false := by decide

/-- **3. No table of fixed signs fits the nine uncharged profiles of two planes.** `a i j` is the sign (true = −1) of "meaning i at one, meaning j
at the other". The three even matchings must multiply to +1 and the three odd ones to −1 (step 26a). No table does it. -/
theorem no_table_for_the_nine : ∀ a00 a01 a02 a10 a11 a12 a20 a21 a22 : Bool,
    ¬ (xor (xor a00 a11) a22 = false ∧ xor (xor a01 a12) a20 = false ∧ xor (xor a02 a10) a21 = false ∧
       xor (xor a00 a12) a21 = true ∧ xor (xor a01 a10) a22 = true ∧ xor (xor a02 a11) a20 = true) := by decide

/-! ## 4. Full silent sets of two planes. Words of one plane: a sign and one of 1, u, v, c = u·v. -/
abbrev W := Bool × Fin 4
/-- signs and products of 1, u, v, c: rows x, columns y -/
def signs : List Bool := [false, false, false, false,  false, true, false, true,  false, true, true, false,  false, false, true, true]
def prods : List (Fin 4) := [0, 1, 2, 3,  1, 0, 3, 2,  2, 3, 0, 1,  3, 2, 1, 0]
def mul (p q : W) : W :=
  (xor (xor p.1 q.1) (signs.getD (4 * p.2.val + q.2.val) false), prods.getD (4 * p.2.val + q.2.val) 0)
/-- it is the quaternion table: u·v = c, v·c = u, c·u = v, squares -1, and it is associative -/
theorem quaternion_table : mul (false, 1) (false, 2) = (false, 3) ∧ mul (false, 2) (false, 3) = (false, 1) ∧
    mul (false, 3) (false, 1) = (false, 2) ∧ mul (false, 1) (false, 1) = (true, 0) ∧ mul (false, 2) (false, 2) = (true, 0) ∧
    mul (false, 3) (false, 3) = (true, 0) ∧
    ∀ x y z : Fin 4, mul (mul (false, x) (false, y)) (false, z) = mul (false, x) (mul (false, y) (false, z)) := by decide
/-- Send u, v, c to signed words f u, f v, f c. -/
def ext (fu fv fc : W) (p : W) : W :=
  let f := [((false, 0) : W), fu, fv, fc].getD p.2.val (false, 0)
  (xor p.1 f.1, f.2)
/-- "u with f u", "v with f v" and "c with f c" are together in a full silent set, with consistent signs, exactly when f keeps every product. -/
def signRule (fu fv fc : W) : Bool := mul (mul fu fv) fc == (true, 0)
def keepsProducts (fu fv fc : W) : Bool :=
  [false, true].all fun s => (List.finRange 4).all fun x => [false, true].all fun t => (List.finRange 4).all fun y =>
    ext fu fv fc (mul (s, x) (t, y)) == mul (ext fu fv fc (s, x)) (ext fu fv fc (t, y))
theorem full_set_is_a_matching : ∀ (a b c : Fin 4) (s t r : Bool), a ≠ 0 → b ≠ 0 → c ≠ 0 → a ≠ b → b ≠ c → a ≠ c →
    signRule (s, a) (t, b) (r, c) = keepsProducts (s, a) (t, b) (r, c) := by decide +kernel
/-- There are 24. -/
theorem twenty_four : ((List.finRange 4).flatMap fun a => (List.finRange 4).flatMap fun b => (List.finRange 4).flatMap fun c =>
    [false, true].flatMap fun s => [false, true].flatMap fun t => [false, true].filter fun r =>
      a != 0 && b != 0 && c != 0 && a != b && b != c && a != c && signRule (s, a) (t, b) (r, c)).length = 24 := by decide

end SeveralPlanes
#print axioms SeveralPlanes.odd_planes_is_the_charge
#print axioms SeveralPlanes.one_plane_alone_is_charged
#print axioms SeveralPlanes.uncharged_needs_both_planes
#print axioms SeveralPlanes.two_planes_hold_two
#print axioms SeveralPlanes.no_table_for_the_nine
#print axioms SeveralPlanes.full_set_is_a_matching
#print axioms SeveralPlanes.twenty_four
#print axioms SeveralPlanes.quaternion_table
