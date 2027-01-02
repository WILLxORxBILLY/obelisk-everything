import Obelisk

/-!
Use the guarded single-step overlapping handoff language. Starting letter
fixed. Both complementary handoffs are available on every nonempty path.
The requested reading gives all available next labels simultaneously.
Words act rightmost first. No extra input reports length or the last move.
-/
namespace NextMenu
open ObeliskV6.Bridges.ExchangeSelectors
open Return Joint Privilege
open ObeliskV6.Bridges.LiveRelay.LegalParity
set_option maxHeartbeats 6000000
set_option synthInstance.maxSize 4096

def menu (i : Key) : Key → Bool := fun j => j != i
theorem separates (i j : Key) (eq : menu i = menu j) : i = j := by
  have t := congrFun eq i
  exact (by decide : ∀ a b : Key, menu a a = menu b a → a = b) i j t

def Hist (start : Key) (n : Nat) :=
  {w : Path // legal start w ∧ w ≠ [] ∧ w.length ≤ n}
def requests (w : Path) := menu (w.headD 0)
def knows (m : Machine) (x : X) (start : Key) (n : Nat) :=
  Reads (fun w : Hist start n => Joint.actual m x w.val) (fun w => requests w.val)

variable {m : Machine} {x : X}
theorem needsRegular (r : Reuse m x) (s : Key) (h : knows m x s 4) : m.Regular := by
  have fib := (Obelisk.recovery_iff_constant_on_fibres
    (fun w : Hist s 4 => Joint.actual m x w.val) (fun w => requests w.val)).mp h
  have distinct (i j k : Key) (ij : i ≠ j) (jk : j ≠ k) (ik : i ≠ k)
      (e : Joint.actual m x [i] = Joint.actual m x [j,k]) : False := by
    obtain ⟨a,b,c,d,_⟩ := testWords s i j k ij jk ik
    let w := lead s j
    exact ij (separates i j (fib ⟨i::w,a,by simp,d⟩ ⟨j::k::w,b,by simp,c⟩
      (Privilege.shift r e w)))
  have ok (i j k : Key) (ij : i ≠ j) (jk : j ≠ k) (ik : i ≠ k) : Pass m x i j k :=
    (decode _ _ _ _).mpr ⟨distinct i j k ij jk ik,distinct i k j ik (Ne.symm jk) ij⟩
  exact (classification r).2.1.mp ⟨ok _ _ _ (by decide) (by decide) (by decide),
    ok _ _ _ (by decide) (by decide) (by decide),ok _ _ _ (by decide) (by decide) (by decide)⟩

def b (s : Key) := s+1
def c (s : Key) := s+2
def u (s : Key) : Path := [s,c s,b s,s]
def v (s : Key) : Path := [b s,s,c s,s]
theorem pair : ∀ s, legal s (u s) ∧ legal s (v s) ∧
    home (u s) = home (v s) ∧ requests (u s) s ≠ requests (v s) s := by decide +kernel

theorem impossible (r : Reuse m x) (s : Key) : ¬ knows m x s 4 := by
  intro h
  have ok := m.regular_iff.mpr (needsRegular r s h)
  obtain ⟨a,z,e,ne⟩ := pair s
  have eq := (same m ok x _ _).mpr e
  exact ne (congrFun ((Obelisk.recovery_iff_constant_on_fibres
    (fun w : Hist s 4 => Joint.actual m x w.val) (fun w => requests w.val)).mp h
    ⟨u s,a,by simp [u],by simp [u]⟩ ⟨v s,z,by simp [v],by simp [v]⟩ eq) s)
end NextMenu

namespace NextMenu
open ObeliskV6.Bridges.ExchangeSelectors
open Return Joint Privilege
open ObeliskV6.Bridges.LiveRelay.LegalParity
set_option maxHeartbeats 12000000
set_option synthInstance.maxSize 4096
set_option maxRecDepth 8000
variable {m : Machine} {x : X}

def shortList (s : Key) : List Path :=
  let i := b s
  let j := c s
  [[s],[i,s],[j,s],[s,i,s],[j,i,s],[s,j,s],[i,j,s],
   [i,s,i,s],[j,s,i,s],[s,j,i,s],[i,j,i,s],[i,s,j,s],[j,s,j,s],[s,i,j,s],[j,i,j,s]]
theorem listed (s : Key) (w : Path) (l : legal s w) (ne : w ≠ []) (lim : w.length ≤ 4) :
    w ∈ shortList s := by
  match w with
  | [] => exact (ne rfl).elim
  | [a] => exact (by decide +kernel : ∀ s a, legal s [a] → [a] ∈ shortList s) s a l
  | [a,b] => exact (by decide +kernel : ∀ s a b, legal s [a,b] → [a,b] ∈ shortList s) s a b l
  | [a,b,c] => exact (by decide +kernel : ∀ s a b c, legal s [a,b,c] → [a,b,c] ∈ shortList s) s a b c l
  | [a,b,c,d] => exact (by decide +kernel : ∀ s a b c d, legal s [a,b,c,d] →
      [a,b,c,d] ∈ shortList s) s a b c d l
  | _::_::_::_::_::_ => simp at lim

def tag (s : Key) (w : Path) := w.reverse[1]? == some (b s)
theorem table : ∀ s, ∀ a ∈ shortList s, ∀ d ∈ shortList s,
    home a = home d →
    (a.length ≤ 3 → d.length ≤ 3 → a.headD 0 = d.headD 0) ∧
    (tag s a = tag s d → a.headD 0 = d.headD 0) := by decide +kernel

theorem throughThree (ok : m.Regular) (x : X) (s : Key) : knows m x s 3 := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro a d e
  have inc (w : Hist s 3) := listed s w.val w.property.1 w.property.2.1
    (Nat.le_trans w.property.2.2 (by decide))
  exact congrArg menu ((table s _ (inc a) _ (inc d) ((same m (m.regular_iff.mpr ok) x _ _).mp e)).1
    a.property.2.2 d.property.2.2)

theorem oneBit (ok : m.Regular) (x : X) (s : Key) :
    Reads (fun w : Hist s 4 => (Joint.actual m x w.val,tag s w.val)) (fun w => requests w.val) ∧
    ∀ (Z : Type) (aux : Path → Z), Reads (fun w : Hist s 4 =>
      (Joint.actual m x w.val,aux w.val)) (fun w => requests w.val) → aux (u s) ≠ aux (v s) := by
  constructor
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro a d e
    have inc (w : Hist s 4) := listed s w.val w.property.1 w.property.2.1 w.property.2.2
    exact congrArg menu ((table s _ (inc a) _ (inc d)
      ((same m (m.regular_iff.mpr ok) x _ _).mp (congrArg Prod.fst e))).2 (congrArg Prod.snd e))
  · intro Z aux h eq
    obtain ⟨a,z,t,ne⟩ := pair s
    exact ne (congrFun ((Obelisk.recovery_iff_constant_on_fibres
      (fun w : Hist s 4 => (Joint.actual m x w.val,aux w.val)) (fun w => requests w.val)).mp h
      ⟨u s,a,by simp [u],by simp [u]⟩ ⟨v s,z,by simp [v],by simp [v]⟩
      (Prod.ext ((same m (m.regular_iff.mpr ok) x _ _).mpr t) eq)) s)

def three (s j : Key) : Path :=
  let k := if j = b s then c s else b s
  [j,k,j,k,s]
theorem triple : ∀ s i j, legal s (three s i) ∧ home (three s i) = home (three s j) ∧
    (three s i).headD 0 = i := by decide +kernel

theorem threeAnswers (ok : m.Regular) (x : X) (s : Key) (n : Nat) (hn : 5 ≤ n) :
    Reads (fun w : Hist s n => (Joint.actual m x w.val,w.val.headD 0)) (fun w => requests w.val) ∧
    ∀ (Z : Type) (aux : Path → Z), Reads (fun w : Hist s n =>
      (Joint.actual m x w.val,aux w.val)) (fun w => requests w.val) →
      ∀ i j, aux (three s i) = aux (three s j) → i = j := by
  constructor
  · exact (Obelisk.recovery_iff_constant_on_fibres _ _).mpr fun _ _ e => congrArg menu (congrArg Prod.snd e)
  · intro Z aux h i j e
    let test (k : Key) : Hist s n := ⟨three s k,(triple s k k).1,by simp [three],hn⟩
    have eq := (Obelisk.recovery_iff_constant_on_fibres
      (fun w : Hist s n => (Joint.actual m x w.val,aux w.val)) (fun w => requests w.val)).mp h
      (test i) (test j) (Prod.ext ((same m (m.regular_iff.mpr ok) x _ _).mpr (triple s i j).2.1) e)
    exact (triple s i i).2.2.symm.trans ((separates _ _ eq).trans (triple s j j).2.2)
end NextMenu

namespace NextMenu
open ObeliskV6.Bridges.ExchangeSelectors
open Return Joint Privilege
open ObeliskV6.Bridges.LiveRelay
open LegalParity
open React.Formation
set_option synthInstance.maxSize 4096
set_option maxHeartbeats 5000000

abbrev NonemptyPath (s : Key) := {w : Path // legal s w ∧ w ≠ []}

/-- No group or size restriction. Recovering every menu plus cancellation for
    each fixed last result already separates all equal-length legal words. -/
theorem backwards {Y : Type} (s : Key) (f : Path → Y)
    (cancel : ∀ i u v, legal s (i::u) → legal s (i::v) →
      f (i::u) = f (i::v) → f u = f v)
    (k : Reads (fun w : NonemptyPath s => f w.val) (fun w => requests w.val))
    (u v : Path) (a : legal s u) (b : legal s v) (len : u.length = v.length)
    (e : f u = f v) : u = v := by
  have fib := (Obelisk.recovery_iff_constant_on_fibres
    (fun w : NonemptyPath s => f w.val) (fun w => requests w.val)).mp k
  have tail (i : Key) (l : Path) (h : legal s (i::l)) : legal s l := by
    cases l with
    | nil => rfl
    | cons j t =>
      exact ((Bool.and_eq_true _ _).mp h).2
  induction u generalizing v with
  | nil =>
    cases v with
    | nil => rfl
    | cons j v => simp at len
  | cons i u ih =>
    cases v with
    | nil => simp at len
    | cons j v =>
      have eq : i = j := separates i j (fib ⟨i::u,a,by simp⟩ ⟨j::v,b,by simp⟩ e)
      subst j
      exact congrArg (List.cons i) (ih v (tail i u a) (tail i v b) (Nat.succ.inj len)
        (cancel i u v a b e))

theorem hitFibre (m : Machine) (x : X) (u v : Path)
    (e : Joint.actual m x u = Joint.actual m x v) :
    trace m x u = trace m x v ↔ During.parity u = During.parity v := by
  rw [telescope,telescope,During.parityHome,During.parityHome]
  unfold React.act React.Formation.odd
  rw [e]
  exact (by decide : ∀ p q a b : Bool, ((p ^^ a ^^ b) = (q ^^ a ^^ b)) ↔ p = q) _ _ _ _

/-- On the same strict handoffs, mixed contact parity is an attainable test. -/
theorem mixedIff {m : Machine} {x : X} (r : Reuse m x) (s : Key) :
    Reads (fun w : Short s => Joint.actual m x w.val) (fun w => trace m x w.val)
      ↔ m.Regular := by
  rw [← shortIff r s]
  unfold Reads
  rw [Obelisk.recovery_iff_constant_on_fibres, Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h u v e => (hitFibre m x u.val v.val e).mp (h u v e),
         fun h u v e => (hitFibre m x u.val v.val e).mpr (h u v e)⟩
end NextMenu

namespace NextMenu
open ObeliskV6.Bridges.ExchangeSelectors
open Return Joint Privilege
open ObeliskV6.Bridges.LiveRelay
open LegalParity
open React.Formation
set_option synthInstance.maxSize 4096
set_option maxHeartbeats 5000000

def withMenu (m : Machine) (x : X) (s : Key) (n : Nat) :=
  Reads (fun w : Hist s n => (Joint.actual m x w.val, requests w.val))
    (fun w => trace m x w.val)

-- Put the same legal command after both alternatives. This gives identical
-- last labels, hence identical future languages, without a clock input.
theorem withMenuIff {m : Machine} {x : X} (r : Reuse m x) (s : Key) :
    withMenu m x s 5 ↔ m.Regular := by
  unfold withMenu Reads
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    have distinct (i j k : Key) (ij : i ≠ j) (jk : j ≠ k) (ik : i ≠ k)
        (e : Joint.actual m x [i] = Joint.actual m x [j,k]) : False := by
      obtain ⟨a,b,c,d,ne⟩ := testWords s i j k ij jk ik
      let w := lead s j
      have p : legal s (k::i::w) := by
        rw [legal, Bool.and_eq_true]; exact ⟨by simp [Ne.symm ik],a⟩
      have q : legal s (k::j::k::w) := by
        rw [legal, Bool.and_eq_true]; exact ⟨by simp [Ne.symm jk],b⟩
      have eq : Joint.actual m x (i::w) = Joint.actual m x (j::k::w) := Privilege.shift r e w
      have te : trace m x (k::i::w) = trace m x (k::j::k::w) :=
        h ⟨_,p,by simp,Nat.succ_le_succ d⟩ ⟨_,q,by simp,Nat.succ_le_succ c⟩
          (Prod.ext (congrArg (step m k) eq) rfl)
      change (trace m x (i::w) ^^ hit m k (React.act m (i::w) x)) =
        (trace m x (j::k::w) ^^ hit m k (React.act m (j::k::w) x)) at te
      have ee : React.act m (i::w) x = React.act m (j::k::w) x := eq
      rw [ee] at te
      exact ne ((hitFibre m x _ _ eq).mp ((by decide : ∀ a b c : Bool,
        (a ^^ c) = (b ^^ c) → a = b) _ _ _ te))
    have ok (i j k : Key) (ij : i ≠ j) (jk : j ≠ k) (ik : i ≠ k) : Pass m x i j k :=
      (decode _ _ _ _).mpr ⟨distinct i j k ij jk ik,distinct i k j ik (Ne.symm jk) ij⟩
    exact (classification r).2.1.mp ⟨ok _ _ _ (by decide) (by decide) (by decide),
      ok _ _ _ (by decide) (by decide) (by decide),ok _ _ _ (by decide) (by decide) (by decide)⟩
  · intro reg u v e
    have eq := congrArg Prod.fst e
    exact (hitFibre m x u.val v.val eq).mpr ((Obelisk.recovery_iff_constant_on_fibres
      (Joint.actual m x) During.parity).mp ((During.parityIff r).mpr reg) u.val v.val eq)

theorem withMenuSharp :
    ¬ Control.machine.Regular ∧ Reuse Control.machine (0,0) ∧ withMenu Control.machine (0,0) 1 4 := by
  obtain ⟨bad,r,h⟩ := LegalParity.sharp
  refine ⟨bad,r,(Obelisk.recovery_iff_constant_on_fibres _ _).mpr ?_⟩
  rintro ⟨_ | ⟨i,u⟩,a,nu,lu⟩ ⟨_ | ⟨j,v⟩,b,nv,lv⟩ e
  · exact (nu rfl).elim
  · exact (nu rfl).elim
  · exact (nv rfl).elim
  have ij : i = j := separates i j (congrArg Prod.snd e)
  subst j
  have tail (l : Path) (z : legal 1 (i::l)) : legal 1 l := by
    cases l with
    | nil => rfl
    | cons k t => exact ((Bool.and_eq_true _ _).mp z).2
  let m := Control.machine
  have eq : Joint.actual m (0,0) u = Joint.actual m (0,0) v :=
    inj m i _ _ (congrArg Prod.fst e)
  have pe : During.parity u = During.parity v :=
    (Obelisk.recovery_iff_constant_on_fibres _ _).mp h
      ⟨u,tail u a,Nat.le_of_succ_le_succ lu⟩ ⟨v,tail v b,Nat.le_of_succ_le_succ lv⟩ eq
  change trace m (0,0) (i::u) = trace m (0,0) (i::v)
  change (trace m (0,0) u ^^ hit m i (React.act m u (0,0))) =
    (trace m (0,0) v ^^ hit m i (React.act m v (0,0)))
  rw [(hitFibre m (0,0) _ _ eq).mpr pe]
  unfold React.act
  rw [eq]

theorem examplePair :
    legal 0 [1,2,0] ∧ legal 0 [1,0,1,0] ∧
    Joint.actual Control.machine (0,0) [1,2,0] = Joint.actual Control.machine (0,0) [1,0,1,0] ∧
    trace Control.machine (0,0) [1,2,0] ≠ trace Control.machine (0,0) [1,0,1,0] := by decide +kernel

theorem sameOptions :
    requests [1,2,0] = requests [1,0,1,0] ∧ ¬ withMenu Control.machine (0,0) 0 4 := by
  obtain ⟨a,b,e,ne⟩ := examplePair
  exact ⟨rfl,fun h => ne ((Obelisk.recovery_iff_constant_on_fibres
    (fun w : Hist 0 4 => (Joint.actual Control.machine (0,0) w.val,requests w.val))
    (fun w => trace Control.machine (0,0) w.val)).mp h
      ⟨[1,2,0],a,by decide,by decide⟩ ⟨[1,0,1,0],b,by decide,by decide⟩ (Prod.ext e rfl))⟩
end NextMenu

namespace NextMenu
open ObeliskV6.Bridges.ExchangeSelectors
open Return Joint Privilege
open ObeliskV6.Bridges.LiveRelay
open LegalParity
open React.Formation
open Obelisk.Readings.MixedWrites
open Persistent (V F)
set_option synthInstance.maxSize 4096
set_option maxHeartbeats 5000000

-- Given the current result, the two possible ordered field pairs have
-- the complementary labels in opposite orders. Neither order is preferred.
def frame (i : Key) (z : Bool) : V × V :=
  if z then (key (b i),key (c i)) else (key (c i),key (b i))
def reply (p : V × V) (left : Bool) :=
  let q := hand p.1 p.2 left
  F q.1 q.2
def move (p : V × V) (j : Key) :=
  hand p.1 p.2 (p.1 == key j)

-- Compute the fields by the actual handoff. No parity input is used.
def live (initial : Bool) : Path → V × V
  | [] => (0,0)
  | [j] => frame j initial
  | j::k::w => move (live initial (k::w)) j

theorem moveLaw : ∀ i z,
    F (frame i z).1 (frame i z).2 = key i ∧
    (∀ j, j ≠ i → move (frame i z) j = frame j (!z)) ∧
    (∀ side, reply (frame i z) side = if side then (frame i z).1 else (frame i z).2) ∧
    (∀ j side, reply (frame i z) side = key j ↔ (j ≠ i ∧ side = ((frame i z).1 == key j))) :=
  by decide +kernel

theorem nextParity (i : Key) (w : Path) : During.parity (i::w) = !During.parity w := by
  rw [During.parityHome,During.parityHome,home]
  exact (by decide +kernel : ∀ i : Key, ∀ g : ObeliskV6.Bridges.QuaternionFourClass.G,
    React.Formation.odd (ObeliskV6.Bridges.QuaternionFourClass.gmul (mark i) g) =
    !React.Formation.odd g) i (home w)

theorem liveLaw (initial : Bool) (s : Key) (w : Path) (l : legal s w) (ne : w ≠ []) :
    live initial w = frame (w.headD 0) (initial ^^ (!During.parity w)) := by
  induction w with
  | nil => exact (ne rfl).elim
  | cons j w ih =>
    cases w with
    | nil => cases initial <;> rfl
    | cons k w =>
      obtain ⟨d,t⟩ := (Bool.and_eq_true _ _).mp l
      have jk : j ≠ k := by simpa using d
      rw [live, ih t (by simp), nextParity j, List.headD_cons, List.headD_cons,
        (moveLaw k _).2.1 j jk]
      exact congrArg (frame j) ((by decide : ∀ b p : Bool, (!(b ^^ (!p))) =
        (b ^^ (!(!p)))) initial (During.parity (k::w)))

def observe (m : Machine) (x : X) (w : Path) := (Joint.actual m x w,requests w)
def answer (initial side : Bool) (w : Path) := reply (live initial w) side
def predicts (m : Machine) (x : X) (s : Key) (n : Nat) (initial side : Bool) :=
  Reads (fun w : Hist s n => observe m x w.val) (fun w => answer initial side w.val)

theorem matchAnswers {m : Machine} {x : X} {s : Key} {n : Nat} (initial side : Bool)
    (u v : Hist s n) (e : observe m x u.val = observe m x v.val) :
    answer initial side u.val = answer initial side v.val ↔ trace m x u.val = trace m x v.val := by
  have last : u.val.headD 0 = v.val.headD 0 := separates _ _ (congrArg Prod.snd e)
  unfold answer
  rw [liveLaw initial s u.val u.property.1 u.property.2.1,
    liveLaw initial s v.val v.property.1 v.property.2.1,last,
    hitFibre m x _ _ (congrArg Prod.fst e)]
  exact (by decide +kernel : ∀ j a b p q,
    reply (frame j (a ^^ (!p))) b = reply (frame j (a ^^ (!q))) b ↔ p = q)
    _ _ _ _ _

theorem sideEquiv (m : Machine) (x : X) (s : Key) (n : Nat) (initial side : Bool) :
    predicts m x s n initial side ↔ withMenu m x s n := by
  unfold predicts withMenu Reads
  rw [Obelisk.recovery_iff_constant_on_fibres, Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h u v e => (matchAnswers initial side u v e).mp (h u v e),
    fun h u v e => (matchAnswers initial side u v e).mpr (h u v e)⟩

theorem sideIff {m : Machine} {x : X} (r : Reuse m x) (s : Key) (initial side : Bool) :
    predicts m x s 5 initial side ↔ m.Regular :=
  (sideEquiv m x s 5 initial side).trans (withMenuIff r s)

theorem sideSharp (initial side : Bool) :
    ¬ Control.machine.Regular ∧ Reuse Control.machine (0,0) ∧
      predicts Control.machine (0,0) 1 4 initial side :=
  ⟨withMenuSharp.1,withMenuSharp.2.1,(sideEquiv _ _ _ _ _ _).mpr withMenuSharp.2.2⟩

theorem fieldPair :
    live true [1,2,0] = (3,1) ∧ live true [1,0,1,0] = (1,3) ∧
    answer true true [1,2,0] = 3 ∧ answer true true [1,0,1,0] = 1 := by decide +kernel
end NextMenu

namespace NextMenu
open ObeliskV6.Bridges.ExchangeSelectors
open Return Joint Privilege
open ObeliskV6.Bridges.LiveRelay
open LegalParity
open React.Formation
set_option synthInstance.maxSize 4096
set_option maxHeartbeats 5000000

-- A repeated same-side handoff restores the two visible participants.
-- The accumulated history of any writes is a separate record.
theorem restores : ∀ i z side,
    let p := frame i z
    let q := hand p.1 p.2 side
    hand q.1 q.2 side = p := by decide +kernel

theorem repair {m : Machine} {x : X} (r : Reuse m x) (bad : ¬m.Regular)
    (s : Key) (initial side : Bool) :
    Reads (fun w : Hist s 5 => (observe m x w.val,trace m x w.val))
      (fun w => answer initial side w.val) ∧
    ∃ u v : Hist s 5, observe m x u.val = observe m x v.val ∧
      answer initial side u.val ≠ answer initial side v.val ∧
      ∀ (Z : Type) (tag : Hist s 5 → Z),
        Reads (fun w : Hist s 5 => (observe m x w.val,tag w))
          (fun w => answer initial side w.val) → tag u ≠ tag v := by
  constructor
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro u v e
    exact (matchAnswers initial side u v (congrArg Prod.fst e)).mpr (congrArg Prod.snd e)
  · have col : ∃ u v : Hist s 5, observe m x u.val = observe m x v.val ∧
        answer initial side u.val ≠ answer initial side v.val := by
      apply Classical.byContradiction
      intro h
      apply bad
      apply (sideIff r s initial side).mp
      apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
      intro u v e
      exact Classical.byContradiction fun ne => h ⟨u,v,e,ne⟩
    obtain ⟨u,v,e,ne⟩ := col
    refine ⟨u,v,e,ne,?_⟩
    intro Z tag h eq
    exact ne ((Obelisk.recovery_iff_constant_on_fibres
      (fun w : Hist s 5 => (observe m x w.val,tag w))
      (fun w => answer initial side w.val)).mp h u v (Prod.ext e eq))

end NextMenu

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms NextMenu.separates
#print axioms NextMenu.needsRegular
#print axioms NextMenu.pair
#print axioms NextMenu.impossible
#print axioms NextMenu.listed
#print axioms NextMenu.table
#print axioms NextMenu.throughThree
#print axioms NextMenu.oneBit
#print axioms NextMenu.triple
#print axioms NextMenu.threeAnswers
#print axioms NextMenu.backwards
#print axioms NextMenu.hitFibre
#print axioms NextMenu.mixedIff
#print axioms NextMenu.withMenuIff
#print axioms NextMenu.withMenuSharp
#print axioms NextMenu.examplePair
#print axioms NextMenu.sameOptions
#print axioms NextMenu.moveLaw
#print axioms NextMenu.nextParity
#print axioms NextMenu.liveLaw
#print axioms NextMenu.matchAnswers
#print axioms NextMenu.sideEquiv
#print axioms NextMenu.sideIff
#print axioms NextMenu.sideSharp
#print axioms NextMenu.fieldPair
#print axioms NextMenu.restores
#print axioms NextMenu.repair

namespace NextMenu
open ObeliskV6.Bridges.ExchangeSelectors
open Return Joint Privilege
open ObeliskV6.Bridges.LiveRelay
open LegalParity
open React.Formation
set_option synthInstance.maxSize 4096
set_option maxHeartbeats 5000000

-- Without a fixed ordered start, the absolute reply already fails at length one.
theorem unknownStart (m : Machine) (x : X) (s : Key) (side : Bool) :
    ¬ Reads (fun _ : Bool => observe m x [s]) (fun z => answer z side [s]) ∧
    Reads (fun z : Bool => (observe m x [s],z)) (fun z => answer z side [s]) ∧
    ∀ (Z : Type) (tag : Bool → Z), Reads (fun z => (observe m x [s],tag z))
        (fun z => answer z side [s]) → tag true ≠ tag false := by
  have ne := (by decide +kernel : ∀ i d, answer true d [i] ≠ answer false d [i]) s side
  refine ⟨fun h => ne ((Obelisk.recovery_iff_constant_on_fibres
    (fun _ : Bool => observe m x [s]) (fun z => answer z side [s])).mp h true false rfl),
    (Obelisk.recovery_iff_constant_on_fibres _ _).mpr ?_,?_⟩
  · exact fun _ _ e => congrArg (fun z => answer z side [s]) (congrArg Prod.snd e)
  · intro Z tag h e
    exact ne ((Obelisk.recovery_iff_constant_on_fibres
      (fun z => (observe m x [s],tag z)) (fun z => answer z side [s])).mp h true false (Prod.ext rfl e))

-- Compare two runs at the same available labels. The starting order and
-- queried side are shared within a comparison and may vary between comparisons.
-- The decoder is given neither of them, nor even the common available labels.
structure Trial (s : Key) (n : Nat) where
  first : Hist s n
  second : Hist s n
  matched : requests first.val = requests second.val
  initial : Bool
  side : Bool

variable {s : Key} {n : Nat}

def agree (t : Trial s n) : Prop :=
  answer t.initial t.side t.first.val = answer t.initial t.side t.second.val

def records (m : Machine) (x : X) (t : Trial s n) :=
  (Joint.actual m x t.first.val,Joint.actual m x t.second.val)

theorem relative (t : Trial s n) :
    agree t ↔ During.parity t.first.val = During.parity t.second.val := by
  have last := separates _ _ t.matched
  unfold agree answer
  rw [liveLaw t.initial s t.first.val t.first.property.1 t.first.property.2.1,
    liveLaw t.initial s t.second.val t.second.property.1 t.second.property.2.1,last]
  exact (by decide +kernel : ∀ j a b p q,
    reply (frame j (a ^^ (!p))) b = reply (frame j (a ^^ (!q))) b ↔ p = q)
    _ _ _ _ _

theorem pairedIff {m : Machine} {x : X} (r : Reuse m x) (start : Key) :
    Reads (records m x (s := start) (n := 5)) agree ↔ m.Regular := by
  unfold Reads
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    apply (sideIff r start true true).mp
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro u v e
    let t : Trial start 5 := ⟨u,v,congrArg Prod.snd e,true,true⟩
    let sameRun : Trial start 5 := ⟨u,u,rfl,true,true⟩
    have ok : agree sameRun := rfl
    exact (h sameRun t (Prod.ext rfl (congrArg Prod.fst e))).mp ok
  · intro reg t u e
    have q := (Obelisk.recovery_iff_constant_on_fibres (Joint.actual m x) During.parity).mp
      ((During.parityIff r).mpr reg)
    apply propext
    rw [relative,relative,q t.first.val u.first.val (congrArg Prod.fst e),
      q t.second.val u.second.val (congrArg Prod.snd e)]

theorem rawIff {f : Raw.Rules} {x : X} (r : Raw.Tests f x) (o : Raw.OtherOrders f)
    (start : Key) :
    Reads (fun t : Trial start 5 => (Raw.run f x t.first.val, Raw.run f x t.second.val)) agree
      ↔ (Raw.machine r o).Regular := by
  have he : records (Raw.machine r o) x (s := start) (n := 5) =
      fun t : Trial start 5 => (Raw.run f x t.first.val, Raw.run f x t.second.val) := by
    funext t
    exact Prod.ext (Raw.agrees r o x _) (Raw.agrees r o x _)
  rw [← he]
  exact pairedIff (Raw.composed r o) start

end NextMenu
#print axioms NextMenu.unknownStart
#print axioms NextMenu.relative
#print axioms NextMenu.pairedIff
#print axioms NextMenu.rawIff

namespace NextMenu
open ObeliskV6.Bridges.ExchangeSelectors
open Return Joint Privilege
open ObeliskV6.Bridges.LiveRelay

def difference {s : Key} {n : Nat} (t : Trial s n) :=
  (During.parity t.first.val ^^ During.parity t.second.val)

theorem pairRepair {m : Machine} {x : X} (r : Reuse m x) (bad : ¬m.Regular) (s : Key) :
    Reads (fun t : Trial s 5 => (records m x t,difference t)) agree ∧
    ∃ u v : Trial s 5, records m x u = records m x v ∧ agree u ≠ agree v ∧
      ∀ (Z : Type) (tag : Trial s 5 → Z),
        Reads (fun t => (records m x t,tag t)) agree → tag u ≠ tag v := by
  constructor
  · have dec (t : Trial s 5) : agree t ↔ difference t = false := by
      rw [relative,difference]
      exact (by decide : ∀ a b : Bool, a = b ↔ (a ^^ b) = false) _ _
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro u v e
    have eq : difference u = difference v := congrArg Prod.snd e
    exact propext ((dec u).trans ((congrArg (fun b => b = false) eq).to_iff.trans (dec v).symm))
  · have col : ∃ u v : Trial s 5, records m x u = records m x v ∧ agree u ≠ agree v := by
      apply Classical.byContradiction
      intro h
      apply bad
      apply (pairedIff r s).mp
      apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
      intro u v e
      exact Classical.byContradiction fun ne => h ⟨u,v,e,ne⟩
    obtain ⟨u,v,e,ne⟩ := col
    refine ⟨u,v,e,ne,?_⟩
    intro Z tag h eq
    exact ne ((Obelisk.recovery_iff_constant_on_fibres
      (fun t => (records m x t,tag t)) agree).mp h u v (Prod.ext e eq))
end NextMenu
#print axioms NextMenu.pairRepair

namespace NextMenu
open ObeliskV6.Bridges.ExchangeSelectors
open Return Joint Privilege
open ObeliskV6.Bridges.LiveRelay
open LegalParity
open React.Formation
open Obelisk.Readings.MixedWrites
open Persistent (V F)
set_option synthInstance.maxSize 4096
set_option maxHeartbeats 5000000
variable {s : Key} {n : Nat}

-- This version uses two live pairs at once, crossing the two fields.
-- The original F is idempotent on equal active labels.
abbrev cross (p q : V × V) : Prop := F p.1 q.2 = F q.1 p.2
def crossed (t : Trial s n) :=
  cross (live t.initial t.first.val) (live t.initial t.second.val)

theorem crossLaw (t : Trial s n) : crossed t ↔ agree t := by
  have last := separates _ _ t.matched
  unfold crossed
  rw [relative,liveLaw t.initial s t.first.val t.first.property.1 t.first.property.2.1,
    liveLaw t.initial s t.second.val t.second.property.1 t.second.property.2.1,last]
  exact (by decide +kernel : ∀ j a p q,
    cross (frame j (a ^^ (!p))) (frame j (a ^^ (!q))) ↔ p = q) _ _ _ _

theorem crossIff {m : Machine} {x : X} (r : Reuse m x) (start : Key) :
    Reads (records m x (s := start) (n := 5)) crossed ↔ m.Regular := by
  have e : (crossed (s := start) (n := 5)) = agree := funext fun t => propext (crossLaw t)
  rw [e]
  exact pairedIff r start

theorem independent (m : Machine) (x : X) (i : Key) :
    let out := fun _ : Bool => (Joint.actual m x [i],Joint.actual m x [i])
    let ask := fun z => cross (live true [i]) (live z [i])
    ¬ Reads out ask ∧ Reads (fun z => (out z,z)) ask ∧
      ∀ (Z : Type) (tag : Bool → Z), Reads (fun z => (out z,tag z)) ask → tag true ≠ tag false := by
  intro out ask
  have ne : ask true ≠ ask false := by
    have t := (by decide +kernel : ∀ j, cross (frame j true) (frame j true) ∧
      ¬cross (frame j true) (frame j false)) i
    exact fun h => t.2 (h.mp t.1)
  refine ⟨fun h => ne ((Obelisk.recovery_iff_constant_on_fibres out ask).mp h true false rfl),
    (Obelisk.recovery_iff_constant_on_fibres _ _).mpr ?_,?_⟩
  · exact fun _ _ e => congrArg ask (congrArg Prod.snd e)
  · intro Z tag h e
    exact ne ((Obelisk.recovery_iff_constant_on_fibres
      (fun z => (out z,tag z)) ask).mp h true false (Prod.ext rfl e))
end NextMenu
#print axioms NextMenu.crossLaw
#print axioms NextMenu.crossIff
#print axioms NextMenu.independent
