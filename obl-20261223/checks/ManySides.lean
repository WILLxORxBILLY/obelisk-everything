/- Agent-written, 2026-12-30. An audit of DERIVATION steps 19 to 28 (table row "19 to 28"). Every result named there in
brackets is a Lean theorem (Obl.lean and the files the row lists). Three claims were checked only by number. Here they are
proved:
- Step 22, a port of any number of wires (two_of_port): with three wires or more, two wires always agree and hold no link;
  with two, they are the linked shared state. Before, counted for 3 to 8 wires (many_sides_checks.py).
- Step 25, the sphere on four wires (sphere4): the nine mutually other questions on four wires (axes_questions, axes_other),
  X and Z among them, are a full frame: the squares of the nine leans add up to the square of the whole, for every state.
  Before, checked on 300 random states (third_axis_checks.py). This is the eight-square identity (Degen's, the norm of the
  octonions) written as charges; that name is adjacent, nothing here uses it.
- Step 27, leaving one by one, for any number of sides (leave_one_by_one): from the state made of `change`, after any number
  of sides leave, at any places, each asking itself along any direction, "both together" is forced, to -1, on every two that
  remain (agreed_forced, leave_agreed); the weight is kept up to the size of each direction (leave_weight). Before, checked
  for 3 to 7 sides (step_checks.py). Each state stays nonzero as long as each direction is nonzero (leave_weight).
- Step 25, three wires (five_axes_other): Obl.lean's five axes on three wires, used by its five_axes, are questions and every
  two are other. Before, five_axes did not check this.
- Step 22, copying (copy_forced): a forced answer on one wire, copied by `other` onto each of any number of blank wires,
  leaves every wire forced at it.
two_of_port is stated for the first two wires; the port's amount depends only on whether all wires agree, so it is the same
for any two (by its definition, not a separate theorem). -/
set_option autoImplicit false
namespace PortN
/-- A free answer on a port of wires (step 22): amount 1 on the cases where every wire gives the same answer -/
def port : List Bool → Int
  | [] => 1
  | [_] => 1
  | a :: y :: x => if y = a then port (a :: x) else 0
def allL : Nat → List (List Bool)
  | 0 => [[]]
  | m + 1 => (allL m).map (false :: ·) ++ (allL m).map (true :: ·)
def lsum : List (List Bool) → (List Bool → Int) → Int
  | [], _ => 0
  | x :: l, g => g x + lsum l g
theorem lsum_append (l l' : List (List Bool)) (g : List Bool → Int) : lsum (l ++ l') g = lsum l g + lsum l' g := by
  induction l with
  | nil => simp [lsum]
  | cons x l ih => simp only [List.cons_append, lsum, ih]; omega
theorem lsum_map (l : List (List Bool)) (p : List Bool → List Bool) (g : List Bool → Int) :
    lsum (l.map p) g = lsum l (fun x => g (p x)) := by
  induction l with
  | nil => rfl
  | cons x l ih => simp only [List.map_cons, lsum, ih]
theorem lsum_congr (l : List (List Bool)) (g h : List Bool → Int) (e : ∀ x, g x = h x) : lsum l g = lsum l h := by
  have : g = h := funext e
  rw [this]
/-- What two wires of a port hold together, the rest of the m wires summed out:
one wire c against one wire d, with the rest -/
theorem one_and_one : ∀ (m : Nat) (c d : Bool),
    lsum (allL m) (fun r => port (c :: r) * port (d :: r)) = if c = d then 1 else (if m = 0 then 1 else 0)
  | 0, c, d => by simp [allL, lsum, port]
  | m + 1, c, d => by
    simp only [allL, lsum_append, lsum_map]
    have e1 : lsum (allL m) (fun r => port (c :: false :: r) * port (d :: false :: r)) =
        if c = false ∧ d = false then 1 else 0 := by
      rw [lsum_congr _ _ (fun r => if c = false ∧ d = false then port (false :: r) * port (false :: r) else 0)
        (fun r => by cases c <;> cases d <;> simp [port])]
      have := one_and_one m false false
      cases c <;> cases d <;> simp_all <;>
        (induction allL m with
          | nil => rfl
          | cons x l ih => simp [lsum, ih])
    have e2 : lsum (allL m) (fun r => port (c :: true :: r) * port (d :: true :: r)) =
        if c = true ∧ d = true then 1 else 0 := by
      rw [lsum_congr _ _ (fun r => if c = true ∧ d = true then port (true :: r) * port (true :: r) else 0)
        (fun r => by cases c <;> cases d <;> simp [port])]
      have := one_and_one m true true
      cases c <;> cases d <;> simp_all <;>
        (induction allL m with
          | nil => rfl
          | cons x l ih => simp [lsum, ih])
    rw [e1, e2]; cases c <;> cases d <;> simp
