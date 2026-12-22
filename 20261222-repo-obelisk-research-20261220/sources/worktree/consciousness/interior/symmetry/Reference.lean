import Obelisk
import Trial
set_option autoImplicit false
noncomputable section
namespace Reference
open Interior Interior.Mutual Interior.Revision
variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (alt : ∀ v, B v v = 0)

-- z = 2, a = 5. Both real and trial paths must allow their two encounters.
def legal (a b z : V) :=
  B b a = 1 ∧ B z (turn B a b) = 1 ∧ B z a = 1 ∧ B (turn B a z) b = 1

include alt in
theorem forced (a b z : V) :
    legal B a b z ↔ B b a = 1 ∧ B z a = 1 ∧ B z b = 0 := by
  constructor
  · rintro ⟨ba,h,za,_⟩
    rw [turn,ba,one_smul,map_add,za] at h
    exact ⟨ba,za,add_right_cancel (h.trans (zero_add (1:F)).symm)⟩
  · rintro ⟨ba,za,zb⟩
    refine ⟨ba,?_,za,?_⟩
    · rw [turn,ba,one_smul,map_add,zb,za,zero_add]
    · rw [response,za,sym B alt a b,ba,zb,zero_add,one_mul]

def carrier (a z : V) (h : Bool) := if h then turn B a z else z
def transfer (a b z : V) (h : Bool) := turn B (carrier B a z h) b
def digit (h : Bool) : F := if h then 1 else 0

include alt in
theorem transfer_exact (a b z : V) (ok : legal B a b z) (h : Bool) :
    transfer B a b z h = (if h then Trial.actual B a b z else b) ∧
    B z (transfer B a b z h) = digit h ∧ B a (transfer B a b z h) = 1 + digit h := by
  obtain ⟨ba,za,zb⟩ := (forced B alt a b z).mp ok
  have ab := (sym B alt a b).trans ba
  cases h
  · have e : transfer B a b z false = b := by
      change turn B z b = b
      rw [turn,sym B alt,zb,zero_smul,add_zero]
    rw [e,zb,ab]; simp [digit]
  · have e : transfer B a b z true = z+a+b := by
      change turn B (turn B a z) b = _
      change b + B b (turn B a z) • turn B a z = _
      rw [sym B alt,ok.2.2.2,one_smul,turn,za,one_smul,add_comm]
    rw [e,(Trial.realizes B alt a b z za ba zb).2]
    simp only [digit,ite_true,map_add,alt,za,zb,sym B alt a z,ab,zero_add,add_zero]
    exact ⟨trivial,trivial,trivial⟩

-- One action on z per turn. The transfer changes only the two recipients.
-- For the explicit schedule these recipients contain the actual candidate vectors.
include alt in
theorem both_futures (a b c z t : V) (hb : legal B a b z) (hc : legal B a c z)
    (bc : B b c = 0) :
    let u := Trial.actual B a b z
    let v := Trial.actual B a c z
    let f := Trial.move B u v t
    (B f (transfer B a b z true),B f (transfer B a c z true)) = (B t u,B t v) := by
  obtain ⟨ba,za,zb⟩ := (forced B alt a b z).mp hb
  obtain ⟨ca,_,zc⟩ := (forced B alt a c z).mp hc
  have uv := Trial.orthogonal B alt a b c z za ba ca zb zc bc
  have k := Trial.preserved B alt _ _ t uv
  rw [(transfer_exact B alt a b z hb true).1,(transfer_exact B alt a c z hc true).1]
  exact Prod.ext k.1 k.2

-- Contacts of 1 with 2,3,4,5,6 after the first nine groups, using the
-- original charges as probes. j=true means the first candidate was 4.
open Trial.Periodic
def nine (j h : Bool) (r : Row) : Row :=
  let d := both ∘ hitZA
  let v := both ∘ hitV (!j)
  if h then d (v (v (d (Trial.Periodic.round j both r)))) else ((both ∘ hitZ)^[9]) r

