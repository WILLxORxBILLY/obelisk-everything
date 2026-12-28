import Archive
namespace Fresh
open Visibility
structure State where
  x : ℤ
  y : ℤ
  up : Bool
  bit : Bool
  deriving DecidableEq

def digit (b : Bool) : ℕ := if b then 1 else 0
def push (y : ℕ) (b : Bool) := 4*y + digit b
def launch (y : ℕ) (b : Bool) : State := ⟨0,y,false,b⟩

-- Integer chart of the forward circuit. Its inverse lives on the rational line.
def step (s : State) : State :=
  let y := if s.x = 0 then 4*s.y + digit s.bit else s.y
  let b := s.bit ^^ (s.up && decide (y = 4*s.x+1))
  let v := Capacity.flip s.x y s.up
  ⟨s.x + Capacity.dir v,y,v,b⟩

theorem gap (y : ℕ) (hy : 0 < y) (b : Bool) : y+1 < push y b := by
  unfold push
  omega

theorem out (y : ℕ) (hy : 0 < y) (b : Bool) (j : ℕ) (hj : j+1 ≤ push y b) :
    step^[j+1] (launch y b) =
    ⟨j+1,push y b,true,if j < y then b else false⟩ := by
  have g := gap y hy b
  induction j with
  | zero =>
    cases b <;> simp [launch,step,push,digit,Capacity.flip,Capacity.dir,hy] <;> omega
  | succ j ih =>
    rw [Function.iterate_succ_apply' step (j+1), ih (by omega)]
    have nx : (j : ℤ)+1 ≠ 0 := by omega
    have ny : (j : ℤ)+1 ≠ push y b := by omega
    simp only [step, nx, ny, ite_false, Capacity.flip, Capacity.dir,
      Bool.true_and, Nat.cast_add, Nat.cast_one, State.mk.injEq]
    cases b
    · simp [push,digit]; omega
    · simp [push,digit]
      by_cases a : j < y <;> by_cases d : j+1 < y <;>
        by_cases t : (y : ℤ) = j+1 <;> simp [a,d,t] <;> omega

theorem down (n : ℕ) (hn : 0 < n) (j : ℕ) (hj : j ≤ n) :
    step^[j] ⟨n,n,true,false⟩ =
    ⟨(n : ℤ)-j,n,if j = 0 then true else false,false⟩ := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [Function.iterate_succ_apply' step j, ih (by omega)]
    by_cases e : j = 0
    · subst j
      simp [step,Capacity.flip,Capacity.dir]; omega
    · simp [step,Capacity.flip,Capacity.dir,e,show (n:ℤ)-j ≠ 0 by omega,
        show (n:ℤ)-j ≠ n by omega]; omega

theorem reuse (y : ℕ) (hy : 0 < y) (b : Bool) :
    step^[2*push y b] (launch y b) = launch (push y b) false := by
  have g := gap y hy b
  have top := out y hy b (push y b - 1) (by omega)
  rw [show push y b - 1 + 1 = push y b by omega,
      show ((push y b - 1 : ℕ) : ℤ) + 1 = push y b by omega] at top
  simp only [show ¬ (push y b - 1 < y) by omega,ite_false] at top
  rw [two_mul, Function.iterate_add_apply,top,down _ (by omega) _ le_rfl]
  simp [launch,show push y b ≠ 0 by omega]

def store : List Bool → ℕ
  | [] => 1
  | b::w => push (store w) b

theorem pos (w : List Bool) : 0 < store w := by
  induction w with
  | nil => decide
  | cons b w ih => rw [store,push]; omega

theorem unique : Function.Injective store := by
  intro x
  induction x with
  | nil =>
    intro y e
    cases y with
    | nil => rfl
    | cons b w => have p := pos w; rw [store,store,push] at e; omega
  | cons b w ih =>
    intro y e
    have p := pos w
    cases y with
    | nil => rw [store,store,push] at e; omega
    | cons c v =>
      simp only [store,push] at e
      have d : b = c := by cases b <;> cases c <;> simp [digit] at e <;> first | rfl | omega
      subst c
      rw [ih (show store w = store v by omega)]

theorem exactRead : Rec store id := by
  rw [Rec, Obelisk.recovery_iff_constant_on_fibres]
  exact fun _ _ e => unique e

theorem noFinite {Y : Type} [Finite Y] (r : List Bool → Y) : ¬ Rec r id := by
  rw [Rec, Obelisk.recovery_iff_constant_on_fibres]
  intro h
  obtain ⟨a,b,n,e⟩ := Finite.exists_ne_map_eq_of_infinite (fun i : ℕ => r (List.replicate i false))
  have t : List.replicate a false = List.replicate b false := h _ _ e
  exact n (by simpa using congrArg List.length t)
end Fresh

namespace Fresh
open Capacity
def sign (b : Bool) : ℤ := 2 * dir b
def encode (s : State) := (4*s.x,4*s.y,sign s.up,sign s.bit)

-- Product of the two reciprocal gates at radii r and 2r.
def scale (r z : ℤ) : ℤ := if r = 0 then z else 4*z
def addBit (x y b : ℤ) :=
  let f := inc x 0
  inc (Capacity.refl 5 (Capacity.refl f (Capacity.refl 0 b))) (scale f y)
def clearBit (x z v b : ℤ) :=
  let a := Capacity.refl 2 (Capacity.refl 0 (Capacity.refl (Capacity.refl x 0) 0))
  let m := turn z a 2
  Capacity.refl 0 (turn (Capacity.refl m (Capacity.refl 0 v)) 6 b)

theorem addEq (x y : ℤ) (b : Bool) :
    addBit (4*x) (4*y) (sign b) =
    4*(if x=0 then 4*y + digit b else y) := by
  cases b <;> simp [addBit,scale,inc_eq,Capacity.refl,digit,sign,dir] <;> split_ifs <;> omega

theorem clearEq (x y : ℤ) (v b : Bool) :
    clearBit (4*x) (4*y) (sign v) (sign b) =
    sign (b ^^ (v && decide (y=4*x+1))) := by
  cases v <;> cases b <;> by_cases e : y=4*x+1 <;>
    simp [clearBit,turn_eq,sign,dir,Capacity.refl,e] <;> split_ifs <;> omega

def gates (s : ℤ × ℤ × ℤ × ℤ) :=
  let (x,y,v,b) := s
  let z := addBit x y b
  let c := clearBit x z v b
  let w := turn x z (turn x 0 v)
  (Capacity.refl w (Capacity.refl 0 x), z, w, c)

theorem compiled (s : State) : gates (encode s) = encode (step s) := by
  obtain ⟨x,y,v,b⟩ := s
  simp only [gates, encode, step, addEq, clearEq]
  generalize (if x = 0 then 4*y + (digit b : ℤ) else y) = z
  by_cases a : x=0 <;> by_cases c : x=z <;> cases v <;>
    simp [Capacity.refl,Capacity.flip,turn_eq,sign,dir,a,c,show (4*x=4*z) ↔ x=z by omega] <;> omega

#print axioms compiled
#print axioms reuse
#print axioms exactRead
#print axioms noFinite
end Fresh

namespace Fresh
-- Two speed-independent control choices at a ready boundary.
theorem bounds (w : List Bool) :
    4^w.length ≤ store w ∧ store w < 2*4^w.length := by
  induction w with
  | nil => decide
  | cons b w ih =>
    rw [store,push,List.length_cons,pow_succ]
    cases b <;> simp [digit] <;> omega

theorem blankConstant (w : List Bool) :
    launch (store w) false = (⟨0,store w,false,false⟩ : State) := rfl

-- Strip the history port at a boundary.
def controls (s : State) := (s.x,s.up,s.bit)
theorem minimum {Y : Type} (r : List Bool → Y) :
    Visibility.Rec (fun w => (controls (launch (store w) false),r w)) id ↔
    Function.Injective r := by
  rw [Visibility.Rec, Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h _ _ e => h _ _ (Prod.ext rfl e),fun h _ _ e => h (congrArg Prod.snd e)⟩

-- A pair of symmetric projective exchanges multiplies by four.
theorem scalePair (z r : ℚ) (nz : z ≠ 0) (nr : r ≠ 0) :
    (2*r)^2 / (r^2 / z) = 4*z := by
  field_simp
  ring

-- All four register updates are controlled permutations. Their inverse
-- unwinds in the reverse order, even off the integer orbit.
variable {A : Type}
def forward (Y : A → A → A ≃ A) (B : A → A → A → A ≃ A) (V : A → A → A ≃ A) (X : A → A ≃ A) (s : A × A × A × A) :=
  let (x,y,v,b) := s
  let z := Y x b y
  let c := B x z v b
  let w := V x z v
  (X w x,z,w,c)
def reverseStep (Y : A → A → A ≃ A) (B : A → A → A → A ≃ A) (V : A → A → A ≃ A) (X : A → A ≃ A) (s : A × A × A × A) :=
  let (u,z,w,c) := s
  let x := (X w).symm u
  let v := (V x z).symm w
  let b := (B x z v).symm c
  (x,(Y x b).symm z,v,b)
theorem undo (Y : A → A → A ≃ A) (B : A → A → A → A ≃ A)
    (V : A → A → A ≃ A) (X : A → A ≃ A) (s : A × A × A × A) :
    reverseStep Y B V X (forward Y B V X s) = s ∧
    forward Y B V X (reverseStep Y B V X s) = s := by
  obtain ⟨x,y,v,b⟩ := s
  simp [forward, reverseStep]

#print axioms bounds
#print axioms minimum
#print axioms scalePair
#print axioms undo
end Fresh
