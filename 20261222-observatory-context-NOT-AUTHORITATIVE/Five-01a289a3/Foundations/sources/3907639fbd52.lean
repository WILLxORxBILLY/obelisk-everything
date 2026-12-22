import SourceResult
import ObeliskV6.Bridges.CosetLoops

/-!
Research calculation. We work with the two-site C₄/⟨2⟩ model of the output
of two full junctions. The model is an input. The overlap is the actual
registered overlap, with the same boundary label used at both ends of the
middle graph. All phases count eighths of a turn modulo 8, with arbitrary
rational lifts. No line multiplication table is supplied.
-/
namespace MixedOutput
open ObeliskV6.Bridges.CosetLoops
set_option maxHeartbeats 4000000
abbrev Face := Fin 2 → Fin 4 → Fin 4 → Rat
abbrev Line := Fin 2 → Fin 4 → Rat
def move (s : Fin 2) (h : Fin 4) : Fin 2 := s + (Fin.ofNat 2 h.val)
def Flat (u : Rat) := ∃ n : Int, u = 8 * (n : Rat)

def ModuleLaw (F : Table) (B : Face) := ∀ s a b c,
  Flat (B s b c + B s a (b+c) - B s (a+b) c - B (move s c) a b - F a b c)
def Exchange (B : Face) (p : Line) := ∀ s g h,
  Flat (p s h + p (move s h) g - p s (g+h) - B (s+1) g h + B s g h)
def square (p : Line) := p 0 2 + p 1 2

/-- Close the square on the nonidentity stabilizer element. -/
theorem telescope {F : Table} {B : Face} {p : Line}
    (h : ModuleLaw F B) (e : Exchange B p) :
    Flat (square p + cycle F) := by
  obtain ⟨x0,h0⟩ := h 0 1 0 1
  obtain ⟨x1,h1⟩ := h 0 1 1 1
  obtain ⟨x2,h2⟩ := h 0 1 2 1
  obtain ⟨x3,h3⟩ := h 0 1 3 1
  obtain ⟨y0,k0⟩ := e 0 1 0
  obtain ⟨y2,k2⟩ := e 0 1 2
  obtain ⟨y3,k3⟩ := e 0 1 3
  obtain ⟨z,hz⟩ := e 1 1 1
  refine ⟨y0+y2+y3-z-x0-x1-x2-x3,?_⟩
  simp only [show move 0 0 = 0 by rfl, show move 0 1 = 1 by rfl,
    show move 0 2 = 0 by rfl, show move 0 3 = 1 by rfl, show move 1 1 = 0 by rfl,
    show (0:Fin 2)+1 = 1 by rfl, show (1:Fin 2)+1 = 0 by rfl,
    show (0:Fin 4)+1 = 1 by rfl, show (1:Fin 4)+0 = 1 by rfl,
    show (1:Fin 4)+1 = 2 by rfl, show (1:Fin 4)+2 = 3 by rfl,
    show (2:Fin 4)+1 = 3 by rfl, show (1:Fin 4)+3 = 0 by rfl,
    show (3:Fin 4)+1 = 0 by rfl, square, cycle] at h0 h1 h2 h3 k0 k2 k3 hz ⊢
  push_cast
  grind

theorem residue_path (i j k : Graph) (ij : i ≠ j) (jk : j ≠ k) (ik : i ≠ k)
    (t : Fin 2) (a b c : Fin 8)
    (u : Full (overlap i j t (b-a))) (v : Full (overlap j k t (c-b))) :
    cycle (overlap i k t (c-a)) % 8 = 4*(t.val : Int) := by
  have f := (full_iff _ _ ij _ _).mp u
  have g := (full_iff _ _ jk _ _).mp v
  rw [residue i k ik]
  exact (by decide : ∀ (t : Fin 2) (a b c : Fin 8),
    (b-a).val % 4 = 2*t.val → (c-b).val % 4 = 2*t.val →
    (4*(t.val : Int) + 6*(c-a).val) % 8 = 4*(t.val : Int)) t a b c f g

