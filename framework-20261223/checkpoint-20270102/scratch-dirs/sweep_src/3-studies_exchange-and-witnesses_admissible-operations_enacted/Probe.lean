import Obelisk
import Blocking
namespace Enacted
open Generation Capacity
set_option maxRecDepth 10000
set_option maxHeartbeats 3000000
variable {C : Type} (B : C → C → Bool)

-- The two writes by p have separate targets. The final observation is an
-- ordinary contact, so the final charge can itself be written.
def downstream (a p x z : C) :=
  B (copy B p (copy B a x)) (copy B p z)
def baseline (p x z : C) := B (copy B p x) (copy B p z)

theorem causal (sym : ∀ v w, B v w = B w v) (alt : ∀ v, B v v = false)
    {a p x z : C} (ax : B a x = true) (px : B p x = true) (az : B a z = true) :
    baseline B p x z = false ∧
    downstream B a p x z = Obelisk.BinarySign.crossing (!(B a p)) (!(B p z)) := by
  unfold baseline downstream copy
  rw [Obelisk.BinarySign.crossing_eq_and, ite_eq_left px, ite_eq_left ax, sym p a]
  cases h : B a p <;> cases g : B p z <;> simp [h,g,alt,az]

theorem released (sym : ∀ v w, B v w = B w v) (alt : ∀ v, B v v = false)
    {a p x z : C} (ax : B a x = true) (px : B p x = true) (az : B a z = true)
    (quiet : B p z = false) :
    copy B (copy B p (copy B a x)) (copy B p z) ≠ copy B p z ↔
    copy B p (copy B a x) = copy B a x := by
  rw [copyMoves B alt]
  change downstream B a p x z = true ↔ _
  rw [(causal B sym alt ax px az).2,Obelisk.BinarySign.crossing_eq_and,quiet]
  have t : copy B p (copy B a x) = copy B a x ↔ ¬ (copy B p (copy B a x) ≠ copy B a x) :=
    ⟨fun h k => k h,fun h => Classical.byContradiction h⟩
  rw [t,copyMoves B alt,show copy B a x = a by simp [copy,ax],sym p a]
  cases B a p <;> decide

-- A fresh p may be overwritten. The actor and two helpers are unchanged.
def mid (a u p : C) := copy B u (copy B a p)
def last (a u v p : C) := copy B v (mid B a u p)
def signal (a u v p : C) := B v (mid B a u p)
theorem circuit {a u v p : C} (ua : B u a = false) (va : B v a = false)
    (vu : B v u = true) :
    signal B a u v p = (!(B a p) && (B u p || B v p)) := by
  unfold signal mid copy
  cases h : B a p <;> cases k : B u p <;> simp [k,ua,va,vu]

theorem output {a u v p : C} (ua : B u a = false) (va : B v a = false)
    (vu : B v u = true) (cover : B a p = false → B u p = true ∨ B v p = true) :
    signal B a u v p = !(B a p) ∧
    last B a u v p = (if B a p then a else v) := by
  have s := circuit B (p := p) ua va vu
  cases h : B a p with
  | true => simp [signal,last,mid,copy,h,ua,va]
  | false =>
    have e : signal B a u v p = true := by
      rcases cover h with g|g <;> simp [s,h,g]
    exact ⟨e,by unfold signal at e; unfold last; rw [copy,ite_eq_left e]; rfl⟩

abbrev P := Capacity.paired
abbrev R := Blocking.Rival
def acts (i : R) := signal P 1 4 8 i.val
theorem bank :
    (Generation.rivals.all fun p => P 1 p || P 4 p || P 8 p) = true := by decide +kernel
theorem enact (i : R) :
    acts i = Blocking.copyAnswer i ∧
    last P 1 4 8 i.val = (if Blocking.copyAnswer i then 8 else 1) := by
  have h := List.all_eq_true.mp bank _ i.property
  have cov : P 1 i.val = false → P 4 i.val = true ∨ P 8 i.val = true := by
    intro e
    simpa [e] using h
  have g := output P (a := 1) (u := 4) (v := 8) (by decide) (by decide) (by decide) cov
  rw [Blocking.complement,Blocking.test,acts,g.1,g.2]
  unfold P; cases paired 1 i.val <;> simp

