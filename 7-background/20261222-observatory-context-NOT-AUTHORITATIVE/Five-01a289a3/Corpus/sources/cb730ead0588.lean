import ObeliskV6.Bridges.OverlapRelay

/-! The choice is the single-step three-label menu, with the omitted transfer and the fully registered schedule as controls. -/

namespace ObeliskV6.Bridges.LiveRelay
open Obelisk.Readings.MixedWrites
namespace Participation
open Autonomous Overlap
open Persistent (V F xor)
open ObeliskV6.Bridges.ExchangeSelectors
open Joint Return
set_option maxHeartbeats 8000000
set_option maxRecDepth 8000

-- Last transfer in the seventh round. Skip just this one transfer once,
-- then resume the original rule. No other write changes at the intervention.
def middle := before 6 7
def after (keep : Bool) (p : X) :=
  (if keep then stage send middle 7 else middle, put p 3)

theorem intervene (p : X) :
    after true p = tick (bank 6,p) ∧
    (after false p).2 = (after true p).2 ∧
    pair middle = (1,3) ∧ F middle.a.1 middle.f.1 = 2 ∧
    (tick (after false p)).2 = put p 3 ∧
    (tick (after true p)).2 = put (put p 3) 3 ∧
    (tick (after false p)).2.1 ≠ (tick (after true p)).2.1 := by
  rw [hit]
  have idleP : pulses middle = [0,0,0,0,0,0,0] := by decide +kernel
  have on : after true p = (bank 0,put p 3) :=
    Prod.ext (by decide +kernel : stage send middle 7 = bank 0) rfl
  have off : (tick (after false p)).2 = put p 3 := by
    change (pulses middle).foldl put (put p 3) = _
    rw [idleP]
    rfl
  rw [on,hit,off]
  refine ⟨rfl,rfl,by decide +kernel,by decide +kernel,rfl,rfl,?_⟩
  simp only [vis]
  exact (by decide +kernel : ∀ a : V, xor a 3 ≠ xor (xor a 3) 3) p.1

theorem delay (p : X) :
    ¬ Reads (fun b => (after b p).2) id ∧
    Reads (fun b => (tick (after b p)).2.1) id := by
  obtain ⟨_,same,_,_,_,_,ne⟩ := intervene p
  constructor
  · intro h
    exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres
      (fun b => (after b p).2) id).mp h false true same)
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    rintro (_|_) (_|_) e
    · rfl
    · exact (ne e).elim
    · exact (ne e.symm).elim
    · rfl

-- Register every productive transfer, including a,f. The intermediate
-- pair appears only at the last stage of round seven.
def extra (s : Bank) :=
  let t := (route.take 7).foldl (stage send) s
  F t.a.1 t.f.1
def full (s : Bank × X) : Bank × X :=
  (relay s.1,put (tick s).2 (extra s.1))
def unfull (s : Bank × X) :=
  let b := (undoTick s).1
  undoTick (s.1,unput s.2 (extra b))
theorem complete : ∀ i : Fin 7, extra (bank i) = if i = 6 then 2 else 0 := by decide +kernel

theorem shearInv (t u : Bank × X → Bank × X)
    (rev : ∀ z, u (t z) = z ∧ t (u z) = z)
    (ind : ∀ b p q, (u (b,p)).1 = (u (b,q)).1)
    (f : Bank → V) (s : Bank × X) :
    let a := fun z => ((t z).1,put (t z).2 (f z.1))
    let b := fun z : Bank × X => u (z.1,unput z.2 (f (u z).1))
    b (a s) = s ∧ a (b s) = s := by
  intro a b
  have e : (u (a s)).1 = s.1 :=
    (ind _ _ (t s).2).trans (congrArg Prod.fst (rev s).1)
  constructor
  · unfold b
    rw [e]
    simp only [a,unput,four,(rev s).1]
  · simp only [a,b,(rev _).2]
    rw [ind s.1 (unput s.2 (f (u s).1)) s.2]
    exact Prod.ext rfl (four s.2 (f (u s).1))

