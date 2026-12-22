import Exclusion
namespace Borrow
open Separate Separate.Site
open Obelisk.Readings.MixedWrites.Persistent (V F xor)
open ObeliskV6.Bridges.ExchangeSelectors.Return (Reads X)
set_option maxHeartbeats 5000000
set_option maxRecDepth 5000

-- Both commands read the PRE-event board. The batch may commit either
-- nonempty subset. No serialization is assumed for this event.
def commit (k : Law) (s : Board) (l r : Bool) :=
  let s1 := if l then fire k s dropN else s
  if r then Separate.set s1 t (k.add (s t) (cmd (view s) dropT)) else s1
theorem commitView (k : Law) (s : Board) (l r : Bool) :
    view (commit k s l r) = batch (view s) l r := by
  funext i
  cases l <;> cases r <;> cases i <;>
    simp [commit,view,fire,Separate.set,batch,dropN,dropT,pulse,k.showAdd]
def replay (k : Law) (s : Board) (gs : List Act) :=
  gs.foldl (fire k) s
def canRecover (k : Law) (fromState target : Board) :=
  ∃ gs : List Act, (∀ g ∈ gs, safe g) ∧ replay k fromState gs = target

theorem frozen (k : Law) (s : Board) (h : dormant (view s)) (gs : List Act)
    (ok : ∀ g ∈ gs, safe g) : view (replay k s gs) = view s := by
  induction gs generalizing s with
  | nil => rfl
  | cons g gs ih =>
    have zero := inert _ h g (ok g (by simp))
    have step : view (fire k s g) = view s := by
      funext i
      by_cases hi : i = g.dst
      · subst i
        change (Separate.set s g.dst (k.add (s g.dst) (cmd (view s) g)) g.dst).1 = (s g.dst).1
        simp only [Separate.set,ite_true,k.showAdd,zero]
        exact (by decide : ∀ a : V, xor a 0 = a) _
      · simp [view,fire,Separate.set,hi]
    change view (replay k (fire k s g) gs) = view s
    exact (ih _ (step.symm ▸ h : dormant (view (fire k s g)))
      (fun a ha => ok a (by simp [ha]))).trans step

theorem backOne (k : Law) (s : Board) (g : Act) (ok : safe g) :
    canRecover k (fire k s g) s := by
  refine ⟨[g,g,g],?_,undo k _ ok _⟩
  intro j h
  have eq : j = g := by simpa using h
  exact eq.symm ▸ ok

-- Recoverability is by legal mixed writes alone, with no restrictions
-- on routing or on the number of steps. This asks more of the negative
-- result than a failure of one particular completion.
theorem returnIff (k : Law) (s : Board) (a b : V)
    (ok : a ≠ 0 ∧ b ≠ 0 ∧ a ≠ b) (prepared : view s = triangle a b)
    (l r : Bool) (progress : l || r) :
    canRecover k (commit k s l r) s ↔ l ≠ r := by
  constructor
  · rintro ⟨gs,gok,back⟩ eq
    subst r
    have hl : l = true := by simpa using progress
    subst l
    have shut : dormant (view (commit k s true true)) := by
      rw [commitView,prepared]; exact dead _ _ ok
    have lost := frozen k _ shut gs gok
    rw [back] at lost
    have z := shut t rfl
    rw [← lost,prepared] at z
    exact ok.1 z
  · intro ne
    cases l <;> cases r
    · exact (ne rfl).elim
    · exact backOne k s dropT (by decide)
    · exact backOne k s dropN (by decide)
    · exact (ne rfl).elim

-- Yet the double commit is information-preserving on the entire
-- prepared support, including arbitrary hidden data. Its mathematical
-- decoder is not constrained to be made of mixed writes.
def rewind (k : Law) (q : X) (v : V) := k.add (k.add (k.add q v) v) v
def rebuild (k : Law) (s : Board) :=
  let a := view s u
  let b := view s e
  Separate.set (Separate.set s n (rewind k (s n) (F a b))) t (rewind k (s t) a)