theorem noSingle : ¬ ∃ z : Fin 16, acts = Blocking.test z.val := by
  have e : acts = Blocking.copyAnswer := funext (fun i => (enact i).1)
  rw [e,← Blocking.representation]
  exact Blocking.chargeFailure


-- A fixed sequence with no sensing or branching. A term denotes a state
-- obtained using any number of copies of the three input values.
inductive Term where
 | actor | rival | helper
 | write (l r : Term)

def eval (h p : Nat) : Term → Nat
 | .actor => 1
 | .rival => p
 | .helper => h
 | .write l r => copy P (eval h p l) (eval h p r)

abbrev Pair := Nat × Nat
def combine (u v : Pair) : Pair := (copy P u.1 v.1,copy P u.2 v.2)
def cert (h p q : Nat) (l : List Pair) : Bool :=
  l.contains (1,1) && l.contains (p,q) && l.contains (h,h) &&
  (l.all fun u => l.all fun v => l.contains (combine u v) &&
    (!(P u.1 v.1) || P u.2 v.2))
theorem transfer {h p q : Nat} {l : List Pair} (s : cert h p q l = true) (u v : Term) :
    P (eval h p u) (eval h p v) = true → P (eval h q u) (eval h q v) = true := by
  simp only [cert,Bool.and_eq_true,List.contains_iff_mem] at s
  have step (r t : Pair) (hr : r ∈ l) (ht : t ∈ l) :=
    Bool.and_eq_true_iff.mp (List.all_eq_true.mp (List.all_eq_true.mp s.2 r hr) t ht)
  have mem (w : Term) : (eval h p w,eval h q w) ∈ l := by
    induction w with
    | actor => exact s.1.1.1
    | rival => exact s.1.1.2
    | helper => exact s.1.2
    | write x y hx hy => exact List.contains_iff_mem.mp (step _ _ hx hy).1
  have cmp := (step _ _ (mem u) (mem v)).2
  change (!(P (eval h p u) (eval h p v)) || P (eval h q u) (eval h q v)) = true at cmp
  intro yes
  simpa [yes] using cmp
def sims : List (Nat × Nat × Nat × List Pair) := [
(0, 4, 2, [(0, 0), (1, 1), (1, 2), (4, 1), (4, 2)]),
(1, 4, 2, [(1, 1), (1, 2), (4, 1), (4, 2)]),
(2, 5, 3, [(1, 1), (1, 3), (2, 2), (5, 1), (5, 3)]),
(3, 5, 2, [(1, 1), (1, 2), (3, 3), (5, 1), (5, 2)]),
(4, 4, 2, [(1, 1), (1, 2), (4, 1), (4, 2), (4, 4)]),
(5, 4, 2, [(1, 1), (1, 2), (1, 5), (4, 1), (4, 2), (4, 5), (5, 1), (5, 2), (5, 5)]),
(6, 5, 3, [(1, 1), (1, 3), (5, 1), (5, 3), (6, 6)]),
(7, 5, 2, [(1, 1), (1, 2), (5, 1), (5, 2), (7, 7)]),
(8, 8, 2, [(1, 1), (1, 2), (8, 1), (8, 2), (8, 8)]),
(9, 8, 2, [(1, 1), (1, 2), (1, 9), (8, 1), (8, 2), (8, 9), (9, 1), (9, 2), (9, 9)]),
(10, 4, 3, [(1, 1), (1, 3), (4, 1), (4, 3), (10, 10)]),
(11, 4, 2, [(1, 1), (1, 2), (4, 1), (4, 2), (11, 11)]),
(12, 12, 2, [(1, 1), (1, 2), (12, 1), (12, 2), (12, 12)]),
(13, 12, 2, [(1, 1), (1, 2), (1, 13), (12, 1), (12, 2), (12, 13), (13, 1), (13, 2), (13, 13)]),
(14, 4, 3, [(1, 1), (1, 3), (4, 1), (4, 3), (14, 14)]),
(15, 4, 2, [(1, 1), (1, 2), (4, 1), (4, 2), (15, 15)])]

