import Obelisk.Recovery
import Aperture
namespace Fork
open Cross (Rec)
open Aperture (StreamB push tail step)

-- Two pairs of binary charges. Each pair has an independent choice of sign.
abbrev Raw := Bool × Bool × Bool × Bool
def inside (r : Raw) := (xor r.1 r.2.1,xor r.2.2.1 r.2.2.2)
def bridge (r : Raw) := xor r.2.1 r.2.2.1
def join (r : Raw) := (inside r,bridge r)
def signs (r : Raw) (i j : Bool) : Raw :=
  (xor i r.1,xor i r.2.1,xor j r.2.2.1,xor j r.2.2.2)
theorem frames : ∀ r t, (inside r = inside t ↔ ∃ i j, signs r i j = t) ∧
    (join r = join t ↔ ∃ i, signs r i i = t) ∧
    inside (signs r false true) = inside r ∧
    bridge (signs r false true) = !bridge r := by
  simp only [Prod.forall]; decide +kernel

theorem gluing : Rec join inside ∧ ¬Rec inside join ∧ Rec (fun r => (inside r, bridge r)) join := by
  simp only [Rec,Obelisk.recovery_iff_constant_on_fibres]
  simp only [Prod.forall]; decide +kernel

variable {Z : Type}
theorem minimal (z : Raw → Z) (ok : Rec (fun r => (inside r,z r)) join) (r : Raw) :
    z r ≠ z (signs r false true) := by
  intro e
  have h := (frames r r).2.2
  have k := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok r (signs r false true)
    (Prod.ext h.1.symm e)
  have d : bridge r = !bridge r := (congrArg Prod.snd k).trans h.2
  cases g : bridge r <;> simp [g] at d

-- A rule allowing nonempty sets of bridge values at each prior state.
variable {X : Type}
theorem unbiasedSupport (E : X → Bool → Prop) (live : ∀ x, ∃ b, E x b)
    (sym : ∀ x b, E x b → E x (!b)) : ∀ x b, E x b := by
  intro x b
  obtain ⟨c,h⟩ := live x
  cases b <;> cases c
  · exact h
  · exact sym x _ h
  · exact sym x _ h
  · exact h

-- A state is the comparison string along an unbounded chain.
def edge (x y : StreamB) := tail y = x
def history (x : StreamB) := fun n => step tail n x
def past (y : StreamB) := history (tail y)
def fresh (y : StreamB) := y 0

theorem allPast : Rec id past ∧ ¬Rec past fresh ∧
    Rec (fun y => (past y,fresh y)) id := by
  simp only [Rec,Obelisk.recovery_iff_constant_on_fibres]
  refine ⟨fun _ _ h => congrArg past h,?_,?_⟩
  · intro h
    let x : StreamB := fun _ => false
    have d : false = true := h (push false x) (push true x) rfl
    contradiction
  · intro i j h
    have t : tail i = tail j := congrFun (congrArg Prod.fst h) 0
    have b : i 0 = j 0 := congrArg Prod.snd h
    exact (Aperture.pop i).symm.trans (((congrArg (fun u => push u (tail i)) b).trans (congrArg (push (j 0)) t)).trans (Aperture.pop j))

theorem everyPast (x : StreamB) (z : StreamB → Z)
    (ok : Rec (fun y => (past y,z y)) fresh) : z (push false x) ≠ z (push true x) := by
  intro h
  have d : false = true := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok
    (push false x) (push true x) (Prod.ext rfl h)
  contradiction

theorem orient : ¬∃ J : StreamB → StreamB, Function.Injective J ∧
    ∀ x y, edge x y → edge (J y) (J x) := by
  rintro ⟨J,h,k⟩
  let x : StreamB := fun _ => false
  have e := h ((k x (push false x) rfl).symm.trans (k x (push true x) rfl))
  have d : false = true := congrFun e 0
  contradiction

abbrev Full := StreamB × StreamB
def shift (p : Full) : Full := (push (p.2 0) p.1,tail p.2)
def undo (p : Full) : Full := (tail p.1,push (p.1 0) p.2)
theorem reversible (p : Full) : undo (shift p) = p ∧ shift (undo p) = p := by
  simp [undo,shift]

def run (p : Full) (n : Nat) := (step shift n p).1
theorem sameRuns (r : Nat → StreamB) :
    (∀ n, edge (r n) (r (n+1))) ↔ ∃ p, run p = r := by
  constructor
  · intro h
    let p : Full := (r 0,fun i => r (i+1) 0)
    have eq : ∀ n, step shift n p = (r n,fun i => r (i+n+1) 0) := by
      intro n
      induction n with
      | zero => rfl
      | succ n ih =>
        change shift (step shift n p) = _
        rw [ih]
        apply Prod.ext
        · change push (r (0+n+1) 0) (r n) = r (n+1)
          rw [Nat.zero_add,← (show tail (r (n+1)) = r n from h n)]
          exact Aperture.pop _
        · funext i
          change r (i+1+n+1) 0 = r (i+(n+1)+1) 0
          rw [show i+1+n+1 = i+(n+1)+1 by omega]
    exact ⟨p,funext fun n => congrArg Prod.fst (eq n)⟩
  · rintro ⟨p,rfl⟩ n
    rfl

theorem readTape (p : Full) (n : Nat) : run p (n+1) 0 = p.2 n := by
  have h : ∀ k i, (step shift k p).2 i = p.2 (i+k) := by
    intro k
    induction k with
    | zero => intro i; rfl
    | succ k ih =>
      intro i
      change (step shift k p).2 (i+1) = _
      rw [ih,show i+1+k = i+(k+1) by omega]
  exact (h n 0).trans (congrArg p.2 (Nat.zero_add n))

