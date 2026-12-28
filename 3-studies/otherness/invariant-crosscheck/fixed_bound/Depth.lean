import Obelisk
import Barrier
import Mathlib.Tactic.Linarith

namespace PortGap
open Obelisk.One PortPairs PortChoice Second Blind FixedTests Classical Anonymous
noncomputable section
variable {P : Type} {H : Op P} {a : P} {x y z : Act H}

namespace Rail
variable (r : Rail H a) (h : Axiom H) (m : Room P)

theorem same_steps (v : Rail H a) {i j : ℕ} (e0 : r.u 0 = v.u 0) (e : r.u i = v.u j)
    (n : ℕ) : r.u (i*n) = v.u (j*n) := by
  induction n using Nat.twoStepInduction with
  | zero => simpa only [Nat.mul_zero] using e0
  | one => simpa only [Nat.mul_one] using e
  | more n hn hs =>
    have q (w : Rail H a) (l : ℕ) : s H a (w.u (l*(n+1))) (w.u (l*n)) =
        w.u (l*(n+2)) := by
      simp only [Nat.mul_succ]
      exact w.step _ _
    rw [← q r,hn,hs,q v]

theorem ordered {i j : ℕ} (pi : 1 < i) (lt : i < j) :
    4*j^2*(i^2+1)^2 < 4*i^2*(j^2+1)^2 := by
  have z : 1 < i*j := by
    have j1 : 1 < j := by omega
    simpa only [Nat.one_mul] using Nat.mul_lt_mul_of_lt_of_lt pi j1
  have a : j*(i^2+1) < i*(j^2+1) := by
    have g := Nat.mul_pos (Nat.sub_pos_of_lt lt) (Nat.sub_pos_of_lt z)
    have e : i*(j^2+1) = j*(i^2+1)+(j-i)*(i*j-1) := by
      apply Int.ofNat_inj.mp
      simp only [Nat.cast_add,Nat.cast_mul,Nat.cast_sub lt.le,Nat.cast_sub z.le]
      push_cast
      ring
    omega
  have e := Nat.mul_lt_mul_of_lt_of_lt a a
  convert Nat.mul_lt_mul_of_pos_left e (by decide : 0 < 4) using 1 <;> ring