theorem simCheck :
    (List.range 16 |>.all fun h => sims.any fun t =>
      t.1 == h && Generation.rivals.contains t.2.1 && Generation.rivals.contains t.2.2.1 &&
      Blocking.lostCopy t.2.1 && !(Blocking.lostCopy t.2.2.1) && cert h t.2.1 t.2.2.1 t.2.2.2) = true := by
  decide +kernel

theorem oneHelper (h : Nat) (hh : h < 16) (u v : Term) :
    ¬ ∀ i : R, P (eval h i.val u) (eval h i.val v) = Blocking.copyAnswer i := by
  intro all
  obtain ⟨t,_,ht⟩ := List.any_eq_true.mp (List.all_eq_true.mp simCheck h (List.mem_range.mpr hh))
  simp only [Bool.and_eq_true,List.contains_iff_mem] at ht
  obtain ⟨⟨⟨⟨⟨_,hp⟩,hq⟩,yes⟩,no⟩,s⟩ := ht
  have a := all ⟨t.2.1,hp⟩
  have b := all ⟨t.2.2.1,hq⟩
  have bad := transfer s u v (a.trans yes)
  have hn : Blocking.copyAnswer ⟨t.2.2.1,hq⟩ = false := by simpa [Blocking.copyAnswer] using no
  exact Bool.noConfusion (bad.symm.trans (b.trans hn))


-- Unrestricted pair-only recombination. More permissive than a fixed
-- closed experiment with finitely many copies of the input charges.
inductive Built (F : C → C → C) (a p : C) : C → Prop where
  | left : Built F a p a
  | right : Built F a p p
  | write {x y} : Built F a p x → Built F a p y → Built F a p (F x y)

def CanAct (F : C → C → C) (a p : C) :=
  ∃ x y, Built F a p x ∧ Built F a p y ∧ F x y ≠ y