/-- **Two wires of a port agree, and hold no link, once there are three wires or more** (two_of_port). With m ≥ 1 other
wires, the two wires' joint numbers (each case against each case, the rest summed out) are 1 for 00 against 00 and 11
against 11, and 0 for all else: they always agree, and nothing joins 00 to 11. With no other wire (m = 0) the 00, 11 entry is
1: that is the shared state of step 19, linked. The port is the same for every order of its wires, so this holds for any two -/
theorem two_of_port (m : Nat) (c1 c2 d1 d2 : Bool) :
    lsum (allL m) (fun r => port (c1 :: c2 :: r) * port (d1 :: d2 :: r)) =
      if c1 = c2 ∧ d1 = d2 ∧ (c1 = d1 ∨ m = 0) then 1 else 0 := by
  rw [lsum_congr _ _ (fun r => if c1 = c2 ∧ d1 = d2 then port (c1 :: r) * port (d1 :: r) else 0)
    (fun r => by simp only [port]; cases c1 <;> cases c2 <;> cases d1 <;> cases d2 <;> simp)]
  by_cases h : c1 = c2 ∧ d1 = d2
  · rw [lsum_congr _ _ (fun r => port (c1 :: r) * port (d1 :: r)) (fun r => by simp [h]), one_and_one]
    cases c1 <;> cases d1 <;> simp_all
  · rw [lsum_congr _ _ (fun _ => 0) (fun r => by simp [h])]
    have : lsum (allL m) (fun _ => (0 : Int)) = 0 := by
      induction allL m with
      | nil => rfl
      | cons x l ih => simp [lsum, ih]
    rw [this]; simp_all
end PortN
namespace Steps
/-! A case of n sides is a list of n answers. `sgn b` is -1 when b, else 1. -/
def sgn (b : Bool) : Int := if b then -1 else 1
theorem sgn_xor (a b : Bool) : sgn (xor a b) = sgn a * sgn b := by cases a <;> cases b <;> decide
def par : List Bool → Bool
  | [] => false
  | x :: a => xor x (par a)
/-- The `change` of every pair of yes answers, added up: C(k, 2) mod 2 for k yes -/
def e2 : List Bool → Bool
  | [] => false
  | x :: a => xor (x && par a) (e2 a)
/-- The state made of `change` (step 21): equal amounts, the sign that `change` pays on every pair -/
def paid (a : List Bool) : Int := sgn (e2 a)
/-- A side at place k: insert its answer b -/
def ins : Nat → Bool → List Bool → List Bool
  | 0, b, a => b :: a
  | _ + 1, b, [] => [b]
  | k + 1, b, x :: a => x :: ins k b a
def getB : Nat → List Bool → Bool
  | _, [] => false
  | 0, x :: _ => x
  | k + 1, _ :: a => getB k a
def flipAt : Nat → List Bool → List Bool
  | _, [] => []
  | 0, x :: a => (!x) :: a
  | k + 1, x :: a => x :: flipAt k a
