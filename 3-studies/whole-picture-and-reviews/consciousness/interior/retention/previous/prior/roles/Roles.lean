import Reconstruction
open Reconstruction
namespace Roles
variable {V : Type} {G : Graph V}

def sufficient {R : Type} (G : Graph V) (f : V → R) :=
  Reads f G.edge

theorem minimal {R : Type} (f : V → R) :
    sufficient G f ↔ ∀ i j, f i = f j → G.edge i = G.edge j := by
  exact Obelisk.recovery_iff_constant_on_fibres _ _

def joined (G : Graph V) (a b : V) := fun i => G.edge b i ^^ G.edge a i

variable [DecidableEq V]
def change (e : Move G) (v : V → Bool) (i : V) :=
  if i = e.dst then v i ^^ v e.src else v i
def raw (e : Move G) (x : V) :=
  if x = e.dst then joined G e.src e.dst else G.edge x

theorem twice (e : Move G) (v : V → Bool) : change e (change e v) = v := by
  funext x
  by_cases a : x = e.dst <;> simp [change,distinct e,a]

theorem transport (e : Move G) (x : V) :
    turn G.edge e x = change e (raw e x) := by
  funext y
  by_cases a : x = e.dst
  · subst x
    by_cases c : y = e.dst
    · subst y
      simp [turn,change,raw,joined,G.loop,e.ok,(G.symm _ _).trans e.ok]
    simp [turn,change,raw,joined,c,Ne.symm c]
  by_cases b : y = e.dst
  · subst y
    simp [turn,change,raw,a,G.symm x e.src]
  by_cases c : x = y
  · subst y
    simp [turn,change,raw,a,G.loop]
  simp [turn,change,raw,a,b,c]

theorem test (e : Move G) (x y : V) :
    turn G.edge e x = turn G.edge e y ↔ raw e x = raw e y := by
  rw [transport,transport]
  constructor
  · intro h
    simpa only [twice] using congrArg (change e) h
  · exact congrArg (change e)

theorem merge (e : Move G) (x : V) (h : x ≠ e.dst) :
    turn G.edge e e.dst = turn G.edge e x ↔ G.edge x = joined G e.src e.dst := by
  rw [test]
  simp [raw,h,eq_comm]

theorem split (e : Move G) (x : V) (h : x ≠ e.dst) (s : G.edge x = G.edge e.dst) :
    turn G.edge e e.dst ≠ turn G.edge e x := by
  intro m
  have k := congrFun ((merge e x h).mp m) e.dst
  simp [s,joined,e.ok,G.loop] at k

theorem noIsolation (e : Move G) (x y : V) (h : G.edge x y = true) :
    ∃ z, turn G.edge e x z = true := by
  by_cases a : x = e.dst
  · subst x
    exact ⟨e.src,by simp [turn,Ne.symm (distinct e),G.loop,(G.symm _ _).trans e.ok]⟩
  by_cases b : G.edge x e.src = true
  · exact ⟨e.src,by rw [transport];simp [raw,change,a,distinct e,b]⟩
  have f : G.edge x e.src = false := by cases c : G.edge x e.src <;> simp_all
  exact ⟨y,by rw [transport];simp [raw,change,a,h,f]⟩
end Roles
#print axioms Roles.minimal
#print axioms Roles.test
#print axioms Roles.merge
#print axioms Roles.split
#print axioms Roles.noIsolation

namespace Roles
open Reconstruction
variable {V : Type} [DecidableEq V] {G : Graph V}

theorem unchanged (e : Move G) (x y : V) (a : x ≠ e.dst) (b : y ≠ e.dst) :
    turn G.edge e x = turn G.edge e y ↔ G.edge x = G.edge y := by
  rw [test]
  simp [raw,a,b]

def alone (r : Rel V) (x : V) := ∀ y, y ≠ x → r y ≠ r x

theorem uniqueAfter (e : Move G) :
    alone (turn G.edge e) e.dst ↔ ∀ x, G.edge x ≠ joined G e.src e.dst := by
  constructor
  · intro h x k
    by_cases a : x = e.dst
    · subst x
      have u := congrFun k e.dst
      simp [joined,G.loop,e.ok] at u
    exact h x a ((merge e x a).mpr k).symm
  · intro h x a k
    exact h x ((merge e x a).mp k.symm)

-- Two vertices match both now and after every one-step intervention.
def stablePair (G : Graph V) (x y : V) :=
  G.edge x = G.edge y ∧ ∀ e : Move G, turn G.edge e x = turn G.edge e y

theorem enduring (x y : V) (n : x ≠ y) :
    stablePair G x y ↔ (∀ z, G.edge x z = false) ∧ (∀ z, G.edge y z = false) := by
  constructor
  · rintro ⟨s,h⟩
    have iso : ∀ z, G.edge x z = false := by
      intro z
      cases k : G.edge x z with
      | false => rfl
      | true =>
        let e : Move G := ⟨z,x,(G.symm z x).trans k⟩
        exact False.elim (split e y (Ne.symm n) s.symm (h e))
    exact ⟨iso, by rw [← s]; exact iso⟩
  · rintro ⟨a,b⟩
    have s : G.edge x = G.edge y := funext fun z => (a z).trans (b z).symm
    refine ⟨s,fun e => ?_⟩
    have u : x ≠ e.dst := by
      intro h
      subst x
      have p := (G.symm e.dst e.src).trans e.ok
      rw [a] at p
      contradiction
    have v : y ≠ e.dst := by
      intro h
      subst y
      have p := (G.symm e.dst e.src).trans e.ok
      rw [b] at p
      contradiction
    exact (unchanged e x y u v).mpr s
end Roles
#print axioms Roles.enduring
#print axioms Roles.uniqueAfter

namespace Roles
open Reconstruction
variable {V : Type} {G : Graph V}
-- Interfaces with an interchangeable pair of participants must preserve every entry.
theorem bilateral {R : Type} {f : V → R} (h : sufficient G f)
    {i j u v : V} (a : f i = f j) (b : f u = f v) :
    G.edge i u = G.edge j v := by
  have same := (minimal f).mp h
  rw [same i j a,G.symm j u,same u v b,G.symm]

variable [DecidableEq V]
def futureRead (G : Graph V) (i : V) :=
  (G.edge i,fun e : Move G => turn G.edge e i)

theorem tomorrow {R : Type} (f : V → R) :
    Reads f (futureRead G) ↔
    ∀ i j, f i = f j → i ≠ j →
      (∀ z, G.edge i z = false) ∧ (∀ z, G.edge j z = false) := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h i j p n
    have eq := h i j p
    apply (enduring i j n).mp
    exact ⟨congrArg Prod.fst eq,fun e => congrFun (congrArg Prod.snd eq) e⟩
  · intro h i j p
    by_cases n : i = j
    · rw [n]
    have s := (enduring i j n).mpr (h i j p n)
    exact Prod.ext s.1 (funext s.2)
end Roles
#print axioms Roles.bilateral
#print axioms Roles.tomorrow
