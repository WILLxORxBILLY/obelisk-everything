import ObeliskV6.Bridges.ComparisonTheorem
import Obelisk.Recovery

/-!
# The lift square for the three abelian subgroups of order eight

**Stated choice.** Use the diagonal loop convention, transport the square by
(z,1), and measure in sixteenths of a turn. The coordinates on each boundary
are the C₄ carry, C₂ carry and mixed carry. The kernel decoration is the
alternating class detected by the commuting generators. This calculation
uses the signed product correction and the prism through z.
-/
namespace ObeliskV6.Bridges.CosetSquare
open QuaternionFourClass (G gmul om)
set_option maxHeartbeats 30000000
set_option maxRecDepth 6000
abbrev H := Fin 8
abbrev Axis := Fin 3
def plus (a b : H) : H :=
  ⟨((a.val+b.val)%4 + 4*((a.val/4+b.val/4)%2))%8,by omega⟩
def inv (a : H) : H := ⟨((4-a.val%4)%4+4*(a.val/4))%8,by omega⟩
def inc (i : Axis) (a : H) : G :=
  ⟨(8*(a.val/4)+4*(a.val%4/2)+(if a.val%2 = 0 then 0 else i.val+1))%16,by omega⟩
def outside (i : Axis) : G := if i = 0 then 2 else 1

theorem coordinates : ∀ i : Axis,
    (∀ a b, inc i (plus a b) = gmul (inc i a) (inc i b) ∧ plus a b = plus b a) ∧
    (∀ a b, inc i a = inc i b → a = b) ∧
    (∀ a, inc i a ≠ outside i ∧ gmul (inc i a) (outside i) =
      gmul (outside i) (inc i (inv a))) ∧
    gmul (outside i) (outside i) = inc i 2 := by decide +kernel

abbrev Pair := H → H → Int
abbrev Triple := H → H → H → Int
def Z : Pair := fun a b => 8*(a.val%2 : Nat)*(b.val/4 : Nat)
def δ (f : H → Int) (a b : H) := f b - f (plus a b) + f a
def d (f : Pair) (a b c : H) := f b c - f (plus a b) c + f a (plus b c) - f a b
def D (f : Triple) (a b c e : H) :=
  f b c e - f (plus a b) c e + f a (plus b c) e - f a b (plus c e) + f a b c

def ambient (s : Int) (a b c e : G) : Int := 8*s*om a b c e
def alpha (i : Axis) (s : Int) (ψ : Triple) (a b c : H) :=
  let p := ambient s
  let g := outside i
  let h := inc i
  p (h a) (h b) (h c) g - p (h a) (h b) g (h (inv c)) +
    p (h a) g (h (inv b)) (h (inv c)) - p g (h (inv a)) (h (inv b)) (h (inv c)) +
    ψ (inv a) (inv b) (inv c) - ψ a b c

def beta (i : Axis) (s : Int) (a b : H) :=
  let p := ambient s
  let g := outside i
  let h := inc i
  p (h a) g (h (inv b)) g - p (h a) (h b) g g - p g (h (inv a)) (h (inv b)) g +
    p g (h (inv a)) g (h b) - p (h a) g g (h b) - p g g (h a) (h b)

-- All ambient terms of the return prism contain the sign or identity.
def prism (ψ : Triple) (a b : H) := ψ 2 a b - ψ a 2 b + ψ a b 2
def square (i : Axis) (s : Int) (ψ : Triple) (B : Pair) (a b : H) :=
  -B a b - B (inv a) (inv b) - beta i s a b - prism ψ a b

def Valid (i : Axis) (s : Int) (ψ : Triple) (B : Pair) (u : H → Int) : Prop :=
  (∀ a b c e, (D ψ a b c e - ambient s (inc i a) (inc i b) (inc i c) (inc i e)) % 16 = 0) ∧
  (∀ a b c, (d B a b c - alpha i s ψ a b c) % 16 = 0) ∧
  (∀ a b, (square i s ψ B a b - s * Z a b - δ u a b) % 16 = 0)

-- Five independent columns for the origin, three carry coordinates and lift.
def basis (i : Axis) (j : Fin 5) (a b c : H) : Int :=
  match j.val with
  | 0 => if i = 2 then 8*(a.val%4/2 : Nat)*(b.val%2 : Nat)*(c.val/4 : Nat) else 0
  | 1 => 4*(a.val%4 : Nat)*((b.val%4+c.val%4)/4 : Nat)
  | 2 => 8*(a.val/4 : Nat)*(b.val/4 : Nat)*(c.val/4 : Nat)
  | 3 => 8*(a.val/4 : Nat)*((b.val%4+c.val%4)/4 : Nat)
  | _ => 0