theorem reversibleFull (s : Bank × X) :
    unfull (full s) = s ∧ full (unfull s) = s :=
  shearInv tick undoTick Overlap.reversible (fun _ _ _ => rfl) extra s

def iterate (s : Bank × X) : Nat → Bank × X
  | 0 => s
  | n+1 => full (iterate s n)
theorem step (i : Fin 7) (p : X) :
    full (bank i,p) = (bank (next i),put (put p (cmd i)) (if i = 6 then 2 else 0)) := by
  unfold full
  simp only [hit,advance,complete]

theorem st0 (p : X) : full (bank 0,p) = (bank 1,put p 3) := by rw [step]; rfl
theorem st1 (p : X) : full (bank 1,p) = (bank 2,put p 1) := by rw [step]; rfl
theorem st2 (p : X) : full (bank 2,p) = (bank 3,put p 3) := by rw [step]; rfl
theorem st3 (p : X) : full (bank 3,p) = (bank 4,put p 1) := by rw [step]; rfl
theorem st4 (p : X) : full (bank 4,p) = (bank 5,put p 2) := by rw [step]; rfl
theorem st5 (p : X) : full (bank 5,p) = (bank 6,put p 1) := by rw [step]; rfl
theorem st6 (p : X) : full (bank 6,p) = (bank 0,put (put p 3) 2) := by rw [step]; rfl
theorem more (p : X) : iterate (bank 0,p) 7 = (bank 0,put p 2) := by
  have h := lap p
  simp only [Overlap.run,hit] at h
  simp only [iterate,st0,st1,st2,st3,st4,st5,st6]
  exact Prod.ext rfl (congrArg (fun q => put q 2) (congrArg Prod.snd h))

-- Distinct registered transfer counts at two completed round boundaries.
def total : Nat → Nat := fun n => n + n / 7
theorem points (p : X) :
    iterate (bank 0,p) 1 = (bank 1,put p 3) ∧
    iterate (bank 0,p) 20 = (bank 6,put p 3) := by
  have lapAdd (y : X) (k : Nat) :
      iterate (bank 0,y) (k+7) = iterate (bank 0,put y 2) k := by
    induction k with
    | zero => exact more y
    | succ k ih => exact congrArg full ih
  let q := put p 3
  have e : iterate (bank 0,p) 20 = (bank 6,q) := by
    rw [show 20 = 6+7+7 by rfl,lapAdd,lapAdd]
    simp only [iterate,st0,st1,st2,st3,st4,st5]
    exact Prod.ext rfl ((by decide +kernel : ∀ a b : V, put (a,b) 3 =
      put (put (put (put (put (put (put (put (a,b) 2) 2) 3) 1) 3) 1) 2) 1) p.1 p.2).symm
  exact ⟨st0 p,e⟩

theorem future (p : X) :
    (iterate (bank 0,p) 2).2 ≠ (iterate (bank 0,p) 21).2 := by
  obtain ⟨a,b⟩ := points p
  rw [iterate,a,st1,iterate,b,st6]
  exact (by decide +kernel : ∀ i j : V, put (i,j) 1 ≠ put (put (i,j) 3) 2)
    (put p 3).1 (put p 3).2

theorem still (p : X) :
    ¬ Reads (fun n => (iterate (bank 0,p) n).2) (fun n => Count.alt (total n)) := by
  obtain ⟨a,b⟩ := points p
  have eq : (iterate (bank 0,p) 1).2 = (iterate (bank 0,p) 20).2 := by rw [a,b]
  intro h
  exact (by decide : Count.alt (total 1) ≠ Count.alt (total 20))
    ((Obelisk.recovery_iff_constant_on_fibres
      (fun n => (iterate (bank 0,p) n).2) (fun n => Count.alt (total n))).mp h 1 20 eq)
end Participation

namespace Matched
open Autonomous Overlap
open Persistent (V F)
open ObeliskV6.Bridges.ExchangeSelectors.Return (Reads X)
set_option maxHeartbeats 8000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096