-- The ordinary last row update in the absence of any transfer.
theorem before (j h : Bool) (r : Row) :
    both (hitZ (nine j h r)) = if h then rounds j both r else steadyRow r := by
  cases h <;> rfl

-- The actual last three contacts, against 2 and the possibly changed 3 and 4.
-- Store only 12,13,14,16. Both changed charges still see 6. Each sees 2 iff h.
abbrev Quad := Bool × Bool × Bool × Bool
def last (h : Bool) (r : Row) : Quad :=
  let (w,x,y,l,s) := r
  let k := h && (w ^^ l)
  let u := (x ^^ k) ^^ (w && h)
  let v := (y ^^ k) ^^ (w && h)
  ((w ^^ (u && h)) ^^ (v && h),u,v,((s ^^ w) ^^ u) ^^ v)

def split (q : Quad) := q.2.1 ^^ q.2.2.1
def live (q : Quad) := q.2.2.2
theorem unchanged : ∀ (h : Bool) (r : Row),
    live (last h r) = contact (both (hitZ r)) ∧
    split (last h r) = distinguishes (both (hitZ r)) := by decide +kernel

set_option maxHeartbeats 3000000 in
theorem direction : ∀ (j h : Bool) (r : Row),
    distinguishes (if h then rounds j both r else steadyRow r) = distinguishes r := by
  decide +kernel

theorem record (j h : Bool) (r : Row) :
    live (last h (nine j h r)) = (contact r ^^ (h && distinguishes r)) ∧
    split (last h (nine j h r)) = distinguishes r := by
  have k := unchanged h (nine j h r)
  rw [before] at k
  refine ⟨k.1.trans ?_, k.2.trans (direction j h r)⟩
  cases h
  · simpa using congrArg contact (repeated j r).2.1
  · exact (repeated j r).2.2

-- Three links after 1→2, 3→1, 4→1, 6→1 in that order.
-- u=12, x=13, y=14, t=16, h=23=24, and 26=36=46=1.
def report (h : Bool) (q : Quad) : Bool × Bool × Bool :=
  let (u,x,y,t) := q
  let zb := h ^^ (u && x)
  let zc := h ^^ (u && y)
  let zs := true ^^ (u && t)
  let us := (t ^^ x) ^^ y
  let uz := (u ^^ (x && zb)) ^^ (y && zc)
  (uz ^^ (us && zs),us,!h)

theorem physical : ∀ (h : Bool) (q : Quad), split q = true →
    report h q = (!(live q ^^ h), !live q, !h) := by decide +kernel

theorem simultaneous (j h : Bool) (r : Row) (d : distinguishes r = true) :
    report h (last h (nine j h r)) = (!contact r, !(contact r ^^ h), !h) := by
  obtain ⟨e,k⟩ := record j h r
  rw [physical h _ (k.trans d),e,d,Bool.and_true]
  cases contact r <;> cases h <;> rfl

-- Old collision, reusing the exact two histories against the guarded recovery theorem.
open Trial.Origin
theorem lower (j : Bool) {M : Type} (tag : Input → M)
    (h : Recovers (fun x => (finalRow j x,tag x)) which) :
    tag first ≠ tag (second j) := by
  intro eq
  have same : finalRow j first = finalRow j (second j) :=
    (repeated j (rounds j both first.1.val)).2.1.symm
  exact (Ne.symm Bool.false_ne_true)
    ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h first (second j) (Prod.ext same eq))

-- Using only 16 and the new 23. Include both starting orientations.

def link (a b z : V) (run : Bool) :=
  decide (B z (transfer B a b z run) = 1)
include alt in
theorem observed (a b z : V) (ok : legal B a b z) (run : Bool) :
    link B a b z run = run := by
  unfold link
  rw [(transfer_exact B alt _ _ _ ok run).2.1]
  cases run <;> decide +kernel