/-- The observed phase of a square in the two-site output on any full path.
No existence, choice, normalization or uniqueness of a particular gauge
was used to derive the phase from the two laws. -/
theorem forced (i j k : Graph) (ij : i ≠ j) (jk : j ≠ k) (ik : i ≠ k)
    (t : Fin 2) (a b c : Fin 8)
    (u : Full (overlap i j t (b-a))) (v : Full (overlap j k t (c-b)))
    {B : Face} {p : Line} (h : ModuleLaw (overlap i k t (c-a)) B) (e : Exchange B p) :
    Flat (square p - 4 * (t.val : Rat)) := by
  obtain ⟨n,l⟩ := telescope h e
  have rr := residue_path i j k ij jk ik t a b c u v
  let w := cycle (overlap i k t (c-a))
  have f : w + 4*(t.val : Int) = 8 * (w/8 + (t.val : Int)) := by
    change w % 8 = _ at rr
    omega
  refine ⟨n - (w/8 + (t.val : Int)),?_⟩
  have g := congrArg (fun z : Int => (z : Rat)) f
  change square p + (w : Rat) = _ at l
  push_cast at g ⊢
  grind

/-- Explicit witness on the registered cochain, including the possible
difference of 4 in the endpoint labels. -/
def carry (a b : Fin 4) : Int := ((a.val + b.val)/4 : Nat)
def std (t : Fin 2) : Table := fun a b c => 4*(t.val : Int)*c.val*carry a b
def faceInt (F : Table) (t s : Fin 2) (a b : Fin 4) : Int :=
  4*(t.val : Int)*s.val*carry a b + primitive (fun x y z => F x y z - std t x y z) a b

private theorem trivialize : ∀ i k : Graph, i ≠ k → ∀ t : Fin 2, ∀ d : Fin 8,
    d.val % 4 = 0 → ∀ a b c, gap (fun x y z =>
      overlap i k t d x y z - std t x y z) a b c % 8 = 0 := by
  decide +kernel

private theorem standard : ∀ t s a b c,
    let f := fun (r : Fin 2) x y => 4*((t : Fin 2).val : Int)*r.val*carry x y
    (f s b c + f s a (b+c) - f s (a+b) c - f (move s c) a b - std t a b c) % 8 = 0 := by
  decide +kernel

private theorem exch : ∀ t s g h,
    let f := fun (r : Fin 2) => 4*((t : Fin 2).val : Int)*r.val*carry g h
    let p := fun (x : Fin 4) => (t.val : Int)*x.val
    (p h + p g - p (g+h) - f (s+1) + f s) % 8 = 0 := by
  decide +kernel

private theorem flat_of_int (m : Int) (h : m % 8 = 0) : Flat (m : Rat) := by
  refine ⟨m/8,?_⟩
  have e : m = 8 * (m/8) := by omega
  exact_mod_cast e

theorem witness (i j k : Graph) (ij : i ≠ j) (jk : j ≠ k) (ik : i ≠ k)
    (t : Fin 2) (a b c : Fin 8)
    (u : Full (overlap i j t (b-a))) (v : Full (overlap j k t (c-b))) :
    ∃ B p, ModuleLaw (overlap i k t (c-a)) B ∧ Exchange B p := by
  have f := (full_iff _ _ ij _ _).mp u
  have g := (full_iff _ _ jk _ _).mp v
  have r := (by decide : ∀ (t : Fin 2) (a b c : Fin 8),
    (b-a).val % 4 = 2*t.val → (c-b).val % 4 = 2*t.val →
    (c-a).val % 4 = 0) t a b c f g
  let F := overlap i k t (c-a)
  let L := faceInt F t
  refine ⟨fun s x y => (L s x y : Rat), fun _ x => (((t.val : Int)*x.val : Int) : Rat),?_,?_⟩
  · intro s x y z
    have h := trivialize i k ik t (c-a) r x y z
    have e := standard t s x y z
    have q : (L s y z + L s x (y+z) - L s (x+y) z - L (move s z) x y - F x y z) % 8 = 0 := by
      unfold L faceInt F
      unfold gap at h
      dsimp only at h e
      omega
    have m := flat_of_int _ q
    push_cast at m
    exact m
  · intro s x y
    have e := exch t s x y
    have q : ((t.val : Int)*y.val + (t.val : Int)*x.val - (t.val : Int)*(x+y).val -
        L (s+1) x y + L s x y) % 8 = 0 := by
      unfold L faceInt
      dsimp only at e
      omega
    have m := flat_of_int _ q
    push_cast at m ⊢
    exact m

