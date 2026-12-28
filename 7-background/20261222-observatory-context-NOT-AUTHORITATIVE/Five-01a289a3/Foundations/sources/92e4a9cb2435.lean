import Obelisk
import Moving

namespace ReturnFeedback
open Obelisk.One LoopVisibility ReturnCompiler ReturnStudy
noncomputable section

abbrev Row (P : Type) := P × P × P

section Abstract
variable {P : Type} {K : Op P}

def feed (K : Op P) (o : P) (x : Row P) : Row P :=
  (x.2.1, x.2.2, s K o x.2.2 x.1)
def undo (K : Op P) (o : P) (x : Row P) : Row P :=
  (s K o x.2.1 x.2.2, x.1, x.2.1)
theorem reversible_feed (h : Axiom K) (o : P) :
    Function.LeftInverse (undo K o) (feed K o) ∧
    Function.RightInverse (undo K o) (feed K o) := by
  constructor <;> rintro ⟨a,b,c⟩ <;> simp [feed,undo,((axiom_iff K).mp h).twice]

theorem control (h : Axiom K) (o c d a : P) (oc : o ≠ c) (od : o ≠ d) (ao : a ≠ o) :
    s K o c a = s K o d a ↔ c = d := by
  have k := (axiom_iff K).mp h
  constructor
  · intro e
    exact ((k.contact oc od (.inl rfl) (.inl rfl) a).mp
      (by rw [← e,k.twice])).resolve_right ao
  · rintro rfl; rfl

theorem stabilizer {X : Type} (F σ : X → X) (inj : Function.Injective F)
    (comm : ∀ x, σ (F x) = F (σ x)) (x : X) (n : ℕ) :
    σ (F^[n] x) = F^[n] x ↔ σ x = x := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply',comm,inj.eq_iff,ih]
end Abstract

variable {A : Type} [Zero A] {H : Op (Option A)} {q : A}
def spell (i : ℤ) : Word :=
  List.replicate i.toNat (true,false) ++ List.replicate (-i).toNat (false,true)
theorem spelled (i : ℤ) : score (spell i) = i := by
  rw [spell,score_add]
  have a := RingRead.run i.toNat true
  have b := RingRead.run (-i).toNat false
  simp at a b
  rw [a,b]; omega

def port (H : Op (Option A)) (q : A) (i : ℤ) := probe H q (spell i)
theorem exact_port (h : Axiom H) (hq : q ≠ 0) (i j : ℤ) :
    port H q i = port H q j ↔ i = j := by
  rw [port,port,loop_counter q h hq,spelled,spelled]
theorem names (h : Axiom H) (hq : q ≠ 0) (w : Word) :
    probe H q w = port H q (score w) := by
  rw [port,loop_counter q h hq,spelled]
theorem finite_port (h : Axiom H) (hq : q ≠ 0) (i : ℤ) : port H q i ≠ none := by
  simp [port,realises q h hq]

def R (H : Op (Option A)) (p : A) := s H none (some p)
theorem forward (h : Axiom H) (hq : q ≠ 0) (i : ℤ) :
    port H q (i+1) = R H q (R H 0 (port H q i)) := by
  let w := spell i
  have eq : port H q (i+1) = probe H q ((true,false)::w) := by
    rw [port,loop_counter q h hq,spelled]
    have e : score w = i := spelled i
    unfold score at *
    simp [pos,neg]; omega
  rw [eq,realises q h hq,port,realises q h hq]
  let E := line q h hq
  change some (E.R q (E.R 0 (play E q w))) =
    E.s none (some q) (E.s none (some 0) (some (play E q w)))
  rw [E.point,E.point]
theorem backward (h : Axiom H) (hq : q ≠ 0) (i : ℤ) :
    port H q (i-1) = R H 0 (R H q (port H q i)) := by
  have t := forward h hq (i-1)
  rw [sub_add_cancel] at t
  conv_rhs => rw [t]
  simp only [R,((axiom_iff H).mp h).twice]

theorem zero_reflect (h : Axiom H) (hq : q ≠ 0) (i : ℤ) :
    R H 0 (port H q i) = port H q (-i) := by
  have k := (axiom_iff H).mp h
  induction i using Int.induction_on with
  | zero =>
    rw [neg_zero]
    change s H none (some (0:A)) (some 0) = some 0
    exact (k.fixed (Obelisk.One.room hq) _ _ (by simp) _).mpr (.inr rfl)
  | succ i ih =>
    rw [forward h hq,ih,show -((i:ℤ)+1) = -(i:ℤ)-1 by omega,backward h hq]
  | pred i ih =>
    rw [backward h hq,show -(-(i:ℤ)-1) = -(-(i:ℤ))+1 by omega,forward h hq,← ih]
    simp only [R,k.twice]

