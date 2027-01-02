import Obelisk
import AccessArrow
set_option autoImplicit false
set_option maxHeartbeats 2000000
set_option maxRecDepth 8000
noncomputable section
namespace UniformLine
open Interior Reciprocal ObeliskSearch

abbrev Wire := Int → Bool
def moveAt (a : Int) (r : Bool) (s : Field) : Field :=
  ⟨fun i => s.p (if r then a-i else i-a),fun i => s.d (if r then a-i-1 else i-a)⟩
def meetAt (a : Int) (r : Bool) (i : Int) := if r then a-i else i-a
def turnAt (i : Int) (r : Bool) (j : Int) := if r then i-1-j else i+j
def bit (b : Bool) : Nat := if b then 1 else 0
def six (f : Wire) := bit (f (-3)) + 2*bit (f (-2)) + 4*bit (f (-1)) +
    8*bit (f 0) + 16*bit (f 1) + 32*bit (f 2)
def ten (f : Wire) := bit (f (-5)) + 2*bit (f (-4)) + 4*six f +
    256*bit (f 3) + 512*bit (f 4)
def mark (k : Nat) := [19,24,25,26,27,31,48,56,91,97,101,105,147,195,225,451].contains k
def stamp (k : Nat) := [786,850,1185,2157,2415,2892,3021].contains k
def patch (s : Field) (i : Int) (r : Bool) := s.d ∘ turnAt i r
def adjust (s : Field) (i : Int) (r : Bool) := mark (ten (patch s i r))
def kick (s : Field) (i : Int) :=
  s.d (i-1) ^^ s.d i ^^ (adjust s i false || adjust s i true)
def G (s : Field) : Field := ⟨fun i => s.p i ^^ kick s i,s.d⟩
def F (s : Field) := revT (G s)
def B (s : Field) := G (revT s)
def yes (s : Field) (i : Int) (r : Bool) :=
  stamp (six (patch s i r) + 64 * six (patch (revT s) i r))
def vote (s : Field) (i : Int) := yes s i false || yes s i true

theorem gateInv (s : Field) : G (G s) = s := by
  refine fields ?_ (fun _ => rfl)
  intro i
  change (s.p i ^^ kick s i ^^ kick s i) = s.p i
  simp
theorem globalInverse (s : Field) : B (F s) = s ∧ F (B s) = s := by
  simp only [F,B,reverseTwice,gateInv,and_self]
theorem timeSymmetric (s : Field) : revT (F s) = B (revT s) := by
  simp only [F,B,reverseTwice]
theorem revAt (a : Int) (r : Bool) (s : Field) :
    revT (moveAt a r s) = moveAt a r (revT s) := by
  refine fields (fun _ => rfl) ?_
  intro i
  cases r <;> simp only [revT,e,moveAt,Bool.false_eq_true,↓reduceIte]
  · rw [show i+1-a=i-a+1 by omega]
  · rw [show a-(i+1)=a-i-1 by omega,sub_add_cancel,Bool.xor_right_comm]
theorem patchAt (a : Int) (r : Bool) (s : Field) (i : Int) (q : Bool) :
    patch (moveAt a r s) i q = patch s (meetAt a r i) (q ^^ r) := by
  funext j
  cases q <;> cases r <;> simp [patch,moveAt,turnAt,meetAt] <;> congr 1 <;> omega
theorem voteAt (a : Int) (r : Bool) (s : Field) (i : Int) :
    vote (moveAt a r s) i = vote s (meetAt a r i) := by
  cases r <;> simp [vote,yes,patchAt,revAt,Bool.or_comm]
theorem gateAt (a : Int) (r : Bool) (s : Field) :
    G (moveAt a r s) = moveAt a r (G s) := by
  refine fields ?_ (fun _ => rfl)
  intro i
  cases r <;> simp only [G,kick,adjust,patchAt] <;> simp [moveAt,meetAt]
  · rw [show i-1-a=i-a-1 by omega]
  · rw [show a-(i-1)-1=a-i by omega,Bool.or_comm]
    exact (by decide +kernel : ∀ x y z : Bool, (x != (y != z)) = (y != (x != z))) _ _ _
theorem uniform (a : Int) (r : Bool) (s : Field) :
    F (moveAt a r s) = moveAt a r (F s) ∧ B (moveAt a r s) = moveAt a r (B s) := by
  simp [F,B,gateAt,revAt]

