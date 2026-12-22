import Probe
namespace Future
open Separate (Law)
open Obelisk.Readings.MixedWrites.Persistent (V F xor)
open ObeliskV6.Bridges.ExchangeSelectors.Return (X)
set_option maxHeartbeats 8000000
set_option maxRecDepth 5000
variable {I : Type} {k : Law} {side : I → Bool} {P : V → Prop}

inductive Edit (k : Law) (P : V → Prop) : X → X → Prop where
 | stay (x) : Edit k P x x
 | write (x v) (ok : P v) : Edit k P x (k.add x v)
 | back {x y} : Edit k P x y → Edit k P y x
 | seq {x y z} : Edit k P x y → Edit k P y z → Edit k P x z

def Compatible (k : Law) (P : V → Prop) (s t : Board I) := ∀ i, Edit k P (s i) (t i)
def Pair (side : I → Bool) (P : V → Prop) (s : Board I) (i j : I) :=
  Opp side i j ∧ (s i).1 ≠ 0 ∧ (s j).1 ≠ 0 ∧
    ∀ v, P v → v = (s i).1 ∨ v = (s j).1 ∨ v = cmd s i j
def Has (side : I → Bool) (P : V → Prop) (s : Board I) := ∃ i j, Pair side P s i j
def Small (I : Type) := ∃ is : List I, ∀ i, i ∈ is

theorem pairEq {s t : Board I} {i j : I} (h : Pair side P s i j)
    (hi : t i = s i) (hj : t j = s j) : Pair side P t i j := by
  simpa only [Pair,cmd,hi,hj] using h

variable [DecidableEq I]
theorem external (room : Room side) (s : Board I) {i j d : I}
    (pair : Pair side P s i j) (di : d ≠ i) (dj : d ≠ j)
    {v : V} (hv : P v) : Walk k side s (add k s d v) := by
  obtain ⟨o,a,b,letters⟩ := pair
  rcases letters v hv with e|e|e
  · exact firstLetter s room o di dj e.symm rfl (e.symm ▸ a) b
  · exact firstLetter s room (Ne.symm o : Opp side j i) dj di e.symm rfl (e.symm ▸ b) a
  · exact step s o di dj e.symm

theorem editSite (room : Room side) (s : Board I) {i j d : I}
    (pair : Pair side P s i j) (di : d ≠ i) (dj : d ≠ j)
    {x y : X} (h : Edit k P x y) :
    Walk k side (put s d x) (put s d y) := by
  induction h with
  | stay => exact .stay _
  | back _ ih => exact reverse ih
  | seq _ _ a b => exact .join a b
  | write x v ok =>
    have p : Pair side P (put s d x) i j := pairEq pair (away _ _ _ (Ne.symm di)) (away _ _ _ (Ne.symm dj))
    have e : add k (put s d x) d v = put s d (k.add x v) := by
      funext l; by_cases hl : l = d <;> simp [hl,add]
    rw [← e]
    exact external room _ p di dj ok

theorem fixed (small : Small I) (room : Room side) {s t : Board I} {i j : I}
    (pair : Pair side P s i j) (eqi : s i = t i) (eqj : s j = t j)
    (h : Compatible k P s t) : Walk k side s t := by
  obtain ⟨is,all⟩ := small
  have out : ∀ d, d ∉ is → s d = t d := fun d nd => (nd (all d)).elim
  clear all
  induction is generalizing s with
  | nil =>
    have ht : s = t := funext fun d => out d (by simp)
    rw [ht]; exact .stay _
  | cons d ds ih =>
    by_cases already : s d = t d
    · apply ih pair eqi eqj h
      intro l nl
      by_cases z : l = d
      · exact z.symm ▸ already
      · exact out l (by simp [z,nl])
    have di : d ≠ i := fun z => already (z.symm ▸ eqi)
    have dj : d ≠ j := fun z => already (z.symm ▸ eqj)
    have a := editSite room s pair di dj (h d)
    have h0 : put s d (s d) = s := by funext l;by_cases hl : l = d <;> simp [hl]
    rw [h0] at a
    apply Walk.join a
    have p : Pair side P (put s d (t d)) i j := pairEq pair (away _ _ _ (Ne.symm di)) (away _ _ _ (Ne.symm dj))
    apply ih p ((away _ _ _ (Ne.symm di)).trans eqi) ((away _ _ _ (Ne.symm dj)).trans eqj)
    · intro l
      by_cases e : l = d
      · rw [e,here]; exact .stay _
      · rw [away _ _ _ e]; exact h l
    · intro l nl
      by_cases e : l = d
      · rw [e,here]
      · rw [away _ _ _ e]; exact out l (by simp [nl,e])

