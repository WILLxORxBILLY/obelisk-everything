import Other
import Obelisk
namespace GammaLogic
open ObeliskV6.Forms.Traceless ObeliskV6.Forms.Traceless.Traceless
open ObeliskV6.Forms.HarmonicResponse (response_involution)
open ObeliskV6.Forms.HarmonicQuadruple (M2)
open ObeliskV6.Bridges.FourStates

abbrev V := Rat × Rat
def act (T : Traceless) (p : V) := T.app p.1 p.2
def det (p q : V) := p.1*q.2 - p.2*q.1
def orbit (J : Traceless) (p : V) (i : Bool) := if i then act J p else p

theorem free (J : Traceless) (hj : J.sq < 0) (p : V) (hp : p.1 ≠ 0 ∨ p.2 ≠ 0) :
    det p (act J p) ≠ 0 := by
  intro z
  have e : J.fixPoly p.1 p.2 = 0 := by rw [fixPoly_wedge]; exact z
  have := interior_no_port J hj _ _ e
  grind

-- The Boolean indices enumerate the actual two distinct rays. The bracket detects
-- the image of each one under J without a third port.
theorem orbit_law (J : Traceless) (hj : J.sq < 0) (p : V) (hp : p.1 ≠ 0 ∨ p.2 ≠ 0)
    (i k : Bool) : det (act J (orbit J p i)) (orbit J p k) = 0 ↔ i ≠ k := by
  have h := free J hj p hp
  have e : act J (act J p) = (J.sq*p.1,J.sq*p.2) := response_involution J _ _
  cases i <;> cases k <;> simp only [orbit,ite_true,Bool.false_eq_true,ite_false,e] <;>
    simp only [det] at h ⊢ <;> grind

theorem contact_other (N J : Traceless) (nz : N ≠ Traceless.zero) (hn : N.sq = 0)
    (hj : J.sq < 0) :
    let p := kerVec N
    ∃ s : Bool → Bool, OneLaw.Law s ∧
      (∀ i k, s i = k ↔ det (act J (orbit J p i)) (orbit J p k) = 0) ∧
      ∀ (f : Bool → Rat) (b : Bool),
        OneLaw.shift s (OneLaw.grade false f) b = -OneLaw.grade false (OneLaw.shift s f) b := by
  have hp := (kerVec_spec N nz hn).2
  have law : OneLaw.Law Bool.not := ((OneLaw.sentence_iff _).mp OneLaw.model).2
  refine ⟨Bool.not,law,fun i k => ?_,(OneLaw.law_iff_anticommute _).mp law false⟩
  rw [law,orbit_law J hj _ hp]

def row (b : Bool) : S := (b,!b)
def diff (a b : S) : S := (a.1 ^^ b.1,a.2 ^^ b.2)
def use (a : S) := (diff a a,diff a (d1 a))

theorem generates (b : Bool) :
    use (row b) = R (row b) (d1 (row b)) ∧
    use (row b) = (neitherS,bothS) ∧
    (use (row b)).1 ≠ (use (row b)).2 ∧
    (use (row b)).1 ≠ row b ∧ (use (row b)).2 ≠ row b ∧
    d2 (use (row b)).1 = (use (row b)).2 ∧ d2 (use (row b)).2 = (use (row b)).1 := by
  cases b <;> decide +kernel

theorem intrinsic (f : S) :
    (d1 f = f ↔ f = neitherS ∨ f = bothS) ∧
    (d2 f = f ↔ f = isS ∨ f = isNotS) := by
  rcases f with ⟨a,b⟩; cases a <;> cases b <;> decide +kernel

-- No unary substitution built from the swap and the identity reaches a constant.
inductive Unary : S → Prop
| start : Unary isS
| pre {f} : Unary f → Unary (d1 f)
| neg {f} : Unary f → Unary (!f.1,!f.2)

theorem no_unary {f : S} (h : Unary f) : f = isS ∨ f = isNotS := by
  induction h with
  | start => exact Or.inl rfl
  | pre _ ih => rcases ih with rfl|rfl <;> decide
  | neg _ ih => rcases ih with rfl|rfl <;> decide