def prefixBits (n : Nat) (p : Full) : Fin n → Bool := fun i => p.2 i.val
def record (n : Nat) (p : Full) : Fin n → Bool := fun i => run p (i.val+1) 0
theorem cost (n : Nat) (z : Full → Z) :
    Rec (fun p => (p.1,z p)) (record n) ↔
    ∀ x t u, z (x,t) = z (x,u) → ∀ i : Fin n, t i.val = u i.val := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h x t u e i
    exact (readTape (x,t) i.val).symm.trans
      ((congrFun (h (x,t) (x,u) (Prod.ext rfl e)) i).trans (readTape (x,u) i.val))
  · rintro h ⟨x,t⟩ ⟨y,u⟩ eq
    obtain ⟨rfl,e⟩ := Prod.mk.inj eq
    funext i
    exact (readTape (x,t) i.val).trans ((h x t u e i).trans (readTape (x,u) i.val).symm)

def extendBits {n : Nat} (w : Fin n → Bool) : StreamB :=
  fun i => if h : i < n then w ⟨i,h⟩ else false
theorem exactCost (n : Nat) :
    Rec (fun p => (p.1,prefixBits n p)) (record n) ∧
    ∀ (z : Full → Z), Rec (fun p => (p.1,z p)) (record n) →
      ∀ x, Function.Injective (fun w : Fin n → Bool => z (x,extendBits w)) := by
  constructor
  · exact (cost n _).mpr fun _ _ _ h i => congrFun h i
  · intro z ok x i j e
    funext k
    simpa [extendBits] using (cost n z).mp ok x (extendBits i) (extendBits j) e k

-- Any deterministic realization covering all allowed runs has this factor.
def code (D : Z → Z) (v : Z → StreamB) (z : Z) : Full :=
  (v z,fun i => v (step D (i+1) z) 0)
def legal (D : Z → Z) (v : Z → StreamB) := ∀ z, edge (v z) (v (D z))
def covers (D : Z → Z) (v : Z → StreamB) :=
  ∀ r : Nat → StreamB, (∀ n, edge (r n) (r (n+1))) → ∃ z, ∀ n, v (step D n z) = r n

theorem factor (D : Z → Z) (v : Z → StreamB) (ok : legal D v) (z : Z) :
    code D v (D z) = shift (code D v z) := by
  have h : ∀ n, step D n (D z) = step D (n+1) z := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih => exact congrArg D ih
  apply Prod.ext
  · change v (D z) = push (v (D z) 0) (v z)
    rw [← (show tail (v (D z)) = v z from ok z)]
    exact (Aperture.pop _).symm
  · funext i
    exact congrArg (fun w => v w 0) (h (i+1))

theorem onto (D : Z → Z) (v : Z → StreamB) (all : covers D v) :
    ∀ p, ∃ z, code D v z = p := by
  intro p
  obtain ⟨z,e⟩ := all (run p) ((sameRuns _).mpr ⟨p,rfl⟩)
  refine ⟨z,Prod.ext (e 0) ?_⟩
  funext i
  exact (congrFun (e (i+1)) 0).trans (readTape p i)

theorem compulsory (D : Z → Z) (v : Z → StreamB) (all : covers D v) (x : StreamB) :
    ∃ f : StreamB → Z, (∀ t, v (f t) = x) ∧ Function.Injective f := by
  let f := fun t => Classical.choose (onto D v all (x,t))
  have h : ∀ t, code D v (f t) = (x,t) := fun t => Classical.choose_spec (onto D v all (x,t))
  refine ⟨f,fun t => congrArg Prod.fst (h t),?_⟩
  intro t u e
  exact congrArg Prod.snd ((h t).symm.trans ((congrArg (code D v) e).trans (h u)))

theorem sameAnswers (P : (Nat → StreamB) → Prop) :
    (∀ r, (∀ n, edge (r n) (r (n+1))) → P r) ↔ ∀ p, P (run p) := by
  constructor
  · exact fun h p => h _ ((sameRuns _).mpr ⟨p,rfl⟩)
  · intro h r hr
    obtain ⟨p,rfl⟩ := (sameRuns _).mp hr
    exact h p

#print axioms frames
#print axioms gluing
#print axioms minimal
#print axioms unbiasedSupport
#print axioms allPast
#print axioms everyPast
#print axioms orient
#print axioms reversible
#print axioms sameRuns
#print axioms readTape
#print axioms cost
#print axioms exactCost
#print axioms factor
#print axioms onto
#print axioms compulsory
#print axioms sameAnswers
end Fork

namespace Fork
open Aperture (StreamB step)
open Cross (Rec)
variable {Z : Type}
theorem pastCriterion (D : Z → Z) (v : Z → StreamB)
    (all : covers D v) : ¬Rec (history ∘ v) id := by
  intro assumeFull
  obtain ⟨f,h,inj⟩ := compulsory D v all (fun _ => false)
  let t : StreamB := fun _ => false
  let u : StreamB := fun _ => true
  have e : f t = f u := (Obelisk.recovery_iff_constant_on_fibres _ _).mp assumeFull
    (f t) (f u) (congrArg history ((h t).trans (h u).symm))
  have d : false = true := congrFun (inj e) 0
  contradiction

theorem previous (D : Z → Z) (v : Z → StreamB) (ok : legal D v)
    (z : Z) (n : Nat) : history (v (step D n z)) n = v z := by
  have commute : ∀ i x, step Aperture.tail (i+1) x = step Aperture.tail i (Aperture.tail x) := by
    intro i x
    induction i with
    | zero => rfl
    | succ i ih => exact congrArg Aperture.tail ih
  unfold history
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [commute,show Aperture.tail (v (step D (n+1) z)) = v (step D n z) from ok _]
    exact ih
#print axioms pastCriterion
#print axioms previous
end Fork
