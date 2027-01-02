import ObeliskV6.Analysis.LadderSqOne
import Obelisk.Recovery
import ObeliskV6.Bridges.ComparisonTheorem
import ObeliskV6.Bridges.SwapGappedBoundaries
import ObeliskV6.Bridges.CosetLoops
import ObeliskV6.Bridges.CosetSquare
import ObeliskV6.Bridges.CosetTransport
import ObeliskV6.Analysis.Substrate.OperationalAnomalyDetection

/-! The two different maximal-subgroup witnesses, in the registered loop and
square conventions. No axiomatization of fusion categories is assumed. -/
namespace C76Gauging
open ObeliskV6.Bridges ObeliskV6.Cited.PointedMorita
open QuaternionFourClass (gmul pq aa om half4 tt univ)
open QuaternionBoundaries (emb)
open ObeliskV6.Analysis.Games.MixedFluxMultiplicity
open Obelisk.Substrate.OperationalAnomalyDetection
set_option maxHeartbeats 12000000
set_option maxRecDepth 8000

abbrev G16 := QuaternionFourClass.G
def C76 : GluingRecovery.Bulk := half4 om
def Abelian (A : G16 → Bool) : Prop :=
  ∀ a b, A a = true → A b = true → gmul a b = gmul b a
def slant (f : GluingRecovery.Bulk) (g a b c : G16) : Rat :=
  f g a b c - f a g b c + f a b g c - f a b c g
def two (f : GluingRecovery.Bulk) (g h a b : G16) : Rat :=
  slant f g h a b - slant f g a h b + slant f g a b h
def primitive (g h a : G16) : Rat :=
  ((QuaternionClass.y (pq g) : Rat) * aa h - (QuaternionClass.y (pq h) : Rat) * aa g) *
    (QuaternionClass.x (pq a) : Rat) / 4

-- Identity on the whole table. Restrict to the joint centralizer for group slants.
theorem two_exact (g h a b : G16) :
    two C76 g h a b = primitive g h b - primitive g h (gmul a b) + primitive g h a := by
  have carry : ∀ p q : G16, (QuaternionClass.x (pq (gmul p q)) : Rat) =
      (QuaternionClass.x (pq p) : Rat) + QuaternionClass.x (pq q) -
      2 * QuaternionClass.x (pq p) * QuaternionClass.x (pq q) := by decide +kernel
  simp only [two,slant,C76,half4,om,QuaternionClass.c3,primitive,Nat.cast_mul,carry]
  ring

-- The guarded operational index takes elementary abelian groups only.
theorem operational {n : Nat} (f : ElemAb2 n → G16) (e : f 0 = 0)
    (hom : ∀ a b, f (a+b) = gmul (f a) (f b)) (g : G16) (h : ElemAb2 n) :
    (∀ a b c, slant C76 g (f a) (f b) (f c) = 0) ∧
    ∃ w : NormalizedCocycle3 n,
      (∀ a b c, w.ω a b c = Complex.exp (2 * Real.pi * Complex.I *
        (slant C76 g (f a) (f b) (f c) : ℂ))) ∧ fluxCompleteIndex w h = 1 := by
  have sq (a : ElemAb2 n) : gmul (f a) (f a) = 0 := by rw [← hom,elemAb2_add_self,e]
  have hx : ∀ a : G16, gmul a a = 0 → QuaternionClass.x (pq a) = 0 := by decide +kernel
  have flat (a b c : ElemAb2 n) : slant C76 g (f a) (f b) (f c) = 0 := by
    simp [slant,C76,half4,om,QuaternionClass.c3,hx _ (sq a),hx _ (sq b)]
  refine ⟨flat,trivialCocycle3 n,?_,trivialCocycle3_fluxCompleteIndex_eq_one n h⟩
  intro a b c
  simp [trivialCocycle3,flat]

