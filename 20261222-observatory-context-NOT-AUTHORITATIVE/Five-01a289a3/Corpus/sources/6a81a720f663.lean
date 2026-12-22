import Closure

namespace Maintenance
open Obelisk Obelisk.One
variable {P : Type} {H : Op P}

noncomputable def vote (H : Op P) (u a b c : P) : P :=
  s H a u (s H b (s H a (s H a u b) c) a)

noncomputable def restore (H : Op P) (u v a b c : P) : P :=
  vote H v (vote H u a b c) b c

variable (h : Axiom H) (room : Room P)
include h room

theorem fixL (a b : P) : s H a b a = a := by
  by_cases e : a = b
  · subst b; simp [s]
  exact ((axiom_iff H).mp h).anchor room _ _ e

theorem fixR (a b : P) : s H a b b = b :=
  (((axiom_iff H).mp h).sym _ _ _).trans (fixL h room b a)

theorem left (a c u : P) : vote H u a a c = a := by
  unfold vote
  rw [fixL h room,fixL h room]

theorem outer (a b u : P) : vote H u a b a = a := by
  unfold vote
  rw [fixL h room,fixR h room,fixL h room]

theorem right {a b u : P} (ab : a ≠ b) (ua : u ≠ a) (ub : u ≠ b) :
    vote H u a b b = b := by
  have k := (axiom_iff H).mp h
  let d := s H a u b
  have ad : a ≠ d := by
    intro e
    have t := congrArg (s H a u) e
    unfold d at t
    rw [fixL h room,k.twice] at t
    exact ab t
  have db : d ≠ b := (Intermediate.active h room a u b).mpr ⟨ua.symm,ab,ub⟩
  have move := (Intermediate.active h room a d b).mpr ⟨ad,ab,db⟩
  have back : s H b (s H a d b) a = d :=
    (k.exchange room).reciprocal ad move.symm rfl
  change s H a u (s H b (s H a d b) a) = b
  rw [back]
  exact k.twice a u b

theorem fallback {a b u : P} (ab : a ≠ b) (ub : u ≠ b) :
    vote H u a b b = a ∨ vote H u a b b = b := by
  by_cases e : u = a
  · subst u
    left
    unfold vote
    simp only [show s H a a b = b by simp [s],fixR h room]
    simp [s]
  exact Or.inr (right h room ab e ub)

theorem outlier {u v b : P} (uv : u ≠ v) (ub : u ≠ b) (vb : v ≠ b) (a : P) :
    restore H u v a b b = b := by
  unfold restore
  by_cases e : a = b
  · subst a; rw [left h room,left h room]
  by_cases ua : u = a
  · have va : v ≠ a := fun k => uv (ua.trans k.symm)
    rcases fallback h room e ub with t|t
    · rw [t,right h room e va vb]
    · rw [t,left h room]
  rw [right h room e ua ub,left h room]

theorem restore_left (u v a c : P) : restore H u v a a c = a := by
  unfold restore
  rw [left h room,left h room]

theorem restore_outer (u v a b : P) : restore H u v a b a = a := by
  unfold restore
  rw [outer h room,outer h room]

abbrev Cell (P : Type) := Fin 4 → P

noncomputable def heal (H : Op P) (a b c : Cell P) : Cell P :=
  fun i => restore H (b (i+1)) (b (i+2)) (a i) (b i) (c i)

theorem heals {p : Cell P} (distinct : Function.Injective p) (a b c : Cell P)
    (ok : (a = p ∧ b = p) ∨ (a = p ∧ c = p) ∨ (b = p ∧ c = p)) :
    heal H a b c = p := by
  funext i
  unfold heal
  rcases ok with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · exact restore_left h room _ _ _ _
  · exact restore_outer h room _ _ _ _
  · apply outlier h room
    · exact distinct.ne (by revert i; decide)
    · exact distinct.ne (by revert i; decide)
    · exact distinct.ne (by revert i; decide)

structure Trial (P : Type) where
  p : Cell P
  distinct : Function.Injective p
  a : Cell P
  b : Cell P
  c : Cell P
  ok : (a = p ∧ b = p) ∨ (a = p ∧ c = p) ∨ (b = p ∧ c = p)

theorem recover :
    Visibility.Rec (fun t : Trial P => (t.a,t.b,t.c)) Trial.p := by
  rw [Visibility.Rec, Obelisk.recovery_iff_constant_on_fibres]
  intro s t eq
  rw [← heals h room s.distinct s.a s.b s.c s.ok,
      ← heals h room t.distinct t.a t.b t.c t.ok]
  exact congrArg (fun z : Cell P × Cell P × Cell P => heal H z.1 z.2.1 z.2.2) eq

