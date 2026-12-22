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
def Sub (A : G16 → Bool) : Prop :=
  A 0 = true ∧ ∀ a b, A a = true → A b = true → A (gmul a b) = true
def size (A : G16 → Bool) := ((List.finRange 16).filter A).length
def masks : List Nat :=
  [1,17,257,4097,51,85,153,4369,8721,17425,34833,255,43605,52275,26265,13107,21845,39321]
def row (i : Fin 18) (a : G16) := (masks.getD i.val 0).testBit a.val
def graph (i : Fin 4) (a : G16) := decide (emb i (pq a) = a)
def axis (i : Fin 3) (a : G16) := (List.finRange 8).any fun u => CosetSquare.inc i u == a

theorem census :
    (∀ i, Sub (row i) ∧ row i ≠ univ) ∧ Function.Injective row ∧
    (∀ i : Fin 11, size (row ⟨i.val,by omega⟩) ≤ 4 ∧ Abelian (row ⟨i.val,by omega⟩)) ∧
    (∀ i : Fin 4, row ⟨11+i.val,by omega⟩ = graph i ∧ size (graph i) = 8 ∧ ¬ Abelian (graph i)) ∧
    (∀ i : Fin 3, row ⟨15+i.val,by omega⟩ = axis i ∧ size (axis i) = 8 ∧ Abelian (axis i)) := by
  have a : ∀ i, Sub (row i) ∧ ∃ g, row i g = false := by unfold Sub; decide +kernel
  have b : ∀ i j, i ≠ j → ∃ g, row i g ≠ row j g := by decide +kernel
  have c : ∀ i : Fin 4, (∀ g, row ⟨11+i.val,by omega⟩ g = graph i g) ∧
      size (graph i) = 8 ∧ ¬ Abelian (graph i) := by unfold Abelian; decide +kernel
  have d : ∀ i : Fin 3, (∀ g, row ⟨15+i.val,by omega⟩ g = axis i g) ∧
      size (axis i) = 8 ∧ Abelian (axis i) := by unfold Abelian; decide +kernel
  refine ⟨fun i => ⟨(a i).1,?_⟩, ?_, ?_, fun i => ⟨funext (c i).1,(c i).2⟩,
    fun i => ⟨funext (d i).1,(d i).2⟩⟩
  · obtain ⟨g,h⟩ := (a i).2
    intro eq
    rw [eq] at h
    contradiction
  · intro i j eq
    by_contra ne
    obtain ⟨g,h⟩ := b i j ne
    exact h (congrFun eq g)
  · unfold Abelian
    decide +kernel

-- Restrict the guarded 54-subgroup classification to the even copy.
def up (a : G16) : SwapExtension.Gt := ⟨a.val,by omega⟩
def down (a : SwapExtension.Gt) : G16 := ⟨a.val % 16,by omega⟩

theorem complete (A : G16 → Bool) (s : Sub A) (proper : A ≠ univ) :
    ∃! i, A = row i := by
  let T : SwapExtension.Gt → Bool := fun u => decide (u.val < 16) && A (down u)
  have e : ∀ a b : SwapExtension.Gt, a.val < 16 → b.val < 16 →
      (SwapExtension.tmul a b).val < 16 ∧
      down (SwapExtension.tmul a b) = gmul (down a) (down b) := by decide +kernel
  have ht : ∀ a b, T a = true → T b = true → T (SwapExtension.tmul a b) = true := by
    simp only [T,Bool.and_eq_true,decide_eq_true_eq]
    rintro a b ⟨ha,ha'⟩ ⟨hb,hb'⟩
    exact ⟨(e a b ha hb).1, by rw [(e a b ha hb).2]; exact s.2 _ _ ha' hb'⟩
  obtain ⟨k,hk,ok⟩ := SwapGappedBoundaries.subgroups_complete T s.1 ht
  have proj : ∀ j : Fin 54,
      (∀ g : G16, (SwapGappedBoundaries.masks.getD j.val 0).testBit g.val = true) ∨
      ∃ i, ∀ g : G16, (SwapGappedBoundaries.masks.getD j.val 0).testBit g.val = row i g := by
    decide +kernel
  have eq (g : G16) : A g = (SwapGappedBoundaries.masks.getD k 0).testBit g.val := by
    have h := ok (up g)
    have du : down (up g) = g := Fin.ext (Nat.mod_eq_of_lt g.isLt)
    change A g = (SwapGappedBoundaries.masks.getD k 0).testBit (up g).val
    simpa only [T,du,show (up g).val < 16 from g.isLt,decide_true,Bool.true_and] using h
  rcases proj ⟨k,hk⟩ with h | ⟨i,hi⟩
  · exact (proper (funext fun g => (eq g).trans (h g))).elim
  · have same : A = row i := funext fun g => (eq g).trans (hi g)
    exact ⟨i,same,fun j hj => census.2.1 (hj.symm.trans same)⟩