open Obelisk.Readings.ClosureMemory (D H)
open GluingRecovery (zero)
theorem transport (i : Fin 4) (l : Fin 3) :
    (∃ A, CosetTransport.Decorates zero tt i l A ∧ CosetTransport.Table A D ∧
      ¬ CosetTransport.Table A H) ∧
    (∃ A, CosetTransport.Decorates C76 tt i l A ∧ CosetTransport.Table A H ∧
      ¬ CosetTransport.Table A D) := by
  have c : GluingRecovery.Central tt := QuaternionDomainWall.tt_central
  obtain ⟨⟨A,a⟩,p⟩ := CosetTransport.end_iff zero GluingRecovery.controls.1 tt c rfl i l
  obtain ⟨⟨B,b⟩,q⟩ := CosetTransport.end_iff C76 GluingRecovery.controls.2.1 tt c rfl i l
  have d := (p A a).1.mpr ((GluingRecovery.to_zero zero).mpr (GluingRecovery.flat _))
  have self : GluingRecovery.Matches C76 GluingRecovery.twist := by
    have eq : (fun u v w s => C76 u v w s - GluingRecovery.twist u v w s) = zero := by
      funext u v w s
      simp [C76,GluingRecovery.twist,zero]
    unfold GluingRecovery.Matches
    rw [eq]
    exact GluingRecovery.flat univ
  have h := (q B b).2.1.mpr self
  exact ⟨⟨A,a,d,CosetTransport.incompatible A d⟩,⟨B,b,h,fun d' => CosetTransport.incompatible B d' h⟩⟩

def LoopWitness (i : Fin 4) : Prop := ∀ ψ : CosetLoops.Phase,
  CosetLoops.Exact (CosetLoops.loop zero ψ i tt) ∧
  CosetLoops.Normal (CosetLoops.loop C76 ψ i tt) ∧
  CosetLoops.Closed (CosetLoops.loop C76 ψ i tt) ∧
  (∃ z : Int, CosetLoops.value (CosetLoops.loop C76 ψ i tt) = 4/8 + z) ∧
  ¬ CosetLoops.Exact (CosetLoops.loop C76 ψ i tt)

theorem quaternion (i : Fin 4) : LoopWitness i := by
  intro ψ
  obtain ⟨_,v,n⟩ := CosetLoops.coordinates ψ i
  refine ⟨?_,?_,?_,v,n⟩
  · rw [(CosetLoops.diagonal ψ i).1]
    exact ⟨fun _ _ => 0,fun a b c => ⟨0,by simp [QuaternionClass.δ2]⟩⟩
  · rw [C76,(CosetLoops.diagonal ψ i).2.2]
    unfold CosetLoops.Normal
    decide +kernel
  · rw [C76,(CosetLoops.diagonal ψ i).2.2]
    intro a b c d
    obtain ⟨m,h⟩ := QuaternionFourClass.lift_half 0 _ _ _ _ _
      (by rw [Nat.zero_add]; exact QuaternionClass.c3_cocycle a b c d)
    refine ⟨-m,?_⟩
    simp only [Nat.cast_zero,zero_div,zero_sub] at h
    unfold GluingRecovery.beta QuaternionClass.half cob3
    rw [Int.cast_neg,← h,neg_neg]

def SquareWitness (i : Fin 3) : Prop := ∀ (s : Fin 2) (x y z l : Int),
  CosetSquare.Valid i s.val (CosetSquare.boundary i s.val x y z)
    (CosetSquare.decoration i s.val x y z l) (CosetSquare.correction s.val x y z l) ∧
  (CosetSquare.Trivial (CosetSquare.output i s x y z l) ↔ s = 0)

theorem abelian_square (i : Fin 3) : SquareWitness i :=
  fun s x y z l => ⟨CosetSquare.extension i s.val x y z l,CosetSquare.square_trivial i s x y z l⟩

theorem blind_dichotomy (f : GluingRecovery.Bulk) (hf : CocycleQZ gmul f)
    (h : ∀ A, Abelian A → TrivialOn gmul A f) :
    TrivialOn gmul univ f ∨ GluingRecovery.Matches f C76 :=
  ComparisonTheorem.only_blind f hf (h _ (by unfold Abelian; decide +kernel))
    (h _ (by unfold Abelian; decide +kernel))

-- A class record, with no access to the raw choice of gauge.
def bulk (s : Fin 2) := if s = 0 then zero else C76
def readClass (s : Fin 2) (g h : G16) : Prop :=
  ∃ u : G16 → Rat, ∀ a b, two (bulk s) g h a b = u b - u (gmul a b) + u a

theorem collision : readClass 0 = readClass 1 := by
  funext g h
  apply propext
  constructor
  · intro _
    exact ⟨primitive g h,two_exact g h⟩
  · intro _
    exact ⟨fun _ => 0,fun a b => by simp [bulk,two,slant,zero]⟩

