import Probe

namespace Borrow
open Separate Separate.Site
open Obelisk.Readings.MixedWrites.Persistent (V F xor)
open ObeliskV6.Bridges.ExchangeSelectors.Return (X Reads)
set_option maxHeartbeats 6000000
set_option maxRecDepth 6000
-- Old fork. Both command sources coincide, both destinations start empty.
-- These two writes commute even on the full persistent registers.
theorem original (k : Law) (s : Board) :
    fire k (fire k s same) other = fire k (fire k s other) same ∧
    cmd (view (fire k s same)) other = cmd (view s) other ∧
    cmd (view (fire k s other)) same = cmd (view s) same := by
  refine ⟨?_,rfl,rfl⟩
  funext i; cases i <;> rfl

theorem bothArrive (k : Law) (s : Board) (ht : view s t = 0) (hu : view s u = 0)
    (a : view s n ≠ 0) (b : view s y ≠ 0) :
    let z := fire k (fire k s same) other
    view z t = F (view s n) (view s y) ∧ view z u = view z t ∧ view z t ≠ 0 := by
  have one : ∀ i j : V, i ≠ 0 → j ≠ 0 → xor 0 (F i j) = F i j ∧ F i j ≠ 0 := by decide +kernel
  have h := one _ _ a b
  change (s t).1 = 0 at ht
  change (s u).1 = 0 at hu
  change (s n).1 ≠ 0 at a
  change (s y).1 ≠ 0 at b
  dsimp only [view] at h
  change (k.add (s t) (F (s n).1 (s y).1)).1 = F (s n).1 (s y).1 ∧
    (k.add (s u) (F (s n).1 (s y).1)).1 = (k.add (s t) (F (s n).1 (s y).1)).1 ∧
    (k.add (s t) (F (s n).1 (s y).1)).1 ≠ 0
  rw [k.showAdd,k.showAdd,hu,ht,h.1]
  exact ⟨rfl,rfl,h.2⟩

-- Exact criterion for two productive mixed writes to suppress each other.
-- They must each remove a source of the other. No conditions on permissions.
def hits (g h : Act) := g.dst = h.a ∨ g.dst = h.b
theorem extinction (k : Law) (s : Board) (g h : Act) (live : cmd (view s) h ≠ 0) :
    cmd (view (fire k s g)) h = 0 ↔ hits g h ∧ view s g.dst = cmd (view s) g := by
  have null : ∀ a b : V, F a b = 0 ↔ a = 0 ∨ b = 0 := by decide
  have off : ∀ a b : V, xor a b = 0 ↔ a = b := by decide
  unfold cmd at live
  simp only [ne_eq,null,not_or] at live
  have atSite (i : Site) (ok : view s i ≠ 0) :
      view (fire k s g) i = 0 ↔ g.dst = i ∧ view s g.dst = cmd (view s) g := by
    by_cases hh : i = g.dst
    · subst i
      change (Separate.set s g.dst (k.add (s g.dst) (cmd (view s) g)) g.dst).1 = 0 ↔ _
      simp only [Separate.set,ite_true,k.showAdd,off,true_and,view]
    · change (s i).1 ≠ 0 at ok
      simp [view,fire,Separate.set,hh,Ne.symm hh,ok]
  change F (view (fire k s g) h.a) (view (fire k s g) h.b) = 0 ↔ _
  rw [null,atSite _ live.1,atSite _ live.2,← or_and_right]
  rfl

theorem mutualIff (k : Law) (s : Board) (g h : Act)
    (l : cmd (view s) g ≠ 0) (r : cmd (view s) h ≠ 0) :
    (cmd (view (fire k s g)) h = 0 ∧ cmd (view (fire k s h)) g = 0) ↔
    (hits g h ∧ view s g.dst = cmd (view s) g) ∧
    (hits h g ∧ view s h.dst = cmd (view s) h) :=
  and_congr (extinction k s g h r) (extinction k s h g l)

-- A third site supplies a common participant. Two live alternatives are
-- equivalent to a single triangle equation over the old mixed table.
theorem reciprocal : ∀ a b c : V, a ≠ 0 → b ≠ 0 → c ≠ 0 →
    ((F (xor a (F b c)) c = 0 ∧ F (xor b (F a c)) c = 0) ↔ a = F b c) := by
  decide +kernel