theorem disjointWalk (small : Small I) (room : Room side) {s t : Board I} {i j l r : I}
    (p : Pair side P s i j) (q : Pair side P t l r)
    (li : l ≠ i) (lj : l ≠ j) (ri : r ≠ i) (rj : r ≠ j)
    (h : Compatible k P s t) : Walk k side s t := by
  let m := fun d => if d = i ∨ d = j then s d else t d
  have a : Compatible k P s m := by
    intro d; unfold m; split
    · exact .stay _
    · exact h d
  have b : Compatible k P t m := by
    intro d; unfold m; split
    · exact .back (h d)
    · exact .stay _
  exact .join (fixed small room p (by simp [m]) (by simp [m]) a)
    (reverse (fixed small room q (by simp [m,li,lj]) (by simp [m,ri,rj]) b))

def Closed (P : V → Prop) := ∀ x y, (x = 0 ∨ P x) → P y → x ≠ y → P (xor x y)
def Inside (P : V → Prop) (s : Board I) := ∀ i, (s i).1 = 0 ∨ P (s i).1

omit [DecidableEq I] in
theorem newSite (k : Law) (closed : Closed P) {x : X} {v : V}
    (hx : x.1 = 0 ∨ P x.1) (hv : P v) : ∃ y, Edit k P x y ∧ y.1 = v := by
  by_cases h : x.1 = v
  · exact ⟨x,.stay _,h⟩
  refine ⟨k.add x (xor x.1 v),.write _ _ (closed _ _ hx hv h),?_⟩
  rw [k.showAdd]
  exact (by decide : ∀ a b : V, xor a (xor a b) = b) _ _

-- Move through a temporary pair disjoint from both the original pair and
-- the eventual pair. Neither pair is required to survive the given batch.
theorem assemble (small : Small I) (room : Room side) {s t : Board I}
    (closed : Closed P) (inside : Inside P s) (p : Has side P s) (q : Has side P t)
    (h : Compatible k P s t) : Walk k side s t := by
  obtain ⟨i,j,p⟩ := p
  obtain ⟨l,r,q⟩ := q
  have fresh (b : Bool) : ∃ u, side u = b ∧ u ≠ i ∧ u ≠ j ∧ u ≠ l ∧ u ≠ r := by
    obtain ⟨u,hu,ha,hb⟩ := room b (if side i = b then i else j) (if side l = b then l else r)
    have a := p.1
    have c := q.1
    unfold Opp at a c
    refine ⟨u,hu,?_,?_,?_,?_⟩ <;> intro e <;> subst u <;> simp_all
  obtain ⟨u,hu,ui,uj,ul,ur⟩ := fresh (side i)
  obtain ⟨v,hv,vi,vj,vl,vr⟩ := fresh (side j)
  have uv : Opp side u v := by unfold Opp;rw [hu,hv];exact p.1
  obtain ⟨a,ha,ea⟩ := newSite k closed (inside u) ((inside i).resolve_left p.2.1)
  obtain ⟨b,hb,eb⟩ := newSite k closed (inside v) ((inside j).resolve_left p.2.2.1)
  let m := put (put s u a) v b
  have mu : (m u).1 = (s i).1 := by simp [m,apart uv,ea]
  have mv : (m v).1 = (s j).1 := by simp [m,eb]
  have mp : Pair side P m u v := by
    refine ⟨uv,?_,?_,?_⟩
    · rw [mu];exact p.2.1
    · rw [mv];exact p.2.2.1
    · simp only [cmd,mu,mv];exact p.2.2.2
  have a1 : Compatible k P s m := by
    intro d
    by_cases h1 : d = v
    · subst d; simp only [m,here]; exact hb
    by_cases h2 : d = u
    · subst d; simp only [m,away _ _ _ h1,here]; exact ha
    · simp only [m,away _ _ _ h1,away _ _ _ h2];exact .stay _
  have a2 : Compatible k P t m := fun d => .seq (.back (h d)) (a1 d)
  exact .join (disjointWalk small room p mp ui uj vi vj a1)
    (reverse (disjointWalk small room q mp ul ur vl vr a2))