theorem no_dihedral : ∀ a b : G16, gmul a a = 0 → gmul a b = gmul b a := by
  decide +kernel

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

theorem graph_restriction (i : Fin 4) : TrivialOn gmul (graph i) C76 := by
  let e := CosetLoops.base i
  refine ⟨fun a b c => (e (pq a) (pq b) (pq c) : Rat)/2, ?_⟩
  intro a b c d ha hb hc hd
  have h := CosetLoops.origins i (pq a) (pq b) (pq c) (pq d)
  simp only [graph,decide_eq_true_eq] at ha hb hc hd
  rw [ha,hb,hc,hd] at h
  simp only [C76,half4,cob3,QuaternionFourClass.pq_hom]
  apply QuaternionFourClass.lift_half
  unfold e
  have bound : ∀ a b c d, om a b c d ≤ 1 := by
    intro w x y z
    have le : ∀ a b c, QuaternionClass.c3 a b c ≤ 1 := by decide +kernel
    exact (Nat.mul_le_mul (le _ _ _) (QuaternionFourClass.aa_le z)).trans (by decide +kernel)
  have := bound a b c d
  omega

theorem shape (A : G16 → Bool) (s : Sub A) (proper : A ≠ univ) :
    (size A ≤ 4 ∧ Abelian A) ∨
    (size A = 8 ∧ ((∃ i, A = graph i) ∨ (∃ i, A = axis i))) := by
  obtain ⟨i,rfl,_⟩ := complete A s proper
  by_cases h : i.val < 11
  · exact .inl (census.2.2.1 ⟨i.val,h⟩)
  right
  by_cases k : i.val < 15
  · let j : Fin 4 := ⟨i.val-11,by omega⟩
    have eq : i = ⟨11+j.val,by omega⟩ := Fin.ext (by dsimp [j]; omega)
    obtain ⟨u,v,_⟩ := census.2.2.2.1 j
    rw [eq,u]
    exact ⟨v,.inl ⟨j,rfl⟩⟩
  · let j : Fin 3 := ⟨i.val-15,by omega⟩
    have eq : i = ⟨15+j.val,by omega⟩ := Fin.ext (by dsimp [j]; omega)
    obtain ⟨u,v,_⟩ := census.2.2.2.2 j
    rw [eq,u]
    exact ⟨v,.inr ⟨j,rfl⟩⟩

theorem proper_blind (A : G16 → Bool) (s : Sub A) (proper : A ≠ univ) :
    TrivialOn gmul A C76 := by
  rcases shape A s proper with ⟨_,a⟩ | ⟨_,⟨i,rfl⟩|⟨i,rfl⟩⟩
  · exact QuaternionFourClass.abelian_blind A a
  · exact graph_restriction i
  · exact QuaternionFourClass.abelian_blind _ (census.2.2.2.2 i).2.2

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

theorem separation (A : G16 → Bool) (s : Sub A) (proper : A ≠ univ) :
    TrivialOn gmul A C76 ∧
    (size A = 8 ↔ ((∃ i, A = graph i ∧ LoopWitness i) ∨ (∃ i, A = axis i ∧ SquareWitness i))) := by
  refine ⟨proper_blind A s proper,?_,?_⟩
  · intro eight
    rcases shape A s proper with ⟨h,_⟩ | ⟨_,⟨i,rfl⟩|⟨i,rfl⟩⟩
    · omega
    · exact .inl ⟨i,rfl,quaternion i⟩
    · exact .inr ⟨i,rfl,abelian_square i⟩
  · rintro (⟨i,rfl,_⟩|⟨i,rfl,_⟩)
    · exact (census.2.2.2.1 i).2.1
    · exact (census.2.2.2.2 i).2.1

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