/-- Side i's "both" (step 19): X after Z on that side -/
def E (i : Nat) (g : List Bool → Int) (a : List Bool) : Int := sgn (!getB i a) * g (flipAt i a)
/-- Side k asks itself along (u, v) and leaves: what is left on the others -/
def leave (k : Nat) (u v : Int) (g : List Bool → Int) (a : List Bool) : Int := u * g (ins k false a) + v * g (ins k true a)
theorem par_ins : ∀ (k : Nat) (b : Bool) (a : List Bool), par (ins k b a) = xor (par a) b
  | 0, b, a => by simp only [ins, par]; cases b <;> cases par a <;> rfl
  | _ + 1, b, [] => by simp only [ins, par]; cases b <;> rfl
  | k + 1, b, x :: a => by simp only [ins, par, par_ins k b a]; cases x <;> cases b <;> cases par a <;> rfl
theorem e2_ins : ∀ (k : Nat) (b : Bool) (a : List Bool), e2 (ins k b a) = xor (e2 a) (b && par a)
  | 0, b, a => by simp only [ins, e2]; cases b <;> cases par a <;> cases e2 a <;> rfl
  | _ + 1, b, [] => by simp only [ins, e2, par]; cases b <;> rfl
  | k + 1, b, x :: a => by
    simp only [ins, e2, par, par_ins k b a, e2_ins k b a]
    cases x <;> cases b <;> cases par a <;> cases e2 a <;> rfl
theorem flip_length : ∀ (i : Nat) (a : List Bool), (flipAt i a).length = a.length
  | 0, [] => rfl
  | _ + 1, [] => rfl
  | 0, _ :: _ => rfl
  | k + 1, _ :: a => by simp only [flipAt, List.length_cons, flip_length k a]
theorem par_flip : ∀ (i : Nat) (a : List Bool), i < a.length → par (flipAt i a) = !par a
  | _, [], h => by simp at h
  | 0, x :: a, _ => by simp only [flipAt, par]; cases x <;> cases par a <;> rfl
  | k + 1, x :: a, h => by
    simp only [List.length_cons] at h
    simp only [flipAt, par, par_flip k a (by omega)]; cases x <;> cases par a <;> rfl
theorem e2_flip : ∀ (i : Nat) (a : List Bool), i < a.length → e2 (flipAt i a) = xor (xor (e2 a) (par a)) (getB i a)
  | _, [], h => by simp at h
  | 0, x :: a, _ => by simp only [flipAt, e2, par, getB]; cases x <;> cases par a <;> cases e2 a <;> rfl
  | k + 1, x :: a, h => by
    simp only [List.length_cons] at h
    simp only [flipAt, e2, par, getB, par_flip k a (by omega), e2_flip k a (by omega)]
    cases x <;> cases par a <;> cases e2 a <;> cases getB k a <;> rfl
theorem getB_flip_other : ∀ (i j : Nat) (a : List Bool), i ≠ j → getB j (flipAt i a) = getB j a
  | 0, _, [], _ => rfl
  | _ + 1, _, [], _ => rfl
  | 0, 0, _ :: _, h => absurd rfl h
  | 0, _ + 1, _ :: _, _ => rfl
  | _ + 1, 0, _ :: _, _ => rfl
  | i + 1, j + 1, _ :: a, h => by simp only [flipAt, getB]; exact getB_flip_other i j a (by omega)
/-- The states of n sides that the agreed unit keeps: the sign of `change`, times a number fixed by the parity -/
def Agreed (g : List Bool → Int) : Prop := ∃ h : Bool → Int, ∀ a, g a = sgn (e2 a) * h (par a)
theorem paid_agreed : Agreed paid := ⟨fun _ => 1, fun a => by simp [paid]⟩
/-- **"Both together" is forced, to -1, on every two sides of an agreed state** (agreed_forced) -/
theorem agreed_forced (g : List Bool → Int) (hg : Agreed g) (i j : Nat) (a : List Bool) (hij : i ≠ j)
    (hi : i < a.length) (hj : j < a.length) : E i (E j g) a = - g a := by
  obtain ⟨h, e⟩ := hg
  have hj' : j < (flipAt i a).length := by rw [flip_length]; exact hj
  simp only [E, e, getB_flip_other i j a hij, e2_flip j _ hj', e2_flip i a hi, par_flip j _ hj', par_flip i a hi,
    Bool.not_not]
  generalize getB i a = x; generalize getB j a = y; generalize e2 a = s; generalize par a = p
  cases x <;> cases y <;> cases s <;> cases p <;> simp [sgn] <;> omega
