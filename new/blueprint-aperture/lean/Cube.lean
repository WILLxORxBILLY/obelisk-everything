import Init
/- Cube adjacency and actual fresh-turn contributions. -/
namespace Aperture
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

abbrev V := Fin 256
def add (u v : V) : V := ⟨u.val ^^^ v.val, Nat.xor_lt_two_pow (n:=8) u.isLt v.isLt⟩
def bit (v : V) (i : Nat) := v.val.testBit i
def edges : List (Nat × Nat) :=
  [(0,1),(0,2),(0,4),(1,3),(1,5),(2,3),(2,6),(3,7),(4,5),(4,6),(5,7),(6,7)]
def along (x y : V) : List (Nat × Nat) → Bool
  | [] => false
  | (i,j)::es => (bit x i && bit y j) ^^ along x y es
def B (x y : V) := along x y edges ^^ along y x edges
def q (x : V) := bit x 0 ^^ bit x 1 ^^ bit x 2 ^^ bit x 3 ^^ bit x 4 ^^
  bit x 5 ^^ bit x 6 ^^ bit x 7 ^^ along x x edges

def turn (v x : V) := if B v x then add v x else x
def delta (v x : V) := add (turn v x) x
def gate (c : Bool) (v : V) : V := if c then v else 0

theorem add_comm (u v : V) : add u v = add v u := Fin.ext (Nat.xor_comm _ _)
theorem cancel (u v : V) : add (add u v) v = u := by
  apply Fin.ext
  simp only [add,Nat.xor_assoc,Nat.xor_self,Nat.xor_zero]
theorem vanish (v : V) : add v v = 0 := Fin.ext (Nat.xor_self _)
theorem delta_gate (v x : V) : delta v x = gate (B v x) v := by
  unfold delta turn gate
  split <;> simp only [cancel,vanish]

private theorem permute (a b c d : Bool) :
    (a ^^ b ^^ (c ^^ d)) = (a ^^ c ^^ (b ^^ d)) :=
  (by decide : ∀ a b c d : Bool, (a ^^ b ^^ (c ^^ d)) = (a ^^ c ^^ (b ^^ d))) a b c d

private theorem along_add (u v x : V) (es : List (Nat × Nat)) :
    along (add u v) x es = (along u x es ^^ along v x es) ∧
    along x (add u v) es = (along x u es ^^ along x v es) := by
  have l : ∀ a b c : Bool, ((a ^^ b) && c) = ((a && c) ^^ (b && c)) := by decide
  have r : ∀ a b c : Bool, (a && (b ^^ c)) = ((a && b) ^^ (a && c)) := by decide
  induction es with
  | nil => exact ⟨rfl,rfl⟩
  | cons e es ih =>
    rcases e with ⟨i,j⟩
    simp only [along,bit,add,Nat.testBit_xor,l,r] at *
    rw [ih.left, ih.right]
    exact ⟨permute .., permute ..⟩

theorem sym (x y : V) : B x y = B y x := Bool.xor_comm _ _
theorem polar (u v x : V) : B (add u v) x = (B u x ^^ B v x) := by
  unfold B
  rw [(along_add _ _ _ _).left,(along_add _ _ _ _).right]
  exact permute ..
theorem pulse_inverse (v x : V) : turn v (turn v x) = x := by
  have h : B v v = false := by simp [B]
  unfold turn
  cases e : B v x
  · simp [e]
  · simp [e,sym v (add v x),polar,h,sym x v,add_comm v (add v x)]
    rw [add_comm v x,cancel]
theorem gate_read (v x : V) (a : Bool) : B (gate a v) x = (a && B v x) := by
  have h : B 0 x = false := by rw [← vanish v, polar]; simp
  cases a <;> simp [gate,h]

structure Four (α : Type) where
  a : α
  b : α
  c : α
  d : α
abbrev Sites := Four V
abbrev Bits := Four Bool
deriving instance DecidableEq for Four
def E : Sites := ⟨1,2,4,8⟩
def U : Sites := ⟨14,13,11,7⟩
def pins : Sites := ⟨16,32,64,128⟩
def ev (f : Sites) (x : V) : Bits := ⟨B f.a x, B f.b x, B f.c x, B f.d x⟩
def mix (v : Bits) : Bits :=
  ⟨v.b ^^ v.c ^^ v.d, v.a ^^ v.c ^^ v.d, v.a ^^ v.b ^^ v.d, v.a ^^ v.b ^^ v.c⟩
theorem mixed (x : V) : ev U x = mix (ev E x) := by
  have e₁ : U.a = add (add E.b E.c) E.d := by decide
  have e₂ : U.b = add (add E.a E.c) E.d := by decide
  have e₃ : U.c = add (add E.a E.b) E.d := by decide
  have e₄ : U.d = add (add E.a E.b) E.c := by decide
  simp only [ev,mix,e₁,e₂,e₃,e₄,polar]
def fourSum (a b c d : V) := add (add a b) (add c d)
def synth (f : Sites) (v : Bits) :=
  fourSum (gate v.a f.a) (gate v.b f.b) (gate v.c f.c) (gate v.d f.d)
def face (f : Sites) (x : V) :=
  fourSum (delta f.a x) (delta f.b x) (delta f.c x) (delta f.d x)
theorem face_eq (f : Sites) (x : V) : face f x = synth f (ev f x) := by
  simp only [face,synth,ev,delta_gate]
theorem ex (v : Bits) : synth E v = synth U (mix v) :=
  (by decide : ∀ a b c d : Bool, synth E ⟨a,b,c,d⟩ = synth U (mix ⟨a,b,c,d⟩))
    v.a v.b v.c v.d
def full (f : Sites) (x : V) := add (face f x) (face pins x)
theorem identical (x : V) : full E x = full U x := by
  unfold full
  rw [face_eq E,face_eq U,mixed,ex]

def edgeCount (f : Sites) : Nat :=
  let xs := [f.a,f.b,f.c,f.d,pins.a,pins.b,pins.c,pins.d]
  (xs.map fun i => (xs.filter fun j => B i j).length).sum / 2
theorem graph : edgeCount E = 12 ∧ edgeCount U = 20 := by decide +kernel
theorem charge : [1,2,4,8,14,13,11,7,16,32,64,128].all q = true := by decide

/-- The immediate comparator can test whether a pulse occurred. Reversing
    before that comparison erases the flag by alternation. -/
theorem flag (v x : V) : B x (turn v x) = B v x ∧ B x (turn v (turn v x)) = false := by
  have h : B x x = false := by simp [B]
  rw [pulse_inverse,h,sym x (turn v x)]
  unfold turn
  cases e : B v x <;> simp [polar,e,h]

local instance : Std.Commutative Bool.xor := ⟨Bool.xor_comm⟩
theorem quadratic (x y : V) : q (add x y) = (q x ^^ q y ^^ B x y) := by
  have bitadd (i : Nat) : bit (add x y) i = (bit x i ^^ bit y i) :=
    Nat.testBit_xor _ _ _
  unfold B q
  rw [(along_add x y _ _).left,(along_add x y x _).right,(along_add x y y _).right]
  simp only [bitadd]
  ac_rfl

#print axioms flag
#print axioms quadratic
#print axioms pulse_inverse
#print axioms delta_gate
#print axioms identical
#print axioms graph
#print axioms charge
end Aperture