theorem conjugate (h : Axiom H) (hq : q ≠ 0) (x : A) (a b : Option A) :
    s H none (R H x a) (R H x b) = R H x (s H none a b) := by
  have k := (axiom_iff H).mp h
  unfold R
  rw [k.carry none (some x) none a b,k.anchor (Obelisk.One.room hq) none (some x) (by simp)]

theorem reflect (h : Axiom H) (hq : q ≠ 0) (i j : ℤ) :
    s H none (port H q i) (port H q j) = port H q (2*i-j) := by
  induction i using Int.induction_on generalizing j with
  | zero =>
    rw [mul_zero,zero_sub]
    exact zero_reflect h hq j
  | succ i ih =>
    rw [forward h hq,show 2*((i:ℤ)+1)-j = (2*i-(j-1))+1 by omega,forward h hq,
      ← ih,← conjugate h hq,← conjugate h hq,← forward h hq (j-1),sub_add_cancel]
  | pred i ih =>
    rw [backward h hq,show 2*(-(i:ℤ)-1)-j = (2*(-(i:ℤ))-(j+1))-1 by omega,
      backward h hq,← ih,← conjugate h hq,← conjugate h hq,← backward h hq (j+1),
      add_sub_cancel_right]

/- A and B are eligible. C supplies the common center. Rotate after each round. -/
abbrev Mask := Bool × Bool
def wire {P : Type} (K : Op P) (o : P) (m : Mask) (x : Row P) : Row P :=
  (if m.2 then s K o x.2.2 x.2.1 else x.2.1,
   x.2.2, if m.1 then s K o x.2.2 x.1 else x.1)
def unwire {P : Type} (K : Op P) (o : P) (m : Mask) (x : Row P) : Row P :=
  (if m.1 then s K o x.2.1 x.2.2 else x.2.2,
   if m.2 then s K o x.2.1 x.1 else x.1, x.2.1)
theorem reverse_all {P : Type} {K : Op P} (h : Axiom K) (o : P) (m : Mask) :
    Function.LeftInverse (unwire K o m) (wire K o m) ∧
    Function.RightInverse (unwire K o m) (wire K o m) := by
  rcases m with ⟨p,r⟩
  cases p <;> cases r <;> constructor <;> rintro ⟨a,b,c⟩ <;>
    simp [wire,unwire,((axiom_iff K).mp h).twice]

def turn (m : Mask) (x : Row ℤ) : Row ℤ :=
  (if m.2 then 2*x.2.2-x.2.1 else x.2.1,
   x.2.2, if m.1 then 2*x.2.2-x.1 else x.1)
def place (H : Op (Option A)) (q : A) (x : Row ℤ) : Row (Option A) :=
  (port H q x.1,port H q x.2.1,port H q x.2.2)
theorem realise (h : Axiom H) (hq : q ≠ 0) (m : Mask) (x : Row ℤ) :
    wire H none m (place H q x) = place H q (turn m x) := by
  rcases m with ⟨p,r⟩
  cases p <;> cases r <;> simp [place,turn,wire,reflect h hq]

def walk {X : Type} (f : Mask → X → X) (m : ℕ → Mask) (x : X) : ℕ → X
  | 0 => x
  | n+1 => f (m n) (walk f m x n)
theorem path (h : Axiom H) (hq : q ≠ 0) (m : ℕ → Mask) (x : Row ℤ) (n : ℕ) :
    walk (wire H none) m (place H q x) n = place H q (walk turn m x n) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [walk,walk,ih,realise h hq]

def left (x : Row ℤ) := x.2.1-x.1
def right (x : Row ℤ) := x.2.2-x.2.1
def uneven (x : Row ℤ) :=
  x.1 ≠ x.2.1 ∧ x.1 ≠ x.2.2 ∧ x.2.1 ≠ x.2.2 ∧
  2*x.1-x.2.1 ≠ x.2.2 ∧ 2*x.2.1-x.1 ≠ x.2.2 ∧ 2*x.2.2-x.1 ≠ x.2.1
def asymmetric {P : Type} (K : Op P) (o : P) (x : Row P) :=
  x.1 ≠ x.2.1 ∧ x.1 ≠ x.2.2 ∧ x.2.1 ≠ x.2.2 ∧
  s K o x.1 x.2.1 ≠ x.2.2 ∧ s K o x.2.1 x.1 ≠ x.2.2 ∧ s K o x.2.2 x.1 ≠ x.2.1
theorem intrinsic (h : Axiom H) (hq : q ≠ 0) (x : Row ℤ) :
    asymmetric H none (place H q x) ↔ uneven x := by
  simp only [asymmetric,place,uneven,reflect h hq,ne_eq,exact_port h hq]

theorem gap_law (m : Mask) (x : Row ℤ) :
    (left (turn m x),right (turn m x)) =
    (if m.2 then -right x else right x,
     if m.1 then left x + right x else -(left x + right x)) := by
  rcases m with ⟨p,r⟩
  cases p <;> cases r <;> simp [left,right,turn] <;> omega

