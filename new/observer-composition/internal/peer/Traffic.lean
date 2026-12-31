import Escape
namespace Escape.Net.Stream
variable {V : Type} {G : Net V} (R : G.Stream)

def Often (x : V) := ¬ ∃ k, ∀ n, k ≤ n → G.B x (R.out n) = false
def Fired (x y : V) := ∃ n, R.a n = x ∧ R.b n = y
def Total := ∀ x y, R.Live x → R.Live y → G.B x y = true → R.Fired x y
-- The test only counts later productive outputs positive to the first end.
def Local := ∀ x y, R.Live x → R.Live y → G.B x y = true → R.Often x → R.Fired x y

inductive Walk : V → V → Prop
  | here (x) : Walk x x
  | step {x y z} : Walk x y → R.Live z → G.B y z = true → Walk x z

def Roots := ∀ x y, R.Live x → R.Live y → G.B x y = true →
  ∃ a, R.Live a ∧ R.Often a ∧ R.Walk a x

-- Translates unbounded identities into late actual events. The rank
-- measures terms, never the number of times an event has occurred.
variable (size : V → Nat)
theorem bound (k : Nat) : ∃ b, ∀ i, i < k → size (R.out i) ≤ b := by
  induction k with
  | zero => exact ⟨0,by intro i h; omega⟩
  | succ k ih =>
    obtain ⟨b,h⟩ := ih
    refine ⟨b + size (R.out k),?_⟩
    intro i h'
    by_cases e : i = k
    · rw [e]; omega
    · have := h i (by omega); omega

def ladder (G : Net V) (x y : V) : Nat → V
  | 0 => y
  | n+1 => G.make x (ladder G x y n)

variable (grows : ∀ x y, G.B x y = true → size y < size (G.make x y))
include grows in
theorem wakes {x y : V} (live : R.Live y) (hit : G.B x y = true)
    (all : ∀ v, R.Live v → G.B x v = true → R.Fired x v) : R.Often y := by
  have tower : ∀ j, R.Live (ladder G x y j) ∧ G.B x (ladder G x y j) = true ∧
      j ≤ size (ladder G x y j) := by
    intro j
    induction j with
    | zero => exact ⟨live,hit,Nat.zero_le _⟩
    | succ j ih =>
      obtain ⟨h,p,b⟩ := ih
      obtain ⟨i,a,c⟩ := all _ h p
      have t := grows _ _ p
      rw [ladder]
      refine ⟨.inr ⟨i,?_⟩, ?_,by omega⟩
      · simp only [out,a,c]
      · rw [G.add,G.diag,p]; rfl
  rintro ⟨k,quiet⟩
  obtain ⟨b,small⟩ := R.bound size k
  obtain ⟨h,p,m⟩ := tower b
  obtain ⟨i,a,c⟩ := all _ h p
  have e : R.out i = ladder G x y (b+1) := by simp only [out,a,c,ladder]
  obtain ⟨h',p',m'⟩ := tower (b+1)
  obtain ⟨j,d,f⟩ := all _ h' p'
  have e' : R.out j = G.make x (R.out i) := by unfold out; rw [d,f,← e]; rfl
  have high (n r : Nat) (l : b < r) (u : R.out n = ladder G x y r) : k ≤ n := by
    by_cases t : n < k
    · have v := small n t
      rw [u] at v
      have := (tower r).2.2
      omega
    · omega
  have vi := quiet i (high i _ (by exact Nat.lt_succ_self b) e)
  have vj := quiet j (high j (b+2) (by omega) (by rw [e',e]; rfl))
  rw [e',G.add,G.sym y x,hit,vi] at vj
  contradiction

include grows in
theorem propagate (loc : R.Local) {a x} (ha : R.Live a) (o : R.Often a) (p : R.Walk a x) :
    R.Live x ∧ R.Often x := by
  induction p with
  | here => exact ⟨ha,o⟩
  | @step y z _ h b ih =>
    exact ⟨h,R.wakes size grows h b (fun v hv hit => loc y v ih.1 hv hit ih.2)⟩

include grows in
theorem exactCriterion : R.Total ↔ R.Local ∧ R.Roots := by
  constructor
  · intro all
    refine ⟨fun x y hx hy h _ => all x y hx hy h,?_⟩
    intro x y hx hy h
    have seen := R.wakes size grows hx (G.sym x y ▸ h : G.B y x = true)
      (fun v hv b => all y v hy hv b)
    exact ⟨x,hx,seen,.here _⟩
  · rintro ⟨loc,roots⟩ x y hx hy h
    obtain ⟨a,ha,o,p⟩ := roots x y hx hy h
    exact loc x y hx hy h (R.propagate size grows loc ha o p).2

include grows in
theorem connected {C : List V} (d : G.Cuts C)
    (joined : ∀ a x y, R.Live a → R.Often a → R.Live x → R.Live y →
        G.B x y = true → R.Walk a x) : R.Total ↔ R.Local := by
  refine ⟨fun h => ((R.exactCriterion size grows).mp h).1,?_⟩
  intro loc
  apply (R.exactCriterion size grows).mpr
  refine ⟨loc,?_⟩
  intro x y hx hy hit
  apply Classical.byContradiction
  intro none
  apply R.noEscape d
  intro a ha
  apply Classical.byContradiction
  intro o
  exact none ⟨a,ha,o,joined a x y ha o hx hy hit⟩

open OnlyThoseTwo Thing
def weight {M : Type} : Thing M → Nat
  | start _ _ => 1
  | made x y => weight x + weight y + 1
theorem strict {M : Type} (F : Frame M) (S : Thing M → Prop) :
    ∀ x y, (Escape.terms F S).B x y = true →
      weight y < weight ((Escape.terms F S).make x y) := by
  intro x y _
  change weight y < weight (made x y)
  rw [weight]; omega

#print axioms wakes
#print axioms exactCriterion
#print axioms connected
#print axioms strict
end Escape.Net.Stream