theorem pairOnly (sym : ∀ x y, B x y = B y x) (alt : ∀ x, B x x = false)
    (F : C → C → C) (m : motion B F) (a p : C) : CanAct F a p ↔ B a p = true := by
  refine ⟨?_,fun h => ⟨a,p,.left,.right,(m a p).mpr h⟩⟩
  rintro ⟨x,y,bx,by',changed⟩
  cases ap : B a p with
  | true => rfl
  | false =>
    have silent (s t : C) (u : s = a ∨ s = p) (v : t = a ∨ t = p) : B s t = false := by
      rcases u with rfl|rfl <;> rcases v with rfl|rfl <;> solve
        | apply alt
        | exact ap
        | exact (sym _ _).trans ap
    have closed (v : C) (b : Built F a p v) : v = a ∨ v = p := by
      induction b with
      | left => exact Or.inl rfl
      | right => exact Or.inr rfl
      | @write i j _ _ hi hj =>
        have eq : F i j = j := by
          apply Classical.byContradiction
          intro ne
          have h := (m i j).mp ne
          rw [silent i j hi hj] at h
          contradiction
        rw [eq]
        exact hj
    have h := (m x y).mp changed
    rw [silent x y (closed _ bx) (closed _ by')] at h
    contradiction

theorem independent (sym : ∀ x y, B x y = B y x) (alt : ∀ x, B x x = false)
    (cl : Closed B) (F : C → C → C) (m : motion B F) (a : C)
    (room : ∀ x, B a x = true → Blocking.Room B a x)
    (moves : ∀ x, B a x = true → B (F a x) ≠ B x) :
    (∀ p, Blocks B F a p → CanAct F a p) ↔ Blocking.Shift B F a a := by
  constructor
  · intro h
    exact Blocking.rigidity B sym alt cl F room moves
      (fun p b => (pairOnly B sym alt F m a p).mp (h p b))
  · intro h p b
    exact (pairOnly B sym alt F m a p).mpr (((Blocking.self B sym alt cl F h) p b.1).mp b)

-- Retain the actual affected target instead of a bank of spectators.
-- If the result is a copied actor profile, all three are now silent.
theorem survivor (sym : ∀ x y, B x y = B y x) (alt : ∀ x, B x x = false)
    {a p x y : C} (px : B p x = true) (py : B p y = false)
    (live : B a p = true ∨ B a y = true) : New B a x y := by
  constructor
  · intro e
    rcases live with h|h
    · rw [sym,e,h] at py
      contradiction
    · rw [sym,e,alt] at h
      contradiction
  · intro e
    rw [sym,e,sym x p,px] at py
    contradiction

-- After the first routing operation the same two charges can keep acting
-- on a live output forever. No reset or test of a Boolean variable.
inductive State | stopped | low | high deriving DecidableEq
def mask : State → Nat | .stopped => 1 | .low => 4 | .high => 8
def step (s d : State) : State :=
  match s,d with
  | .stopped,_ => .stopped
  | _,.stopped => s
  | _,_ => d
def live (s : State) := s != State.stopped
def readU (s : State) := P 4 (mask s)
def readV (s : State) := P 8 (mask s)
def run (s : State) (ds : List State) := ds.foldl step s
def future (s : State) (ds : List State) (d : State) := P (mask d) (mask (run s ds))
theorem verified (s d : State) :
    copy P (mask d) (mask s) = mask (step s d) ∧ live (step s d) = live s := by
  cases s <;> cases d <;> decide +kernel
theorem persistent (s : State) (ds : List State) : live (run s ds) = live s := by
  induction ds generalizing s with
  | nil => rfl
  | cons d ds ih => exact (ih (step s d)).trans (verified s d).2

theorem detect (s : State) :
    (readU s || readV s) = live s ∧ P 12 (mask s) = live s ∧
    (readU s && readV s) = false := by
  cases s <;> decide +kernel
theorem internalMinimum (i j : Bool) :
    Recover (fun s => (i && readU s,j && readV s)) live ↔ i = true ∧ j = true := by
  unfold Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    constructor
    · cases i with
      | true => rfl
      | false =>
        have bad := h .stopped .high (by cases j <;> decide +kernel)
        exact Bool.noConfusion bad
    · cases j with
      | true => rfl
      | false =>
        have bad := h .stopped .low (by cases i <;> decide +kernel)
        exact Bool.noConfusion bad
  · rintro ⟨rfl,rfl⟩ x y
    cases x <;> cases y <;> decide +kernel

theorem twoBits {U : Type} (read : State → U) :
    Recover read future ↔ Function.Injective read := by
  unfold Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h x y eq
    have u := congrFun (congrFun (h x y eq) []) State.low
    have v := congrFun (congrFun (h x y eq) []) State.high
    have k : ∀ i j : State, future i [] .low = future j [] .low →
        future i [] .high = future j [] .high → i = j := by
      intro i j; cases i <;> cases j <;> decide +kernel
    exact k x y u v
  · exact fun h _ _ eq => congrArg future (h eq)
theorem full : Recover (fun s => (readU s,readV s)) future := by
  unfold Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  have k : ∀ i j : State, (readU i,readV i) = (readU j,readV j) → i = j := by
      intro i j; cases i <;> cases j <;> decide +kernel
  exact fun i j h => congrArg future (k i j h)


-- All terms from the three survivors are allowed. Even a discarded charge
-- can be reused as an operand. No independent spectator is supplied.
inductive Local (F : C → C → C) (a p y : C) : C → Prop where
  | actor : Local F a p y a
  | rival : Local F a p y p
  | result : Local F a p y y
  | act {u v} : Local F a p y u → Local F a p y v → Local F a p y (F u v)

def Return (F : C → C → C) (a : C) :=
  ∀ p x, p ≠ a → B a x = true → B x p = true → B (F a x) p = false →
    ∃ v, Local F a p (F a x) v ∧ B v p = true
def Quiet (F : C → C → C) :=
  ∀ p u v, B u p = false → B v p = false → B (F u v) p = false

theorem allSilent (alt : ∀ u, B u u = false) (F : C → C → C) (q : Quiet B F)
    {a p y : C} (ap : B a p = false) (yp : B y p = false)
    {v : C} (h : Local F a p y v) : B v p = false := by
  induction h with
  | actor => exact ap
  | rival => exact alt p
  | result => exact yp
  | act _ _ i j => exact q _ _ _ i j

theorem reentry (sym : ∀ q p, B q p = B p q) (alt : ∀ u, B u u = false)
    (cl : Closed B) (F : C → C → C) (a : C) (q : Quiet B F)
    (room : ∀ x, B a x = true → Blocking.Room B a x)
    (moves : ∀ x, B a x = true → B (F a x) ≠ B x) :
    Return B F a ↔ Blocking.Shift B F a a := by
  constructor
  · intro ret
    apply Blocking.rigidity B sym alt cl F room moves
    rintro p ⟨ne,x,ax,xp,yp⟩
    obtain ⟨v,h,hit⟩ := ret p x ne ax xp yp
    cases e : B a p with
    | true => rfl
    | false =>
      rw [allSilent B alt F q e yp h] at hit
      contradiction
  · intro law p x _ ax xp yp
    refine ⟨F a (F a x),.act .actor .result,?_⟩
    have yes : B a (F a x) = true := by rw [sym,law x ax,alt,sym x a,ax]; rfl
    rw [law _ yes,law x ax,xp]
    cases B a p <;> rfl

-- Neutrality concerns rule symmetry. The shears come from the table.
theorem neutralQuiet (sym : ∀ q p, B q p = B p q) (alt : ∀ u, B u u = false)
    (cl : Closed B) (sep : ∀ u v, B u = B v → u = v)
    (F : C → C → C) (nat : ∀ g, Blocking.Permutes B g → Capacity.respects F g) :
    Quiet B F := by
  obtain ⟨T,t⟩ := Blocking.makeShears B sym alt cl sep
  intro p u v up vp
  have fixed : T p (F u v) = F u v := by
    rw [← nat (T p) ⟨t.1 p,t.2.2.1 p⟩,t.2.1 _ _ up,t.2.1 _ _ vp]
  cases e : B (F u v) p with
  | false => rfl
  | true =>
    have h := t.2.2.2 p (F u v) e
    rw [fixed,alt] at h
    contradiction

-- A rule can be perfectly reversible without being neutral. For actor 1
-- use the unique element of {4,5} silent to a contacted target as the shift.
def twist (x : Nat) := if P 1 x then (x ^^^ (if P 4 x then 5 else 4)) else x
def domain := (List.range 15).map (· + 1)
def disturbed (p : Nat) := domain.any fun x => P 1 x && P x p && !P (twist x) p
theorem reentryRival :
    (domain.all fun x => (twist (twist x) == x) && ((twist x != x) == P 1 x) &&
      domain.contains (twist x) && (P 1 (twist x) == P 1 x)) = true ∧
    (Generation.rivals.all fun p => disturbed p == (p != 4 && p != 5)) = true ∧
    ((List.range 16).any fun z => Generation.rivals.all fun p =>
      Capacity.paired z p == (p != 4 && p != 5)) = false ∧
    P 1 8 = false ∧ P 2 8 = false ∧ P (twist 2) 8 = true := by decide +kernel

-- Operational elimination relative to all finite input words.
variable {X A Y : Type}
def futureRead (t : X → A → X) (obs : X → Y) (s : X) (w : List A) := obs (w.foldl t s)
theorem erasable {Z : Type} (t : X → A → X) (obs : X → Y) (read : X → Z) :
    Capacity.Recover read (futureRead t obs) ↔
    ∀ s u, read s = read u → ∀ w : List A, obs (w.foldl t s) = obs (w.foldl t u) := by
  unfold Capacity.Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h s u e => congrFun (h s u e),fun h s u e => funext (h s u e)⟩
theorem survivesAction (t : X → A → X) (obs : X → Y) {s u : X}
    (e : futureRead t obs s = futureRead t obs u) (d : A) :
    futureRead t obs (t s d) = futureRead t obs (t u d) :=
  funext fun w => congrFun e (d :: w)


-- Matched intervention on a single contact. Four roles in order a,p,x,z.
def opponent (b : Bool) := if b then 5 else 7
def visible (b : Bool) :=
  (P 1 2, P 1 10, P (opponent b) 2, P (opponent b) 10, P 2 10)
def result (b : Bool) := copy P (opponent b) (copy P 1 2)
def fire (b : Bool) := P (result b) 10
theorem singleEdge :
    visible true = visible false ∧
    (∀ b : Bool, P 1 (opponent b) = !b ∧
      baseline P (opponent b) 2 10 = false ∧
      copy P (opponent b) 10 = 10 ∧ fire b = b ∧
      (copy P (result b) 10 != 10) = b) := by decide +kernel

theorem matchedCost {U : Type} (m : Bool → U) :
    Capacity.Recover (fun b => (visible b,m b)) id ↔ m true ≠ m false := by
  unfold Capacity.Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h e => Bool.noConfusion (h true false (Prod.ext singleEdge.1 e))
  · intro ne i j h
    have t : m i = m j := congrArg Prod.snd h
    cases i <;> cases j <;> simp_all

theorem matchedRepair :
    Capacity.Recover (fun b => (visible b,fire b)) id := by
  unfold Capacity.Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  have h (b : Bool) : fire b = b := by cases b <;> decide +kernel
  exact fun i j e => (h i).symm.trans ((congrArg Prod.snd e).trans (h j))

-- No clock, attempt count or external trace. A failed attempt really is deletable.
theorem noTrace (t : X → A → X) (s : X) (a : A) (stays : t s a = s) (ds : List A) :
    (a :: ds).foldl t s = ds.foldl t s := by
  simp only [List.foldl_cons,stays]

-- Both helper orders are valid once the actor has been offered first.
theorem firstOnly :
    (Generation.rivals.all fun p => signal P 1 8 4 p == Blocking.lostCopy p) = true ∧
    signal P 4 1 8 10 ≠ Blocking.lostCopy 10 := by decide +kernel

theorem outsideMinimum :
    Capacity.Recover (fun s : State => P 12 (mask s)) live ∧
    ¬ Capacity.Recover (fun s : State => P 1 (mask s)) live := by
  unfold Capacity.Recover
  rw [Obelisk.recovery_iff_constant_on_fibres,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro i j h
    exact (detect i).2.1.symm.trans (h.trans (detect j).2.1)
  · intro h
    have bad := h .stopped .low (by decide +kernel)
    exact Bool.noConfusion bad

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms causal
#print axioms released
#print axioms circuit
#print axioms output
#print axioms bank
#print axioms enact
#print axioms noSingle
#print axioms transfer
#print axioms simCheck
#print axioms oneHelper
#print axioms pairOnly
#print axioms independent
#print axioms survivor
#print axioms verified
#print axioms persistent
#print axioms detect
#print axioms internalMinimum
#print axioms twoBits
#print axioms full
#print axioms allSilent
#print axioms reentry
#print axioms neutralQuiet
#print axioms reentryRival
#print axioms erasable
#print axioms survivesAction
#print axioms singleEdge
#print axioms matchedCost
#print axioms matchedRepair
#print axioms noTrace
#print axioms firstOnly
#print axioms outsideMinimum
end Enacted