def growing (x : Row ℤ) (n : ℕ) :=
  ((n:ℤ) < left x ∧ left x < right x) ∨ ((n:ℤ) < -left x ∧ right x < left x)
theorem growth (m : ℕ → Mask) (one : ∀ t, (m t).1 ≠ (m t).2)
    (z : ℤ) (nz : z ≠ 0) (n : ℕ) :
    growing (walk turn m (0,0,z) (n+2)) n := by
  induction n with
  | zero =>
    have p := one 0
    have r := one 1
    simp only [walk]
    revert p r
    generalize m 0 = a
    generalize m 1 = b
    rcases a with ⟨i,j⟩
    rcases b with ⟨u,v⟩
    cases i <;> cases j <;> cases u <;> cases v <;>
      simp [growing,left,right,turn] <;> omega
  | succ n ih =>
    rw [walk]
    have e := gap_law (m (n+2)) (walk turn m (0,0,z) (n+2))
    have p := one (n+2)
    unfold growing at *
    rw [Prod.mk.injEq] at e
    rw [e.1,e.2]
    revert p
    generalize m (n+2) = mask
    rcases mask with ⟨u,v⟩
    cases u <;> cases v <;> simp <;> omega

theorem forced (h : Axiom H) (hq : q ≠ 0) (m : ℕ → Mask)
    (one : ∀ t, (m t).1 ≠ (m t).2) (z : ℤ) (nz : z ≠ 0) (n : ℕ) :
    asymmetric H none (walk (wire H none) m (place H q (0,0,z)) (n+2)) := by
  rw [path h hq,intrinsic h hq]
  have g := growth m one z nz n
  unfold growing left right at g
  unfold uneven
  omega

theorem live (h : Axiom H) (hq : q ≠ 0) (x : Row ℤ) (e : uneven x)
    (z : Option A) (hz : z ≠ none) :
    s H none (port H q x.2.2) z ≠
    s H none (s H none (port H q x.2.1) (port H q x.1)) z := by
  rw [reflect h hq,ne_eq,control h _ _ _ _ (finite_port h hq _).symm
    (finite_port h hq _).symm hz,exact_port h hq]
  exact Ne.symm e.2.2.2.2.1

/- The six rows are the shapes which have not yet hit an asymmetric return.
   Their ranks bound 3 times the number of single writes minus twice time. -/
def potential (u v k : ℤ) :=
  (u = 0 ∧ v ≠ 0 ∧ k ≤ 0) ∨
  (u = v ∧ v ≠ 0 ∧ k ≤ 1) ∨
  (v = -2*u ∧ u ≠ 0 ∧ k ≤ -1) ∨
  (u = -2*v ∧ v ≠ 0 ∧ k ≤ -3) ∨
  (u = -v ∧ v ≠ 0 ∧ k ≤ -2) ∨
  (v = 0 ∧ u ≠ 0 ∧ k ≤ -1)
def single (m : Mask) : ℕ := if m.1 = m.2 then 0 else 1
def count (m : ℕ → Mask) : ℕ → ℕ
  | 0 => 0
  | n+1 => count m n + single (m n)

set_option maxHeartbeats 1200000 in
theorem budget_step (x : Row ℤ) (m : Mask) (k : ℤ)
    (hx : potential (left x) (right x) k) (safe : ¬uneven (turn m x)) :
    potential (left (turn m x)) (right (turn m x)) (k + 3*(single m:ℤ) - 2) := by
  rcases m with ⟨p,r⟩
  unfold potential left right at *
  unfold uneven at safe
  cases p <;> cases r <;> simp only [turn,single,ite_true,ite_false,
    Bool.true_eq_false,Bool.false_eq_true,Nat.cast_one,Nat.cast_zero] at * <;>
    rcases hx with h|h|h|h|h|h <;> omega

theorem budget (m : ℕ → Mask) (z : ℤ) (nz : z ≠ 0) (n : ℕ)
    (avoid : ∀ t ≤ n, ¬uneven (walk turn m (0,0,z) t)) :
    potential (left (walk turn m (0,0,z) n)) (right (walk turn m (0,0,z) n))
      (3*(count m n:ℤ) - 2*n) := by
  induction n with
  | zero => exact Or.inl ⟨rfl,by simpa [walk,right] using nz,by simp [count]⟩
  | succ n ih =>
    have k := budget_step _ (m n) _ (ih (fun t ht => avoid t (by omega))) (avoid _ le_rfl)
    rw [walk,count,Nat.cast_add,Nat.cast_succ]
    convert k using 1
    ring