def along (q x : V) (a : Rat) : V := (q.1+a*x.1,q.2+a*x.2)
theorem two_ports (x q : V) (h : det x q ≠ 0) (a : Rat) (ha : a ≠ 0) :
    det (along q x a) (along q x (-a)) ≠ 0 ∧
    det x (along q x a) ≠ 0 ∧ det q (along q x a) ≠ 0 ∧
    det x (along q x a)*det q (along q x (-a)) +
      det x (along q x (-a))*det q (along q x a) = 0 := by
  have h1 : det (along q x a) (along q x (-a)) = 2*a*det x q := by
    simp only [along,det]; grind
  have h2 (t : Rat) : det x (along q x t) = det x q := by simp only [det,along]; grind
  have h3 (t : Rat) : det q (along q x t) = -t*det x q := by simp only [det,along]; grind
  rw [h1,h2,h3,h2,h3]
  grind

theorem wire_basis (N J : Traceless) (nz : N ≠ Traceless.zero) (hn : N.sq = 0) (hj : J.sq < 0) :
    let q := act J (kerVec N)
    det (act N q) q ≠ 0 := by
  let p := kerVec N
  let q := act J p
  have hp := kerVec_spec N nz hn
  have h : det p q ≠ 0 := free J hj _ hp.2
  have h' : det p (act N q) = 0 := (boundary_image_eq_kernel N nz hn q.1 q.2).2.1
  change det (act N q) q ≠ 0
  intro k
  have e : act N q = (0,0) := by
    have z1 : (act N q).1 * det p q = 0 := by simp only [det] at k h' ⊢; grind
    have z2 : (act N q).2 * det p q = 0 := by simp only [det] at k h' ⊢; grind
    apply Prod.ext <;> grind
  exact nz (kill_two N p.1 p.2 q.1 q.2 hp.1 e h)

def flow (N : Traceless) (s : Rat) : M2 Rat :=
  ⟨1+s*N.a,s*N.b,s*N.c,1-s*N.a⟩

theorem flow_read (N : Traceless) (s : Rat) (q : V) :
    ObeliskV6.Forms.HarmonicResponse.act (flow N s) q = along q (act N q) s := by
  simp only [flow,ObeliskV6.Forms.HarmonicResponse.act,along,act,app,Prod.mk.injEq]
  constructor <;> grind

theorem flow_reverse (N : Traceless) (s : Rat) (hn : N.sq = 0) :
    (flow N s).mul (flow N (-s)) = M2.one := by
  have e : flow N (-s) = ⟨1-s*N.a,-(s*N.b),-(s*N.c),1+s*N.a⟩ := by
    simp only [flow,M2.mk.injEq]; grind
  rw [e]; exact flow_invertible N hn s

-- The signs in the lift are not public labels.
def lift (b c : Rat) : Traceless := ⟨0,b,c⟩
def axis : Traceless := ⟨1,0,0⟩
def proj (B : Traceless) : M2 Rat :=
  ⟨(1+B.a)/2,B.b/2,B.c/2,(1-B.a)/2⟩

theorem strict (T : M2 Rat) (swap₁ : T.a = 0) (swap₂ : T.d = 0)
    (square : T.mul T = M2.one) :
    T = (lift T.b T.c).matrix ∧ T.b*T.c = 1 := by
  simp only [M2.mul,M2.one,M2.mk.injEq] at square
  cases T
  simp only [lift,matrix,M2.mk.injEq] at *
  grind

theorem fixed_pair (b c : Rat) (h : b*c = 1) (u v : Rat) :
    (lift b c).fixPoly u v = 0 ↔ u = b*v ∨ u = -b*v := by
  have hb : b ≠ 0 := by grind
  have h1 : b * (lift b c).fixPoly u v = (u-b*v)*(u+b*v) := by
    simp only [lift,fixPoly]; grind
  grind

theorem exchange_pair (b c : Rat) (h : b*c = 1) :
    det (b,1) (-b,1) ≠ 0 ∧ det (b,1) (1,0) ≠ 0 ∧ det (b,1) (0,1) ≠ 0 ∧
    det (act axis (b,1)) (-b,1) = 0 ∧ det (act axis (-b,1)) (b,1) = 0 ∧
    ((proj axis).mul (proj (lift b c))).mul (proj axis) = ⟨1/2,0,0,0⟩ ∧
    (proj (lift b c)).mul (proj (lift b c)) = proj (lift b c) := by
  simp only [det,act,app,axis,proj,lift,M2.mul,M2.mk.injEq]
  grind

