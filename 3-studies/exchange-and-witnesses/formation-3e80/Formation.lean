import Core
import Internal
open Orbit Orbit.P Orbit.W
namespace Formation
variable {X : Type} (D : Device X)
def generated := ∀ x, ∃ w, run D.U D.s w = x
theorem leafOnly (x : X) (h : ¬ Core.activeImage D x) (y : X) (w : List P)
    (e : run D.U y w = x) : y = x := by
  induction w generalizing y with
  | nil => exact e
  | cons u w ih =>
    have q := ih (D.U u y) e
    by_cases n : u = D.o y
    · rw [n,D.silent] at q; exact q
    exact (h ⟨u,y,n,q⟩).elim
theorem root [Fintype X] (n : ℕ) (vol : Fintype.card X = 2^n) (g : generated D) :
    ∀ x, ¬ Core.activeImage D x ↔ x = D.s := by
  have f (x) (h : ¬ Core.activeImage D x) : x = D.s := by
    obtain ⟨w,e⟩ := g x
    exact (leafOnly D x h D.s w e).symm
  obtain ⟨y,hy⟩ := Core.unavoidable D n vol
  exact fun x => ⟨f x,fun e => by rw [e,← f y hy]; exact hy⟩
theorem first [Fintype X] (n : ℕ) (vol : Fintype.card X = 2^n) (g : generated D)
    (u : P) (h : u ≠ a) :
    D.s ≠ Core.retractState D D.s ∧ D.U u D.s = D.U u (Core.retractState D D.s) :=
  Core.merger D ((root D n vol g D.s).mpr rfl) u (by rwa [D.init])
theorem silentForever (x : X) (n : ℕ) : run D.U x (List.replicate n (D.o x)) = x := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [List.replicate_succ]
    change run D.U (D.U (D.o x) x) _ = _
    rwa [D.silent]
theorem invariantOnly (p : P) (u : P) (h : T p u = u) : u = p := by
  cases p <;> cases u <;> first | rfl | contradiction
-- F22 future queries. No assumed closure of this family.
variable (Q : X → List P → Bool)
def shift := ∀ u x w, Q (D.U u x) w = Q x (u::w)
theorem zeroExcluded (s : shift D Q) (i : Function.Injective Q)
    (x : X) : ¬ (∀ w, Q x w = false) := by
  intro z
  obtain ⟨u,n⟩ := Core.existsActor (D.o x)
  have e : D.U u x = x := i (by funext w; rw [s,z,z])
  have t := D.view u x
  rw [e] at t
  apply n
  generalize D.o x = p at *
  cases p <;> cases u <;> first | rfl | contradiction
theorem otherExcluded (s : shift D Q) (i : Function.Injective Q)
    (x : X) : ¬ ∃ y, ∀ w, Q y w = (Q x w ^^ Q x w) := by
  rintro ⟨y,e⟩
  apply zeroExcluded D Q s i y
  intro w; rw [e]; cases Q x w <;> rfl
theorem prefixLoss (s : shift D Q) (i : Function.Injective Q)
    (x : X) (l : ¬ Core.activeImage D x) :
    Q x [] ≠ Q (Core.retractState D x) [] := by
  intro e
  obtain ⟨u,h⟩ := Core.existsActor (D.o x)
  apply (Core.merger D l u h).1
  apply i
  funext w
  induction w with
  | nil => exact e
  | cons v w ih =>
    by_cases act : v = D.o x
    · have g : D.U v (Core.retractState D x) = Core.retractState D x := by
        rw [show v = D.o (Core.retractState D x) by rw [Core.same,act],D.silent]
      rw [← s,← s,g,act,D.silent]; exact ih
    · rw [← s,← s,(Core.merger D l v act).2]
#print axioms root
#print axioms first
#print axioms silentForever
#print axioms invariantOnly
#print axioms otherExcluded
#print axioms prefixLoss
end Formation
namespace Formation
open Orbit Orbit.P Orbit.W
variable {X : Type} (D : Device X)
theorem fourOnly [Fintype X] (n : ℕ) (vol : Fintype.card X = 2^n) (g : generated D) :
    Fintype.card X = 4 := by
  have h := first D n vol g b (by decide)
  have m : Merge D := by
    have k := Core.collapse D (x := D.s) (u := b) (by rw [D.init]; decide)
    rw [dichotomy]
    rw [k] at h
    exact h.1
  have r : Function.Bijective (rep D) :=
    ⟨four D ((dichotomy D).mp m),fun x => (reachable D x).mp (g x)⟩
  have q : Function.Bijective Orbit.code :=
    ⟨by intro i j e; apply Orbit.allFour; rw [Orbit.realized,Orbit.realized,e], register⟩
  exact (Fintype.card_congr ((Equiv.ofBijective _ r).symm.trans
    (Equiv.ofBijective _ q))).trans (by decide)
def idle (p : P) : List P → Bool
| [] => true
| u::w => if u = p then idle p w else false
theorem defect (Q : X → List P → Bool) (s : shift D Q) (i : Function.Injective Q)
    (x : X) (l : ¬ Core.activeImage D x) (w : List P) :
    (Q x w ^^ Q (Core.retractState D x) w) = idle (D.o x) w := by
  induction w with
  | nil =>
    have h := prefixLoss D Q s i x l
    generalize Q x [] = p at *
    generalize Q (Core.retractState D x) [] = q at *
    cases p <;> cases q <;> first | contradiction | rfl
  | cons u w ih =>
    rw [idle,← s,← s]
    by_cases h : u = D.o x
    · have g : D.U u (Core.retractState D x) = Core.retractState D x := by
        rw [show u = D.o (Core.retractState D x) by rw [Core.same,h],D.silent]
      rw [g,h,D.silent]; simpa using ih
    · rw [(Core.merger D l u h).2]; simp [h]
theorem symmetricSilence (policy : X → P) (h : ∀ x, T (D.o x) (policy x) = policy x)
    (x : X) : D.U (policy x) x = x := by
  rw [invariantOnly _ _ (h x),D.silent]
#print axioms fourOnly
#print axioms defect
#print axioms symmetricSilence
end Formation
namespace Formation
open Orbit Orbit.P Internal
theorem swapLaw (u : P) (x : Reg) :
    turn A (U u x) = U (T a u) (turn A x) := by
  obtain ⟨i,rfl⟩ := register x
  cases i <;> cases u <;> rfl
theorem anonymous (policy : Reg → P)
    (equiv : ∀ x, policy (turn A x) = T a (policy x)) :
    policy zero = a ∧ policy A = a := by
  exact ⟨invariantOnly a _ (equiv zero).symm, invariantOnly a _ (equiv A).symm⟩
theorem noInverse : ¬ ∃ d : {y // ∃ x, U b x = y} → Reg, ∀ x, d ⟨U b x,x,rfl⟩ = x := by
  rw [Obelisk.recovery_iff_constant_on_fibres (U b) (fun x => x)]
  intro h
  exact (by decide : zero ≠ A) (h zero A rfl)
#print axioms swapLaw
#print axioms anonymous
#print axioms noInverse
end Formation