theorem least_repair (i : Fin 4) (ψ : CosetLoops.Phase) :
    (∀ (Y : Type) (r : Fin 2 → Y) (decode : Y → Fin 2),
      (∀ s, decode (r s) = s) → r 0 ≠ r 1) ∧
    (let r := fun s => CosetLoops.Exact (CosetLoops.loop (bulk s) ψ i tt)
     ∃ decode : {p // ∃ s, r s = p} → Fin 2, ∀ s, decode ⟨r s,s,rfl⟩ = s) := by
  constructor
  · intro Y r d h same
    have e := congrArg d same
    rw [h,h] at e
    exact (by decide +kernel : (0:Fin 2) ≠ 1) e
  · apply (Obelisk.recovery_iff_constant_on_fibres _ (fun s => s)).mpr
    intro s t same
    have ok (a : Fin 2) : CosetLoops.Exact (CosetLoops.loop (bulk a) ψ i tt) ↔ a = 0 := by
      by_cases h : a = 0
      · unfold bulk
        rw [ite_eq_left h]
        exact iff_of_true ((quaternion i ψ).1) h
      · unfold bulk
        rw [ite_eq_right h]
        exact iff_of_false ((quaternion i ψ).2.2.2.2) h
    have k := Iff.of_eq same
    rw [ok,ok] at k
    omega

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

theorem C76GaugingSeparation :
    CocycleQZ gmul C76 ∧ ¬ TrivialOn gmul univ C76 ∧
    (∀ A, Abelian A → TrivialOn gmul A C76) ∧
    (∀ g h, readClass 1 g h) ∧
    (∀ A, Sub A → A ≠ univ → TrivialOn gmul A C76 ∧
      (size A = 8 ↔ ((∃ i, A = graph i ∧ LoopWitness i) ∨
        (∃ i, A = axis i ∧ SquareWitness i)))) :=
  ⟨GluingRecovery.controls.2.1.1,QuaternionFourClass.not_coboundary,
    QuaternionFourClass.abelian_blind,fun g h => ⟨primitive g h,two_exact g h⟩,separation⟩

-- All abelian rows sit in the three axes. Compare the two decorated-loop
-- differentials after adding the axis origin to any common boundary.
open CosetSquare (inc plus)
def rightArg (i : Fin 3) (g : G16) (a : Fin 8) :=
  if gmul g (inc i 1) = gmul (inc i 1) g then a else CosetSquare.inv a

def axisDelta (i : Fin 3) (g : G16) (a b c : Fin 8) : Int :=
  let h := inc i
  let r := rightArg i g
  let p := CosetSquare.ambient 1
  let e := CosetSquare.basis i 0
  p (h a) (h b) (h c) g - p (h a) (h b) g (h (r c)) +
    p (h a) g (h (r b)) (h (r c)) - p g (h (r a)) (h (r b)) (h (r c)) +
    e (r a) (r b) (r c) - e a b c

def axisPrimitive (i : Fin 3) (g : G16) (a b : Fin 8) : Int :=
  let k := if i = 2 then QuaternionClass.x (pq g) else QuaternionClass.y (pq g)
  if i = 1 then 0 else
    8 * ((a.val%4/2) * ((if i = 2 then b.val%2 * aa g else 0) + k * (b.val/4)) : Nat)

theorem all_abelian_loops :
    (∀ j : Fin 11, ∃ i, ∀ a, row ⟨j.val,by omega⟩ a = true → axis i a = true) ∧
    (∀ i g a, gmul (inc i a) g = gmul g (inc i (rightArg i g a))) ∧
    (∀ i g a b c, (axisDelta i g a b c - CosetSquare.d (axisPrimitive i g) a b c) % 16 = 0) := by
  refine ⟨?_,?_,?_⟩
  · decide +kernel
  · decide +kernel
  · decide +kernel

theorem two_can_be_nonzero : two C76 2 8 1 1 = 1/2 := by decide +kernel

theorem inv_square_class :
    (∀ a b c, CosetSquare.d CosetSquare.Z a b c % 16 = 0) ∧
    (∀ a b, 2*CosetSquare.Z a b % 16 = 0) ∧ ¬ CosetSquare.Trivial CosetSquare.Z :=
  CosetSquare.kernel


-- The other eleven rows are central or cyclic of order four.
theorem smaller :
    ∀ i : Fin 11, (∀ a, row ⟨i.val,by omega⟩ a = true → gmul a a = 0) ∨
      ∃ p : Fin 4 → G16, (∀ a b, p (a+b) = gmul (p a) (p b)) ∧
      (∀ a b, p a = p b → a = b) ∧
      (∀ a, row ⟨i.val,by omega⟩ a = true ↔ ∃ b, p b = a) := by
  let power := fun (g : G16) (n : Fin 4) =>
    if n = 0 then (0 : G16) else if n = 1 then g else if n = 2 then (4 : G16) else gmul 4 g
  have test : ∀ i : Fin 11, (∀ a, row ⟨i.val,by omega⟩ a = true → gmul a a = 0) ∨
      ∃ g, (∀ a b, power g (a+b) = gmul (power g a) (power g b)) ∧
      (∀ a b, power g a = power g b → a = b) ∧
      (∀ a, row ⟨i.val,by omega⟩ a = true ↔ ∃ b, power g b = a) := by
    unfold power
    decide +kernel
  intro i
  rcases test i with h | ⟨g,h⟩
  · exact .inl h
  · exact .inr ⟨power g,h⟩

-- Each of the six ambient factors of beta vanishes for central stabilizers.
theorem central_factors (a b g f : G16) (ha : gmul a a = 0) (hb : gmul b b = 0) :
    C76 a b g f = 0 ∧ C76 a g b f = 0 ∧ C76 a g f b = 0 ∧
    C76 g a b f = 0 ∧ C76 g a f b = 0 ∧ C76 g f a b = 0 := by
  have h : ∀ u : G16, gmul u u = 0 →
      QuaternionClass.x (pq u) = 0 ∧ QuaternionClass.y (pq u) = 0 := by decide +kernel
  simp [C76,half4,om,QuaternionClass.c3,(h a ha).1,(h a ha).2,(h b hb).1]

-- On C4 every difference of two trivializations is exact modulo integer turns.
-- Telescope along the generator, as in the guarded CosetTransport.cyclic proof.
theorem cyclic_four (f : Fin 4 → Fin 4 → Rat)
    (hc : ∀ a b c, ∃ m : Int, f b c + f a (b+c) - (f (a+b) c + f a b) = m) :
    ∃ u : Fin 4 → Rat, ∀ a b, ∃ n : Int, u a + u b - (u (a+b) + f a b) = n := by
  let v := (f 0 1 + f 1 1 + f 2 1 + f 3 1)/4
  let u : Fin 4 → Rat := fun i => if i = 0 then f 0 1 else if i = 1 then v
    else if i = 2 then 2*v - f 1 1 else 3*v - f 1 1 - f 2 1
  have step (i : Fin 4) : u i + u 1 = u (i+1) + f i 1 := by
    match i with
    | 0 => change f 0 1 + v = v + f 0 1; ring
    | 1 => change v + v = 2*v - f 1 1 + f 1 1; ring
    | 2 => change 2*v - f 1 1 + v = 3*v - f 1 1 - f 2 1 + f 2 1; ring
    | 3 => change 3*v - f 1 1 - f 2 1 + v = f 0 1 + f 3 1
           unfold v; ring
  refine ⟨u,fun i => ?_⟩
  let P (j : Fin 4) := ∃ n : Int, u i + u j - (u (i+j) + f i j) = n
  have start : P 1 := ⟨0,by rw [step]; simp⟩
  have next (j : Fin 4) (h : P j) : P (j+1) := by
    obtain ⟨n,hn⟩ := h
    obtain ⟨m,hm⟩ := hc i j 1
    have r := step j
    have s := step (i+j)
    refine ⟨n-m,?_⟩
    rw [← add_assoc,Int.cast_sub]
    linarith
  have h2 : P 2 := next 1 start
  have h3 : P 3 := next 2 h2
  intro j
  match j with
  | 0 => exact next 3 h3
  | 1 => exact start
  | 2 => exact h2
  | 3 => exact h3

theorem ambient_link (a b c d : G16) :
    (CosetSquare.ambient 1 a b c d : Rat)/16 = C76 a b c d := by
  simp only [CosetSquare.ambient,C76,half4]
  push_cast
  ring

end C76Gauging
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskV6.Bridges.ComparisonTheorem.only_blind
#print axioms ObeliskV6.Bridges.CosetLoops.labels
#print axioms ObeliskV6.Bridges.CosetSquare.carry_coordinates
#print axioms ObeliskV6.Bridges.CosetSquare.rephase
#print axioms ObeliskV6.Bridges.CosetSquare.recovery
#print axioms ObeliskV6.Bridges.CosetTransport.end_iff
#print axioms Obelisk.Substrate.OperationalAnomalyDetection.trivialCocycle3_fluxCompleteIndex_eq_one
#print axioms C76Gauging.census
#print axioms C76Gauging.complete
#print axioms C76Gauging.no_dihedral
#print axioms C76Gauging.two_exact
#print axioms C76Gauging.operational
#print axioms C76Gauging.graph_restriction
#print axioms C76Gauging.shape
#print axioms C76Gauging.proper_blind
#print axioms C76Gauging.transport
#print axioms C76Gauging.quaternion
#print axioms C76Gauging.abelian_square
#print axioms C76Gauging.separation
#print axioms C76Gauging.blind_dichotomy
#print axioms C76Gauging.collision
#print axioms C76Gauging.least_repair
#print axioms C76Gauging.triangle
#print axioms C76Gauging.C76GaugingSeparation
#print axioms C76Gauging.all_abelian_loops
#print axioms C76Gauging.two_can_be_nonzero
#print axioms C76Gauging.inv_square_class
#print axioms C76Gauging.smaller
#print axioms C76Gauging.central_factors
#print axioms C76Gauging.cyclic_four
#print axioms C76Gauging.ambient_link