#print axioms outlier
#print axioms heals
#print axioms recover
end Maintenance

namespace Maintenance
open Obelisk Obelisk.One
variable {P : Type} {H : Op P}

/-- One read-only control word supplies the involution for each buffer slot. -/
noncomputable def pulse (H : Op P) (p out : Cell P) : Cell P :=
  fun i => s H (p (i+2)) (s H (p (i+1)) (p i) (p (i+2))) (out i)

def shifted (p : Cell P) : Cell P := fun i => p (i+1)

theorem pulse_twice (h : Axiom H) (p out : Cell P) :
    pulse H p (pulse H p out) = out := by
  funext i
  exact ((axiom_iff H).mp h).twice _ _ _

theorem pulse_shift (h : Axiom H) (room : Room P) {p : Cell P}
    (distinct : Function.Injective p) : pulse H p (shifted p) = p := by
  funext i
  have a : p (i+1) ≠ p i := distinct.ne (by fin_cases i <;> decide)
  have b : p (i+1) ≠ p (i+2) := distinct.ne (by fin_cases i <;> decide)
  have c : p i ≠ p (i+2) := distinct.ne (by fin_cases i <;> decide)
  have d := (Intermediate.active h room _ _ _).mpr ⟨a,b,c⟩
  exact (((axiom_iff H).mp h).exchange room).reciprocal a d.symm rfl

theorem clean (h : Axiom H) (room : Room P) (t : Trial P) :
    pulse H (heal H t.a t.b t.c) (shifted t.p) = t.p := by
  rw [heals h room t.distinct _ _ _ t.ok]
  exact pulse_shift h room t.distinct

/-- A reversible transformation fixing all healthy states cannot absorb any
    other state into that set. -/
theorem noAbsorb {X : Type} (F : X → X) (inj : Function.Injective F)
    (healthy : X → Prop) (fixed : ∀ x, healthy x → F x = x)
    (x : X) (hx : healthy (F x)) : healthy x := by
  have eq : F x = x := inj (fixed (F x) hx)
  rwa [← eq]

/-- If the restored output has only the healthy state and a remainder, the
    latter must distinguish all inputs with the same healthy state. -/
theorem resetCost {R : Type} (remnant : Trial P → R) :
    Visibility.Rec (fun t : Trial P => (t.p,remnant t))
      (fun t => (t.a,t.b,t.c)) ↔
      ∀ s t : Trial P, s.p = t.p → remnant s = remnant t →
        (s.a,s.b,s.c) = (t.a,t.b,t.c) := by
  rw [Visibility.Rec, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro f s t hp hr
    exact f s t (Prod.ext hp hr)
  · intro f s t e
    exact f s t (congrArg Prod.fst e) (congrArg Prod.snd e)

#print axioms pulse_twice
#print axioms clean
#print axioms noAbsorb
#print axioms resetCost
end Maintenance

namespace Maintenance
open Obelisk Obelisk.One
variable {P : Type} {H : Op P}

/-- All four buffer slots start at the same shared port. -/
def aux : Fin 4 → Fin 4 := ![1,2,3,1]

noncomputable def broadcast (H : Op P) (p out : Cell P) : Cell P :=
  fun i => let u := p 0
           let r := p (aux i)
           s H r (s H u (p i) r) (out i)

theorem broadcast_twice (h : Axiom H) (p out : Cell P) :
    broadcast H p (broadcast H p out) = out := by
  funext i
  exact ((axiom_iff H).mp h).twice _ _ _

theorem fromPole (h : Axiom H) (room : Room P) (t : Trial P) :
    broadcast H (heal H t.a t.b t.c) (fun _ => t.p 0) = t.p := by
  rw [heals h room t.distinct _ _ _ t.ok]
  funext i
  by_cases e : i = 0
  · subst i
    simp [broadcast,s]
  have a := t.distinct.ne (Ne.symm e)
  have b : t.p 0 ≠ t.p (aux i) := t.distinct.ne (by fin_cases i <;> decide)
  have c : t.p i ≠ t.p (aux i) := t.distinct.ne (by fin_cases i <;> decide)
  have d := (Intermediate.active h room _ _ _).mpr ⟨a,b,c⟩
  exact (((axiom_iff H).mp h).exchange room).reciprocal a d.symm rfl

#print axioms broadcast_twice
#print axioms fromPole
end Maintenance