-- The actual board after five writes and all nonempty concurrent choices.
def triangle (a b : V) : Face := fun i => match i with
  | n => F a b | t | u => a | y | e => b | _ => 0
def prep (s : Face) := [first,retire,same,other,⟨e,n,u⟩].foldl
  (fun z g => pulse z g (cmd z g)) s
theorem formation (a b : V) (ok : a ≠ 0 ∧ b ≠ 0 ∧ a ≠ b) :
    prep (ink a b ∘ start) = triangle a b := by
  funext i
  revert a b
  cases i <;> decide +kernel

def batch (s : Face) (l r : Bool) : Face :=
  let s1 := if l then pulse s dropN (cmd s dropN) else s
  if r then pulse s1 dropT (cmd s dropT) else s1
def liveLeft (s : Face) := ∃ i, left i = true ∧ s i ≠ 0
def dormant (s : Face) := ∀ i, left i = true → s i = 0
theorem batchShape (a b : V) (ok : a ≠ 0 ∧ b ≠ 0 ∧ a ≠ b) (l r : Bool) :
    let s := batch (triangle a b) l r
    (∀ i, left i = true → i ≠ n → i ≠ t → s i = 0) ∧
    (s n ≠ 0 ↔ l = false) ∧ (s t ≠ 0 ↔ r = false) ∧
    s u = a ∧ s e = b := by
  intro s
  constructor
  · intro i
    cases i <;> cases l <;> cases r <;> simp [s,batch,pulse,triangle,Separate.set,dropN,dropT,left]
  · unfold s
    revert a b ok l r
    decide +kernel

theorem exactlyOne (a b : V) (ok : a ≠ 0 ∧ b ≠ 0 ∧ a ≠ b) (l r : Bool)
    (progress : l || r) :
    liveLeft (batch (triangle a b) l r) ↔ l ≠ r := by
  obtain ⟨h,hn,ht,_⟩ := batchShape a b ok l r
  constructor
  · rintro ⟨i,hi,hv⟩ eq
    subst r
    have v : l = true := by simpa using progress
    by_cases h1 : i = n
    · subst i; exact Bool.false_ne_true ((hn.mp hv).symm.trans v)
    by_cases h2 : i = t
    · subst i; exact Bool.false_ne_true ((ht.mp hv).symm.trans v)
    exact hv (h i hi h1 h2)
  · intro h0
    cases l <;> cases r
    · exact (h0 rfl).elim
    · exact ⟨n,rfl,hn.mpr rfl⟩
    · exact ⟨t,rfl,ht.mpr rfl⟩
    · exact (h0 rfl).elim

theorem dead (a b : V) (ok : a ≠ 0 ∧ b ≠ 0 ∧ a ≠ b) :
    dormant (batch (triangle a b) true true) := by
  intro i h
  apply Classical.byContradiction
  intro hn
  exact (exactlyOne a b ok true true rfl).mp ⟨i,h,hn⟩ rfl

theorem inert (s : Face) (h : dormant s) (g : Act) (legal : safe g) :
    cmd s g = 0 := by
  have opposite : left g.a ≠ left g.b := by simp [safe] at legal; exact legal.2
  unfold cmd
  by_cases a : left g.a = true
  · simp [h _ a,F]
  · have b : left g.b = true := by cases c : left g.b <;> simp_all
    simp [h _ b,F]

-- Even arbitrary rewiring cannot recover the live field through mixed writes.
def raw (s : Face) (gs : List Act) :=
  gs.foldl (fun z g => pulse z g (cmd z g)) s
theorem trapped (s : Face) (h : dormant s) (gs : List Act)
    (legal : ∀ g ∈ gs, safe g) : raw s gs = s := by
  induction gs with
  | nil => rfl
  | cons a l ih =>
    have z := inert s h a (legal a (by simp))
    have eq : pulse s a 0 = s := by
      funext i
      by_cases hu : i = a.dst
      · subst i
        simp only [pulse,Separate.set,ite_true]
        exact (by decide : ∀ q : V, xor q 0 = q) _
      · simp [pulse,Separate.set,hu]
    change raw (pulse s a (cmd s a)) l = s
    rw [z,eq]
    exact ih (fun g hg => legal g (by simp [hg]))