theorem threshold (h : Axiom H) (hq : q ≠ 0) (m : ℕ → Mask)
    (z : ℤ) (nz : z ≠ 0) (n : ℕ) (excess : 2*n+1 < 3*count m n) :
    ∃ t ≤ n, asymmetric H none (walk (wire H none) m (place H q (0,0,z)) t) := by
  simp only [path h hq,intrinsic h hq]
  by_contra! avoid
  have b := budget m z nz n avoid
  unfold potential at b
  omega

def fair (n : ℕ) : Mask :=
  if n%3 = 0 then (true,true) else if n%3 = 1 then (false,true) else (true,false)

theorem fair_count (k : ℕ) : count fair (3*k) = 2*k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    have a : (3*k+1)%3 = 1 := by omega
    have b : (3*k+2)%3 = 2 := by omega
    have c : 3*k%3 = 0 := by omega
    rw [show 3*(k+1) = 3*k+3 by omega,count,count,count,ih]
    simp [single,fair,a,b,c]
    omega

theorem cycle_three (m : ℕ) (hm : m%3 = 0) (z a b : ℤ)
    (e : walk turn fair (0,0,z) m = (a,a,b)) :
    walk turn fair (0,0,z) (m+1) = (2*b-a,b,2*b-a) ∧
    walk turn fair (0,0,z) (m+2) = (3*b-2*a,2*b-a,2*b-a) ∧
    walk turn fair (0,0,z) (m+3) = (2*b-a,2*b-a,b) := by
  have f0 : fair m = (true,true) := by simp [fair,hm]
  have f1 : fair (m+1) = (false,true) := by simp [fair,show (m+1)%3=1 by omega]
  have f2 : fair (m+2) = (true,false) := by simp [fair,show (m+2)%3=2 by omega]
  simp [walk,e,f0,f1,f2,turn]
  omega

theorem reset (z : ℤ) (n : ℕ) : walk turn fair (0,0,z) (6*n) = (0,0,z) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have e := (cycle_three _ (by omega) z 0 z ih).2.2
    have f := (cycle_three _ (by omega) z _ _ e).2.2
    rw [show 6*(n+1) = 6*n+3+3 by omega,f]
    simp

theorem escape (h : Axiom H) (hq : q ≠ 0) (z : ℤ) (t : ℕ) :
    ¬asymmetric H none (walk (wire H none) fair (place H q (0,0,z)) t) := by
  rw [path h hq,intrinsic h hq]
  let n := t/6
  have e := reset z n
  have f := cycle_three _ (by omega) z 0 z e
  have g := cycle_three _ (by omega) z _ _ f.2.2
  have split : t = 6*n ∨ t = 6*n+1 ∨ t = 6*n+2 ∨ t = 6*n+3 ∨
      t = 6*n+3+1 ∨ t = 6*n+3+2 := by unfold n; omega
  rcases split with a|a|a|a|a|a <;> rw [a] <;>
    simp only [e,f.1,f.2.1,f.2.2,g.1,g.2.1,uneven] <;> omega

/- A monitor for whether a hit has EVER occurred. Its hit state is absorbing.
   The physical dynamics continue after a hit. -/
inductive State where
  | zero | rising | rightMid | leftMid | folded | last | hit
  deriving DecidableEq
open State
def nextS (p : State) (solo : Bool) : State :=
  match p with
  | .zero => if solo then rising else folded
  | .rising => if solo then hit else rightMid
  | .rightMid => if solo then hit else leftMid
  | .leftMid => if solo then folded else rising
  | .folded => last
  | .last => zero
  | .hit => hit
def exclusive (m : Mask) : Bool := m.1 != m.2
def shape (p : State) (u v : ℤ) : Prop :=
  match p with
  | .zero => u = 0 ∧ v ≠ 0
  | .rising => u = v ∧ v ≠ 0
  | .rightMid => v = -2*u ∧ u ≠ 0
  | .leftMid => u = -2*v ∧ v ≠ 0
  | .folded => u = -v ∧ v ≠ 0
  | .last => v = 0 ∧ u ≠ 0
  | .hit => False
def tracks (p : State) (x : Row ℤ) (past : Prop) :=
  (p = hit ↔ past) ∧ (p ≠ hit → shape p (left x) (right x))

set_option maxHeartbeats 1500000 in
theorem transition (p : State) (m : Mask) (x : Row ℤ) (past : Prop)
    (good : tracks p x past) :
    tracks (nextS p (exclusive m)) (turn m x) (past ∨ uneven (turn m x)) := by
  rcases m with ⟨a,b⟩
  rcases good with ⟨iffp,sh⟩
  rw [← iffp]
  cases p <;> cases a <;> cases b <;>
    simp [tracks,nextS,exclusive,shape,uneven,left,right,turn] at sh ⊢ <;> omega

def monitor (m : ℕ → Mask) : ℕ → State
  | 0 => zero
  | n+1 => nextS (monitor m n) (exclusive (m n))
