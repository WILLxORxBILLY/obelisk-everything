import Obelisk.Recovery
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Fintype.Sigma
import Mathlib.GroupTheory.OrderOfElement

namespace Participation

def Recovers {X Y Z : Type} (r : X → Y) (t : X → Z) :=
  ∃ d : {y // ∃ x, r x = y} → Z, ∀ x, d ⟨r x, x, rfl⟩ = t x

-- The observer must recover the old profile from the new one alone.
-- Transitions are possibilities, not probabilities or additional registers.
abbrev Edge {X Y : Type} (T : X → Y → Prop) := {e : X × Y // T e.1 e.2}
def old {X Y : Type} {T : X → Y → Prop} (e : Edge T) := e.val.1
def now {X Y : Type} {T : X → Y → Prop} (e : Edge T) := e.val.2
def keeps {X Y : Type} (T : X → Y → Prop) := Recovers (now (T := T)) old

theorem criterion {X Y : Type} (T : X → Y → Prop) :
    keeps T ↔ ∀ x z y, T x y → T z y → x = z := by
  rw [keeps,Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h x z y hx hz => h ⟨(x,y),hx⟩ ⟨(z,y),hz⟩ rfl
  · rintro h ⟨⟨x,y⟩,hx⟩ ⟨⟨z,w⟩,hz⟩ e
    change y = w at e
    subst w
    exact h x z y hx hz

theorem closed {X : Type} [Finite X] (T : X → X → Prop) (live : ∀ x, ∃ y, T x y) :
    keeps T ↔ ∃ p : Equiv.Perm X, ∀ x y, T x y ↔ p x = y := by
  rw [criterion]
  constructor
  · intro unique
    choose f step using live
    have inj : Function.Injective f := by
      intro x z h
      exact unique x z (f z) (h ▸ step x) (step z)
    have bij := Finite.injective_iff_bijective.mp inj
    refine ⟨Equiv.ofBijective f bij, ?_⟩
    intro x y
    change T x y ↔ f x = y
    constructor
    · intro h
      obtain ⟨z,rfl⟩ := bij.2 y
      rw [unique x z _ h (step z)]
    · rintro rfl
      exact step x
  · rintro ⟨p,h⟩ x z y hx hz
    exact p.injective (((h x y).mp hx).trans ((h z y).mp hz).symm)

-- With a symmetric relation the one-step obstruction is exactly a fork.
theorem symmetric {X : Type} (D : X → X → Prop) (sym : ∀ x y, D x y → D y x) :
    keeps D ↔ ∀ x y z, D x y → D x z → y = z := by
  rw [criterion]
  exact ⟨fun h x y z u v => h y z x (sym x y u) (sym x z v),
    fun h x y z u v => h z x y (sym x z u) (sym y z v)⟩

-- Each fibre K x lists distinct consequences required at x. The bound
-- counts admissible pairs only. No independent product is postulated.
section
variable {X : Type} [Fintype X] (K : X → Type) [∀ x, Fintype (K x)]

theorem jointBound {R : Type} [Fintype R] (f : Sigma K → R)
    (h : Recovers f id) : (∑ x, Fintype.card (K x)) ≤ Fintype.card R := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres] at h
  exact Fintype.card_sigma.symm.trans_le
    (Fintype.card_le_of_injective f (fun _ _ e => h _ _ e))

theorem jointAttained : Recovers (id : Sigma K → Sigma K) id ∧
    Fintype.card (Sigma K) = ∑ x, Fintype.card (K x) := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun _ _ e => e, Fintype.card_sigma⟩

theorem excess (live : ∀ x, Nonempty (K x)) :
    (∑ x, Fintype.card (K x)) = Fintype.card X + ∑ x, (Fintype.card (K x) - 1) := by
  calc
    _ = ∑ x, (1 + (Fintype.card (K x) - 1)) := by
      apply Finset.sum_congr rfl
      intro x _
      have p : 0 < Fintype.card (K x) := Fintype.card_pos_iff.mpr (live x)
      omega
    _ = _ := by rw [Finset.sum_add_distrib]; simp

omit [Fintype X] in theorem repairIff (k : ℕ) :
    (∃ f : Sigma K → Fin k, Recovers (fun z => (z.1, f z)) id) ↔
    ∀ x, Fintype.card (K x) ≤ k := by
  constructor
  · rintro ⟨f,h⟩ x
    rw [Recovers,Obelisk.recovery_iff_constant_on_fibres] at h
    have inj : Function.Injective (fun y : K x => f ⟨x,y⟩) := by
      intro y z e
      have eq : (⟨x,y⟩ : Sigma K) = ⟨x,z⟩ := h _ _ (Prod.ext rfl e)
      exact (Sigma.mk.inj eq).2 |> eq_of_heq
    simpa using Fintype.card_le_of_injective _ inj
  · intro h
    let f (x : X) (v : K x) := Fin.castLE (h x) (Fintype.equivFin _ v)
    refine ⟨fun z => f z.1 z.2,?_⟩
    rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
    rintro ⟨x,v⟩ ⟨y,w⟩ e
    have e1 : x = y := congrArg Prod.fst e
    subst y
    have e2 : f x v = f x w := congrArg Prod.snd e
    have ev := congrArg (fun i : Fin k => i.val) e2
    have eq : v = w := (Fintype.equivFin (K x)).injective (Fin.ext ev)
    rw [eq]
end
end Participation

namespace Participation.Window
-- Two overlapping encounters (x,y), (y,z). The names carry no ordering.
inductive Name where
  | a | b | c
  deriving DecidableEq
open Name
instance : Fintype Name := ⟨{a,b,c},by intro x; cases x <;> simp⟩
def third : Name → Name → Name
  | a,b | b,a => c
  | b,c | c,b => a
  | c,a | a,c => b
  | u,_ => u

theorem thirdSpec (x y z : Name) (ne : x ≠ y) :
    third x y = z ↔ z ≠ x ∧ z ≠ y := by
  revert ne
  cases x <;> cases y <;> cases z <;> decide

theorem neutral (p : Equiv.Perm Name) (x y : Name) (h : x ≠ y) :
    third (p x) (p y) = p (third x y) := by
  obtain ⟨hx,hy⟩ := (thirdSpec x y _ h).mp rfl
  exact (thirdSpec _ _ _ (p.injective.ne h)).mpr ⟨p.injective.ne hx,p.injective.ne hy⟩

abbrev Raw := Name × Name × Name
def live (w : Raw) : Prop := w.1 ≠ w.2.1 ∧ w.2.1 ≠ w.2.2
instance (w : Raw) : Decidable (live w) := by unfold live; infer_instance
abbrev State := {w : Raw // live w}
def advance (w : Raw) : Raw :=
  (w.2.1,w.2.2,if w.1 = w.2.2 then third w.2.1 w.2.2 else w.2.1)
def rename (p : Equiv.Perm Name) (w : Raw) : Raw := (p w.1,p w.2.1,p w.2.2)
theorem equivariant (p : Equiv.Perm Name) (w : Raw) (h : live w) :
    advance (rename p w) = rename p (advance w) := by
  by_cases e : w.1 = w.2.2
  · simp [advance,rename,e,neutral p _ _ h.2]
  · simp [advance,rename,e,p.injective.ne e]

theorem stays (w : Raw) (h : live w) : live (advance w) := by
  revert h
  rcases w with ⟨_|_|_,_|_|_,_|_|_⟩ <;> decide
def step (s : State) : State := ⟨advance s.val,stays _ s.property⟩
def report (s : State) : Prop := s.val.1 ≠ s.val.2.2
theorem size : Fintype.card State = 12 := by decide
theorem four (s : State) : step (step (step (step s))) = s ∧
    step (step s) ≠ s ∧ (report (step s) ↔ ¬ report s) ∧
    (step s).val.1 ≠ s.val.1 ∧ (step s).val.2.1 ≠ s.val.2.1 ∧
    (step s).val.2.2 ≠ s.val.2.2 := by
  rcases s with ⟨⟨x,y,z⟩,h⟩
  unfold report
  cases x <;> cases y <;> cases z <;> decide +revert

theorem preserved : Recovers step id := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  intro s t h
  change s = t
  exact (four s).1.symm.trans ((congrArg (fun w => step (step (step w))) h).trans (four t).1)

theorem onlyChoice (w : Raw) (h : live w) (u : Name) (move : w.2.2 ≠ u)
    (flip : (w.2.1 ≠ u) ↔ ¬(w.1 ≠ w.2.2)) : (advance w).2.2 = u := by
  by_cases e : w.1 = w.2.2
  · simp only [advance, ite_eq_left e]
    exact (thirdSpec _ _ _ h.2).mpr ⟨Ne.symm (flip.mpr (not_not.mpr e)),Ne.symm move⟩
  · simp only [advance,ite_eq_right e]
    exact of_not_not (fun ne => (flip.mp ne) e)
end Participation.Window

namespace Participation.Window
-- When both extensions are admitted, the answer is an internal comparison.
def chooseNext (s : State) (q : Bool) : Raw :=
  let y := s.val.2.1
  let z := s.val.2.2
  (y,z,if q then third y z else y)

theorem extensions (s : State) (q : Bool) :
    live (chooseNext s q) ∧
    ((chooseNext s q).1 ≠ (chooseNext s q).2.2 ↔ q = true) := by
  have h := s.property.2
  obtain ⟨h1,h2⟩ := (thirdSpec _ _ _ h).mp rfl
  cases q <;> simp [chooseNext,live,h,Ne.symm h,Ne.symm h1,Ne.symm h2]

def extend (s : State) (q : Bool) : State := ⟨chooseNext s q,(extensions s q).1⟩

theorem branchTest (s : State) (q : Bool) : report (extend s q) ↔ q = true :=
  (extensions s q).2

-- If only the newest comparison matters, no earlier branch trace is required.
theorem latest (s : State) : Recovers (extend s) id := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  intro q r e
  have h := (branchTest s q).symm.trans ((iff_of_eq (congrArg report e)).trans (branchTest s r))
  cases q <;> cases r <;> simp_all
end Participation.Window

namespace Participation
abbrev Choices (C : Type) (n : ℕ) := Fin n → C
def prior {C : Type} {n : ℕ} (w : Choices C (n+1)) : Choices C n :=
  fun i => w i.castSucc
def latest {C : Type} {n : ℕ} (w : Choices C (n+1)) : C := w (Fin.last n)

-- No global history decoder is assumed. At each step recover just the
-- preceding complete record and the latest answer. All words are admitted.
structure Continuing (C : Type) (S : ℕ → Type) where
  read : ∀ n, Choices C n → S n
  keep : ∀ n, Recovers (read (n+1)) (fun w => read n (prior w))
  answer : ∀ n, Recovers (read (n+1)) latest

namespace Continuing
variable {C : Type} {S : ℕ → Type} (a : Continuing C S)
theorem trace (n : ℕ) : Recovers (a.read n) id := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  induction n with
  | zero =>
    intro x y _
    exact Subsingleton.elim x y
  | succ n ih =>
    intro x y e
    have prev := (Obelisk.recovery_iff_constant_on_fibres _ _).mp (a.keep n) x y e
    have last := (Obelisk.recovery_iff_constant_on_fibres _ _).mp (a.answer n) x y e
    have hp : prior x = prior y := ih _ _ prev
    change x = y
    funext i
    refine Fin.lastCases ?_ (fun j => ?_) i
    · exact last
    · exact congrFun hp j

include a in theorem bound [Fintype C] (n : ℕ) [Fintype (S n)] :
    Fintype.card C ^ n ≤ Fintype.card (S n) := by
  have h := (Obelisk.recovery_iff_constant_on_fibres _ _).mp (a.trace n)
  have inj : Function.Injective (a.read n) := fun x y e => h x y e
  simpa [Choices] using Fintype.card_le_of_injective _ inj

def exactCode (C : Type) : Continuing C (Choices C) where
  read _ := id
  keep _ := by
    rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
    exact fun _ _ e => congrArg prior e
  answer _ := by
    rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
    exact fun _ _ e => congrArg latest e

theorem exactSize [Fintype C] (n : ℕ) :
    Fintype.card (Choices C n) = Fintype.card C ^ n := by simp [Choices]

theorem impossible (X : Type) [Fintype X] :
    ¬ Nonempty (Continuing Bool (fun _ => X)) := by
  rintro ⟨b⟩
  have e : 2 ^ Fintype.card X ≤ Fintype.card X := by
    simpa using b.bound (Fintype.card X)
  exact (Nat.not_lt_of_ge e) Nat.lt_two_pow_self

-- For a closed deterministic implementation count the possible initial
-- profiles needed to realize every externally described alternative.
theorem initial [Fintype C] (n : ℕ) {X : Type} [Fintype X]
    (run : X → S n) (realize : Choices C n → X)
    (h : ∀ w, run (realize w) = a.read n w) :
    Fintype.card C ^ n ≤ Fintype.card X := by
  have sep := (Obelisk.recovery_iff_constant_on_fibres _ _).mp (a.trace n)
  have inj : Function.Injective realize := by
    intro x y e
    exact sep x y (by rw [← h,← h,e])
  simpa [Choices] using Fintype.card_le_of_injective _ inj
end Continuing
end Participation

namespace Participation.Window

def localBit (s : State) : Bool := decide (s.val.1 ≠ s.val.2.2)

-- A new window and the old relational bit reconstruct both the preceding
-- window and the outcome of the new encounter.
def back (z : State) (q : Bool) : State :=
  let y := z.val.1
  let u := z.val.2.1
  ⟨(if q then third y u else u,y,u),by
    have h : y ≠ u := z.property.1
    obtain ⟨hx,_⟩ := (thirdSpec _ _ _ h).mp rfl
    cases q <;> simp [live,h,Ne.symm h,hx]⟩

theorem bitAfter (s : State) (b : Bool) : localBit (extend s b) = b := by
  have e := branchTest s b
  unfold localBit
  unfold report at e
  cases b <;> simp_all

theorem join (s : State) (b : Bool) : back (extend s b) (localBit s) = s := by
  apply Subtype.ext
  change (if localBit s then third s.val.2.1 s.val.2.2 else s.val.2.2,
    s.val.2.1,s.val.2.2) = s.val
  by_cases e : s.val.1 ≠ s.val.2.2
  · have h := (thirdSpec _ _ _ s.property.2).mpr
      (show s.val.1 ≠ s.val.2.1 ∧ s.val.1 ≠ s.val.2.2 from ⟨s.property.1,e⟩)
    simp [localBit,e,h]
  · have eq := of_not_not e
    simp only [localBit,eq,ne_eq,not_true_eq_false,decide_false,Bool.false_eq_true,ite_false]
    exact Prod.ext eq.symm rfl

theorem split (z : State) (q : Bool) :
    extend (back z q) (localBit z) = z ∧ localBit (back z q) = q := by
  constructor
  · apply Subtype.ext
    have h := z.property.1
    change (z.val.1,z.val.2.1,if localBit z then third z.val.1 z.val.2.1 else z.val.1) = z.val
    by_cases e : z.val.1 ≠ z.val.2.2
    · have t := (thirdSpec _ _ _ h).mpr ⟨Ne.symm e,Ne.symm z.property.2⟩
      simp [localBit,e,t]
    · have eq := of_not_not e
      simp [localBit,eq]
      exact Prod.ext eq.symm rfl
  · have h := z.property.1
    have t := (thirdSpec _ _ _ h).mp rfl
    cases q <;> simp [localBit,back,t.2]

def endpoint (e : State × Bool) := extend e.1 e.2

theorem collision (z : State) : ¬ Recovers endpoint (fun e => e.1) := by
  intro h
  have e := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h
    (back z false,localBit z) (back z true,localBit z)
    ((split z false).1.trans (split z true).1.symm)
  have eq : localBit (back z false) = localBit (back z true) := congrArg localBit e
  rw [(split z false).2,(split z true).2] at eq
  contradiction

theorem oneBit : Recovers (fun e => (endpoint e, localBit e.1)) id := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  rintro ⟨s,b⟩ ⟨t,c⟩ e
  have u : extend s b = extend t c := congrArg Prod.fst e
  have v : localBit s = localBit t := congrArg Prod.snd e
  have r := join s b
  rw [u,v,join] at r
  have k := bitAfter s b
  rw [u,bitAfter] at k
  exact Prod.ext r.symm k.symm

theorem stepMinimum {R : Type} [Fintype R] (f : State × Bool → R)
    (ok : Recovers f id) : 24 ≤ Fintype.card R := by
  have h := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok
  have inj : Function.Injective f := fun x y e => h x y e
  simpa only [Fintype.card_prod,size,Fintype.card_bool] using Fintype.card_le_of_injective _ inj
end Participation.Window

namespace Participation.Window
open Equiv
-- A one-step bijection: incoming window and new answer correspond exactly
-- to outgoing window and displaced comparison.
def transfer : (State × Bool) ≃ (State × Bool) where
  toFun e := (endpoint e,localBit e.1)
  invFun z := (back z.1 z.2,localBit z.1)
  left_inv _ := Prod.ext (join _ _) (bitAfter _ _)
  right_inv _ := Prod.ext (split _ _).1 (split _ _).2

abbrev Path (n : ℕ) := State × Choices Bool n

def unpack (n : ℕ) : Path (n+1) ≃ (State × Bool) × Choices Bool n :=
  (prodCongr (Equiv.refl State) (Fin.consEquiv (fun _ : Fin (n+1) => Bool)).symm).trans
    (prodAssoc _ _ _).symm

def carryAcross (n : ℕ) : ((State × Bool) × Choices Bool n) ≃ (Path n × Bool) :=
  ⟨fun z => ((z.1.1,z.2),z.1.2),fun z => ((z.1.1,z.2),z.1.2),
    fun _ => rfl,fun _ => rfl⟩

def archive : (n : ℕ) → Path n ≃ Path n
  | 0 => Equiv.refl _
  | n+1 => (unpack n).trans ((prodCongr transfer (Equiv.refl _)).trans
      ((carryAcross n).trans ((prodCongr (archive n) (Equiv.refl _)).trans
      ((carryAcross n).symm.trans (unpack n).symm))))

def finish : (n : ℕ) → Path n → State
  | 0, e => e.1
  | n+1, e => finish n (extend e.1 (e.2 0),fun i => e.2 i.succ)

theorem finalWindow (n : ℕ) (e : Path n) : (archive n e).1 = finish n e := by
  induction n with
  | zero => rfl
  | succ n ih => exact ih (extend e.1 (e.2 0),fun i => e.2 i.succ)

theorem pathRepair (n : ℕ) {R : Type} [Fintype R] (f : Path n → R)
    (h : Recovers (fun e => (finish n e,f e)) id) (z : State) :
    2 ^ n ≤ Fintype.card R := by
  have k := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h
  let make := fun w : Choices Bool n => (archive n).symm (z,w)
  have endAt (w : Choices Bool n) : finish n (make w) = z := by
    rw [← finalWindow]
    simp [make]
  have inj : Function.Injective (fun w => f (make w)) := by
    intro x y e
    have eq : make x = make y := k _ _ (Prod.ext ((endAt x).trans (endAt y).symm) e)
    exact congrArg Prod.snd ((archive n).symm.injective eq)
  simpa [Choices] using Fintype.card_le_of_injective _ inj

theorem pathAttained (n : ℕ) :
    Recovers (fun e => (finish n e, (archive n e).2)) id ∧
    Fintype.card (Choices Bool n) = 2^n := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro x y h
    rw [← finalWindow,← finalWindow n y] at h
    exact (archive n).injective h
  · simp [Choices]

theorem total (n : ℕ) {R : Type} [Fintype R] (f : Path n → R) (h : Recovers f id) :
    12 * 2^n ≤ Fintype.card R := by
  have k := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h
  have inj : Function.Injective f := fun x y e => k x y e
  simpa [Path,Choices,size] using Fintype.card_le_of_injective _ inj
end Participation.Window

namespace Participation.Window
-- With the alternating continuation and just the internal comparison,
-- two profiles suffice even when the named configurations differ.
def stream (w : State) (n : ℕ) := report (step^[n] w)

theorem twoProfiles : Recovers localBit stream ∧ Recovers stream localBit := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres,
    Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro x y eq
    funext n
    unfold stream
    induction n with
    | zero =>
      have e : report x ↔ report y := by
        unfold report
        exact decide_eq_decide.mp eq
      exact propext e
    | succ n ih =>
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply',
        propext (four _).2.2.1, propext (four (step^[n] y)).2.2.1,ih]
  · intro x y eq
    exact decide_eq_decide.mpr (iff_of_eq (congrFun eq 0))

def exampleState : State := ⟨(.a,.b,.a), by decide⟩

theorem minStream {R : Type} [Fintype R] (r : State → R) (h : Recovers r stream) :
    2 ≤ Fintype.card R := by
  let f := fun b => r (extend exampleState b)
  have sep := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h
  have dec := (Obelisk.recovery_iff_constant_on_fibres _ _).mp twoProfiles.2
  have inj : Function.Injective f := by
    intro x y eq
    have e := dec _ _ (sep (extend exampleState x) (extend exampleState y) eq)
    rwa [bitAfter,bitAfter] at e
  simpa using Fintype.card_le_of_injective _ inj
end Participation.Window
#print axioms Participation.criterion
#print axioms Participation.closed
#print axioms Participation.symmetric
#print axioms Participation.jointBound
#print axioms Participation.jointAttained
#print axioms Participation.excess
#print axioms Participation.repairIff
#print axioms Participation.Window.thirdSpec
#print axioms Participation.Window.neutral
#print axioms Participation.Window.equivariant
#print axioms Participation.Window.stays
#print axioms Participation.Window.size
#print axioms Participation.Window.four
#print axioms Participation.Window.preserved
#print axioms Participation.Window.onlyChoice
#print axioms Participation.Window.extensions
#print axioms Participation.Window.branchTest
#print axioms Participation.Window.latest
#print axioms Participation.Continuing.trace
#print axioms Participation.Continuing.bound
#print axioms Participation.Continuing.exactSize
#print axioms Participation.Continuing.impossible
#print axioms Participation.Continuing.initial
#print axioms Participation.Window.bitAfter
#print axioms Participation.Window.join
#print axioms Participation.Window.split
#print axioms Participation.Window.collision
#print axioms Participation.Window.oneBit
#print axioms Participation.Window.stepMinimum
#print axioms Participation.Window.finalWindow
#print axioms Participation.Window.pathRepair
#print axioms Participation.Window.pathAttained
#print axioms Participation.Window.total
#print axioms Participation.Window.twoProfiles
#print axioms Participation.Window.minStream