def lift (i : Axis) (j : Fin 5) (a b : H) : Int :=
  let m : Nat := match j.val with
    | 0 => if i = 1 then 0 else 0x88880000888800000000000000000000888800008888000000000000
    | 1 => 0x440000000c0c080c884c840004000c000400400c0c00080844c840000000000
    | 3 => 0x880000080088800800880808008088080080000808000008800000000000000
    | _ => 0
  if j = 4 then Z a b else ((m >>> (4*(8*a.val+b.val)))%16 : Nat)

def repair (j : Fin 5) (a : H) : Int :=
  let m : Nat := if j = 1 then 0x246064a0 else if j = 3 then 0x8080000 else 0
  ((m >>> (4*a.val))%16 : Nat)

def active (j : Fin 5) : Int := if j = 0 then 1 else 0

private theorem columns : ∀ i j, Valid i (active j) (basis i j) (lift i j) (repair j) := by
  unfold Valid
  decide +kernel

private theorem pay (x y k z : Int) (hx : x % 16 = 0) (hy : y % 16 = 0)
    (eq : z = x + k*y) : z % 16 = 0 := by
  rw [eq,Int.add_emod,Int.mul_emod,hx,hy]
  simp

private theorem combine {i s t ψ φ B C u v}
    (h : Valid i s ψ B u) (g : Valid i t φ C v) (k : Int) :
    Valid i (s+k*t) (fun a b c => ψ a b c + k*φ a b c)
      (fun a b => B a b + k*C a b) (fun a => u a + k*v a) := by
  refine ⟨?_,?_,?_⟩
  · intro a b c e
    apply pay _ _ k _ (h.1 a b c e) (g.1 a b c e)
    unfold D ambient
    grind
  · intro a b c
    apply pay _ _ k _ (h.2.1 a b c) (g.2.1 a b c)
    simp only [d,alpha,ambient]
    grind
  · intro a b
    apply pay _ _ k _ (h.2.2 a b) (g.2.2 a b)
    simp only [square,prism,beta,δ,ambient]
    grind

def mix (s x y z l : Int) (v : Fin 5 → Int) :=
  ((((0 + s*v 0) + x*v 1) + y*v 2) + z*v 3) + l*v 4

def boundary (i : Axis) (s x y z : Int) : Triple :=
  fun a b c => mix s x y z 0 fun j => basis i j a b c
def decoration (i : Axis) (s x y z l : Int) : Pair :=
  fun a b => mix s x y z l fun j => lift i j a b
def correction (s x y z l : Int) (a : H) :=
  mix s x y z l fun j => repair j a

/-- Both lifts for each of the 4 × 2 × 2 carry coordinates. The first
equation is boundary admissibility, the second is the full-stabilizer
condition, and the third identifies the square up to a coboundary. -/
theorem extension (i : Axis) (s x y z l : Int) :
    Valid i s (boundary i s x y z) (decoration i s x y z l) (correction s x y z l) := by
  have h : Valid i 0 (fun _ _ _ => 0) (fun _ _ => 0) (fun _ => 0) := by
    simp [Valid,D,ambient,d,alpha,square,beta,prism,δ]
  have g := combine (combine (combine (combine (combine h (columns i 0) s)
    (columns i 1) x) (columns i 2) y) (columns i 3) z) (columns i 4) l
  have e : active 0 = 1 ∧ active 1 = 0 ∧ active 2 = 0 ∧ active 3 = 0 ∧ active 4 = 0 :=
    by decide
  have b : basis i 4 = fun _ _ _ => 0 := rfl
  simp only [e.1,e.2.1,e.2.2.1,e.2.2.2.1,e.2.2.2.2,b,Int.zero_add,Int.mul_one,
    Int.mul_zero,Int.add_zero] at g
  unfold boundary decoration correction
  simpa only [mix,Int.zero_add,Int.zero_mul,Int.add_zero] using g

def Trivial (f : Pair) := ∃ u : H → Rat, ∀ a b : H,
  ∃ k : Int, (f a b : Rat)/16 - (u b - u (plus a b) + u a) = k

theorem kernel : (∀ a b c, d Z a b c % 16 = 0) ∧ (∀ a b, 2*Z a b % 16 = 0) ∧
    ¬ Trivial Z := by
  refine ⟨by decide +kernel,by decide +kernel,?_⟩
  rintro ⟨u,h⟩
  obtain ⟨a,ha⟩ := h 1 4
  obtain ⟨b,hb⟩ := h 4 1
  rw [show Z 1 4 = 8 from rfl,show plus 1 4 = 5 from rfl] at ha
  rw [show Z 4 1 = 0 from rfl,show plus 4 1 = 5 from rfl] at hb
  have bad : 2*(a-b) = 1 := by
    apply Rat.intCast_inj.mp
    push_cast at ha hb ⊢
    grind
  omega

