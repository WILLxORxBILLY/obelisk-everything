import Consequence
set_option autoImplicit false
noncomputable section
namespace Interior.Renewal
open Interior.Consequence Interior.Revision Interior.Mutual Interior.Witness
abbrev Pair := View × View
def side (p q : View) : View := (p.1+p.2+q.1,p.1)
def step (s : Pair) : Pair := (side s.1 s.2,side s.2 s.1)
def both (s : Pair) : Prop := sees s.1 ∧ sees s.2
-- Both own-centre turns and both incoming corrections actually fire.
def pulse (s : Pair) : Prop :=
  s.1.1+s.1.2=1 ∧ s.2.1+s.2.2=1 ∧ s.1.1=1 ∧ s.2.1=1
def live (s : Pair) : Prop := s.1=s.2 ∧ sees s.1

theorem mirror (s : Pair) : step s.swap = (step s).swap := rfl
def back (p q : View) : View := (p.2,p.1+p.2+q.2)
theorem inverse : ∀ s : Pair, (back (step s).1 (step s).2,back (step s).2 (step s).1)=s := by
  decide +kernel

theorem cycle : ∀ s : Pair, (live (step s) ↔ live s) ∧
    (live s ↔ both s ∧ both (step s)) ∧
    (live s ↔ pulse s ∨ pulse (step s)) ∧
    (¬ live s ∨ step (step s)=s ∧ (pulse s ↔ ¬ pulse (step s))) := by
  unfold live both pulse sees
  decide +kernel

theorem invariant (s : Pair) (n : Nat) : live (step^[n] s) ↔ live s := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply', (cycle _).1, ih]

theorem renewal (s : Pair) :
    (∃ n : Nat, pulse (step^[n] s)) ↔ ∀ n : Nat, both (step^[n] s) := by
  constructor
  · rintro ⟨k,h⟩ n
    have l := (invariant s k).mp ((cycle _).2.2.1.mpr (Or.inl h))
    exact ((cycle _).2.1.mp ((invariant s n).mpr l)).1
  · intro h
    rcases (cycle s).2.2.1.mp ((cycle s).2.1.mpr ⟨h 0,h 1⟩) with a|a
    · exact ⟨0,a⟩
    · exact ⟨1,a⟩

theorem every_window (s : Pair) (h : live s) (n : Nat) :
    pulse (step^[n] s) ↔ ¬ pulse (step^[n+1] s) := by
  rw [Function.iterate_succ_apply']
  exact ((cycle _).2.2.2.resolve_left (not_not.mpr ((invariant s n).mpr h))).2

theorem broken (s : Pair) (h : ¬ both s) (n : Nat) : ¬ pulse (step^[n] s) :=
  fun e => h ((renewal s).mp ⟨n,e⟩ 0)

theorem lapse : step ((0,1),(1,0))=((0,0),(1,1)) ∧
    step ((0,0),(1,1))=((1,0),(0,1)) ∧ step ((1,0),(0,1))=((1,1),(0,0)) ∧
    step ((1,1),(0,0))=((0,1),(1,0)) := by decide +kernel

-- At the outgoing phase, suppressing the incoming term on one side alone.
theorem cut : side (1,0) (1,0)=(0,1) ∧ respond true (1,0)=(1,1) ∧
    step ((1,1),(0,1))=((0,1),(0,0)) := by decide +kernel

variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (alt : ∀ v, B v v = 0)
def coupled (x y w v : V) := feedback B x y w + B v y • y

include alt in
theorem realize (x y w v : V) (h : B x y=1) :
    view B x y (coupled B x y w v)=side (view B x y w) (view B y x v) := by
  have e := feedback_view B alt x y w h
  unfold view at e
  have a := congrArg Prod.fst e
  have b := congrArg Prod.snd e
  simp only at a b
  simp only [view,coupled,side,map_add B,LinearMap.add_apply,map_smul,
    LinearMap.smul_apply,smul_eq_mul,a,b,sym B alt y x,h,alt,mul_one,mul_zero,add_zero]

theorem correction (x y w v : V) (h : B x y=1) :
    coupled B x y w v ≠ feedback B x y w ↔ B v y=1 := by
  have n : y ≠ 0 := by
    intro e
    rw [e,map_zero] at h
    exact zero_ne_one h
  unfold coupled
  rcases (by decide +kernel : ∀ t : F, t=0 ∨ t=1) (B v y) with a|a <;> simp [a,n]

#print axioms inverse
#print axioms cycle
#print axioms renewal
#print axioms every_window
#print axioms broken
#print axioms lapse
#print axioms cut
#print axioms realize
#print axioms correction
end Interior.Renewal

namespace Interior.Renewal
open Interior.Consequence
-- Any linear one-bit input along the opposite centre that keeps
-- both aligned separating views separated must read the self answer.
theorem unique_signal : ∀ a b : F,
    (∀ p : View, p.1 ≠ p.2 → p.1+p.2+(a*p.1+b*p.2) ≠ p.1) ↔
    a=1 ∧ b=0 := by
  decide +kernel
#print axioms unique_signal
end Interior.Renewal