/-- The same three nonzero graph indices work for both bulks,
even with the outer cochain labels held fixed. -/
theorem both (t : Fin 2) :
    ∃ b : Fin 8, Full (overlap 1 2 t (b-0)) ∧ Full (overlap 2 3 t (0-b)) ∧
      ∃ B p, ModuleLaw (overlap 1 3 t (0-0)) B ∧ Exchange B p := by
  let b : Fin 8 := if t = 0 then 0 else 2
  have u : Full (overlap 1 2 t (b-0)) :=
    (full_iff _ _ (by decide) _ _).mpr (by unfold b; revert t; decide)
  have v : Full (overlap 2 3 t (0-b)) :=
    (full_iff _ _ (by decide) _ _).mpr (by clear u; unfold b; revert t; decide)
  exact ⟨b,u,v,witness 1 2 3 (by decide) (by decide) (by decide) t 0 b 0 u v⟩

structure PathData where
  i : Graph
  j : Graph
  k : Graph
  ij : i ≠ j
  jk : j ≠ k
  ik : i ≠ k
  t : Fin 2
  a : Fin 8
  b : Fin 8
  c : Fin 8
  u : Full (overlap i j t (b-a))
  v : Full (overlap j k t (c-b))
  B : Face
  p : Line
  h : ModuleLaw (overlap i k t (c-a)) B
  e : Exchange B p

def trivialSquare (x : PathData) : Prop := Flat (square x.p)
theorem exact_sign (x : PathData) : trivialSquare x ↔ x.t = 0 := by
  obtain ⟨n,h⟩ := forced _ _ _ x.ij x.jk x.ik _ _ _ _ x.u x.v x.h x.e
  constructor
  · rintro ⟨m,l⟩
    have r : (4 : Int) * x.t.val = 8*(m-n) := by
      apply Rat.intCast_inj.mp
      push_cast
      grind
    omega
  · intro e
    exact ⟨n, by simp [e] at h; grind⟩