def shortRead (a b z : V) (j : Bool) (x : Input) :=
  (live (last x.2 (nine j x.2 x.1.val)),link B a b z x.2)
def target (x : Input) := (initial x,which x)
def decode (p : Bool × Bool) := (p.1 ^^ p.2,p.2)

include alt in
theorem minimum (a b z : V) (ok : legal B a b z) (j : Bool) :
    Recovers (shortRead B a b z j) target ∧
    ∀ x, decode (shortRead B a b z j x) = target x := by
  have k : ∀ x, decode (shortRead B a b z j x) = target x := by
    rintro ⟨⟨r,d⟩,h⟩
    change (live (last h (nine j h r)) ^^ link B a b z h,link B a b z h) = (contact r,h)
    rw [observed B alt _ _ _ ok,(record j h r).1,d,Bool.and_true]
    cases contact r <;> cases h <;> rfl
  refine ⟨?_,k⟩
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y e
  exact (k x).symm.trans ((congrArg decode e).trans (k y))

-- Allow any common future test on the two recovered bits, including the
-- complete continuation profile for the two independent mandatory readings.
open ObeliskSearch
def facts (x : Input) : Bool → Prop := fun i =>
  (if i then which x else initial x) = true
def allTests (x : Input) := fun u => Success pairs (Join (select (facts x)) u)
theorem future_eq (x y : Input) : allTests x = allTests y ↔ target x = target y := by
  have irr : Irredundant (pairs (I := Bool)) := by
    intro i j ne
    exact ⟨(j,true),rfl,fun h => ne (Eq.symm h)⟩
  have test : ∀ (f : Bool → Prop) i, Hit (pairs i) (select f) ↔ f i := by
    intro f i
    constructor
    · rintro ⟨⟨j,_⟩,(rfl : j = i),h,_⟩
      exact h
    · intro h
      exact ⟨(i,true),rfl,h,rfl⟩
  unfold allTests
  rw [funext_iff]
  simp only [eq_iff_iff]
  change SameFuture _ _ _ ↔ _
  rw [memory_iff irr]
  simp only [test]
  constructor
  · intro h
    have e : ∀ a b : Bool, (a=true ↔ b=true) → a=b := by decide
    exact Prod.ext (e _ _ (h false)) (e _ _ (h true))
  · intro h
    have l : initial x = initial y := congrArg Prod.fst h
    have r : which x = which y := congrArg (fun p : Bool × Bool => p.2) h
    intro i
    simp only [facts,l,r]

include alt in
theorem future_min (a b z : V) (ok : legal B a b z) (j : Bool) :
    Recovers (shortRead B a b z j) allTests ∧
    ¬ Recovers (finalRow j) allTests := by
  constructor
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro x y eq
    exact (future_eq x y).mpr ((Obelisk.recovery_iff_constant_on_fibres _ _).mp
      (minimum B alt a b z ok j).1 x y eq)
  · intro h
    have same : finalRow j first = finalRow j (second j) :=
      (repeated j (rounds j both first.1.val)).2.1.symm
    have out := (future_eq _ _).mp
      ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h first (second j) same)
    exact (Ne.symm Bool.false_ne_true) (congrArg Prod.snd out)