/-- **A side that leaves, along any direction, keeps the rest agreed** (leave_agreed) -/
theorem leave_agreed (g : List Bool → Int) (hg : Agreed g) (k : Nat) (u v : Int) : Agreed (leave k u v g) := by
  obtain ⟨h, e⟩ := hg
  refine ⟨fun p => u * h p + v * sgn p * h (!p), fun a => ?_⟩
  simp only [leave, e, e2_ins, par_ins]
  generalize e2 a = s; generalize par a = p
  cases s <;> cases p <;> simp [sgn] <;> grind
/-- The weight of an agreed state's number, kept up to the size of the direction -/
theorem leave_weight (h : Bool → Int) (u v : Int) :
    let h' := fun p => u * h p + v * sgn p * h (!p)
    h' false * h' false + h' true * h' true = (u * u + v * v) * (h false * h false + h true * h true) := by
  simp [sgn]; grind
/-- **They leave one by one, and every two that remain still agree fully** (leave_one_by_one): from the state made of
`change`, after any number of sides leave, at any places and along any directions, "both together" is forced, to -1, on
every two that remain -/
theorem leave_one_by_one : ∀ (L : List (Nat × Int × Int)), ∀ i j (a : List Bool), i ≠ j → i < a.length → j < a.length →
    let g := L.foldl (fun g s => leave s.1 s.2.1 s.2.2 g) paid
    E i (E j g) a = - g a := by
  intro L
  have : ∀ (L : List (Nat × Int × Int)) (g0 : List Bool → Int), Agreed g0 →
      Agreed (L.foldl (fun g s => leave s.1 s.2.1 s.2.2 g) g0) := by
    intro L; induction L with
    | nil => intro g0 h; exact h
    | cons s L ih => intro g0 h; exact ih _ (leave_agreed g0 h s.1 s.2.1 s.2.2)
  intro i j a hij hi hj
  exact agreed_forced _ (this L paid paid_agreed) i j a hij hi hj
end Steps
namespace Sphere4
/-! Four wires. A case is four answers; a state gives each case an amount. A charge is, per wire, (swap, mark): it acts as
the swap after the mark on each wire, as in Obl.lean and third_axis_checks.py. -/
abbrev Case := Bool × Bool × Bool × Bool
abbrev Ch := (Bool × Bool) × (Bool × Bool) × (Bool × Bool) × (Bool × Bool)
def sg (b : Bool) : Int := if b then -1 else 1
/-- The charge c on the state f -/
def act (c : Ch) (f : Case → Int) (k : Case) : Int :=
  let s : Case := (xor k.1 c.1.1, xor k.2.1 c.2.1.1, xor k.2.2.1 c.2.2.1.1, xor k.2.2.2 c.2.2.2.1)
  sg (c.1.2 && s.1) * sg (c.2.1.2 && s.2.1) * sg (c.2.2.1.2 && s.2.2.1) * sg (c.2.2.2.2 && s.2.2.2) * f s
def cases : List Case :=
  [false, true].flatMap fun a => [false, true].flatMap fun b => [false, true].flatMap fun c => [false, true].map fun d => (a, b, c, d)