include h m
theorem marks :
    ∃ f : ℕ → Act H, Function.Injective f ∧ ∀ n,
      profile OrderFree (r.ray 0) (r.ray 1) (f n) := by
  let l (n : ℕ) := n+2
  let D (n : ℕ) := (l n ^ 2+1)^2
  have pl (n) : 1 < l n := by unfold l; omega
  have pd (n) : 0 < D n := by unfold D; positivity
  choose v sync using fun n => r.refine_at (D n) (pd n) h
  have zero (n) : (v n).u 0 = r.u 0 := by simpa using sync n 0
  have one' (n) : (v n).u (D n) = r.u 1 := by simpa using sync n 1
  let t (n) := 2*l n*(l n ^ 2+1)
  have pt (n) : 0 < t n := by
    have q := pl n
    unfold t
    positivity
  let f (n) := (v n).w h (t n) (pt n)
  have e (n) : (f n).val (r.u 1) = (v n).u (4*l n^2) := by
    have p := pl n
    have q := (v n).mul 0 (D n) (4*l n^2) (t n) (pd n)
      (by positivity) (pt n) (by unfold D t; ring)
    simp only [zero_add] at q
    rw [← one' n]
    exact q
  have diff (n k : ℕ) (lt : n < k) : f n ≠ f k := by
    intro eq
    have z := (e n).symm.trans ((congrArg (fun w : Act H => w.val (r.u 1)) eq).trans (e k))
    have b := (v n).same_steps (v k) ((zero n).trans (zero k).symm) z (D n*D k)
    rw [show 4*l n^2*(D n*D k)=D n*(4*l n^2*D k) by ring,
        show 4*l k^2*(D n*D k)=D k*(4*l k^2*D n) by ring,sync n,sync k] at b
    exact (ordered (pl n) (show l n < l k by unfold l; omega)).ne (r.inj b.symm)
  refine ⟨f,fun {i j} eq => ?_,?_⟩
  · rcases Nat.lt_trichotomy i j with a|a|a
    · exact (diff i j a eq).elim
    · exact a
    exact (diff j i a eq.symm).elim
  intro n
  have x0 : r.ray 0 = (v n).ray 0 := Subtype.ext (congrArg (s H a) (zero n).symm)
  have x1 : r.ray 1 = (v n).ray (D n) := Subtype.ext (congrArg (s H a) (one' n).symm)
  rw [x0,x1]
  have p := pl n
  apply (v n).either_yes h m _ (t n) (2*(l n^2+1)) (2*(l n^2+1)*l n^2)
    (pt n) (by positivity) (by positivity)
  · have u : 1 < l n ^ 2 := by simpa [pow_two] using Nat.mul_lt_mul_of_lt_of_lt p p
    exact (show 2*(l n^2+1)<2*(l n^2+1)*l n^2 by
      simpa using Nat.mul_lt_mul_of_pos_left u (by positivity : 0 < 2*(l n^2+1))).ne
  · unfold D; ring
  · unfold t; ring

theorem holes :
    ∃ f : ℕ → Act H, Function.Injective f ∧ ∀ n, OrderFree (r.ray 0) (f n) ∧
    ∀ z, profile OrderFree (r.ray 0) (r.ray 1) = profile OrderFree (r.ray 0) z →
      ¬ cell OrderFree (f n) z ∧ ¬ signal OrderFree (f n) z ∧
      profile OrderFree (r.ray 0) (turn h (f n) z) ≠ profile OrderFree (r.ray 0) z := by
  obtain ⟨v,sync⟩ := r.refine_at 2 (by decide) h
  have x0 : r.ray 0 = v.ray 0 :=
    Subtype.ext (congrArg (s H a) (show v.u 0 = r.u 0 by simpa using sync 0).symm)
  have x1 : r.ray 1 = v.ray 2 :=
    Subtype.ext (congrArg (s H a) (show v.u 2 = r.u 1 by simpa using sync 1).symm)
  rw [x0,x1]
  let t (n : ℕ) := 2+4*(n+1)^2
  have pt (n) : 0 < t n := by unfold t; positivity
  let f (n) := v.w h (t n) (pt n)
  let d (n : ℕ) := 2*(1+2*(n+1)^2)^2
  have pd (n) : 0 < d n := by unfold d; positivity
  have e (n) : (f n).val (v.u 2) = v.u (d n) := by
    have q := v.mul 0 2 (d n) (t n) (by decide) (pd n) (pt n) (by unfold t d; ring)
    simp only [zero_add] at q
    exact q
  have diff (i j : ℕ) (lt : i < j) : f i ≠ f j := by
    intro eq
    have z := v.inj ((e i).symm.trans ((congrArg (fun w : Act H => w.val (v.u 2)) eq).trans (e j)))
    have u : (i+1)*(i+1) < (j+1)*(j+1) := Nat.mul_lt_mul_of_lt_of_lt (Nat.succ_lt_succ lt) (Nat.succ_lt_succ lt)
    have a : 1+2*(i+1)^2 < 1+2*(j+1)^2 := by simp only [pow_two]; omega
    have b := Nat.mul_lt_mul_of_lt_of_lt a a
    unfold d at z
    simp only [pow_two] at z b
    omega
  refine ⟨f,fun {i j} eq => ?_,?_⟩
  · rcases Nat.lt_trichotomy i j with a|a|a
    · exact (diff i j a eq).elim
    · exact a
    exact (diff j i a eq.symm).elim
  intro n
  have pin : OrderFree (v.ray 0) (f n) := v.pin h m _
  refine ⟨pin,?_⟩
  intro z eq
  have move := v.barrier h m (d n) 2 (pd n) (by decide) (f n) z eq pin (.inl (e n))
  refine ⟨fun k => move (congrArg _ ((turn_fixed h _ _).mpr k)),?_,move⟩
  intro sig
  have e' : profile OrderFree (v.ray 0) (v.ray 2) (f n) := by rw [eq]; exact ⟨pin,sig⟩
  apply v.exclusion h m 2 (t n) 4 4 ((n+1)^2+1) ((n+1)^2) 4 (4*(n+1))
    (pt n) (by decide) (by decide) (by positivity) (by positivity) (by decide) (by positivity)
    rfl _ _ _ _ _ e'
  · unfold t; ring
  · unfold t; ring
  · ring
  · ring
  · omega
end Rail

theorem depth (h : Axiom H) (m : Room P) (t : one x y) :
    (∃ f : ℕ → Act H, Function.Injective f ∧ ∀ n, profile OrderFree x y (f n)) ∧
    (∃ f : ℕ → Act H, Function.Injective f ∧ ∀ n, OrderFree x (f n) ∧
    ∀ z, profile OrderFree x y = profile OrderFree x z →
      ¬ cell OrderFree (f n) z ∧ ¬ signal OrderFree (f n) z ∧
      profile OrderFree x (turn h (f n) z) ≠ profile OrderFree x z) := by
  obtain ⟨a,xa,ya,d⟩ := stationary h x y t
  obtain ⟨b,ab,rfl⟩ := rebase h m x xa
  obtain ⟨c,ac,rfl⟩ := rebase h m y ya
  have bc : b ≠ c := by rintro rfl; exact d rfl
  obtain ⟨u,inj,e0,ec,out,step,mul⟩ := grid h ab ac bc 1 (by decide)
  let r : Rail H a := ⟨u,inj,out,step,mul⟩
  have x0 : pair H ab = r.ray 0 := Subtype.ext (congrArg (s H a) e0.symm)
  have y0 : pair H ac = r.ray 1 := Subtype.ext (congrArg (s H a) ec.symm)
  rw [x0,y0]
  exact ⟨r.marks h m,r.holes h m⟩
end
end PortGap
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms PortGap.Rail.same_steps
#print axioms PortGap.Rail.ordered
#print axioms PortGap.Rail.marks
#print axioms PortGap.Rail.holes
#print axioms PortGap.depth
