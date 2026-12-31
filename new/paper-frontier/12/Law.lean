import Std
namespace Carrier
set_option autoImplicit false
set_option maxHeartbeats 12000000
set_option maxRecDepth 100000

/- The anchored local rule forces one global split, at any cardinality.
   h is the self pairing, rev takes the transpose. -/
theorem split {X M : Type} [DecidableEq M] (c : X → X → M) (h : M)
    (rev : M → M) (u : M → Prop)
    (sym : ∀ x y, c y x = rev (c x y))
    (rr : ∀ m, rev (rev m) = m)
    (nu : ∀ m, u m → m ≠ h)
    (ut : ∀ m, u m → u (rev m))
    (law : ∀ x y z, u (c x y) →
       (c x z = h ∧ c y z = c y x) ∨ (c x z = c x y ∧ c y z = h))
    (a b : X) (ab : u (c a b)) :
    ∃ f : X → Bool, ∀ x y, c x y =
      if f x = f y then h else if f x then c b a else c a b := by
  let f := fun x => decide (c a x ≠ h)
  refine ⟨f, fun x y => ?_⟩
  have n := nu _ ab
  have ba := sym a b
  have ub : u (c b a) := ba.symm ▸ ut _ ab
  have m := nu _ ub
  rcases law a b x ab with ⟨ax,bx⟩|⟨ax,bx⟩
  · have dis := law b x y (bx.symm ▸ ub)
    rw [bx] at dis
    have xb : c x b = c a b := by rw [sym b x,bx,ba,rr]
    rw [xb] at dis
    rcases law a b y ab with ⟨ay,by'⟩|⟨ay,by'⟩ <;>
      simp [f,ax,ay,n] <;> grind
  · have dis := law a x y (ax.symm ▸ ab)
    rw [ax] at dis
    have xa : c x a = c b a := by rw [sym a x,ax,ba]
    rw [xa] at dis
    rcases law a b y ab with ⟨ay,by'⟩|⟨ay,by'⟩ <;>
      simp [f,ax,ay,n] <;> grind

/- m hyperbolic pairs in the moving quotient, s fixed radical directions,
   l of these unavailable at the ambiguous read. -/
def pairs (n s l : Nat) := max 1 ((n + 4 + l - s) / 2)
theorem exactPrice (n s l m : Nat) (hl : l ≤ s) :
    pairs n s l ≤ m ↔ 0 < m ∧ n+3 ≤ 2*m+(s-l) := by
  unfold pairs
  omega

def bit (x i : Nat) := x / (2^i) % 2
def q (x : Nat) := (bit x 0 + bit x 1 + bit x 4 + bit x 5 +
  bit x 0 * bit x 4 + bit x 1 * bit x 5 + bit x 2 * bit x 3) % 2
def col (x : Nat) (D : List Nat) := (D.zipIdx.map fun (a,i) => bit x i * a).foldl Nat.xor 0
def base := [36,20,11,4,2,1]
def form := base ++ [128,64,512,256,2048,1024,8192,4096]
def turn (x a : Nat) :=
  x ^^^ (a * (((List.range 14).map (fun i => bit (col a form) i * bit x i)).sum % 2))
def A := [140,1562,1577,1732,1908]
def B := [8460,5722,5737,10052,1908]
def C := [2060,602,617,3652,1908]
theorem triangle :
    B.foldl turn 5 = 12584 ∧ A.foldl turn 12584 = 14270 ∧
    C.foldl turn 14270 = 15251 ∧
    [5,12584,14270,15251].map q = [1,1,1,0] := by decide +kernel
theorem conserved : ∀ x : Fin 64, q (col x.val [32,16,8,52,10,9]) = q x.val := by
  decide +kernel

def gray (i : Nat) := [0,1,3,2][i%4]!
theorem clock : ∀ i : Fin 4, let x := gray i.val
    (2*(x%2)+x/2) ^^^ 1 = gray (i.val+1) := by decide +kernel
theorem smallClock : ∀ i : Fin 4, let x := i.val
    1 - x%2 + 2*((x/2 + x%2)%2) = (x+1)%4 := by decide +kernel
#print axioms split
#print axioms exactPrice
#print axioms triangle
#print axioms conserved
#print axioms clock
#print axioms smallClock
def first := [76,282,1065,4292,12212]
def second := [8140,2138,617,1412,180]
def label5 (x : Nat) := bit 1125337541013670288 (x%64)
theorem lateFailure :
    first.foldl turn 19 = 1082 ∧ second.foldl turn 1082 = 4465 ∧
    first.foldl turn 4465 = 16275 ∧ second.foldl turn 16275 = 15866 ∧
    first.foldl turn 15866 = 11634 ∧ second.foldl turn 11634 = 8216 ∧
    [19,1082,4465,16275,15866,11634,8216].map label5 = [1,1,1,1,1,1,0] := by
  decide +kernel
#print axioms lateFailure
end Carrier