-- Where both histories are onto the same admissible domain, no endpoint-only
-- method learns the branch. A binary supplement attains the exact bound.
theorem saturated {X : Type} [Nonempty X] (f : Bool → X → X)
    (onto : ∀ h y, ∃ x, f h x = y) :
    (¬ Recovers (fun p : Bool × X => f p.1 p.2) Prod.fst) ∧
    Recovers (fun p : Bool × X => (f p.1 p.2,p.1)) Prod.fst := by
  constructor
  · intro dec
    obtain ⟨y⟩ := ‹Nonempty X›
    obtain ⟨x,e⟩ := onto false y
    obtain ⟨z,k⟩ := onto true y
    exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres _ _).mp dec
      (false,x) (true,z) (e.trans k.symm))
  · exact (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
      (fun _ _ eq => congrArg Prod.snd eq)

-- Both candidates get the same block. No instruction singles out the last trial.
def step (b c i : V) := turn B c (turn B b i)
def three (b c i : V) := step B b c (step B b c (step B b c i))

include alt in
theorem linked (b c i : V) (bc : B b c = 1) :
    three B b c i = i := by
  have e : turn B c b = turn B b c := by
    rw [turn,turn,bc,sym B alt c b,bc,one_smul,one_smul,add_comm]
  have braid : ∀ x : V, turn B b (turn B c (turn B b x)) = turn B c (turn B b (turn B c x)) := by
    intro x
    rw [← Trial.conjugate B alt,← Trial.conjugate B alt,e]
  unfold three step
  rw [braid i,Interior.Witness.twiceTurn B alt,Interior.Witness.twiceTurn B alt,Interior.Witness.twiceTurn B alt]

include alt in
theorem unlinked (b c i : V) (bc : B b c = 0) :
    three B b c i = step B b c i := by
  have k : ∀ x, step B b c (step B b c x) = x := Trial.involutive B alt b c bc
  exact k (step B b c i)

def repeated (a b c z i : V) (h : Bool) :=
  let u := transfer B a b z h
  let v := transfer B a c z h
  three B u v (three B u c i)

include alt in
theorem repeat_charge (a b c z i : V) (ba : legal B a b z) (ca : legal B a c z)
    (bc : B b c = 0) (h : Bool) :
    repeated B a b c z i h =
    if h then step B (Trial.actual B a b z) (Trial.actual B a c z) i else i := by
  obtain ⟨ab,za,zb⟩ := (forced B alt a b z).mp ba
  obtain ⟨ac,_,zc⟩ := (forced B alt a c z).mp ca
  have uv := Trial.orthogonal B alt a b c z za ab ac zb zc bc
  have uc : B (Trial.actual B a b z) c = 1 := by
    rw [(Trial.realizes B alt a b z za ab zb).2,map_add B,LinearMap.add_apply,
      map_add B,LinearMap.add_apply,zc,bc,sym B alt a c,ac,zero_add,add_zero]
  simp only [repeated,(transfer_exact B alt a b z ba h).1,(transfer_exact B alt a c z ca h).1]
  cases h
  · change three B b c (three B b c i) = i
    rw [unlinked B alt _ _ _ bc,unlinked B alt _ _ _ bc]
    exact Trial.involutive B alt b c bc i
  · change three B _ _ (three B _ _ i) = step B _ _ i
    simp only [ite_true]
    rw [linked B alt _ _ _ uc,unlinked B alt _ _ _ uv]

include alt in
theorem repeat_reference (a b c z i s : V) (ba : legal B a b z) (ca : legal B a c z)
    (bc : B b c = 0) (us : B (Trial.actual B a b z) s = 1)
    (vs : B (Trial.actual B a c z) s = 1) (h : Bool) :
    let w := repeated B a b c z i h
    B w s = B i s + digit h * (B i b + B i c) ∧
    B w (transfer B a b z h) + B w (transfer B a c z h) = B i b + B i c := by
  obtain ⟨ab,za,zb⟩ := (forced B alt a b z).mp ba
  obtain ⟨ac,_,zc⟩ := (forced B alt a c z).mp ca
  have uv := Trial.orthogonal B alt a b c z za ab ac zb zc bc
  have p := Trial.preserved B alt _ _ i uv
  have cancel : B i (Trial.actual B a b z) + B i (Trial.actual B a c z) = B i b + B i c := by
    rw [Trial.prediction B alt _ _ _ _ za ab zb,Trial.prediction B alt _ _ _ _ za ac zc]
    exact (by decide +kernel : ∀ x y z : F, x+y+(x+z)=y+z) _ _ _
  simp only [repeat_charge B alt _ _ _ _ _ ba ca bc h,
    (transfer_exact B alt _ _ _ ba h).1,(transfer_exact B alt _ _ _ ca h).1]
  cases h
  · simp [digit]
  · simp only [step,ite_true,digit,p.1,p.2,one_mul,cancel]
    rw [Trial.output B _ _ _ _ uv,us,vs,mul_one,mul_one,add_assoc,cancel]
    exact ⟨rfl,trivial⟩

-- Uniform count. During the first block monitor contacts are u,t,s.
-- During the second the two source contacts are complementary, so every
-- round flips s. All three initial bits remain free.
abbrev Triple := Bool × Bool × Bool
def firstCycle (x : Triple) : Triple :=
  (x.2.1,x.2.1 ^^ x.1,x.2.2 ^^ x.2.1)
def cycles (n : Nat) (x : Triple) :=
  ((firstCycle^[n]) x).2.2 ^^ decide (n % 2 = 1)

theorem cycleThree : ∀ x, (firstCycle^[3]) x = x := by decide +kernel

theorem residue (n : Nat) (x : Triple) : (firstCycle^[n]) x = (firstCycle^[n%3]) x := by
  have e : (firstCycle^[3]) = id := funext cycleThree
  conv => lhs; rw [← Nat.mod_add_div n 3]
  rw [Function.iterate_add_apply,Function.iterate_mul,e,Function.iterate_id,id_eq]

theorem uniform_iff (n : Nat) : (∀ x : Triple, cycles n x = !x.2.2) ↔ n%6 = 3 := by
  have k : ∀ x, cycles n x = cycles (n%6) x := by
    intro x
    unfold cycles
    rw [residue n x,residue (n%6) x,Nat.mod_mod_of_dvd _ (by decide : 3 ∣ 6),
      Nat.mod_mod_of_dvd _ (by decide : 2 ∣ 6)]
  simp only [k]
  have test : ∀ m : Fin 6, (∀ x : Triple, cycles m.val x = !x.2.2) ↔ m.val = 3 := by
    decide +kernel
  exact test ⟨n%6,Nat.mod_lt _ (by decide)⟩

-- One binary choice per use. All prior states with role false are admissible.
-- The graph census separately verifies the hypotheses on both role classes.
variable {X : Type} (f : Bool → X → X) (role value : X → Bool)
variable (onto : ∀ h, Function.Surjective (f h))
variable (phase : ∀ h x, role (f h x) = (role x ^^ h))
variable (change : ∀ h x, value (f h x) = (value x ^^ h))
def run : (n : Nat) → (Fin n → Bool) → X → X
  | 0, _, x => x
  | n+1, w, x => run n (fun j => w j.succ) (f (w 0) x)
def parity : (n : Nat) → (Fin n → Bool) → Bool
  | 0, _ => false
  | n+1, w => w 0 ^^ parity n (fun j => w j.succ)

include onto in
theorem reaches (n : Nat) (w : Fin n → Bool) : Function.Surjective (run f n w) := by
  induction n with
  | zero => exact fun y => ⟨y,rfl⟩
  | succ n ih =>
    intro y
    obtain ⟨v,e⟩ := ih (fun j => w j.succ) y
    obtain ⟨x,k⟩ := onto (w 0) v
    exact ⟨x,by rw [run,k,e]⟩

include phase in
theorem phase_run (n : Nat) (w : Fin n → Bool) (x : X) :
    role (run f n w x) = (role x ^^ parity n w) := by
  induction n generalizing x with
  | zero => simp [run,parity]
  | succ n ih => rw [run,parity,ih,phase,Bool.xor_assoc]

include phase change in
theorem anchored (n : Nat) (w : Fin n → Bool) (x : X) (start : role x = false) :
    (value (run f n w x) ^^ role (run f n w x)) = value x := by
  rw [phase_run f value change,phase_run f role phase,start]
  cases value x <;> cases parity n w <;> rfl

abbrev Episode (r : X → Bool) (n : Nat) :=
  (Fin n → Bool) × Bool × {x // r x = false}
def endpoint {n : Nat} (x : Episode role n) := f x.2.1 (run f n x.1 x.2.2.val)
def history {n : Nat} (x : Episode role n) := (x.1,x.2.1)
def unpack {n : Nat} (y : X) (p : Fin n → Bool) :=
  (p,role y ^^ parity n p)

include phase in
theorem history_decode {n : Nat} (x : Episode role n) :
    unpack role (endpoint f role x) x.1 = history role x := by
  rcases x with ⟨p,h,⟨x,k⟩⟩
  change (p,role (f h (run f n p x)) ^^ parity n p) = (p,h)
  rw [phase,phase_run f role phase,k]
  cases h <;> cases parity n p <;> rfl

include phase onto in
theorem entire_fibre {n : Nat} (y : X) (p : Fin n → Bool) :
    ∃ x : Episode role n, endpoint f role x = y ∧ x.1 = p := by
  let h := role y ^^ parity n p
  obtain ⟨u,e⟩ := onto h y
  obtain ⟨v,k⟩ := reaches f onto n p u
  have q : (role v ^^ parity n p ^^ h) = role y := by
    rw [← phase_run f role phase,k,← phase,e]
  have hv : role v = false := by
    unfold h at q
    cases hv : role v <;> cases hp : parity n p <;> cases hr : role y <;>
      simp only [hv,hp,hr] at q <;> first | rfl | contradiction
  refine ⟨(p,h,⟨v,hv⟩),?_,rfl⟩
  change f h (run f n p v) = y
  rw [k,e]

include phase onto in
theorem exponential [Nonempty X] (n : Nat) {M : Type} [Fintype M]
    (tag : Episode role n → M)
    (good : Recovers (fun x => (endpoint f role x,tag x)) (history role)) :
    2^n ≤ Fintype.card M := by
  obtain ⟨y⟩ := ‹Nonempty X›
  have all := fun p : Fin n → Bool => entire_fibre f role onto phase y p
  choose sectionOf hs hp using all
  have inj : Function.Injective (fun p => tag (sectionOf p)) := by
    intro p q e
    have k := (Obelisk.recovery_iff_constant_on_fibres _ _).mp good (sectionOf p) (sectionOf q)
      (Prod.ext ((hs p).trans (hs q).symm) e)
    have same : (sectionOf p).1 = (sectionOf q).1 := congrArg (fun v : (Fin n → Bool) × Bool => v.1) k
    exact (hp p).symm.trans (same.trans (hp q))
  simpa only [Fintype.card_fun,Fintype.card_fin,Fintype.card_bool] using
    Fintype.card_le_of_injective _ inj

include phase in
theorem optimal (n : Nat) :
    Recovers (fun x : Episode role n => (endpoint f role x,x.1)) (history role) ∧
      Fintype.card (Fin n → Bool) = 2^n := by
  constructor
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro x y e
    have k := congrArg (fun v : X × (Fin n → Bool) => unpack role v.1 v.2) e
    exact (history_decode f role phase x).symm.trans (k.trans (history_decode f role phase y))
  · simp only [Fintype.card_fun,Fintype.card_fin,Fintype.card_bool]
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms forced
#print axioms transfer_exact
#print axioms both_futures
#print axioms before
#print axioms unchanged
#print axioms direction
#print axioms record
#print axioms physical
#print axioms simultaneous
#print axioms lower
#print axioms observed
#print axioms minimum
#print axioms future_eq
#print axioms future_min
#print axioms saturated
#print axioms linked
#print axioms unlinked
#print axioms repeat_charge
#print axioms repeat_reference
#print axioms cycleThree
#print axioms residue
#print axioms uniform_iff
#print axioms reaches
#print axioms phase_run
#print axioms anchored
#print axioms history_decode
#print axioms entire_fibre
#print axioms exponential
#print axioms optimal
end Reference
