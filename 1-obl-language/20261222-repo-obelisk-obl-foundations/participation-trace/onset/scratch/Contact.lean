import Reconstruction
open Reconstruction
namespace Endogenous
variable {V : Type} [DecidableEq V] {G : Graph V}

def Leaf (e : Move G) := ∀ z, G.edge e.src z = true → z = e.dst

theorem response (e f : Move G) (leaf : Leaf f) (diff : e.src ≠ f.src)
    (apart : G.edge e.src f.src = false) :
    turn G.edge (rev e) e.src f.src = true ↔ e.dst = f.dst := by
  simp only [turn,rev,ite_eq_right diff,ite_true,apart,Bool.false_xor]
  rw [G.symm]
  exact ⟨fun h => leaf _ h, fun h => h.symm ▸ f.ok⟩

theorem fan (p : Move G) (c : V) (n : c ≠ p.dst) :
    turn G.edge p c p.dst ≠ G.edge c p.dst ↔ G.edge c p.src = true := by
  rw [G.symm c p.src]
  simp only [turn,ite_eq_right n,ite_true]
  cases G.edge c p.dst <;> cases G.edge p.src c <;> decide

theorem useContact (p : Move G) (c : V) (n : c ≠ p.dst)
    (apart : G.edge c p.dst = false) (linked : G.edge c p.src = true)
    (H : Graph V) (step : H.edge = turn G.edge p) :
    ∃ q : Move H, q.src = c ∧ q.dst = p.dst ∧
      H.edge p.dst p.src = true ∧ H.edge c p.src = true ∧
      turn H.edge q p.dst p.src = false ∧
      turn H.edge q c p.dst = true ∧ turn H.edge q c p.src = true := by
  have a := distinct p
  have b : c ≠ p.src := by
    intro e
    rw [e,G.loop] at linked
    contradiction
  have enabled : H.edge c p.dst = true := by
    rw [step]
    have t := (fan p c n).mpr linked
    rw [apart] at t
    cases h : turn G.edge p c p.dst with
    | true => rfl
    | false => exact False.elim (t h)
  have old : H.edge p.dst p.src = true := by
    rw [step]
    simp [turn, Ne.symm a, G.loop, (G.symm p.dst p.src).trans p.ok]
  have kept : H.edge c p.src = true := by
    rw [step]
    simp [turn,n,b,a,linked]
  refine ⟨⟨c,p.dst,enabled⟩, rfl, rfl, old, kept, ?_, ?_, ?_⟩
  · simp [turn,Ne.symm a,old,kept]
  · simp [turn,n,enabled,H.loop]
  · simp [turn,b,n,a,kept]

structure Trial (G : Graph V) where
  e : Move G
  f : Move G
  leaf : Leaf f
  diff : e.src ≠ f.src
  apart : G.edge e.src f.src = false

def signal (t : Trial G) := turn G.edge (rev t.e) t.e.src t.f.src
def shared (t : Trial G) := t.e.dst = t.f.dst

theorem uniform : Reads (signal (G := G)) shared := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y eq
  apply propext
  exact (response x.e x.f x.leaf x.diff x.apart).symm.trans
    ((iff_of_eq (congrArg (fun b => b = true) eq)).trans
    (response y.e y.f y.leaf y.diff y.apart))
end Endogenous
#print axioms Endogenous.response
#print axioms Endogenous.fan
#print axioms Endogenous.useContact
#print axioms Endogenous.uniform

namespace Endogenous
variable {V : Type} [DecidableEq V] {G : Graph V}

theorem fork (e f : Move G) (src : e.src = f.src) (ne : e.dst ≠ f.dst)
    (two : ∀ z, G.edge e.src z = true → z = e.dst ∨ z = f.dst) :
    turn G.edge e = turn G.edge f := by
  have other : G.edge e.src f.dst = true := src.symm ▸ f.ok
  have zero : ∀ z, z ≠ e.dst → z ≠ f.dst → G.edge e.src z = false := by
    intro z d k
    cases h : G.edge e.src z with
    | false => rfl
    | true => exact False.elim ((two z h).elim d k)
  funext x y
  by_cases a : x = e.dst
  · subst x
    by_cases b : y = e.dst
    · simp [turn,b]
    by_cases c : y = f.dst
    · simp [turn,c,ne,← src,e.ok,other]
    simp [turn,ne,c,zero y b c,Ne.symm b]
  by_cases b : x = f.dst
  · subst x
    by_cases c : y = e.dst
    · simp [turn,c,Ne.symm ne,← src,e.ok,other]
    by_cases d : y = f.dst
    · simp [turn,d]
    simp [turn,Ne.symm ne,c,← src,zero y c d,Ne.symm d]
  simp [turn,a,b,← src,zero x a b]

theorem lostUse (e f : Move G) (src : e.src = f.src) (ne : e.dst ≠ f.dst)
    (two : ∀ z, G.edge e.src z = true → z = e.dst ∨ z = f.dst) :
    let out := fun b : Bool => if b then turn G.edge e else turn G.edge f
    ¬ Reads out id ∧ Reads (fun b => (out b,b)) id := by
  intro out
  constructor
  · intro h
    have same : out false = out true := (fork e f src ne two).symm
    have bad : false = true := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h false true same
    contradiction
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro a b eq
    exact congrArg Prod.snd eq
end Endogenous
#print axioms Endogenous.fork
#print axioms Endogenous.lostUse