def output (i : Axis) (s : Fin 2) (x y z l : Int) :=
  square i s.val (boundary i s.val x y z) (decoration i s.val x y z l)

theorem square_trivial (i : Axis) (s : Fin 2) (x y z l : Int) :
    Trivial (output i s x y z l) ↔ s = 0 := by
  let u := correction s.val x y z l
  have h (a b : H) : ∃ m : Int, (output i s x y z l a b : Rat)/16 -
      (s.val * (Z a b : Rat))/16 - ((u b : Rat)/16 - (u (plus a b) : Rat)/16 +
      (u a : Rat)/16) = m := by
    let w := output i s x y z l a b - s.val*Z a b - δ u a b
    have h₁ : w % 16 = 0 := (extension i s.val x y z l).2.2 a b
    have h₂ : w = 16*(w / 16) := by omega
    have h₃ := congrArg (fun a : Int => (a : Rat)) h₂
    refine ⟨w / 16,?_⟩
    simp only [w,δ] at h₃ ⊢
    push_cast at h₃ ⊢
    grind
  constructor
  · rintro ⟨v,hv⟩
    apply Classical.byContradiction
    intro ne
    have one : s.val = 1 := by omega
    apply kernel.2.2
    refine ⟨fun a => v a - (u a : Rat)/16,?_⟩
    intro a b
    obtain ⟨m,hm⟩ := h a b
    obtain ⟨n,hn⟩ := hv a b
    rw [one] at hm
    refine ⟨n-m,?_⟩
    push_cast at hm ⊢
    grind
  · intro e
    refine ⟨fun a => (u a : Rat)/16,?_⟩
    intro a b
    obtain ⟨m,hm⟩ := h a b
    rw [show s.val = 0 by rw [e];rfl] at hm
    exact ⟨m,by push_cast at hm; grind⟩

theorem recovery (i : Axis) (x y z l : Int) :
    let read := fun s => Trivial (output i s x y z l)
    ∃ decode : {p // ∃ s, read s = p} → Fin 2, ∀ s, decode ⟨read s,s,rfl⟩ = s := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ (fun s => s)).mpr
  intro a b eq
  have iff := Iff.of_eq eq
  simp only [square_trivial] at iff
  omega


-- Arbitrary binary rephasing on a boundary and unary rephasing on a lift
-- change the product only by a coboundary. The returned sign is 2 in H.
def gauge (ξ : H → H → Rat) (v : H → Rat) (a b : H) :=
  ξ (inv a) (inv b) - ξ a b + v b - v (plus a b) + v a

def drift (ξ : H → H → Rat) (a b c : H) :=
  ξ b c - ξ (plus a b) c + ξ a (plus b c) - ξ a b

theorem rephase (ξ : H → H → Rat) (v : H → Rat) :
    ∃ u : H → Rat, ∀ a b,
      -gauge ξ v a b - gauge ξ v (inv a) (inv b) -
        (drift ξ 2 a b - drift ξ a 2 b + drift ξ a b 2) =
          u b - u (plus a b) + u a := by
  have facts : (∀ a, inv (inv a) = a ∧ plus 2 a = plus a 2) ∧
      ∀ a b, plus (inv a) (inv b) = inv (plus a b) := by decide +kernel
  refine ⟨fun a => ξ 2 a - ξ a 2 - v a - v (inv a),?_⟩
  intro a b
  simp only [gauge,drift,(facts.1 a).1,(facts.1 b).1,(facts.1 a).2,(facts.1 b).2,facts.2]
  grind

-- Cyclic restrictions to w, t and wt detect all sixteen carry choices.
def trace4 (f : Triple) (a : H) :=
  f a 0 a + f a a a + f a (plus a a) a + f a (plus (plus a a) a) a

theorem carry_coordinates : ∀ x : Fin 4, ∀ y z : Fin 2,
    let f := boundary 0 0 x.val y.val z.val
    trace4 f 1 % 16 = 4*(x.val : Int) ∧
    (f 4 0 4 + f 4 4 4) % 16 = 8*(y.val : Int) ∧
    (trace4 f 5 - trace4 f 1) % 16 = 8*(z.val : Int) := by decide +kernel

/-- On the i-axis, take zero carry coordinates and the first lift. -/
theorem lift_witness : Trivial (output 0 0 0 0 0 0) ∧ ¬ Trivial (output 0 1 0 0 0 0) :=
  ⟨(square_trivial 0 0 0 0 0 0).mpr rfl,
   fun h => (by decide : (1 : Fin 2) ≠ 0) ((square_trivial 0 1 0 0 0 0).mp h)⟩

end ObeliskV6.Bridges.CosetSquare