theorem monitors (m : ℕ → Mask) (z : ℤ) (nz : z ≠ 0) (n : ℕ) :
    tracks (monitor m n) (walk turn m (0,0,z) n)
      (∃ t ≤ n, uneven (walk turn m (0,0,z) t)) := by
  induction n with
  | zero => simp [tracks,monitor,walk,uneven,shape,left,right,nz]
  | succ n ih =>
    have split : (∃ t ≤ n+1, uneven (walk turn m (0,0,z) t)) ↔
        (∃ t ≤ n, uneven (walk turn m (0,0,z) t)) ∨ uneven (walk turn m (0,0,z) (n+1)) := by
      constructor
      · rintro ⟨t,ht,e⟩
        rcases Nat.lt_or_eq_of_le ht with lt|rfl
        · exact .inl ⟨t,by omega,e⟩
        · exact .inr e
      · rintro (⟨t,ht,e⟩|e)
        · exact ⟨t,by omega,e⟩
        · exact ⟨_,le_rfl,e⟩
    rw [split]
    exact transition _ _ _ _ ih

theorem detect (h : Axiom H) (hq : q ≠ 0) (m : ℕ → Mask)
    (z : ℤ) (nz : z ≠ 0) (n : ℕ) :
    monitor m n = hit ↔
      ∃ t ≤ n, asymmetric H none (walk (wire H none) m (place H q (0,0,z)) t) := by
  simp only [path h hq,intrinsic h hq]
  exact (monitors m z nz n).1

def runS (p : State) : List Bool → State
  | [] => p
  | b::w => runS (nextS p b) w
def reach : State → List Bool
  | .zero => []
  | .rising => [true]
  | .rightMid => [true,false]
  | .leftMid => [true,false,false]
  | .folded => [false]
  | .last => [false,false]
  | .hit => [true,true]
theorem reachable (p : State) : runS zero (reach p) = p := by cases p <;> rfl

def seen (p : State) := decide (p = hit)
def future (p : State) (w : List Bool) := seen (runS p w)
def bits (p : State) :=
  (future p [true,true], future p [false,false,true], future p [false,true,true])
def unpack : Row Bool → State
  | (true,false,false) => zero
  | (true,false,true) => rising
  | (true,true,false) => rightMid
  | (false,true,true) => leftMid
  | (false,false,false) => folded
  | (false,false,true) => last
  | _ => hit