theorem triangle (i j k : Fin 4) (ij : i ≠ j) (jk : j ≠ k) (ik : i ≠ k) (t : Fin 2) :
    let L := CosetLoops.allLabels
    let ts := CosetLoops.triples L L L
    (∀ u, CosetLoops.test t u = true ↔
      CosetLoops.Full (CosetLoops.overlap i j t (u.2.1-u.1)) ∧
      CosetLoops.Full (CosetLoops.overlap j k t (u.2.2-u.2.1)) ∧
      CosetLoops.Full (CosetLoops.overlap i k t (u.2.2-u.1))) ∧
    (ts.filter (CosetLoops.test t)).length = (if t = 0 then 32 else 0) ∧
    (ts.filter (fun u => CosetLoops.ok t u.1 u.2.1 && CosetLoops.ok t u.2.1 u.2.2)).length = 32 :=
  CosetLoops.joint i j k ij jk ik _ _ _ (.refl _) (.refl _) (.refl _) t

end C76Gauging
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskV6.Bridges.ComparisonTheorem.only_blind
#print axioms ObeliskV6.Bridges.CosetLoops.labels
#print axioms ObeliskV6.Bridges.CosetSquare.carry_coordinates
#print axioms ObeliskV6.Bridges.CosetSquare.rephase
#print axioms ObeliskV6.Bridges.CosetSquare.recovery
#print axioms ObeliskV6.Bridges.CosetTransport.end_iff
#print axioms Obelisk.Substrate.OperationalAnomalyDetection.trivialCocycle3_fluxCompleteIndex_eq_one
#print axioms C76Gauging.two_exact
#print axioms C76Gauging.operational
#print axioms C76Gauging.transport
#print axioms C76Gauging.quaternion
#print axioms C76Gauging.abelian_square
#print axioms C76Gauging.blind_dichotomy
#print axioms C76Gauging.collision
#print axioms C76Gauging.triangle

