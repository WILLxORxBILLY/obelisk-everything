import Moves
namespace Directions
set_option maxHeartbeats 2000000
variable {n : Nat}
abbrev Vec (n : Nat) := BitVec n
structure Quad (n : Nat) where
  B : Vec n → Vec n → Bool
  Q : Vec n → Bool
  sym : ∀ x y, B x y = B y x
  alt : ∀ x, B x x = false
  bil : ∀ x y z, B (x ^^^ y) z = (B x z ^^ B y z)
  pol : ∀ x y, Q (x ^^^ y) = (Q x ^^ Q y ^^ B x y)
def make (q : Quad n) : Space (Vec n) where
  B := q.B
  Q := q.Q
  add := (· ^^^ ·)
  comm := BitVec.xor_comm
  cancel := by intro x y; rw [BitVec.xor_assoc, BitVec.xor_self, BitVec.xor_zero]
  shuffle := by intro x y z; ac_rfl
  twice := by
    intro x y z
    rw [show (x ^^^ z) ^^^ (y ^^^ z) = (x ^^^ y) ^^^ (z ^^^ z) by ac_rfl,
      BitVec.xor_self,BitVec.xor_zero]
  sym := q.sym
  alt := q.alt
  bil := q.bil
  pol := q.pol

def lin (i : Nat) : Quad n where
  B := fun _ _ => false
  Q := fun x => x.getLsbD i
  sym := fun _ _ => rfl
  alt := fun _ => rfl
  bil := fun _ _ _ => rfl
  pol := by intro x y; rw [BitVec.getLsbD_xor,Bool.xor_false]

def prod (i j : Nat) : Quad n where
  B := fun x y => (x.getLsbD i && y.getLsbD j) ^^ (x.getLsbD j && y.getLsbD i)
  Q := fun x => x.getLsbD i && x.getLsbD j
  sym := by intro x y; rw [Bool.and_comm,Bool.xor_comm,Bool.and_comm (x.getLsbD j)]
  alt := by intro x; rw [Bool.and_comm,Bool.xor_self]
  bil := by
    intro x y z
    rw [BitVec.getLsbD_xor,BitVec.getLsbD_xor]
    have t : ∀ a b c d e f : Bool,
        (((a ^^ b) && e) ^^ ((c ^^ d) && f)) =
        (((a && e) ^^ (c && f)) ^^ ((b && e) ^^ (d && f))) := by decide
    exact t _ _ _ _ _ _
  pol := by
    intro x y
    rw [BitVec.getLsbD_xor,BitVec.getLsbD_xor]
    have t : ∀ a b c d : Bool, ((a ^^ b) && (c ^^ d)) =
        ((a && c) ^^ (b && d) ^^ ((a && d) ^^ (c && b))) := by decide
    exact t _ _ _ _

def combine (p q : Quad n) : Quad n where
  B := fun x y => p.B x y ^^ q.B x y
  Q := fun x => p.Q x ^^ q.Q x
  sym := by intro x y; rw [p.sym,q.sym]
  alt := by intro x; rw [p.alt,q.alt]; rfl
  bil := by
    intro x y z
    rw [p.bil,q.bil]
    exact (by decide : ∀ a b c d : Bool, ((a ^^ b) ^^ (c ^^ d)) =
      ((a ^^ c) ^^ (b ^^ d))) _ _ _ _
  pol := by
    intro x y
    rw [p.pol,q.pol]
    exact (by decide : ∀ a b c d e f : Bool, ((a ^^ b ^^ c) ^^ (d ^^ e ^^ f)) =
      ((a ^^ d) ^^ (b ^^ e) ^^ (c ^^ f))) _ _ _ _ _ _

def unitV (i : Fin n) : Vec n := BitVec.ofNat n (2^i.val)
def nonzeroTest (q : Quad n) (x : Vec n) :=
  x == 0 || (List.finRange n).any (fun j => q.B x (unitV j))
theorem separated (q : Quad n) (t : ∀ i : Fin (2^n), nonzeroTest q (BitVec.ofFin i) = true)
    (x y : Vec n) (h : ∀ j : Fin n, (make q).B x (unitV j) = (make q).B y (unitV j)) :
    x = y := by
  have w : nonzeroTest q (x ^^^ y) = true := t (x ^^^ y).toFin
  simp only [nonzeroTest,Bool.or_eq_true,beq_iff_eq,List.any_eq_true] at w
  rcases w with a|⟨i,_,a⟩
  · exact BitVec.xor_eq_zero_iff.mp a
  · have e : q.B x (unitV i) = q.B y (unitV i) := h i
    rw [q.bil,e,Bool.xor_self] at a
    contradiction

def code (p : Nat) (x : Vec n) := (p >>> (x.toNat * 8)) % 256
def height (p : Nat) (x : Vec n) := code p x / 16
def pivot (p : Nat) (x : Vec n) (nz : 0 < n) : Fin n :=
  ⟨(code p x % 16) % n, Nat.mod_lt _ nz⟩
def ok (q : Quad n) (p : Nat) (nz : 0 < n) (x : Vec n) :=
  let a := unitV (pivot p x nz)
  !q.Q x || x == a || (q.B x a && decide (height p (x ^^^ a) < height p x))

theorem generate (q : Quad n) (p : Nat) (nz : 0 < n)
    (unit : ∀ j : Fin n, q.Q (unitV j) = true)
    (h : ∀ i : Fin (2^n), ok q p nz (BitVec.ofFin i) = true) :
    Full (make q) unitV := by
  intro S k m x hx
  suffices ∀ b : Nat, ∀ t, height p t < b → q.Q t = true → S t from
    this _ x (Nat.lt_succ_self _) hx
  intro b
  induction b with
  | zero => intro t z; omega
  | succ b ih =>
    intro t r u
    have a : ok q p nz t = true := h t.toFin
    let j := pivot p t nz
    let y := unitV j
    have y1 : q.Q y = true := unit j
    have a' : t = y ∨ q.B t y = true ∧ height p (t ^^^ y) < height p t := by
      simpa [ok,u,y,j] using a
    rcases a' with e|⟨v,w⟩
    · exact e.symm ▸ m j
    have l : q.Q (t ^^^ y) = true := by rw [q.pol,u,y1,v];rfl
    have z := ih (t ^^^ y) (by omega) l
    have step : q.B (t ^^^ y) y = true := by rw [q.bil,v,q.alt];rfl
    have hh : S ((t ^^^ y) ^^^ y) := k _ _ z (m j) step
    rwa [BitVec.xor_assoc,BitVec.xor_self,BitVec.xor_zero] at hh

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms separated
#print axioms generate
end Directions