def total (g : Case → Int) : Int := (cases.map g).sum
/-- The lean of a state on a question: the state against the question on the state -/
def lean (c : Ch) (f : Case → Int) : Int := total (fun k => f k * act c f k)
def size (f : Case → Int) : Int := total (fun k => f k * f k)
/-- `change` of a charge with itself (its square's sign) and between two charges (other) -/
def own (c : Ch) : Bool := xor (xor (c.1.1 && c.1.2) (c.2.1.1 && c.2.1.2)) (xor (c.2.2.1.1 && c.2.2.1.2) (c.2.2.2.1 && c.2.2.2.2))
def bw (u v : Bool × Bool) : Bool := xor (u.1 && v.2) (u.2 && v.1)
def other (c d : Ch) : Bool := xor (xor (bw c.1 d.1) (bw c.2.1 d.2.1)) (xor (bw c.2.2.1 d.2.2.1) (bw c.2.2.2 d.2.2.2))
def o : Bool × Bool := (false, false)
def sx : Bool × Bool := (true, false)
def mz : Bool × Bool := (false, true)
def bo : Bool × Bool := (true, true)
/-- The nine axes: X and Z on wire 1, and seven more -/
def axes : List Ch :=
  [(sx, o, o, o), (mz, o, o, o), (bo, o, o, bo), (bo, o, bo, sx), (bo, sx, bo, mz), (bo, mz, bo, mz), (bo, bo, o, mz),
   (bo, bo, sx, sx), (bo, bo, mz, sx)]
/-- They are questions, and every two are other -/
theorem axes_questions : axes.all (fun c => !own c) = true := by decide
theorem axes_other : (List.range 9).all (fun i => (List.range 9).all fun j =>
    i == j || other (axes.getD i (o, o, o, o)) (axes.getD j (o, o, o, o))) = true := by decide
/-- **The sphere on four wires** (sphere4): for every state, the squares of the nine leans add up to the square of the whole.
So four wires have a full frame of nine axes (step 25) -/
theorem sphere4 (f : Case → Int) : size f * size f = (axes.map fun c => lean c f * lean c f).sum := by
  simp only [size, lean, total, act, cases, axes, sg, List.flatMap, List.map, List.flatten, List.sum, List.append,
    List.foldr, xor, Bool.and_true, Bool.and_false, Bool.xor_true, Bool.xor_false,
    Bool.not_true, Bool.not_false, sx, mz, bo, o, ite_true, ite_false, Bool.false_eq_true]
  grind
end Sphere4
namespace FiveAxes
/-! Obl.lean's three-sided tables and its five axes on three wires (step 25), copied. -/
abbrev Three := Bool → Bool → Bool → Int
def E1' (f : Three) : Three := fun a b c => if a then f (!a) b c else -(f (!a) b c)
def E2' (f : Three) : Three := fun a b c => if b then f a (!b) c else -(f a (!b) c)
def E3' (f : Three) : Three := fun a b c => if c then f a b (!c) else -(f a b (!c))
def A1 (f : Three) : Three := fun a b c => f (!a) b c
def A2 (f : Three) : Three := fun a b c => if a then -(f a b c) else f a b c
def A3 (f : Three) : Three := E1' (E3' f)
def A4 (f : Three) : Three := E1' (E2' (fun a b c => f a b (!c)))
def A5 (f : Three) : Three := E1' (E2' (fun a b c => if c then -(f a b c) else f a b c))
def neg (f : Three) : Three := fun a b c => -(f a b c)
/-- **The five axes are questions, and every two are other** (five_axes_other): each squares to the plain table, and each
two anticommute -/
theorem five_axes_other (f : Three) :
    (A1 (A1 f) = f ∧ A2 (A2 f) = f ∧ A3 (A3 f) = f ∧ A4 (A4 f) = f ∧ A5 (A5 f) = f) ∧
    (A1 (A2 f) = neg (A2 (A1 f)) ∧ A1 (A3 f) = neg (A3 (A1 f)) ∧ A1 (A4 f) = neg (A4 (A1 f)) ∧ A1 (A5 f) = neg (A5 (A1 f)) ∧
     A2 (A3 f) = neg (A3 (A2 f)) ∧ A2 (A4 f) = neg (A4 (A2 f)) ∧ A2 (A5 f) = neg (A5 (A2 f)) ∧
     A3 (A4 f) = neg (A4 (A3 f)) ∧ A3 (A5 f) = neg (A5 (A3 f)) ∧ A4 (A5 f) = neg (A5 (A4 f))) := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> funext a b c <;>
    cases a <;> cases b <;> cases c <;> simp [A1, A2, A3, A4, A5, E1', E2', E3', neg]
end FiveAxes
namespace Copy
/-! Step 22: a forced answer is copied by `other` onto blank wires. A case is the answers of all wires (Nat → Bool). -/
abbrev Cs := Nat → Bool
def upd (x : Cs) (i : Nat) (b : Bool) : Cs := fun k => if k = i then b else x k
/-- `other` from wire 0 onto wire k: wire k's answer becomes its own with wire 0's -/
def otherOnto (k : Nat) (f : Cs → Int) (x : Cs) : Int := f (upd x k (xor (x k) (x 0)))
open Classical in
/-- Wire 0 forced at r with amount c, wires 1 .. m copies of it, wires m + 1 .. n blank (no) -/
noncomputable def stage (c : Int) (r : Bool) (n m : Nat) (x : Cs) : Int :=
  if x 0 = r ∧ (∀ k, 1 ≤ k → k ≤ m → x k = r) ∧ (∀ k, m < k → k ≤ n → x k = false) then c else 0
/-- The copies, wire by wire -/
def copies (n : Nat) : Nat → (Cs → Int) → (Cs → Int)
  | 0, f => f
  | m + 1, f => otherOnto (m + 1) (copies n m f)
/-- **A forced answer is copied to any number of wires** (copy_forced): wire 0 forced at r, n blank wires; `other` from wire 0
onto each in turn leaves every wire forced at r -/
theorem copy_forced (c : Int) (r : Bool) (n : Nat) : ∀ m, m ≤ n → copies n m (stage c r n 0) = stage c r n m
  | 0, _ => rfl
  | m + 1, hm => by
    funext x
    simp only [copies]; rw [copy_forced c r n m (by omega)]
    unfold otherOnto stage
    generalize hy : upd x (m + 1) (xor (x (m + 1)) (x 0)) = y
    have y0 : y 0 = x 0 := by rw [← hy]; simp [upd]
    have yk : ∀ k, k ≠ m + 1 → y k = x k := fun k hk => by rw [← hy]; simp [upd, hk]
    have ym : y (m + 1) = xor (x (m + 1)) (x 0) := by rw [← hy]; simp [upd]
    have key : (y 0 = r ∧ (∀ k, 1 ≤ k → k ≤ m → y k = r) ∧ (∀ k, m < k → k ≤ n → y k = false)) ↔
        (x 0 = r ∧ (∀ k, 1 ≤ k → k ≤ m + 1 → x k = r) ∧ (∀ k, m + 1 < k → k ≤ n → x k = false)) := by
      rw [y0]
      constructor
      · intro ⟨h0, h1, h2⟩
        refine ⟨h0, fun k hk1 hk2 => ?_, fun k hk1 hk2 => ?_⟩
        · by_cases e : k = m + 1
          · subst e; have := h2 (m + 1) (by omega) (by omega); rw [ym, h0] at this
            revert this; cases x (m + 1) <;> cases r <;> simp
          · have := h1 k hk1 (by omega); rwa [yk k e] at this
        · have := h2 k (by omega) hk2; rwa [yk k (by omega)] at this
      · intro ⟨h0, h1, h2⟩
        refine ⟨h0, fun k hk1 hk2 => ?_, fun k hk1 hk2 => ?_⟩
        · rw [yk k (by omega)]; exact h1 k hk1 (by omega)
        · by_cases e : k = m + 1
          · subst e; rw [ym, h0, h1 (m + 1) (by omega) (Nat.le_refl _)]; cases r <;> rfl
          · rw [yk k e]; exact h2 k (by omega) hk2
    by_cases hq : x 0 = r ∧ (∀ k, 1 ≤ k → k ≤ m + 1 → x k = r) ∧ (∀ k, m + 1 < k → k ≤ n → x k = false)
    · rw [if_pos (key.2 hq), if_pos hq]
    · rw [if_neg (fun h => hq (key.1 h)), if_neg hq]
end Copy
#print axioms PortN.two_of_port
#print axioms Steps.agreed_forced
#print axioms Steps.leave_agreed
#print axioms Steps.leave_weight
#print axioms Steps.leave_one_by_one
#print axioms Sphere4.axes_questions
#print axioms Sphere4.axes_other
#print axioms Sphere4.sphere4
#print axioms FiveAxes.five_axes_other
#print axioms Copy.copy_forced