-- Exact movie on the right-hand chart. Coordinates enter only in the theorem.
def dots (k : Nat) (i : Int) : Bool :=
  match k with
  | 0 => decide (i.natAbs = 3)
  | 1 => decide (i.natAbs = 3 ∨ i = 0)
  | 2 => decide (1 ≤ i.natAbs ∧ i.natAbs ≤ 3)
  | _ => decide (i.natAbs ≤ 1)
def base (n : Nat) := dots (n%4)
def ray (n : Nat) : Field :=
  ⟨fun i => if n=0 then false else base n i ^^ base (n-1) i ^^ decide (i=n),
   fun i => base n i ^^ base n (i+1) ^^ decide (i=n)⟩
def spec (s t : Field) (i : Int) (goal : Bool) : Prop :=
  (G s).p i = t.p i ∧ s.d i = e t i ∧ vote s i = goal ∧ vote (revT s) i = false
instance (s t : Field) (i : Int) (goal : Bool) : Decidable (spec s t i goal) := by
  unfold spec; infer_instance
def checkPt (n : Nat) (i : Int) := spec (ray n) (ray (n+1)) i (decide (i=0 ∧ n≠0))
instance (n : Nat) (i : Int) : Decidable (checkPt n i) := by unfold checkPt; infer_instance

theorem cells : ∀ n : Fin 18, ∀ j : Fin 17, checkPt n (j.val-8 : Int) := by decide +kernel

-- Reduction to the full dependency interval, including the endpoints of bonds.
def Near (i : Int) (s t : Field) : Prop :=
  (∀ j, i-5 ≤ j → j ≤ i+5 → s.p j = t.p j) ∧
  (∀ j, i-5 ≤ j → j ≤ i+4 → s.d j = t.d j)
theorem restrictSpec {s t v w : Field} {i : Int} {g : Bool}
    (h : Near i s v) (k : Near i t w) (ok : spec v w i g) : spec s t i g := by
  obtain ⟨hp,hd⟩ := h
  obtain ⟨kp,kd⟩ := k
  simp only [spec,G,kick,adjust,vote,yes,six,ten,patch,Function.comp_apply,
    turnAt,Bool.false_eq_true,↓reduceIte,revT,e] at ok ⊢
  simp (disch := omega) only [hp,hd,kp,kd]
  exact ok

def zero : Field := ⟨fun _ => false,fun _ => false⟩
def solo (a : Int) : Field := ⟨fun i => decide (i=a),fun i => decide (i=a)⟩
theorem quiet (i : Int) : spec zero zero i false := by
  have h : spec zero zero 0 false := by decide +kernel
  simp only [spec,G,kick,adjust,vote,yes,six,ten,patch,Function.comp_apply,
    revT,e,zero] at h ⊢
  exact h
theorem moveSpec (s t : Field) (a i : Int) (g : Bool) : spec (moveAt a false s)
    (moveAt a false t) i g ↔ spec s t (i-a) g := by
  have m : e (moveAt a false t) i = e t (i-a) := congrArg (fun z => z.d i) (revAt a false t)
  simp only [spec,gateAt,voteAt,revAt,m]
  rfl
theorem lone (n i : Int) : spec (solo n) (solo (n+1)) i false := by
  have M (a : Int) : moveAt n false (solo a) = solo (n+a) := by
    refine fields ?_ ?_ <;> intro j <;> simp [moveAt,solo] <;> omega
  rw [← show moveAt n false (solo 0) = solo n by simpa using M 0,← M 1,moveSpec]
  generalize i-n = j
  by_cases b : -5 ≤ j ∧ j ≤ 6
  · have h : ∀ k : Fin 12, spec (solo 0) (solo 1) (k.val-5 : Int) false := by decide +kernel
    have e0 := h ⟨(j+5).toNat,by omega⟩
    dsimp only at e0
    rwa [show ((j+5).toNat:Int)-5=j by omega] at e0
  apply restrictSpec _ _ (quiet j) <;> constructor <;> intro x l u <;> simp [solo,zero] <;> omega

theorem outside (n : Nat) (i : Int) (h : i < -8 ∨ i > 8) :
    Near i (ray n) (solo n) := by
  have far (k : Nat) (j : Int) (l : i-5 ≤ j) (u : j ≤ i+5) : base k j = false := by
    unfold base dots
    split <;> simp <;> omega
  constructor
  · intro j l u
    simp only [ray,solo,far _ _ l u]
    split <;> simp_all; omega
  · intro j l u
    simp (disch := omega) [ray,solo,far]