theorem no_interior_lift (b c : Rat) (h : b*c < 0) (k : Rat) :
    ((lift b c).smul k).sq ≠ 1 := by
  have e : ((lift b c).smul k).sq = k*k*(b*c) := by simp only [lift,smul,Traceless.sq]; grind
  rw [e]
  by_cases hk : k = 0
  · subst k; grind
  have hk' := Obelisk.ExteriorField.mul_self_pos hk
  have hbc : 0 < -(b*c) := by grind
  have := Lean.Grind.OrderedRing.mul_pos hk' hbc
  grind

theorem recovery_gap :
    ¬ (∃ d : {r : Bool // ∃ _x : Bool, true = r} → Bool,
       ∀ x : Bool, d ⟨true,x,rfl⟩ = x) := by
  intro d
  have h := (Obelisk.recovery_iff_constant_on_fibres (fun _ : Bool => true) id).mp d true false rfl
  exact Bool.noConfusion h

-- Arbitrary nonzero flow parameter. No hypothesis about the output pair.
theorem contact (N J : Traceless) (nz : N ≠ Traceless.zero) (hn : N.sq = 0)
    (hj : J.sq < 0) (a : Rat) (ha : a ≠ 0) :
    let q := act J (kerVec N)
    let x := act N q
    let e := ObeliskV6.Forms.HarmonicResponse.act (flow N a) q
    let d := ObeliskV6.Forms.HarmonicResponse.act (flow N (-a)) q
    det e d ≠ 0 ∧ det x e ≠ 0 ∧ det q e ≠ 0 ∧
    det x e*det q d + det x d*det q e = 0 := by
  dsimp only
  rw [flow_read,flow_read]
  exact two_ports _ _ (wire_basis N J nz hn hj) a ha

-- Index of a primitive adjacent difference up to joint negation.
-- Index 6 indicates an excluded triple (all three parities agree).
def dir (a b : Nat) : Nat :=
  if a%2 == 0 && b%2 == 0 then 6 else
  if b%4 == 0 then 0 else if b%2 == 0 then 1 else
  if a%4 == 0 then 2 else if a%2 == 0 then 3 else
  if a%4 == b%4 then 4 else 5
abbrev Triple := Nat × Nat × Nat
def label (t : Triple) := dir (t.1+4-t.2.1) (t.2.1+4-t.2.2)
def tab (l : List Nat) (i : Nat) := l[i]?.getD 6
def T := tab [0,1,4,5,3,2]
def U := tab [5,4,2,3,0,1]
def reflectD := tab [0,1,2,3,5,4]
def inv12 (t : Triple) : Triple := let p := Bqinv (t.1,t.2.1); (p.1,p.2,t.2.2)
def inv23 (t : Triple) : Triple := (t.1,Bqinv t.2)
def allInput := L4.flatMap fun x => L4.flatMap fun y => L4.map fun z => (x,y,z)

theorem actual_crossings : allInput.all (fun t =>
    label (inv23 t) == T (label t) && label (inv12 t) == U (label t) &&
    (label t == 6 || ((t.1 == t.2.1) == (label t == 2)))) = true := by
  decide +kernel

def hits (t : Triple) := (t.1 == t.2.1)
def sixRead (t : Triple) : List Bool :=
  [hits t,hits (inv23 t),hits (inv23 (inv23 t)),hits (B23 t),
    hits (inv23 (inv12 t)),hits (B23 (inv12 t))]

theorem least_check : allInput.all (fun x => allInput.all fun y =>
    label x == 6 || label y == 6 ||
    ((sixRead x == sixRead y) == (label x == label y))) = true := by
  decide +kernel

def conjugacy := tab [0,2,3,5,4,1]
def braid1 := tab [0,3,2,4,5,1]
def braid2 := tab [1,2,4,3,0,5]
def states := [0,1,2,3,4,5]
theorem action_check : states.all (fun i =>
    conjugacy (T i) == braid1 (conjugacy i) &&
    conjugacy (U i) == braid2 (conjugacy i) &&
    reflectD (T (reflectD i)) == T (T (T i)) &&
    reflectD (U (reflectD i)) == U (U (U i))) = true := by
  decide +kernel

theorem output_check : T 2 = 4 ∧ T (T (T 2)) = 5 ∧ T 2 ≠ T (T (T 2)) ∧
    reflectD 2 = 2 ∧ reflectD (T 2) = T (T (T 2)) ∧
    reflectD (T (T (T 2))) = T 2 := by decide +kernel

def encode (v : Nat) : S := if v == 0 then isS else if v == 1 then neitherS else
  if v == 2 then isNotS else bothS
def update (x y : S) := fuse x (d1 (fuse x y))
def summand (a : Bool) (x : S) : S := if a then x else neitherS
def term (a b c d : Bool) (x y : S) :=
  fuse (fuse (summand a x) (summand b (d1 x))) (fuse (summand c y) (summand d (d1 y)))
def four := L4.map encode
def checks (f : S → S → S) :=
  four.all (fun x => f x x == x) &&
  four.all (fun x => four.all fun y => four.all fun z => f x y != f x z || y == z) &&
  four.any (fun x => four.any fun y => f x y != y)
def bs := [false,true]
theorem unique_update : bs.all (fun a => bs.all fun b => bs.all fun c => bs.all fun d =>
    checks (term a b c d) == (a && b && !c && d)) = true := by decide +kernel
theorem realizes_crossing : pairs4.all (fun p =>
    let x := encode p.1
    let y := encode p.2
    let z := update x y
    z == term true true false true x y && z == encode (Bq p).1 &&
    d1 z == update (d1 x) (d1 y) && d2 z == update (d2 x) (d2 y)) = true := by
  decide +kernel
theorem planted : (bs.all fun b => L4.any fun x =>
    encode x == row b && encode 1 == diff (row b) (row b) &&
    label (x,x,1) == 2 && label (B23 (x,x,1)) == 5 &&
    label (inv23 (x,x,1)) == 4) = true := by decide +kernel

def near (i : Nat) :=
  i != 2 && (T i == 2 || U i == 2 || T 2 == i || U 2 == i)
def k1 (i : Nat) := T (T i)
def k2 (i : Nat) := U (U i)
theorem forced_sets : (states.all fun i =>
    (near i == (i == 4 || i == 5)) &&
    ((k1 i == i) == (i == 0 || i == 1)) &&
    ((k2 i == i) == (i == 2 || i == 3)) &&
    (k1 (k2 i) == k2 (k1 i)) && (k1 (k1 i) == i) && (k2 (k2 i) == i) &&
    ((k1 (k2 i) == i) == near i) && (near (k1 i) == near i) &&
    (near (k2 i) == near i)) = true := by decide +kernel
theorem lost_sign : 4 / (2:Nat) = 5 / 2 ∧ T 4 ≠ 2 ∧ T 5 = 2 := by decide +kernel

-- What projective commutation with the first binary involution forces.
theorem binary_lift (a b c k : Rat) (inv : a*a+b*c=1)
    (nontriv : b ≠ 0 ∨ c ≠ 0)
    (h1 : a=k*a) (h2 : -b=k*b) (h3 : -c=k*c) :
    k = -1 ∧ a = 0 ∧ b*c = 1 := by
  have e : k = -1 := by
    have e1 : (k+1)*b = 0 := by grind
    have e2 : (k+1)*c = 0 := by grind
    grind
  grind

-- Checks
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms free
#print axioms orbit_law
#print axioms contact_other
#print axioms generates
#print axioms intrinsic
#print axioms no_unary
#print axioms two_ports
#print axioms wire_basis
#print axioms flow_read
#print axioms flow_reverse
#print axioms strict
#print axioms fixed_pair
#print axioms exchange_pair
#print axioms no_interior_lift
#print axioms recovery_gap
#print axioms contact
#print axioms actual_crossings
#print axioms least_check
#print axioms action_check
#print axioms output_check
#print axioms unique_update
#print axioms realizes_crossing
#print axioms planted
#print axioms forced_sets
#print axioms lost_sign
#print axioms binary_lift
end GammaLogic