-- Two slots on each side. A fixed schedule picks the current pair.
abbrev Four := X × X × X × X
def start : Four := (slot 1, slot 0, slot 2, slot 0)
def finish : Four := (slot 0, slot 3, slot 0, slot 1)
-- Reorder coordinates to put the two participating slots first on each side.
def orient (l r : Bool) (s : Four) : Four :=
  let (a,b,e,f) := s
  (if l then b else a, if l then a else b, if r then f else e, if r then e else f)
def front (l r : Bool) (s : Four) :=
  let (a,_,e,_) := orient l r s
  (a.1,e.1)
def move (l r left : Bool) (s : Four) :=
  let (a,b,e,f) := orient l r s
  orient l r (if left then ((send a b e).1,(send a b e).2,e,f)
    else (a,b,(send e f a).1,(send e f a).2))

-- Trace is for the proof. Only the fold into p is stored.
def path : List Bool → Bool → Bool → Four → List (V × V) × Four
  | [], _, _, s => ([],s)
  | m::ms,l,r,s =>
    let tail := path ms (l ^^ m) (r ^^ (!m)) (move l r m s)
    (front l r s :: tail.1,tail.2)
def routeA := [true,false,true,true]
def routeB := [false,false,true,false]
def trial (b : Bool) := path (if b then routeB else routeA) false false start
def out (p : X) (b : Bool) :=
  ((trial b).2, ((trial b).1.map (fun q => F q.1 q.2)).foldl put p)
def event (b : Bool) := decide ((1,3) ∈ (trial b).1)
theorem traces :
    trial false = ([(1,2),(3,2),(3,1),(2,1)],finish) ∧
    trial true = ([(1,2),(1,3),(1,2),(3,2)],finish) := by decide +kernel
theorem merge (p : X) : out p false = out p true := by
  simp only [out,traces.1,traces.2,List.map_cons,List.map_nil,List.foldl_cons,List.foldl_nil]
  exact Prod.ext rfl ((by decide +kernel : ∀ i j : V,
    put (put (put (put (i,j) 3) 1) 2) 3 = put (put (put (put (i,j) 3) 2) 3) 1) p.1 p.2)