theorem late (n : Nat) (i : Int) (a : -8 ≤ i ∧ i ≤ 8) (b : 14 ≤ n) :
    Near i (ray (n+4)) (ray n) := by
  have eg : base (n+4) = base n := by simp [base]
  have ep : base (n+3) = base (n-1) := by
    rw [show n+3=n-1+4 by omega]
    simp [base]
  constructor <;> intro j l u <;>
    simp [ray,eg,ep,show n ≠ 0 by omega,show j ≠ (n:Int) by omega,show j ≠ (n:Int)+4 by omega]
theorem everyCell (n : Nat) (i : Int) : checkPt n i := by
  by_cases a : -8 ≤ i ∧ i ≤ 8
  · induction n using Nat.strong_induction_on with
    | ind n ih =>
      by_cases b : n < 18
      · have q := cells ⟨n,b⟩ ⟨(i+8).toNat,by omega⟩
        dsimp only at q
        rwa [show ((i+8).toNat:Int)-8=i by omega] at q
      obtain ⟨k,hk,rfl⟩ : ∃ k, 14 ≤ k ∧ n = k+4 := ⟨n-4,by omega,by omega⟩
      have w := ih k (by omega)
      unfold checkPt at w ⊢
      simp only [show k+4+1=k+1+4 by omega,show (i=0 ∧ k+4≠0) = (i=0 ∧ k≠0) by apply propext;omega]
      exact restrictSpec (late k i a hk) (late (k+1) i a (by omega)) w
  have h : i < -8 ∨ i > 8 := by omega
  unfold checkPt
  rw [decide_eq_false (by omega : ¬ (i=0 ∧ n≠0))]
  apply restrictSpec (outside n i h) (outside (n+1) i h)
  exact lone n i

theorem rayStep (n : Nat) : F (ray n) = ray (n+1) := by
  have h : G (ray n) = revT (ray (n+1)) :=
    fields (fun i => (everyCell n i).1) (fun i => (everyCell n i).2.1)
  rw [F,h,reverseTwice]
theorem firstFixed : revT (ray 0) = ray 0 := by
  refine fields (fun _ => rfl) ?_
  intro i; simp [e,revT,ray]
theorem coreActive (n : Nat) : (ray (n+1)).p 0 = true := by
  have h (k : Nat) : base k 0 = decide (k%4=1 ∨ k%4=3) := by
    unfold base dots
    split <;> simp_all; omega
  simp only [ray,Nat.succ_ne_zero,↓reduceIte,Nat.add_sub_cancel,h]
  rw [decide_eq_false (show (0 : Int) ≠ ↑(n+1) by omega),Bool.xor_false]
  have w := (show n%4=0 ∨ n%4=1 ∨ n%4=2 ∨ n%4=3 by omega)
  rcases w with e0|e0|e0|e0 <;> simp [Nat.add_mod n 1 4,e0]

def chart (f : Bool) (s : Field) := if f then s else revT s
def act (f : Bool) := if f then F else B
def world (a : Int) (r f : Bool) (n : Nat) := chart f (moveAt a r (ray n))
def reads (s : Field) (i : Int) (g : Bool) := vote (chart g s) i
theorem atZero (a : Int) (r f : Bool) : world a r f 0 = moveAt a r (ray 0) := by
  cases f <;> simp [world,chart,revAt,firstFixed]
theorem advance (a : Int) (r f : Bool) (n : Nat) :
    act f (world a r f n) = world a r f (n+1) := by
  cases f <;> simp [act,world,chart,← timeSymmetric,(uniform a r _).1,rayStep]
theorem cancelStep (f : Bool) (s : Field) : act (!f) (act f s) = s := by
  cases f
  · exact (globalInverse s).2
  · exact (globalInverse s).1
