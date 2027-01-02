import Inversion
namespace Compatibility
open Succession
open ObeliskV6.Bridges.ExchangeSelectors (a b c)
open ObeliskV6.Bridges.ExchangeSelectors.Return (Reads state)
def full : Meet := unpack abc
def seed (i : Bool) : Meet :=
  if i then ⟨state 0,state b,state c⟩ else ⟨state a,state 0,state c⟩
def policy (p : T → Bool) := fun s => p (pack s)
def restores (p : T → Bool) (i : Bool) :=
  eight regular (policy p) (seed i) = seed i

theorem startOK : Triangle full := by
  unfold Triangle Joint Full
  decide

theorem incoming (i : Bool) : seed i = previous regular full i ∧
    Waiting (seed i) i ∧ fire regular i (seed i) = full := by
  have e : seed i = previous regular full i := by cases i <;> rfl
  rw [e]
  exact ⟨rfl,predecessor regular startOK.1 i⟩

theorem restoreIff {p : T → Bool} (h : Steady p) (i : Bool) :
    restores p i ↔ i = !(p abc) := by
  unfold restores
  rw [(incoming i).1]
  exact (returned (forced.mpr (autonomous h)) startOK i).trans
    (half regular (policy p) startOK.1 i)

theorem oppositeReturn (u i : Bool) : restores (permits u) i ↔ i = u := by
  rw [restoreIff (candidates u).2.2, (generated.2.2.2.2.2 u).1,Bool.not_not]

theorem exchangeForcesMotion {p : T → Bool} (h : Slides p) (e : Anonymous p)
    (unit : p (base false) = true) : Steady p := by
  obtain ⟨u,w⟩ := identityEnough h e unit
  intro s a' i
  have v : ok (flip s i) := by
    obtain ⟨x,y,z⟩ := s
    exact (by decide +kernel : ∀ x y z, ok ⟨x,y,z⟩ → ∀ i, ok (flip ⟨x,y,z⟩ i)) x y z a' i
  rw [w _ v,w _ a',(candidates u).2.2 _ a']

theorem launchDetermines {p : T → Bool} (h : Slides p) (e : Anonymous p)
    (unit : p (base false) = true) (i : Bool) :
    restores p i ↔ ∀ s, ok s → p s = permits i s := by
  obtain ⟨u,w⟩ := identityEnough h e unit
  rw [restoreIff (exchangeForcesMotion h e unit),w abc generated.1,
      (generated.2.2.2.2.2 u).1,Bool.not_not]
  constructor
  · intro d;rw [d];exact w
  · intro d
    have v := (d abc generated.1).symm.trans (w abc generated.1)
    rw [(generated.2.2.2.2.2 i).1,(generated.2.2.2.2.2 u).1] at v
    exact (by decide : ∀ x y : Bool, (!x) = (!y) → x = y) i u v

theorem launchProduct {p : T → Bool} (h : Slides p) (e : Anonymous p)
    (unit : p (base false) = true) :
    restores p false ↔ ∀ s, ok s → p s = hand (unpack s) := by
  rw [restoreIff (exchangeForcesMotion h e unit),forceOrder h e unit]
  cases p abc <;> decide

theorem arrivalBit {Y : Type} (obs : Meet → Y) :
    let record := fun i => obs (fire regular i (seed i))
    let profile := fun i => fun s : {s : T // ok s} => permits i s.val
    ¬ Reads record profile ∧ Reads (fun i => (record i,i)) profile ∧
    ∀ (Z : Type) (tag : Bool → Z), Reads (fun i => (record i,tag i)) profile →
      tag true ≠ tag false := by
  intro record profile
  have d : profile true ≠ profile false := by
    intro h
    exact (by decide : permits true abc ≠ permits false abc)
      (congrFun h ⟨abc,generated.1⟩)
  have same : record true = record false := by simp only [record,(incoming _).2.2]
  refine ⟨fun h => d ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ same),?_,?_⟩
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i j v;exact congrArg profile (congrArg Prod.snd v)
  · intro Z tag h eq
    exact d ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ (Prod.ext same eq))
