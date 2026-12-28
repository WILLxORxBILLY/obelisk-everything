import Relay
import Maintenance
namespace Mutual
open Obelisk.One Intermediate Relay Visibility
variable {P : Type} {H : Op P}

noncomputable def third (H : Op P) (a : Cell P) : Cell P :=
  ![s H (a 2) (a 3) (a 1), s H (a 2) (a 3) (a 0),
    s H (a 0) (a 1) (a 3), s H (a 0) (a 1) (a 2)]

noncomputable def fix (H : Op P) (a b : Cell P) : Cell P :=
  fun i => Maintenance.restore H (a (i+1)) (a (i+2)) (a i) (b i) (third H a i)

def Fault (p a b : Cell P) :=
  ∃ j, (a = p ∧ ∀ i, i ≠ j → b i = p i) ∨
       (b = p ∧ ∀ i, i ≠ j → a i = p i)

theorem predict {p a : Cell P} (g : Good H p) (i : Fin 4)
    (same : ∀ j, j ≠ i → a j = p j) : third H a i = p i := by
  obtain ⟨l,r,u,v,_,_⟩ := g
  fin_cases i
  · change s H (a 2) (a 3) (a 1) = p 0
    rw [same 2 (by decide),same 3 (by decide),same 1 (by decide),v]
  · change s H (a 2) (a 3) (a 0) = p 1
    rw [same 2 (by decide),same 3 (by decide),same 0 (by decide),u]
  · change s H (a 0) (a 1) (a 3) = p 2
    rw [same 0 (by decide),same 1 (by decide),same 3 (by decide),r]
  · change s H (a 0) (a 1) (a 2) = p 3
    rw [same 0 (by decide),same 1 (by decide),same 2 (by decide),l]

theorem correct (h : Axiom H) (room : Room P) {p a b : Cell P}
    (g : Good H p) (inj : Function.Injective p) (f : Fault p a b) :
    fix H a b = p := by
  funext i
  unfold fix
  obtain ⟨j,⟨rfl,_⟩|⟨rfl,e⟩⟩ := f
  · rw [predict g i (fun _ _ => rfl), Maintenance.restore_outer h room]
  · by_cases ij : i = j
    · subst j
      have x : i+1 ≠ i := by fin_cases i <;> decide
      have y : i+2 ≠ i := by fin_cases i <;> decide
      rw [predict g i e,e _ x,e _ y]
      exact Maintenance.outlier h room (inj.ne (by fin_cases i <;> decide)) (inj.ne x) (inj.ne y) _
    · rw [e i ij,Maintenance.restore_left h room]

noncomputable def tick (H : Op P) (a b : Cell P) :=
  run H (fix H a b) [false,true]

theorem healthy (h : Axiom H) (room : Room P) {p a b : Cell P}
    (g : Good H p) (inj : Function.Injective p) (f : Fault p a b) :
    let q := tick H a b
    Good H q ∧ (∀ i, q i ≠ p i) ∧ diagram H q = diagram H p ∧
    tick H q q = p := by
  unfold tick
  rw [correct h room g inj f]
  have e := closes h room g [false,true]
  have m : Function.Injective (run H p [false,true]) := by
    rw [e.1]
    exact inj.comp (show Function.Injective (route [false,true]) from by
      intro i j; revert i j; decide)
  refine ⟨e.2,?_,blind h p _,?_⟩
  · intro i
    rw [e.1]
    exact inj.ne (show route [false,true] i ≠ i from by revert i; decide)
  · rw [correct h room e.2 m ⟨0,Or.inl ⟨rfl,fun _ _ => rfl⟩⟩]
    exact (roundTrip h room g).2

theorem syndrome {p a b : Cell P} (f : Fault p a b) :
    a = b ↔ a = p ∧ b = p := by
  obtain ⟨_,⟨rfl,_⟩|⟨rfl,_⟩⟩ := f <;> simp [eq_comm]

end Mutual

namespace Mutual
open Obelisk.One Intermediate Relay Visibility
variable {P : Type} {H : Op P}
structure Trial (H : Op P) where
  p : Cell P
  a : Cell P
  b : Cell P
  g : Good H p
  inj : Function.Injective p
  f : Fault p a b

def readSide (i : Fin 4) (t : Trial H) :=
  (t.a 0,t.b 0,t.a 1,t.b 1,t.a i,t.b i)

noncomputable def ask (i : Fin 4) (t : Trial H) : Prop := third H t.a i = t.a i

open Classical in
theorem bit (i : Fin 4) (t : Trial H) :
    (if _ : ask i t then t.a i else t.b i) = t.p i := by
  obtain ⟨p,a,b,g,_,f⟩ := t
  change (if _ : third H a i = a i then a i else b i) = p i
  obtain ⟨j,⟨rfl,_⟩|⟨rfl,e⟩⟩ := f
  · rw [predict g i (fun _ _ => rfl)]
    simp
  · by_cases ij : i = j
    · subst j
      rw [predict g i e]
      split <;> grind
    · rw [e i ij]
      simp