theorem three_tests (p : State) : unpack (bits p) = p := by cases p <;> rfl
theorem distinguish (p q' : State) : future p = future q' ↔ p = q' := by
  constructor
  · intro e
    have a : bits p = bits q' := by unfold bits; rw [e]
    exact (three_tests p).symm.trans ((congrArg unpack a).trans (three_tests q'))
  · rintro rfl; rfl
theorem collision : ¬Rec seen future := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  intro ok
  have bad := (distinguish zero rising).mp (ok _ _ rfl)
  cases bad
theorem minimum {Y : Type} (tag : State → Y) :
    Rec (fun p => (seen p,tag p)) future ↔
    ∀ p q' : State, p ≠ hit → q' ≠ hit → tag p = tag q' → p = q' := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro ok p r hp hr same
    exact (distinguish _ _).mp (ok _ _ (Prod.ext (by simp [seen,hp,hr]) same))
  · intro sep p r same
    apply (distinguish _ _).mpr
    have e : seen p = seen r := congrArg Prod.fst same
    by_cases hp : p = hit
    · subst p
      simp [seen] at e
      exact e.symm
    have hr : r ≠ hit := by intro hr; simp [seen,hp,hr] at e
    exact sep p r hp hr (congrArg Prod.snd same)
def repair (p : State) := if p = hit then zero else p
def decodeS (x : Bool × State) := future (if x.1 then hit else x.2)
theorem attain : Rec (fun p => (seen p,repair p)) future ∧
    ∀ p, decodeS (seen p,repair p) = future p := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  have d (p : State) : decodeS (seen p,repair p) = future p := by cases p <;> rfl
  exact ⟨fun p r e => (d p).symm.trans ((congrArg decodeS e).trans (d r)),d⟩

def mirror (x : Row ℤ) : Row ℤ := (-x.1,-x.2.1,-x.2.2)
def lengths (x : Row ℤ) :=
  ((left x).natAbs,(right x).natAbs,(x.2.2-x.1).natAbs)
def spectrum (z : ℤ) (m : ℕ → Mask) (t : ℕ) :=
  lengths (walk turn m (0,0,z) t)
theorem mirrored (m : Mask) (x : Row ℤ) :
    turn m (mirror x) = mirror (turn m x) := by
  rcases m with ⟨a,b⟩
  cases a <;> cases b <;> simp [turn,mirror] <;> omega
theorem blind (z : ℤ) : spectrum (-z) = spectrum z := by
  funext m t
  have e : walk turn m (0,0,-z) t = mirror (walk turn m (0,0,z) t) := by
    induction t with
    | zero => simp [walk,mirror]
    | succ t ih => rw [walk,walk,ih,mirrored]
  unfold spectrum
  rw [e]
  simp [lengths,mirror,left,right]; omega

/- Two rotations leave the original third frame in slot A.
   Its oriented controls are retained, while slots B and C are scalar ports. -/
def twoRounds (H : Op (Option A)) (q : A) (w : Word) :=
  feed H none (feed H none (some 0,some 0,probe H q w))
theorem prepare (h : Axiom H) (hq : q ≠ 0) (w : Word) :
    twoRounds H q w = place H q (score w,2*score w,4*score w) := by
  have b : (some (0:A)) = port H q 0 := rfl
  rw [twoRounds,names h hq,b]
  simp only [feed,place,reflect h hq]
  ring_nf

def gate (H : Op (Option A)) (q : A) (w : Word) (m : ℕ) :=
  s H (ReturnStudy.advance H (arrived H q w) m) (twoRounds H q w).2.1
theorem gate_reversible (h : Axiom H) (w : Word) (m : ℕ) :
    Function.Involutive (gate H q w m) := ((axiom_iff H).mp h).twice _ _
theorem offset (h : Axiom H) (hq : q ≠ 0) (w : Word) (m : ℕ) :
    ReturnStudy.advance H (arrived H q w) m = port H q (score w + m) := by
  apply (relative h hq w (spell (score w + m)) m).mpr
  rw [spelled]

open Classical in
def quiet (H : Op (Option A)) (q : A) (w : Word) (m : ℕ) : Bool :=
  decide (gate H q w m (twoRounds H q w).2.2 = (twoRounds H q w).2.2)
theorem fires (h : Axiom H) (hq : q ≠ 0) (w : Word) (m : ℕ)
    (hm : 0 < m) (side : score w = m ∨ score w = -(m:ℤ)) :
    quiet H q w m = true ↔ score w = m := by
  classical
  rw [quiet,decide_eq_true_eq]
  simp only [gate,offset h hq,prepare h hq,place]
  rcases side with good|bad
  · rw [good,show (m:ℤ)+m = 2*m by omega,diag]
    simp
  · have ne : port H q (score w + m) ≠ port H q (2*score w) := by
      rw [ne_eq,exact_port h hq]; omega
    rw [((axiom_iff H).mp h).fixed (Obelisk.One.room hq) _ _ ne]
    simp only [exact_port h hq]
    omega

section Calibrated
open GravityCover ReturnCompiler.RingRead
variable {k n : ℕ} {C : Family (3*k) n}

def allLengths (w : History C) := spectrum (score (route w))
theorem same_lengths (hk : 0 < k) (ht : triples C) (w : History C) :
    allLengths w = allLengths (high C) := by
  rcases RingRead.split hk ht w with rfl | ⟨S,hc,rfl⟩
  · rfl
  · unfold allLengths
    rw [(bottom S hc).1,(top hk C).1,blind]

theorem obstruction (hk : 0 < k) (ht : triples C) :
    Rec allLengths (@RingRead.value k n C) ↔ ¬∃ S, exactCover C S := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  have e := passive hk ht allLengths (same_lengths hk ht)
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres] at e
  exact e
theorem least {Y : Type} (hk : 0 < k) (ht : triples C) (tag : History C → Y) :
    Rec (fun w => (allLengths w,tag w)) RingRead.value ↔
    ∀ S (hc : exactCover C S), tag (low S hc) ≠ tag (high C) := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  have m := RingRead.minimum hk ht tag
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres] at m
  rw [← m]
  simp only [Prod.mk.injEq,same_lengths hk ht,unsigned hk ht,true_and]
def mark (H : Op (Option A)) (q : A) (w : History C) :=
  quiet H q (route w) (3*k)
theorem readout (h : Axiom H) (hq : q ≠ 0) (hk : 0 < k) (ht : triples C) (w : History C) :
    RingRead.value w = if mark H q w then 16/3 else 0 := by
  have side : score (route w) = ((3*k:ℕ):ℤ) ∨ score (route w) = -((3*k:ℕ):ℤ) := by
    have e := unsigned hk ht w
    omega
  unfold mark
  simp only [fires h hq _ _ (by omega) side]
  rcases RingRead.split hk ht w with rfl | ⟨S,hc,rfl⟩
  · rw [(top hk C).1,(top hk C).2,ite_eq_left (by omega)]
  · rw [(bottom S hc).1,(bottom S hc).2,ite_eq_right (by omega)]
theorem oriented (h : Axiom H) (hq : q ≠ 0) (hk : 0 < k) (ht : triples C) :
    Rec (mark H q) (@RingRead.value k n C) := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  intro w v same
  rw [readout h hq hk ht w,readout h hq hk ht v,same]
theorem scalar (h : Axiom H) (hq : q ≠ 0) (hk : 0 < k) (ht : triples C)
    (w : History C) (p : GravityProjection.Prediction 3 (6*k))
    (hp : GravityBridge.optimal p (GravityEarly.early w.z w.c)) (i : Fin (6*k)) :
    GravityBridge.curvature p i = if mark H q w then 16/3 else 0 :=
  (calibration hk w p hp i).trans (readout h hq hk ht w)
end Calibrated

/- Give the observer even the complete exchange history. The source sector
   is separate, and can be chosen independently at the same history. -/
section Gravity
variable {X Y : Type}
def focus (x : X × Bool) := Null.focusing (Null.sample x.2)
theorem source_collision (x : X) : ¬Rec (@Prod.fst X Bool) focus := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  intro ok
  have bad := ok (x,false) (x,true) rfl
  norm_num [focus,Null.focusing,Null.sample,Real.pi_ne_zero] at bad
theorem source_minimum (tag : X × Bool → Y) :
    Rec (fun p => (p.1,tag p)) focus ↔ ∀ x, tag (x,false) ≠ tag (x,true) := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro ok x e
    have bad := ok (x,false) (x,true) (Prod.ext rfl e)
    norm_num [focus,Null.focusing,Null.sample,Real.pi_ne_zero] at bad
  · rintro sep ⟨x,p⟩ ⟨y,r⟩ eq
    have e : x = y := congrArg Prod.fst eq
    subst y
    have t : tag (x,p) = tag (x,r) := congrArg Prod.snd eq
    cases p <;> cases r
    · rfl
    · exact (sep x t).elim
    · exact (sep x t.symm).elim
    · rfl
theorem source_attain : Rec (fun p : X × Bool => (p.1,p.2)) focus ∧
    ∀ p : X × Bool, focus p = if p.2 then 8*Real.pi else 0 := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro x y e
    exact congrArg focus e
  · rintro ⟨x,b⟩
    cases b <;> norm_num [focus,Null.focusing,Null.sample]
    ring
end Gravity

/- A length-preserving common reflection can be serialized at a duplicate.
   The intervening triple is evenly spaced whichever target goes first. -/
theorem serial (h : Axiom H) (hq : q ≠ 0) (a b : ℤ) :
    ¬asymmetric H none (place H q (2*b-a,a,b)) ∧
    ¬asymmetric H none (place H q (a,2*b-a,b)) := by
  rw [intrinsic h hq,intrinsic h hq]
  simp only [uneven]
  omega
theorem exact_order (h : Axiom H) (hq : q ≠ 0) (z : ℤ) (nz : z ≠ 0) :
    asymmetric H none
      (wire H none (true,false) (wire H none (false,true) (place H q (0,0,z)))) ∧
    ¬asymmetric H none
      (wire H none (false,true) (wire H none (true,true) (place H q (0,0,z)))) := by
  simp only [realise h hq,intrinsic h hq,uneven,turn,ite_true,Bool.false_eq_true,ite_false]
  omega

/- Remove the prepared seed. Any initially symmetric, nonconstant triple
   already lies in a three-term progression. Only its proof uses a chart. -/
def reached {P : Type} (K : Op P) (o : P) (m : ℕ → Mask) (n : ℕ) (x : Row P) :=
  ∃ t ≤ n, asymmetric K o (walk (wire K o) m x t)

theorem arbitrary_index (h : Axiom H) (hq : q ≠ 0) (m : ℕ → Mask) (n : ℕ)
    (excess : 2*n+4 < 3*count m n) (x : Row ℤ)
    (start : potential (left x) (right x) (-3)) :
    reached H none m n (place H q x) := by
  simp only [reached,path h hq,intrinsic h hq]
  by_contra! avoid
  have bound (j : ℕ) (le : j ≤ n) :
      potential (left (walk turn m x j)) (right (walk turn m x j))
        (3*(count m j:ℤ) - 2*j - 3) := by
    induction j with
    | zero => simpa [count,walk] using start
    | succ j ih =>
      have k := budget_step _ (m j) _ (ih (by omega)) (avoid _ le)
      rw [walk,count,Nat.cast_add,Nat.cast_succ]
      convert k using 1
      ring
  have b := bound n le_rfl
  unfold potential at b
  omega

theorem midpoint_unit (h : Axiom H) (y : A) (hy : y ≠ 0) :
    ∃ e : A, e ≠ 0 ∧ port H e 1 = some y := by
  let E := line y h hy
  have ab : (some (0:A)) ≠ some y := by simpa using Ne.symm hy
  have ne : E.s (some 0) (some y) none ≠ none := by
    rw [ne_eq,E.fixed _ _ ab]; simp
  obtain ⟨e,he⟩ := Option.ne_none_iff_exists'.mp ne
  have r : s H none (some e) (some 0) = some y :=
    E.reciprocal ab (by simp) he
  have nz : e ≠ 0 := by
    intro eq
    rw [eq] at r
    have k : s H none (some 0) (some 0) = some 0 :=
      (E.fixed none (some 0) (by simp) _).mpr (.inr rfl)
    exact ab (k.symm.trans r)
  refine ⟨e,nz,?_⟩
  have f := forward h nz 0
  have k : R H 0 (some 0) = some 0 :=
    (E.fixed none (some 0) (by simp) _).mpr (.inr rfl)
  change port H e 1 = R H e (R H 0 (some 0)) at f
  rw [f,k]
  exact r

omit [Zero A] in
theorem six_starts (h : Axiom H) (m : ℕ → Mask) (n : ℕ)
    (excess : 2*n+4 < 3*count m n) (a b : A) (ne : a ≠ b) :
    let run := reached H none m n
    let p := some a
    let r := some b
    let d := s H none p r
    run (p,p,r) ∧ run (p,r,p) ∧ run (r,p,p) ∧
    run (p,r,d) ∧ run (r,p,d) ∧ run (r,d,p) := by
  let localZero : Zero A := ⟨a⟩
  obtain ⟨e,nz,r⟩ := midpoint_unit (A := A) h b (show b ≠ 0 from ne.symm)
  have f : port H e 0 = some a := rfl
  have d : port H e (-1) = s H none (some a) (some b) := by
    have g := reflect h nz 0 1
    rw [f,r] at g
    exact g.symm
  dsimp only
  rw [← d,← f,← r]
  have fact := arbitrary_index h nz m n excess
  refine ⟨fact (0,0,1) ?_,fact (0,1,0) ?_,fact (1,0,0) ?_,
    fact (0,1,-1) ?_,fact (1,0,-1) ?_,fact (1,-1,0) ?_⟩
  all_goals norm_num [left,right,potential]

omit [Zero A] in
theorem unprepared (h : Axiom H) (m : ℕ → Mask) (n : ℕ)
    (excess : 2*n+4 < 3*count m n) (a b c : A) (diff : a ≠ b ∨ b ≠ c) :
    reached H none m n (some a,some b,some c) := by
  by_cases ab : a = b
  · subst b
    exact (six_starts h m n excess a c (diff.resolve_left (not_not.mpr rfl))).1
  by_cases ac : a = c
  · subst c
    exact (six_starts h m n excess a b ab).2.1
  by_cases bc : b = c
  · subst c
    exact (six_starts h m n excess b a (Ne.symm ab)).2.2.1
  by_cases f : s H none (some a) (some b) = some c
  · rw [← f]
    exact (six_starts h m n excess a b ab).2.2.2.1
  by_cases g : s H none (some b) (some a) = some c
  · rw [← g]
    exact (six_starts h m n excess b a (Ne.symm ab)).2.2.2.2.1
  by_cases k : s H none (some c) (some a) = some b
  · rw [← k]
    exact (six_starts h m n excess c a (Ne.symm ac)).2.2.2.2.2
  exact ⟨0,Nat.zero_le _,fun eq => ab (Option.some.inj eq),fun eq => ac (Option.some.inj eq),
    fun eq => bc (Option.some.inj eq),f,g,k⟩

-- Kernel reports
end
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ReturnStudy.three
#print axioms ReturnCompiler.loop_counter
#print axioms reversible_feed
#print axioms control
#print axioms stabilizer
#print axioms spelled
#print axioms exact_port
#print axioms names
#print axioms finite_port
#print axioms forward
#print axioms backward
#print axioms zero_reflect
#print axioms conjugate
#print axioms reflect
#print axioms reverse_all
#print axioms realise
#print axioms path
#print axioms intrinsic
#print axioms gap_law
#print axioms growth
#print axioms forced
#print axioms live
#print axioms budget_step
#print axioms budget
#print axioms threshold
#print axioms fair_count
#print axioms cycle_three
#print axioms reset
#print axioms escape
#print axioms transition
#print axioms monitors
#print axioms detect
#print axioms reachable
#print axioms three_tests
#print axioms distinguish
#print axioms collision
#print axioms minimum
#print axioms attain
#print axioms mirrored
#print axioms blind
#print axioms prepare
#print axioms gate_reversible
#print axioms offset
#print axioms fires
#print axioms same_lengths
#print axioms obstruction
#print axioms least
#print axioms readout
#print axioms oriented
#print axioms scalar
#print axioms source_collision
#print axioms source_minimum
#print axioms source_attain
#print axioms serial
#print axioms exact_order
#print axioms arbitrary_index
#print axioms midpoint_unit
#print axioms six_starts
#print axioms unprepared
end ReturnFeedback