theorem later (a : Int) (r f : Bool) (n k : Nat) :
    (act f)^[k] (world a r f n) = world a r f (n+k) := by
  induction k with
  | zero => rfl
  | succ k ih => rw [Function.iterate_succ_apply',ih,advance,Nat.add_assoc]
theorem backTo (a : Int) (r f : Bool) (n : Nat) :
    (act (!f))^[n] (world a r f n) = moveAt a r (ray 0) := by
  induction n with
  | zero => exact atZero _ _ _
  | succ n ih => rw [Function.iterate_succ_apply,← advance,cancelStep,ih]
theorem activeHere (a : Int) (r f : Bool) (n : Nat) :
    (world a r f (n+1)).p a = true := by
  cases f <;> simp [world,chart,moveAt,revT,coreActive]
theorem exactLocation (a i : Int) (r f g : Bool) (n : Nat) :
    reads (world a r f n) i g = true ↔ i=a ∧ g=f ∧ n≠0 := by
  have P := (everyCell n (meetAt a r i)).2.2
  have h : meetAt a r i = 0 ↔ i=a := by cases r <;> simp [meetAt,sub_eq_zero,eq_comm]
  cases f <;> cases g <;>
    simp [world,chart,reads,reverseTwice,revAt,voteAt,P.1,P.2,h]
def preserves (s : Field) (a : Int) (g : Bool) := ∀ k : Nat, ((act g)^[k] s).p a = true
theorem operational (a : Int) (r f g : Bool) (n : Nat) :
    preserves (world a r f (n+1)) a g ↔ g=f := by
  constructor
  · intro h
    by_contra hn
    have e0 : g= !f := by cases f <;> cases g <;> simp_all
    subst g
    have p := h (n+1)
    rw [backTo] at p
    exact Bool.false_ne_true p
  · rintro rfl k
    rw [later,show n+1+k=n+k+1 by omega,activeHere]
theorem futureTests (a : Int) (r f : Bool) (n : Nat) :
    SameFuture (pairs (I:=Bool)) (select (preserves (world a r f (n+1)) a))
      (select (fun g => reads (world a r f (n+1)) a g = true)) := by
  have irr : Irredundant (pairs (I:=Bool)) := by
    intro i j ne
    exact ⟨(j,true),rfl,fun h => ne (Eq.symm h)⟩
  have eq : preserves (world a r f (n+1)) a = (fun g => reads (world a r f (n+1)) a g = true) := by
    funext g; apply propext; simp [operational,exactLocation]
  rw [eq,memory_iff irr]; intro i; exact Iff.rfl

-- A location in the inherited domain is a centre of reflection with two exceptions.
def Candidate (s : Wire) (a : Int) :=
  ∀ i : Int, s (2*a-1-i) = (s i ^^ decide (i=a-1 ∨ i=a))
theorem inheritedFamily (a : Int) (b : AccessArrow.Tape) :
    Candidate (fun i => AccessArrow.pairedTape b (i-a)) a := by
  intro i
  have h := AccessArrow.defect b (i-a)
  simp only [show 2*a-1-i-a = -1-(i-a) by omega,
    show (i=a-1 ∨ i=a) = (i-a=0 ∨ i-a= -1) by apply propext;omega,← h]
  exact (by decide +kernel : ∀ x y : Bool, x = (y ^^ (x ^^ y))) _ _
theorem isInherited (s : Wire) (a : Int) (c : Candidate s a) :
    ∃ b : AccessArrow.Tape, s = (fun i => AccessArrow.pairedTape b (i-a)) := by
  refine ⟨fun n => s (a+n),?_⟩
  funext i
  generalize hx : i-a = x
  cases x with
  | ofNat n =>
    change i-a=(n:Int) at hx; change s i = s (a+(n:Int)); congr 1; omega
  | negSucc n =>
    rw [show Int.negSucc n = -1-(n:Int) by omega,AccessArrow.pairLeft]
    have h := c (a+n)
    simp only [show 2*a-1-(a+(n:Int))=i by omega,
        show (a+(n:Int)=a-1 ∨ a+(n:Int)=a)=(n=0) by apply propext;omega] at h
    exact h

theorem translateBreak {s : Wire} {a b : Int} (ab : a<b)
    (x : Candidate s a) (y : Candidate s b) (i : Int) :
    (i < 2*a-b-1 → s (i+2*(b-a)) = s i) ∧
    (i = 2*a-b-1 → s (i+2*(b-a)) ≠ s i) := by
  rw [show i+2*(b-a)=2*b-1-(2*a-1-i) by omega,y (2*a-1-i),x i]
  constructor
  · intro h
    rw [decide_eq_false (by omega : ¬ (i=a-1 ∨ i=a)),
        decide_eq_false (by omega : ¬ (2*a-1-i=b-1 ∨ 2*a-1-i=b))]
    simp
  · intro h
    rw [decide_eq_false (by omega : ¬ (i=a-1 ∨ i=a)),
        decide_eq_true (by omega : 2*a-1-i=b-1 ∨ 2*a-1-i=b)]
    cases s i <;> decide

theorem noThree {s : Wire} {a b c : Int} (ab : a<b) (bc : b<c)
    (A : Candidate s a) (B0 : Candidate s b) (C : Candidate s c) : False := by
  let j := 2*a-b-1-2*(c-a)
  have x := translateBreak ab A B0
  have y := translateBreak (by omega : a<c) A C
  apply (x (j+2*(c-a))).2 (by unfold j;omega)
  rw [show j+2*(c-a)+2*(b-a) = j+2*(b-a)+2*(c-a) by omega,
      (y (j+2*(b-a))).1 (by unfold j;omega),(x j).1 (by unfold j;omega),
      (y j).1 (by unfold j;omega)]

abbrev Claim := {p : Wire × Int // Candidate p.1 p.2}
def raw (x : Claim) := x.val.1
def centre (x : Claim) := x.val.2
def rankBit (x : Claim) : Bool := by
  classical
  exact decide (∃ j, j < centre x ∧ Candidate (raw x) j)
def spike : Wire := fun i => decide (i=0)
theorem endpoints : Candidate spike 0 ∧ Candidate spike 1 := by
  constructor <;> intro i <;> simp only [spike] <;>
    by_cases h : i=0 <;> by_cases k : i= -1 <;> by_cases l : i=1 <;>
    simp_all <;> omega
def east : Claim := ⟨(spike,1),endpoints.2⟩
def west : Claim := ⟨(spike,0),endpoints.1⟩
theorem rankSeparates {x y : Claim} (h : raw x = raw y) (lt : centre x < centre y) :
    rankBit x ≠ rankBit y := by
  classical
  have A : Candidate (raw x) (centre x) := x.property
  have B0 : Candidate (raw y) (centre y) := y.property
  rw [← h] at B0
  have no : ¬ ∃ j, j < centre x ∧ Candidate (raw x) j := by
    rintro ⟨j,jx,w⟩; exact noThree jx lt w A B0
  rw [h] at A
  have ok : ∃ j, j < centre y ∧ Candidate (raw y) j := ⟨_,lt,A⟩
  simp [rankBit,no,ok]
theorem centrePrice {L : Type} (tag : Claim → L) :
    (¬ Recovers raw centre) ∧
    (Recovers (fun x => (raw x,tag x)) centre → tag west ≠ tag east) ∧
    Recovers (fun x => (raw x,rankBit x)) centre := by
  simp only [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  refine ⟨fun bad => (by decide +kernel : centre west ≠ centre east) (bad west east rfl),
    fun ok he => (by decide +kernel : centre west ≠ centre east) (ok west east (Prod.ext rfl he)),?_⟩
  intro x y h
  rcases lt_trichotomy (centre x) (centre y) with l|q|l
  · exact (rankSeparates (Prod.mk.inj h).1 l (Prod.mk.inj h).2).elim
  · exact q
  · exact (rankSeparates (Prod.mk.inj h.symm).1 l (Prod.mk.inj h.symm).2).elim
theorem noSelection (u : Field → Field) (test : Field → Int → Bool)
    (equiv : ∀ a x, u (moveAt a false x) = moveAt a false (u x))
    (obs : ∀ a x i, test (moveAt a false x) i = test x (i-a))
    (s : Field) (a : Int) (ha : a ≠ 0) (periodic : moveAt a false s = s)
    (i : Int) (h : test (u s) i = true) :
    ∃ j, i ≠ j ∧ test (u s) j = true := by
  refine ⟨i+a,by omega,?_⟩
  have hh := obs a (u s) (i+a)
  rwa [← equiv,periodic,show i+a-a=i by omega,h] at hh

-- The actual neighbourhood available to each candidate, at unknown age.
structure Test where
  a : Int
  r : Bool
  f : Bool
  n : Nat
  i : Int
def Test.now (x : Test) := world x.a x.r x.f x.n
def sampleAt (k : Nat) (x : Test) : AccessArrow.Reading k :=
  ((x.now).p x.i,fun j => ((x.now).d (x.i+j.val), e x.now (x.i+j.val)))
def wanted (x : Test) (g : Bool) := x.i=x.a ∧ g=x.f ∧ x.n≠0
def A : Test := ⟨0,false,true,6,0⟩
def D : Test := ⟨0,false,false,6,0⟩
theorem invisible : sampleAt 2 A = sampleAt 2 D := by
  refine Prod.ext rfl ?_
  funext j
  have h : ∀ k : Fin 4,
      let i := (k.val:Int)-2
      (A.now.d i,e A.now i) = (D.now.d i,e D.now i) := by decide +kernel
  have lo := j.property.1
  have hi := j.property.2
  have w := h ⟨(j.val+2).toNat,by omega⟩
  dsimp only at w
  rw [show ((j.val+2).toNat:Int)-2=j.val by omega] at w
  change (A.now.d (0+j.val),e A.now (0+j.val)) = (D.now.d (0+j.val),e D.now (0+j.val))
  simpa only [zero_add] using w
theorem atThree (x y : Test) (h : sampleAt 3 x = sampleAt 3 y) :
    wanted x = wanted y := by
  have p (j : Int) (l : -3 ≤ j) (u : j < 3) :
      (x.now.d (x.i+j),e x.now (x.i+j)) = (y.now.d (y.i+j),e y.now (y.i+j)) :=
    congrFun (congrArg Prod.snd h) ⟨j,l,u⟩
  have q (r : Bool) (j : Int) (l : -3 ≤ j) (u : j < 3) :
      (patch x.now x.i r j,patch (revT x.now) x.i r j) =
      (patch y.now y.i r j,patch (revT y.now) y.i r j) := by
    cases r
    · exact p j l u
    · have z := p (-1-j) (by omega) (by omega)
      rw [show x.i+(-1-j) = x.i-1-j by omega,show y.i+(-1-j) = y.i-1-j by omega] at z
      exact z
  have d r j l u := (Prod.mk.inj (q r j l u)).1
  have h0 r j l u := (Prod.mk.inj (q r j l u)).2
  have comp (g : Bool) : reads x.now x.i g = reads y.now y.i g := by
    cases g <;> simp only [reads,chart,Bool.false_eq_true,↓reduceIte,vote,yes,reverseTwice,six] <;>
      simp (disch := decide) only [d,h0]
  funext g
  apply propext
  change (x.i=x.a ∧ g=x.f ∧ x.n≠0) ↔ (y.i=y.a ∧ g=y.f ∧ y.n≠0)
  rw [← exactLocation x.a x.i x.r x.f g x.n,← exactLocation y.a y.i y.r y.f g y.n]
  exact congrArg (fun b => b=true) (comp g) |>.to_iff
theorem radiusPrice {L : Type} (tag : Test → L) :
    (¬ Recovers (sampleAt 2) wanted) ∧
    (Recovers (fun x => (sampleAt 2 x,tag x)) wanted → tag A ≠ tag D) ∧
    Recovers (sampleAt 3) wanted := by
  have ne : wanted A ≠ wanted D := by
    intro h
    have u : wanted A true := by unfold wanted; decide +kernel
    rw [h] at u
    exact (by unfold wanted; decide +kernel : ¬ wanted D true) u
  simp only [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun bad => ne (bad A D invisible),
    fun ok he => ne (ok A D (Prod.ext invisible he)),atThree⟩

-- The five-contact encounter is an actual member of the old family.
def rawSeed (i : Int) := decide (i= -4 ∨ i= -3 ∨ i=0 ∨ i=2 ∨ i=3)
theorem prepare (i : Int) : (ray 0).d i = rawSeed i := by
  by_cases h : -4 ≤ i ∧ i ≤ 3
  · have w : ∀ j : Fin 8, (ray 0).d (j.val-4 : Int)=rawSeed (j.val-4) := by decide +kernel
    have u := w ⟨(i+4).toNat,by omega⟩
    dsimp only at u
    rwa [show ((i+4).toNat:Int)-4=i by omega] at u
  change (decide (i.natAbs = 3) ^^ decide ((i+1).natAbs=3) ^^ decide (i=(0:Nat))) = rawSeed i
  rw [decide_eq_false (by omega : ¬ i.natAbs=3),decide_eq_false (by omega : ¬(i+1).natAbs=3),
     decide_eq_false (by omega : ¬ i=(0:Nat)),rawSeed,
     decide_eq_false (by omega : ¬(i= -4 ∨ i= -3 ∨ i=0 ∨ i=2 ∨ i=3))]; rfl
theorem permitted : ∃ b, ray 0 = AccessArrow.start (AccessArrow.pairedTape b) := by
  have c : Candidate rawSeed 0 := by
    intro i
    by_cases h : -4 ≤ i ∧ i ≤ 3
    · have w : ∀ j : Fin 8, let k := (j.val:Int)-4
                            rawSeed (2*0-1-k) = (rawSeed k ^^ decide (k=0-1 ∨ k=0)) := by decide +kernel
      have u := w ⟨(i+4).toNat,by omega⟩
      dsimp only at u
      rwa [show ((i+4).toNat:Int)-4=i by omega] at u
    simp only [rawSeed]
    rw [decide_eq_false (by omega : ¬(2*0-1-i= -4 ∨ 2*0-1-i= -3 ∨ 2*0-1-i=0 ∨ 2*0-1-i=2 ∨ 2*0-1-i=3)),
        decide_eq_false (by omega : ¬(i= -4 ∨ i= -3 ∨ i=0 ∨ i=2 ∨ i=3)),
        decide_eq_false (by omega : ¬(i=0-1 ∨ i=0))]
    rfl
  obtain ⟨b,h⟩ := isInherited _ _ c
  refine ⟨b,fields (fun _ => rfl) ?_⟩
  intro i
  simp only [prepare,h,sub_zero]; rfl
theorem evenBase (n : Nat) (i : Int) : base n (-i) = base n i := by
  unfold base dots; split <;> simp
theorem departed (n k : Nat) (bound : k < n) (i : Int) (l : -(k:Int) ≤ i) (u : i ≤ k) :
    (ray n).p i = (ray n).p (-i) ∧
    (i < k → (ray n).d i = (ray n).d (-i-1)) := by
  constructor
  · simp [ray,evenBase,show i≠(n:Int) by omega,show -i≠(n:Int) by omega]
  intro hi
  simp only [ray,show -(i+1)+1= -i by omega,show -i-1= -(i+1) by omega,evenBase]
  rw [decide_eq_false (show i≠(n:Int) by omega),decide_eq_false (show -(i+1)≠(n:Int) by omega),
      Bool.xor_comm (base n i)]
theorem carriedAway (n : Nat) :
    (ray n).d n ≠ (ray n).d (-(n:Int)-1) := by
  simp only [ray,show -((n:Int)+1)+1= -(n:Int) by omega,show -(n:Int)-1= -((n:Int)+1) by omega,evenBase]
  rw [decide_eq_false (show -((n:Int)+1)≠(n:Int) by omega)]
  cases base n n <;> cases base n ((n:Int)+1) <;> decide

-- Once the pulse leaves, only one comparison is needed at the identified centre.
theorem twoContacts (a : Int) (r f : Bool) (n : Nat) (h : 4 ≤ n) :
    let s := world a r f n
    (s.d a == e s (a+2)) = f := by
  obtain ⟨k,rfl⟩ : ∃ k, n=k+1 := ⟨n-1,by omega⟩
  have prev : revT (ray (k+1)) = G (ray k) := by rw [← rayStep,F,reverseTwice]
  have H (s : Field) (i : Int) : e s i = (revT s).d i := rfl
  have val (t : Nat) (ht : 3 ≤ t) (i : Int) (li : -3 ≤ i) (ui : i ≤ 2) :
      (ray t).d i = (dots (t%4) i ^^ dots (t%4) (i+1)) := by
    simp [ray,base,show i≠(t:Int) by omega]
  have w : ∀ j : Fin 4, ∀ b c : Bool,
    let d := fun (q : Bool) (i : Int) => let t := if q then (j.val+1)%4 else j.val
                                         dots t i ^^ dots t (i+1)
    (d b (if c then -1 else 0) == d (!b) (if c then -3 else 2)) = b := by decide +kernel
  have z := w ⟨k%4,by omega⟩ f r
  dsimp only at z
  rw [show (k%4+1)%4 = (k+1)%4 by omega] at z
  cases r <;> cases f <;>
    simp only [world,chart,H,revAt,reverseTwice,Bool.false_eq_true,↓reduceIte] <;>
    simp only [moveAt,prev,G,↓reduceIte,Bool.false_eq_true,sub_self,show a-(a+2)-1= -3 by omega,
     show a+2-a=2 by omega,show (0:Int)-1= -1 by omega] <;>
    simp (disch := omega) only [val] <;> exact z


-- The selected point has an operational definition independent of any location label.
theorem silentAgain (m : Nat) (j : Int) (ne : j≠0) (lt : j < (4*m+1 : Nat)) :
    (ray (4*m+1)).p j = false := by
  have h : j ≠ ((4*m+1:Nat):Int) := by omega
  simp only [ray,Nat.succ_ne_zero,↓reduceIte,Nat.add_sub_cancel,base,
    show (4*m+1)%4=1 by omega,show (4*m)%4=0 by omega]
  rw [decide_eq_false h]
  simp [dots,ne]
theorem intrinsic (a i : Int) (r f g : Bool) (n : Nat) :
    preserves (world a r f n) i g ↔ i=a ∧ g=f ∧ n≠0 := by
  cases n with
  | zero =>
    rw [atZero]
    constructor
    · intro h; exact (Bool.false_ne_true (h 0)).elim
    · rintro ⟨_,_,h⟩; exact (h rfl).elim
  | succ n =>
    constructor
    · intro h
      have same : g=f := by
        by_contra hn
        have e0 : g= !f := by cases f <;> cases g <;> simp_all
        subst g
        have u := h (n+1)
        rw [backTo] at u
        exact Bool.false_ne_true u
      subst g
      refine ⟨?_,rfl,by omega⟩
      by_contra ne
      let j := meetAt a r i
      let m := n+j.natAbs+1
      have z : j ≠ 0 := by unfold j meetAt; split <;> omega
      have b : j < (4*m+1:Nat) := by unfold m; omega
      have u := h (4*m-n)
      rw [later,show n+1+(4*m-n)=4*m+1 by unfold m; omega] at u
      have v : (world a r f (4*m+1)).p i = (ray (4*m+1)).p j := by cases f <;> rfl
      rw [v,silentAgain m j z b] at u
      exact Bool.false_ne_true u
    · rintro ⟨rfl,h,_⟩
      exact (operational _ _ _ _ _).mpr h
theorem detectorMeaning (x : Test) (g : Bool) :
    reads x.now x.i g = true ↔ preserves x.now x.i g := by
  exact (exactLocation _ _ _ _ _ _).trans (intrinsic _ _ _ _ _ _).symm
def question (x : Test) := preserves x.now x.i
theorem sharp {L : Type} (tag : Test → L) :
    (¬ Recovers (sampleAt 2) question) ∧
    (Recovers (fun x => (sampleAt 2 x,tag x)) question → tag A ≠ tag D) ∧
    Recovers (sampleAt 3) question := by
  have eq : question = wanted := by
    funext x g; exact propext (intrinsic x.a x.i x.r x.f g x.n)
  have atRadius := radiusPrice tag
  rw [eq]
  simp only [Recovers,Obelisk.recovery_iff_constant_on_fibres] at atRadius ⊢
  exact atRadius

-- AXIOMS
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms gateInv
#print axioms globalInverse
#print axioms timeSymmetric
#print axioms revAt
#print axioms patchAt
#print axioms voteAt
#print axioms gateAt
#print axioms uniform
#print axioms cells
#print axioms restrictSpec
#print axioms quiet
#print axioms moveSpec
#print axioms lone
#print axioms outside
#print axioms late
#print axioms everyCell
#print axioms rayStep
#print axioms firstFixed
#print axioms coreActive
#print axioms atZero
#print axioms advance
#print axioms cancelStep
#print axioms later
#print axioms backTo
#print axioms activeHere
#print axioms exactLocation
#print axioms operational
#print axioms futureTests
#print axioms inheritedFamily
#print axioms isInherited
#print axioms translateBreak
#print axioms noThree
#print axioms endpoints
#print axioms rankSeparates
#print axioms centrePrice
#print axioms noSelection
#print axioms invisible
#print axioms atThree
#print axioms radiusPrice
#print axioms prepare
#print axioms permitted
#print axioms evenBase
#print axioms departed
#print axioms carriedAway
#print axioms twoContacts
#print axioms silentAgain
#print axioms intrinsic
#print axioms detectorMeaning
#print axioms sharp
end UniformLine