theorem upper (H : Op P) (i : Fin 4) :
    Rec (fun t : Trial H => (readSide i t, ask i t)) (fun t => t.p i) := by
  rw [Rec, Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  simp only [readSide,Prod.mk.injEq] at e
  rw [← bit i x, ← bit i y, e.2,e.1.2.2.2.2.1,e.1.2.2.2.2.2]

theorem fork (h : Axiom H) (room : Room P) {p : Cell P}
    (g : Good H p) (inj : Function.Injective p) (i : Fin 4) (priv : i = 2 ∨ i = 3) :
    ∃ x y : Trial H, readSide i x = readSide i y ∧ x.p i ≠ y.p i := by
  let q := p ∘ perm false
  have eq : Function.Injective q := inj.comp (show Function.Injective (perm false) from by
    intro a b; revert a b; decide)
  let x : Trial H := ⟨p,p,Function.update p i (q i),g,inj,
    ⟨i,Or.inl ⟨rfl,fun j e => Function.update_of_ne e _ _⟩⟩⟩
  let y : Trial H := ⟨q,Function.update q i (p i),q,(step h room g false).2,eq,
    ⟨i,Or.inr ⟨rfl,fun j e => Function.update_of_ne e _ _⟩⟩⟩
  refine ⟨x,y,?_,?_⟩
  · have a : (0 : Fin 4) ≠ i := by omega
    have b : (1 : Fin 4) ≠ i := by omega
    simp only [readSide,x,y,Function.update_of_ne a,Function.update_of_ne b,Function.update_self]
    rfl
  · exact inj.ne (show i ≠ perm false i from by rcases priv with rfl|rfl <;> decide)

theorem lower (h : Axiom H) (room : Room P) {p : Cell P}
    (g : Good H p) (inj : Function.Injective p) (i : Fin 4) (priv : i = 2 ∨ i = 3)
    {Y : Type} (extra : Trial H → Y)
    (ok : Rec (fun t => (readSide i t, extra t)) (fun t => t.p i)) :
    ∃ x y, readSide i x = readSide i y ∧ extra x ≠ extra y := by
  rw [Rec, Obelisk.recovery_iff_constant_on_fibres] at ok
  obtain ⟨x,y,same,ne⟩ := fork h room g inj i priv
  exact ⟨x,y,same,fun e => ne (ok x y (Prod.ext same e))⟩
end Mutual

namespace Mutual
open Obelisk.One Intermediate Relay Visibility
variable {P : Type} {H : Op P}

theorem alone (h : Axiom H) (room : Room P) {p : Cell P}
    (g : Good H p) (inj : Function.Injective p) (i : Fin 4) (priv : i = 2 ∨ i = 3) :
    ¬ Rec (readSide (H := H) i) (fun t => t.p i) := by
  rw [Rec, Obelisk.recovery_iff_constant_on_fibres]
  obtain ⟨x,y,e,n⟩ := fork h room g inj i priv
  exact fun ok => n (ok x y e)

def Joint (H : Op P) (R : Cell P → Cell P → Prop) :=
  ∀ u v a b, R (s H u v ∘ a) (s H u v ∘ b) = R a b

theorem transport (R : Cell P → Cell P → Prop) (inv : Joint H R)
    (p : Cell P) (w : List Bool) :
    R (run H p w) (run H p w) = R p p := by
  induction w generalizing p with
  | nil => rfl
  | cons a w ih =>
    rw [run, ih]
    cases a <;> exact inv _ _ p p

theorem visibleRepair (h : Axiom H) (room : Room P) (t : Trial H) :
    let q := tick H t.a t.b
    (∀ R, Joint H R → R t.a t.b = R q q) ↔ t.a = t.p ∧ t.b = t.p := by
  dsimp only
  unfold tick
  rw [correct h room t.g t.inj t.f]
  constructor
  · intro all
    have e : Joint H (fun a b => a = b) := by
      intro u v a b
      have inj : Function.Injective (s H u v) :=
        Function.LeftInverse.injective (show Function.LeftInverse (s H u v) (s H u v)
          from ((axiom_iff H).mp h).twice u v)
      exact propext ⟨fun he => funext fun i => inj (congrFun he i),fun he => by rw [he]⟩
    exact (syndrome t.f).mp (Eq.mpr (all _ e) rfl)
  · rintro ⟨a,b⟩ R inv
    rw [a,b,transport R inv]

#print axioms correct
#print axioms healthy
#print axioms alone
#print axioms lower
#print axioms upper
#print axioms visibleRepair
end Mutual
