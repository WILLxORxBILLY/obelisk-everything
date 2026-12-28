/- Agent-written check, 2026-12-23. Own statements and proofs, Lean 4.15, no Mathlib.
   Not copied from the collection. Restates core laws of the register in my own words. -/

-- D4 / F15: a decoder on attained records exists iff the target is constant on record fibres.
theorem recover_iff {X Z Y : Type} (R : X → Z) (q : X → Y) :
    (∃ d : {z // ∃ x, R x = z} → Y, ∀ x, d ⟨R x, x, rfl⟩ = q x) ↔
    (∀ x y, R x = R y → q x = q y) := by
  constructor
  · rintro ⟨d, hd⟩ x y h
    rw [← hd x, ← hd y]
    have : (⟨R x, x, rfl⟩ : {z // ∃ x, R x = z}) = ⟨R y, y, rfl⟩ := Subtype.ext h
    rw [this]
  · intro h
    refine ⟨fun z => q (Classical.choose z.property), ?_⟩
    intro x
    exact h _ x (Classical.choose_spec (show ∃ x', R x' = R x from ⟨x, rfl⟩))

-- D2 / F2: the only symmetric, self-silent, somewhere-positive bit table is XOR.
theorem only_xor (b : Bool → Bool → Bool) (hs : ∀ x y, b x y = b y x)
    (hd : ∀ x, b x x = false) (hp : ∃ x y, b x y = true) : ∀ x y, b x y = xor x y := by
  have h01 : b false true = true := by
    obtain ⟨x, y, h⟩ := hp
    cases x <;> cases y <;> simp_all
  intro x y; cases x <;> cases y <;> simp_all

-- F16: the force status is the set of compatible answers; four values.
inductive Status | infeasible | forcedFalse | forcedTrue | free deriving DecidableEq, Repr

def status (yes no : Bool) : Status :=
  match yes, no with
  | false, false => .infeasible
  | false, true  => .forcedFalse
  | true,  false => .forcedTrue
  | true,  true  => .free

-- The opening example of the unified edition: disagreement 1 forces "both one" false;
-- disagreement 0 leaves it free.
def cases4 : List (Bool × Bool) := [(false,false),(false,true),(true,false),(true,true)]
def forceAt (r : Bool) : Status :=
  status (cases4.any fun c => xor c.1 c.2 == r && (c.1 && c.2))
         (cases4.any fun c => xor c.1 c.2 == r && !(c.1 && c.2))
example : forceAt true = .forcedFalse := by decide
example : forceAt false = .free := by decide

-- F8 / F18 on the charge plane, coordinates (u1,u2) over GF(2).
def B (u v : Bool × Bool) : Bool := xor (u.1 && v.2) (u.2 && v.1)
def add (u v : Bool × Bool) : Bool × Bool := (xor u.1 v.1, xor u.2 v.2)
def T (a x : Bool × Bool) : Bool × Bool := if B a x then add x a else x

theorem B_alt : ∀ u1 u2 : Bool, B (u1,u2) (u1,u2) = false := by decide
theorem B_symm : ∀ u1 u2 v1 v2 : Bool, B (u1,u2) (v1,v2) = B (v1,v2) (u1,u2) := by decide
theorem turn_inv : ∀ a1 a2 x1 x2 : Bool, T (a1,a2) (T (a1,a2) (x1,x2)) = (x1,x2) := by decide
theorem turn_pres : ∀ a1 a2 x1 x2 y1 y2 : Bool,
    B (T (a1,a2) (x1,x2)) (T (a1,a2) (y1,y2)) = B (x1,x2) (y1,y2) := by decide
theorem turn_linear : ∀ a1 a2 x1 x2 y1 y2 : Bool,
    T (a1,a2) (add (x1,x2) (y1,y2)) = add (T (a1,a2) (x1,x2)) (T (a1,a2) (y1,y2)) := by decide
-- F19 crossing identity, pointwise.
theorem crossing : ∀ a1 a2 x1 x2 z1 z2 : Bool,
    T (a1,a2) (T (x1,x2) (z1,z2)) = T (T (a1,a2) (x1,x2)) (T (a1,a2) (z1,z2)) := by decide

-- Quarter turn of the overnight Beal result: T(a,b) = (b, 1 xor a) has order exactly 4.
def Q (p : Bool × Bool) : Bool × Bool := (p.2, !p.1)
theorem quarter4 : ∀ p1 p2 : Bool, Q (Q (Q (Q (p1,p2)))) = (p1,p2) := by decide
theorem quarter_not2 : ∃ p, Q (Q p) ≠ p := ⟨(false,false), by decide⟩

-- D5: XOR with constants cannot build AND (affine functions are closed under XOR and constants,
-- and AND has odd weight on the square).
def weight (f : Bool → Bool → Bool) : Nat :=
  ([(false,false),(false,true),(true,false),(true,true)].filter fun c => f c.1 c.2).length
theorem and_odd : weight (fun x y => x && y) % 2 = 1 := by decide
theorem affine_even : ∀ a b c : Bool,
    weight (fun x y => xor (xor (a && x) (b && y)) c) % 2 = 0 := by decide

-- The three turns on the charge plane generate all six permutations of the nonzero charges
-- (checked by listing the images of is = (1,0), isn't = (0,1), both = (1,1)).
def perm (f : Bool × Bool → Bool × Bool) : List (Bool × Bool) := [f (true,false), f (false,true), f (true,true)]
example : perm (T (true,false)) = [(true,false),(true,true),(false,true)] := by decide
example : perm (T (false,true)) = [(true,true),(false,true),(true,false)] := by decide
example : perm (T (true,true)) = [(false,true),(true,false),(true,true)] := by decide
example : perm (fun x => T (true,false) (T (false,true) x)) = [(false,true),(true,true),(true,false)] := by decide