theorem recoverData (k : Law) (s : Board) (a b : V)
    (ok : a ≠ 0 ∧ b ≠ 0 ∧ a ≠ b) (prepared : view s = triangle a b) :
    rebuild k (commit k s true true) = s := by
  have ret : F (F a b) b = a :=
    (by decide : ∀ i j : V, i ≠ 0 → j ≠ 0 → i ≠ j → F (F i j) j = i) a b ok.1 ok.2.1 ok.2.2
  have l : cmd (view s) dropN = F a b := by rw [prepared]; rfl
  have r : cmd (view s) dropT = a := by rw [prepared]; exact ret
  have h1 : view (commit k s true true) u = a := congrFun prepared u
  have h2 : view (commit k s true true) e = b := congrFun prepared e
  have cl : rewind k (commit k s true true n) (F a b) = s n := by
    change rewind k (k.add (s n) (cmd (view s) dropN)) _ = _
    rw [l]; exact k.cancel _ _
  have cr : rewind k (commit k s true true t) a = s t := by
    change rewind k (k.add (s t) (cmd (view s) dropT)) _ = _
    rw [r]; exact k.cancel _ _
  unfold rebuild
  dsimp only
  rw [h1,h2,cl,cr]
  funext i; cases i <;> rfl

abbrev Prepared := {s : Board // ∃ a b, (a ≠ 0 ∧ b ≠ 0 ∧ a ≠ b) ∧ view s = triangle a b}
def image (k : Law) (s : Prepared) := commit k s.val true true
theorem separates (k : Law) :
    Reads (image k) (fun s => s.val) ∧ ∀ s : Prepared, ¬canRecover k (image k s) s.val := by
  constructor
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i j h
    obtain ⟨a,b,hi,pi⟩ := i.property
    obtain ⟨c,d,hj,pj⟩ := j.property
    exact (recoverData k i.val a b hi pi).symm.trans
      ((congrArg (rebuild k) h).trans (recoverData k j.val c d hj pj))
  · intro s h
    obtain ⟨a,b,o,p0⟩ := s.property
    exact (returnIff k s.val a b o p0 true true rfl).mp h rfl

-- A local observation loses the orientation, even with arbitrary hidden
-- coordinates fixed AFTER the write. The live external site u repairs it.
def ordered (i : Bool) : V := if i then 1 else 3
def vacantAfter (k : Law) (i : Bool) (h : V) :=
  rewind k (0,h) (ordered i)
theorem beforeValue (k : Law) (i : Bool) (h : V) :
    (vacantAfter k i h).1 = ordered i := by
  simp only [vacantAfter,rewind,k.showAdd]
  cases i <;> rfl
def afterLocal (k : Law) (h j : V) (i : Bool) :=
  (k.add (vacantAfter k (!i) h) (F (ordered i) 2),
   k.add (vacantAfter k i j) (F (ordered (!i)) 2), (2 : V))
theorem localCost (k : Law) (h j : V) :
    ¬ Reads (afterLocal k h j) id ∧
    Reads (fun i => (afterLocal k h j i,ordered i == 1)) id ∧
    ∀ (Z : Type) (extra : Bool → Z), Reads (fun i => (afterLocal k h j i,extra i)) id →
      extra true ≠ extra false := by
  have v (i : Bool) : F (ordered i) 2 = ordered (!i) := by cases i <;> rfl
  have out (i : Bool) : afterLocal k h j i = ((0,h),(0,j),2) := by
    unfold afterLocal
    rw [v i,v (!i),Bool.not_not]
    exact Prod.ext (k.cancel _ _) (Prod.ext (k.cancel _ _) rfl)
  have eq := (out false).trans (out true).symm
  refine ⟨fun h0 => Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres _ _).mp
    h0 false true eq),?_,?_⟩
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i l z
    exact (by decide : ∀ a b, (ordered a == 1) = (ordered b == 1) → a = b) i l
      (congrArg Prod.snd z)
  · intro Z extra read h0
    exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres _ _).mp
      read false true (Prod.ext eq h0.symm))