theorem recover :
    ∃ decode : {y // ∃ x, trivialSquare x = y} → Fin 2,
      ∀ x, decode ⟨trivialSquare x,x,rfl⟩ = x.t := by
  apply (Obelisk.recovery_iff_constant_on_fibres trivialSquare PathData.t).mpr
  intro x y r
  have h := (exact_sign x).symm.trans ((Iff.of_eq r).trans (exact_sign y))
  omega

def support (x : PathData) := (x.i,x.j,x.k,x.a,x.c)
theorem collision : ∃ x y : PathData, support x = support y ∧ x.t ≠ y.t := by
  obtain ⟨b,u,v,B,p,h,e⟩ := both 0
  obtain ⟨d,r,w,C,q,f,g⟩ := both 1
  exact ⟨⟨1,2,3,by decide,by decide,by decide,0,0,b,0,u,v,B,p,h,e⟩,
         ⟨1,2,3,by decide,by decide,by decide,1,0,d,0,r,w,C,q,f,g⟩,
         rfl, by change (0 : Fin 2) ≠ 1; decide⟩

end MixedOutput

namespace MixedSites
open ObeliskV6.Bridges.QuaternionFourClass
open ObeliskV6.Bridges.QuaternionBoundaries (emb)
open ObeliskV6.Bridges.CosetLoops (power axis)
open TwistStudy.Memory.React.Formation.Handoff.Meridian
open TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Source
set_option maxHeartbeats 18000000
set_option maxRecDepth 8000

/-- Two copies of each grade in a balanced product. At grade one a
representative is (g,g⁻¹), and changing representative multiplies g on
the right by an element of the middle graph. -/
def site (j : Fin 4) (g : G) : Fin 2 := if graphBit j g then 0 else 1

theorem balanced : ∀ j g h, site j (gmul g h) = site j g ↔ Graph j h := by
  unfold site graphBit Graph
  decide +kernel

theorem central : ∀ j g, site j (gmul tt g) = site j g + 1 ∧
    site j (gmul 12 g) = site j (gmul tt g) := by decide +kernel

theorem local_action : ∀ i j k : Fin 4, i ≠ j → j ≠ k → i ≠ k → ∀ g h,
    site j (gmul (emb i (power (axis i k) h)) g) = MixedOutput.move (site j g) h := by
  decide +kernel

theorem stabilizer : ∀ i j k : Fin 4, i ≠ j → j ≠ k → i ≠ k → ∀ g,
    (Graph i g ∧ Graph j g ∧ Graph k g) ↔ g = 0 ∨ g = 4 := by
  unfold Graph
  decide +kernel

theorem intersections : (∀ i k : Fin 4, i ≠ k → ∃ d b, ∀ g,
    (Graph i g ∧ Graph k g) ↔ band d b g) ∧
    (∀ d b, ∃ i k : Fin 4, i ≠ k ∧ ∀ g, band d b g ↔ (Graph i g ∧ Graph k g)) := by
  unfold Graph band
  decide +kernel

end MixedSites
#print axioms MixedOutput.telescope
#print axioms MixedOutput.residue_path
#print axioms MixedOutput.forced
#print axioms MixedOutput.witness
#print axioms MixedOutput.both
#print axioms MixedOutput.exact_sign
#print axioms MixedOutput.recover
#print axioms MixedOutput.collision
#print axioms MixedSites.balanced
#print axioms MixedSites.central
#print axioms MixedSites.local_action
#print axioms MixedSites.stabilizer
#print axioms MixedSites.intersections

namespace MixedSites
open ObeliskV6.Bridges.QuaternionFourClass
open ObeliskV6.Bridges.QuaternionBoundaries (emb)
open ObeliskV6.Bridges.CosetLoops (power axis Full overlap full_iff)
set_option maxHeartbeats 6000000

/-- For three factors, use the prefixes g and gh at fixed total grade.
Balancing at the two middle boundaries acts separately on the prefixes. -/
abbrev Pair := Fin 2 × Fin 2
def coords (j k : Fin 4) (g v : G) : Pair := (site j g, site k v)
def copyIndex (x : Pair) := x.1+x.2
def left (x : Pair) : Pair := (x.1+1,x.2)
def right (x : Pair) : Pair := (x.1,x.2+1)
def diag (x : Pair) (a : Fin 4) : Pair :=
  (MixedOutput.move x.1 a, MixedOutput.move x.2 a)

theorem outer_action (i j k l : Fin 4) (ij : i ≠ j) (ik : i ≠ k)
    (il : i ≠ l) (jl : j ≠ l) (kl : k ≠ l) (g v : G) (a : Fin 4) :
    let h := emb i (power (axis i l) a)
    coords j k (gmul h g) (gmul h v) = diag (coords j k g v) a :=
  Prod.ext (local_action i j l ij jl il g a) (local_action i k l ik kl il v a)

theorem two_copies : (∀ x y, copyIndex x = copyIndex y ↔ ∃ a, diag x a = y) ∧
    (∀ b, ∃ x, copyIndex x = b) ∧
    (∀ x a, diag x a = x ↔ a = 0 ∨ a = 2) := by
  refine ⟨?_,?_,?_⟩
  · rintro ⟨a,b⟩ ⟨c,d⟩
    revert a b c d
    decide
  · exact fun b => ⟨(b,0),(by decide : ∀ c, copyIndex (c,0) = c) b⟩
  · rintro ⟨a,b⟩
    revert a b
    decide

theorem on_prefixes (j k : Fin 4) (g v : G) :
    coords j k (gmul tt g) v = left (coords j k g v) ∧
    coords j k g (gmul tt v) = right (coords j k g v) :=
  ⟨Prod.ext (central j g).1 rfl,Prod.ext rfl (central k v).1⟩

theorem exchanges : ∀ x, copyIndex (left x) ≠ copyIndex x ∧
    copyIndex (right x) ≠ copyIndex x ∧ left (right x) = right (left x) ∧
    left (right x) = diag x 1 ∧ diag x 1 ≠ x := by
  rintro ⟨a,b⟩
  revert a b
  decide

theorem fourth_edge (i j k l : Fin 4) (ij : i ≠ j) (jk : j ≠ k)
    (kl : k ≠ l) (il : i ≠ l) (t : Fin 2) (a b c d : Fin 8)
    (u : Full (overlap i j t (b-a))) (v : Full (overlap j k t (c-b)))
    (w : Full (overlap k l t (d-c))) : Full (overlap i l t (d-a)) := by
  apply (full_iff _ _ il _ _).mpr
  have h₁ : ∀ (t : Fin 2) (a b c : Fin 8), (b-a).val % 4 = 2*t.val →
      (c-b).val % 4 = 2*t.val → (c-a).val % 4 = 0 := by decide
  have h₂ : ∀ (t : Fin 2) (a c d : Fin 8), (c-a).val % 4 = 0 →
      (d-c).val % 4 = 2*t.val → (d-a).val % 4 = 2*t.val := by decide
  exact h₂ t a c d (h₁ t a b c ((full_iff _ _ ij _ _).mp u) ((full_iff _ _ jk _ _).mp v))
    ((full_iff _ _ kl _ _).mp w)

end MixedSites
#print axioms MixedSites.outer_action
#print axioms MixedSites.two_copies
#print axioms MixedSites.on_prefixes
#print axioms MixedSites.exchanges
#print axioms MixedSites.fourth_edge