theorem lostEvent (p : X) :
    ¬ Reads (out p) event ∧
    Reads (fun b => (out p b,event b)) event ∧
    ∀ (Y : Type) (tag : Bool → Y), Reads (fun b => (out p b,tag b)) event → tag false ≠ tag true := by
  have ne : event false ≠ event true := by decide +kernel
  refine ⟨fun h => ne ((Obelisk.recovery_iff_constant_on_fibres (out p) event).mp
    h _ _ (merge p)),(Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    (fun _ _ e => congrArg Prod.snd e),fun Y tag h e => ?_⟩
  exact ne ((Obelisk.recovery_iff_constant_on_fibres
    (fun b => (out p b,tag b)) event).mp h _ _ (Prod.ext (merge p) e))
end Matched

namespace LegalParity
open ObeliskV6.Bridges.ExchangeSelectors
open Return Joint Privilege
open Persistent (V F)
set_option synthInstance.maxSize 4096
set_option maxHeartbeats 5000000

-- Either side can hand off. The new label is the most recent mixed result.
def hand (l r : V) (left : Bool) : V × V :=
  if left then (F l r,r) else (l,F l r)
theorem choices : ∀ l r : V, l ≠ 0 → r ≠ 0 → l ≠ r →
    ∀ t : V, t ≠ 0 → t ≠ F l r →
      ∃ b, let z := hand l r b
           z.1 ≠ 0 ∧ z.2 ≠ 0 ∧ z.1 ≠ z.2 ∧ F z.1 z.2 = t := by decide +kernel

-- Product convention, with first event at the right end. Start fixed.
def legal (start : Key) : Path → Bool
  | [] => true
  | [i] => i == start
  | a::b::w => (a != b) && legal start (b::w)
def lead (start k : Key) := if start = k then [k] else [k,start]

theorem testWords : ∀ start i j k : Key, i ≠ j → j ≠ k → i ≠ k →
    let w := lead start j
    legal start (i::w) ∧ legal start (j::k::w) ∧
    (j::k::w).length ≤ 4 ∧ (i::w).length ≤ 4 ∧
    During.parity (i::w) ≠ During.parity (j::k::w) := by decide +kernel

abbrev Short (start : Key) := {w : Path // legal start w ∧ w.length ≤ 4}

theorem shortIff {m : Machine} {x : X} (r : Reuse m x) (start : Key) :
    Reads (fun w : Short start => Joint.actual m x w.val) (fun w => During.parity w.val)
      ↔ m.Regular := by
  unfold Reads
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    have distinguish (i j k : Key) (ij : i ≠ j) (jk : j ≠ k) (ik : i ≠ k)
        (e : Joint.actual m x [i] = Joint.actual m x [j,k]) : False := by
      obtain ⟨a,b,c,d,ne⟩ := testWords start i j k ij jk ik
      let w := lead start j
      exact ne (h ⟨i::w,a,d⟩ ⟨j::k::w,b,c⟩ (Privilege.shift r e w))
    have ok (i j k : Key) (ij : i ≠ j) (jk : j ≠ k) (ik : i ≠ k) : Pass m x i j k :=
      (decode _ _ _ _).mpr ⟨distinguish i j k ij jk ik,distinguish i k j ik (Ne.symm jk) ij⟩
    exact (classification r).2.1.mp ⟨ok _ _ _ (by decide) (by decide) (by decide),
      ok _ _ _ (by decide) (by decide) (by decide),ok _ _ _ (by decide) (by decide) (by decide)⟩
  · intro reg u v e
    exact (Obelisk.recovery_iff_constant_on_fibres (Joint.actual m x) During.parity).mp
      ((During.parityIff r).mpr reg) u.val v.val e
end LegalParity

namespace LegalParity
open ObeliskV6.Bridges.ExchangeSelectors
open Return Joint Privilege

-- Three contacts from B do not suffice to force regularity.
def small : List Path := [[],[1],[0,1],[2,1],[1,0,1],[2,0,1],[0,2,1],[1,2,1]]
theorem covered (w : Path) (h : legal 1 w) (len : w.length ≤ 3) : w ∈ small := by
  match w with
  | [] => decide
  | [i] => exact (by decide : ∀ a : Key, legal 1 [a] → [a] ∈ small) i h
  | [i,j] => exact (by decide : ∀ a b : Key, legal 1 [a,b] → [a,b] ∈ small) i j h
  | [i,j,k] => exact (by decide : ∀ a b c : Key, legal 1 [a,b,c] → [a,b,c] ∈ small) i j k h
  | _::_::_::_::_ => simp at len

abbrev Tiny := {w : Path // legal 1 w ∧ w.length ≤ 3}
theorem sharp :
    ¬ Control.machine.Regular ∧ Reuse Control.machine (0,0) ∧
    Reads (fun w : Tiny => Joint.actual Control.machine (0,0) w.val)
      (fun w => During.parity w.val) := by
  obtain ⟨_,_,_,_,u⟩ := readings_witness.2
  refine ⟨Control.failure.2,(u (0,0)).1,?_⟩
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  have tab : ∀ i ∈ small, ∀ j ∈ small, Joint.actual Control.machine (0,0) i =
      Joint.actual Control.machine (0,0) j → During.parity i = During.parity j := by decide +kernel
  exact fun a b => tab _ (covered _ a.property.1 a.property.2) _ (covered _ b.property.1 b.property.2)
theorem handoff_witness :
    Reads (fun w : Tiny => Joint.actual Control.machine (0,0) w.val)
      (fun w => During.parity w.val) ∧
    ¬ Reads (fun w : Short 1 => Joint.actual Control.machine (0,0) w.val)
      (fun w => During.parity w.val) :=
  ⟨sharp.2.2, fun h => sharp.1 ((shortIff sharp.2.1 1).mp h)⟩

end LegalParity
end ObeliskV6.Bridges.LiveRelay