namespace Reduction
open ObeliskV6.Bridges C76Gauging
abbrev Bit := Fin 2
def Rec {X Y Z : Type} (r : X → Y) (t : X → Z) : Prop :=
  ∃ d : {y // ∃ x, r x = y} → Z, ∀ x, d ⟨r x,x,rfl⟩ = t x

theorem exact_minimum {Y : Type} (r : Bit → Y) :
    Rec (fun s => (readClass s, r s)) id ↔ r 0 ≠ r 1 := by
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    exact (by decide +kernel : (0:Bit) ≠ 1) (h 0 1 (Prod.ext collision e))
  · intro h x y e
    have he : r x = r y := congrArg Prod.snd e
    change x = y
    by_contra hne
    rcases (show (x = 0 ∧ y = 1) ∨ (x = 1 ∧ y = 0) by omega) with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
    · exact h he
    · exact h he.symm

abbrev U := Bit × Bit
def mul (s : Bit) (a b : U) : U := (a.1+b.1,a.2+b.2+s*a.1*b.1)
def exponentTwo (s : Bit) := ∀ a : U, mul s a a = (0,0)

theorem unit_law : ∀ s : Bit,
    (∀ a b c, mul s (mul s a b) c = mul s a (mul s b c)) ∧
    (∀ a, mul s (0,0) a = a ∧ mul s a (0,0) = a ∧ ∃ b, mul s a b = (0,0)) ∧
    (exponentTwo s ↔ s = 0) := by
  unfold exponentTwo
  decide +kernel

theorem link (i : Fin 3) (s : Bit) (x y z l : Int) :
    exponentTwo s ↔ CosetSquare.Trivial (CosetSquare.output i s x y z l) :=
  (unit_law s).2.2.trans ((abelian_square i s x y z l).2.symm)

theorem square_minimum (i : Fin 3) (x y z l : Int) :
    ¬ Rec readClass id ∧ Rec exponentTwo id ∧
    Rec (fun s => (readClass s,CosetSquare.Trivial (CosetSquare.output i s x y z l))) id := by
  refine ⟨?_,?_,(exact_minimum _).mpr ?_⟩
  · intro h
    exact (by decide +kernel : (0:Bit) ≠ 1)
      ((Obelisk.recovery_iff_constant_on_fibres readClass id).mp h 0 1 collision)
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro a b he
    have hh := Iff.of_eq he
    rw [(unit_law a).2.2,(unit_law b).2.2] at hh
    exact (by decide +kernel : ∀ i j : Bit, (i = 0 ↔ j = 0) → i = j) a b hh
  · intro e
    have hh := (link i 0 x y z l).trans ((Iff.of_eq e).trans (link i 1 x y z l).symm)
    rw [(unit_law 0).2.2,(unit_law 1).2.2] at hh
    exact (by decide +kernel : (1:Bit) ≠ 0) (hh.mp rfl)

-- Ordered models: Q0, Q76, central product, dihedral product, modular.
def k (a : Fin 5) : Nat := [0,1,2,0,2].getD a.val 3
def inv (a : Fin 5) : Nat := [3,3,7,11,3].getD a.val 0
def side (a : Fin 5) := decide (7 ≤ inv a)
theorem five :
    ¬ Rec k id ∧ Rec k (fun a => decide (a = 1)) ∧ Rec (fun a => (k a,side a)) id := by
  unfold Rec
  simp only [Obelisk.recovery_iff_constant_on_fibres]
  decide +kernel

-- One shared, unknown linear character. Coordinates are exponents of -1.
abbrev Run := Bit × Bit × Bit
def links (a : Run) : Fin 3 → Bit
  | 0 => a.2.1
  | 1 => a.2.2
  | 2 => a.1+a.2.1+a.2.2

theorem parity : ∀ a, links a 0 + links a 1 + links a 2 = a.1 := by decide +kernel

theorem links_minimum (keep : Fin 3 → Bool) :
    Rec (fun a i => if keep i then links a i else 0) Prod.fst ↔ ∀ i, keep i = true := by
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h i
    by_contra miss
    have wit : ∀ j : Fin 3, ∃ a b : Run, a.1 ≠ b.1 ∧ ∀ u, u ≠ j → links a u = links b u := by
      decide +kernel
    obtain ⟨a,b,d,e⟩ := wit i
    apply d
    apply h a b
    funext u
    split
    next hu => exact e u (by intro eq; subst u; contradiction)
    next => rfl
  · intro h a b e
    rw [← parity a, ← parity b]
    simp only [h, ↓reduceIte] at e
    change links a = links b at e
    rw [e]

open ObeliskV6.Analysis.LadderBound ObeliskV6.Analysis.LadderBoundDischarge
open ObeliskV6.Analysis.LadderSqOne ObeliskV6.Analysis.LadderQuillen
theorem no_four {n : Nat} (hn : 3 ≤ n) (f : QCochain n (3+1))
    (hf : CocycleQ f) (hv : VanishesOnProper f) : CoboundaryQ f := by
  by_contra h
  have b := ladder_bound_proved hf hv h
  have p : (2:Nat)^3 ≤ 2^n := Nat.pow_le_pow_right (by decide +kernel) hn
  omega

theorem first_six :
    ∃ f : QCochain 3 (5+1), CocycleQ f ∧ VanishesOnProper f ∧ ¬ CoboundaryQ f := by
  obtain ⟨f,h,g,k',_⟩ := ladder_exists_proved (n := 3) (d := 5) (by decide +kernel) (by decide +kernel)
  exact ⟨f,h,g,k'⟩


section LadderTest
open ObeliskV6.Bridges.LadderSix
def u : K := (true,false,false)
def v : K := (false,true,false)
def w : K := (false,false,true)
def ins (a b c d e : K) : Bool :=
  xor (yB w a b c d e) (xor (yB a w b c d e) (xor (yB a b w c d e)
    (xor (yB a b c w d e) (xor (yB a b c d w e) (yB a b c d e w)))))
variable {M : Type} [AddCommGroup M]
def test (f : K → K → K → K → K → M) : M :=
  0 + f u v v v v
  - f v u v v v
  + f v v u v v
  - f v v v u v
  + f v v v v u
  + f u u v v v
  - f u v u v v
  + f u v v u v
  - f u v v v u
  + f v u u v v
  - f v u v u v
  + f v u v v u
  + f v v u u v
  - f v v u v u
  + f v v v u u
def diff (b : K → K → K → K → M) (i j k l m : K) : M :=
  b j k l m - b (kadd i j) k l m + b i (kadd j k) l m -
    b i j (kadd k l) m + b i j k (kadd l m) - b i j k l

set_option maxHeartbeats 2000000 in
theorem closed (b : K → K → K → K → M)
    (norm : ∀ i j k l, i = kzero ∨ j = kzero ∨ k = kzero ∨ l = kzero → b i j k l = 0) :
    test (diff b) = 0 := by
  have uu : kadd u u = kzero := rfl
  have vv : kadd v v = kzero := rfl
  have vu : kadd v u = kadd u v := rfl
  have b1 (a c d : K) := norm kzero a c d (by simp)
  have b2 (a c d : K) := norm a kzero c d (by simp)
  have b3 (a c d : K) := norm a c kzero d (by simp)
  have b4 (a c d : K) := norm a c d kzero (by simp)
  simp only [test,diff,uu,vv,vu,b1,b2,b3,b4]
  abel

def response (h : M) (s : Bit) (a b c d e : K) : M :=
  if s = 0 then 0 else if ins a b c d e then h else 0

theorem signal (h : M) : test (response h 0) = 0 ∧ test (response h 1) = h := by
  have z : (1:Bit) ≠ 0 := by decide +kernel
  have huvvvv : ins u v v v v = false := by decide +kernel
  have hvuvvv : ins v u v v v = false := by decide +kernel
  have hvvuvv : ins v v u v v = false := by decide +kernel
  have hvvvuv : ins v v v u v = false := by decide +kernel
  have hvvvvu : ins v v v v u = false := by decide +kernel
  have huuvvv : ins u u v v v = true := by decide +kernel
  have huvuvv : ins u v u v v = false := by decide +kernel
  have huvvuv : ins u v v u v = false := by decide +kernel
  have huvvvu : ins u v v v u = false := by decide +kernel
  have hvuuvv : ins v u u v v = false := by decide +kernel
  have hvuvuv : ins v u v u v = false := by decide +kernel
  have hvuvvu : ins v u v v u = false := by decide +kernel
  have hvvuuv : ins v v u u v = false := by decide +kernel
  have hvvuvu : ins v v u v u = false := by decide +kernel
  have hvvvuu : ins v v v u u = false := by decide +kernel

  simp [test,response,z,huvvvv,hvuvvv,hvvuvv,hvvvuv,hvvvvu,huuvvv,huvuvv,huvvuv,huvvvu,hvuuvv,hvuvuv,hvuvvu,hvvuuv,hvvuvu,hvvvuu]

theorem ladder_recovery (h : M) (hn : h ≠ 0) :
    Rec (fun s => test (response h s)) id ∧
    ∀ b : K → K → K → K → M,
      (∀ i j k l, i = kzero ∨ j = kzero ∨ k = kzero ∨ l = kzero → b i j k l = 0) →
      response h 1 ≠ diff b := by
  constructor
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro a b eq
    change a = b
    by_contra ne
    have d : test (response h 0) ≠ test (response h 1) := by
      rw [(signal h).1,(signal h).2]
      exact Ne.symm hn
    rcases (by decide +kernel : ∀ i j : Bit, i ≠ j → (i = 0 ∧ j = 1) ∨ (i = 1 ∧ j = 0)) a b ne with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
    · exact d eq
    · exact d eq.symm
  · intro b norm eq
    apply hn
    rw [← (signal h).2,eq,closed b norm]
end LadderTest

-- Zero means zero vector, j+1 denotes the j-th simple basis vector mod two.
def diag (s : Bit) : List Nat :=
  [0,0,0,0,0,0,0,0,9,9,0,0,0,0,0,0,0,0,9+s.val,9+s.val]
def sqCode (s : Bit) (x : Nat) := (0 :: diag s).getD x 0
def stable (s : Bit) : Prop := ∀ i : Fin 20,
  sqCode s (sqCode s (i.val+1)) = sqCode s (i.val+1)

theorem diagonal : ∀ s, stable s ↔ exponentTwo s := by
  unfold stable exponentTwo
  decide +kernel

theorem ring_minimum : Rec stable id := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro a b e
  have h := Iff.of_eq e
  rw [diagonal,diagonal,(unit_law a).2.2,(unit_law b).2.2] at h
  exact (by decide +kernel : ∀ i j : Bit, (i = 0 ↔ j = 0) → i = j) a b h

-- Extend a Frobenius identity from additive generators to the entire ring.
theorem extend_square {R : Type} [CommRing R] (two : ∀ x : R, x + x = 0)
    (l : List R) (onBasis : ∀ x ∈ l, (x*x)*(x*x) = x*x) :
    (l.sum*l.sum)*(l.sum*l.sum) = l.sum*l.sum := by
  have add (a b : R) : (a+b)*(a+b) = a*a+b*b := by
    calc
      _ = a*a + b*b + (a*b+a*b) := by ring
      _ = _ := by rw [two,add_zero]
  induction l with
  | nil => simp
  | cons a t ih =>
    have ha := onBasis a (by simp)
    have ht := ih fun x hx => onBasis x (List.mem_cons_of_mem a hx)
    rw [List.sum_cons,add,add,ha,ht]

theorem no_iso {R S : Type} [CommRing R] [CommRing S]
    (ok : ∀ x : R, (x*x)*(x*x) = x*x) (a : S) (bad : (a*a)*(a*a) ≠ a*a) :
    ¬ Nonempty (R ≃+* S) := by
  rintro ⟨e⟩
  obtain ⟨b,rfl⟩ := e.surjective a
  apply bad
  simpa only [map_mul] using congrArg e (ok b)


-- Restricted Hopf signatures on the radical in coordinates (p,q,b).
-- P, Q, Z and P Q Z^s are the four distinct rows with positive self-trace.
def joint (s p q b : Bit) : Bit := p + q + b + (p+q+s*b)
def allPositive (s : Bit) : Prop := ∀ p q b, joint s p q b = 0
theorem radical :
    (∀ s : Bit, allPositive s ↔ s = 1) ∧ Rec allPositive id := by
  have h : ∀ s : Bit, (∀ p q b, joint s p q b = 0) ↔ s = 1 := by decide +kernel
  refine ⟨h,?_⟩
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro a b e
  have r := Iff.of_eq e
  unfold allPositive at r
  rw [h,h] at r
  exact (by decide +kernel : ∀ i j : Bit, (i = 1 ↔ j = 1) → i = j) a b r

def positiveCount (a : Fin 5) := [32,32,40,48,24].getD a.val 0
def negativeCount (a : Fin 5) := [4,0,0,4,4].getD a.val 0
theorem reduced_links : ¬ Rec positiveCount id ∧ ¬ Rec negativeCount id ∧
    Rec (fun a => (positiveCount a,negativeCount a)) id := by
  unfold Rec
  simp only [Obelisk.recovery_iff_constant_on_fibres]
  decide +kernel


open CosetLoops (triples allLabels ok)
def choices := triples allLabels allLabels allLabels
def pathCount (s : Bit) :=
  (choices.filter (fun u => ok s u.1 u.2.1 && ok s u.2.1 u.2.2)).length
def triangleCount (s : Bit) := (choices.filter (CosetLoops.test s)).length
theorem mixed_minimum : ¬ Rec pathCount id ∧ Rec triangleCount id := by
  have h (s : Bit) : triangleCount s = (if s = 0 then 32 else 0) ∧ pathCount s = 32 :=
    (triangle 0 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) s).2
  constructor
  · intro r
    exact (by decide +kernel : (0:Bit) ≠ 1)
      ((Obelisk.recovery_iff_constant_on_fibres pathCount id).mp r 0 1
        ((h 0).2.trans (h 1).2.symm))
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro a b e
    rw [(h a).1,(h b).1] at e
    exact (by decide +kernel : ∀ i j : Bit,
      (if i = 0 then 32 else 0) = (if j = 0 then 32 else 0) → i = j) a b e

-- Degree-five shifts x^5,y^5,x^3 y^2 evaluated on the three lines of a plane.
def lineValues (t : Run) : Run := (t.1,t.2.1,t.1+t.2.1+t.2.2)
theorem independent_lines : ∀ r : Run, ∃ t, lineValues t = r := by decide +kernel

end Reduction
#print axioms Reduction.exact_minimum
#print axioms Reduction.unit_law
#print axioms Reduction.link
#print axioms Reduction.square_minimum
#print axioms Reduction.five
#print axioms Reduction.parity
#print axioms Reduction.links_minimum
#print axioms Reduction.no_four
#print axioms Reduction.first_six
#print axioms Reduction.closed
#print axioms Reduction.signal
#print axioms Reduction.ladder_recovery
#print axioms Reduction.diagonal
#print axioms Reduction.ring_minimum
#print axioms Reduction.extend_square
#print axioms Reduction.no_iso
#print axioms Reduction.radical
#print axioms Reduction.reduced_links
#print axioms Reduction.mixed_minimum
#print axioms Reduction.independent_lines
