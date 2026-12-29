import Mathlib.Dynamics.PeriodicPts.Lemmas
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Algebra.Group.Basic

/-! A hidden binary register, an autonomous local policy and a return task.
    Each required visible address has just ONE required rank, zero.
    No law on starts or on times appears in the hypotheses. -/
set_option autoImplicit false
namespace ObeliskReturn
open Function

variable {I K A : Type} [AddCommGroup A]
structure Policy (I K A : Type) [AddCommGroup A] where
  g : I × K → I × K
  shift : I × K → A
  binary : ∀ a : A, a+a=0
namespace Policy
variable (p : Policy I K A)

def step (z : (I × K) × A) := (p.g z.1, z.2 + p.shift z.1)
def Live (v : I) := ∀ z, ∃ n : ℕ, (p.step^[n] z).1.1 = v ∧ (p.step^[n] z).2 = 0

theorem local_inj (reverse : Injective p.step) : Injective p.g := by
  intro x y h
  have e : p.step (x,p.shift y) = p.step (y,p.shift x) := by
    simp [step, h, add_comm]
  exact congrArg Prod.fst (reverse e)

theorem iter (x : I × K) (a : A) (n : ℕ) :
    p.step^[n] (x,a) = (p.g^[n] x, a + (p.step^[n] (x,0)).2) := by
  induction n generalizing x a with
  | zero => simp
  | succ n ih =>
    rw [iterate_succ_apply', iterate_succ_apply' p.step, iterate_succ_apply' p.g]
    rw [ih x a]
    have hh : (p.step^[n] (x,0)).1 = p.g^[n] x := congrArg Prod.fst (ih x 0)
    simp only [step, hh, add_assoc]

theorem full {v : I} (live : p.Live v) (x : I × K) (a r : A) :
    ∃ n : ℕ, (p.step^[n] (x,a)).1.1 = v ∧ (p.step^[n] (x,a)).2 = r := by
  obtain ⟨n,h,e⟩ := live (x,a-r)
  rw [iter] at h e
  refine ⟨n, ?_⟩
  rw [iter]
  change a - r + _ = 0 at e
  refine ⟨h,?_⟩
  change a + _ = r
  rw [sub_add_eq_add_sub, sub_eq_zero] at e
  exact e

noncomputable abbrev period (x : I × K) := minimalPeriod p.g x
abbrev Day (x : I × K) := Fin (p.period x) × Bool
noncomputable def time {x : I × K} (d : p.Day x) : ℕ := d.1.val + if d.2 then p.period x else 0
def point {x : I × K} (d : p.Day x) := p.g^[d.1.val] x
noncomputable def value {x : I × K} (a : A) (d : p.Day x) := p.step^[p.time d] (x,a)

theorem visit {x : I × K} (a : A) (d : p.Day x) :
    (p.value a d).1 = p.point d := by
  unfold value time point
  rw [iter]
  split
  · exact iterate_add_minimalPeriod_eq
  · rfl

theorem twice (x : I × K) (a : A) : IsPeriodicPt p.step (p.period x+p.period x) (x,a) := by
  change p.step^[p.period x+p.period x] (x,a) = (x,a)
  rw [iterate_add_apply, p.iter x a]
  have e : p.g^[p.period x] x = x := iterate_minimalPeriod
  rw [e,iter,e,add_assoc,p.binary,add_zero]

variable [Fintype I] [Fintype K]

theorem index (reverse : Injective p.step) (x : I × K) (a : A) (n : ℕ) :
    ∃ d : p.Day x, p.value a d = p.step^[n] (x,a) := by
  have h : 0 < p.period x :=
    minimalPeriod_pos_of_mem_periodicPts ((p.local_inj reverse).mem_periodicPts x)
  let m := n%(p.period x + p.period x)
  have lt : m < p.period x + p.period x := Nat.mod_lt _ (by omega)
  suffices ∃ d : p.Day x, p.time d = m by
    obtain ⟨d,e⟩ := this
    exact ⟨d,by rw [value,e]; exact (p.twice x a).iterate_mod_apply n⟩
  by_cases l : m < p.period x
  · exact ⟨(⟨m,l⟩,false),rfl⟩
  · exact ⟨(⟨m-p.period x,by omega⟩,true),by simp [time,Nat.sub_add_cancel (le_of_not_gt l)]⟩

abbrev At (v : I) (x : I × K) := {d : p.Day x // (p.point d).1 = v}
def slot {v : I} {x : I × K} (j : p.At v x) := ((p.point j.val).2,j.val.2)
noncomputable def read {v : I} {x : I × K} (a : A) (j : p.At v x) := (p.value a j.val).2

omit [Fintype I] [Fintype K] in
theorem slot_inj {v : I} {x : I × K} : Injective (p.slot (v:=v) (x:=x)) := by
  intro i j e
  have t : p.point i.val = p.point j.val :=
    Prod.ext (i.property.trans j.property.symm) (congrArg Prod.fst e)
  have eb : (p.slot i).2 = (p.slot j).2 := congrArg Prod.snd e
  refine Subtype.ext (Prod.ext (Fin.ext ?_) eb)
  exact (iterate_eq_iterate_iff_of_lt_minimalPeriod i.val.1.isLt j.val.1.isLt).mp t

theorem onto {v : I} (reverse : Injective p.step) (live : p.Live v)
    (x : I × K) (a : A) : Surjective (p.read (v:=v) (x:=x) a) := by
  intro r
  obtain ⟨n,h,e⟩ := p.full live x a r
  obtain ⟨d,eq⟩ := p.index reverse x a n
  rw [← eq, visit] at h
  exact ⟨⟨d,h⟩,(congrArg Prod.snd eq).trans e⟩


variable [Fintype A]

theorem capacity {v : I} (reverse : Injective p.step) (live : p.Live v) (x : I × K) :
    Fintype.card A ≤ Fintype.card K * 2 := by
  classical
  have h := (Fintype.card_le_of_surjective _ (p.onto reverse live x 0)).trans
    (Fintype.card_le_of_injective _ (p.slot_inj (v:=v) (x:=x)))
  simpa [Fintype.card_prod] using h

/-- Equality forces each signed word exactly once, and each controller
    slot on each of the two laps, without a sign law. -/
theorem tight {v : I} (reverse : Injective p.step) (live : p.Live v)
    (min : Fintype.card K * 2 = Fintype.card A) (x : I × K) (a : A) :
    Bijective (p.read (v:=v) (x:=x) a) ∧ Bijective (p.slot (v:=v) (x:=x)) := by
  classical
  have lo := Fintype.card_le_of_surjective _ (p.onto reverse live x a)
  have hi := Fintype.card_le_of_injective _ (p.slot_inj (v:=v) (x:=x))
  have eq : Fintype.card (K × Bool) = Fintype.card A := by simpa [Fintype.card_prod] using min
  exact ⟨(Fintype.bijective_iff_surjective_and_card _).mpr ⟨p.onto reverse live x a,by omega⟩,
    (Fintype.bijective_iff_injective_and_card _).mpr ⟨p.slot_inj,by omega⟩⟩

/-- One address with the live target already ensures one projected cycle. -/
theorem covers {v : I} (reverse : Injective p.step) (live : p.Live v)
    (min : Fintype.card K * 2 = Fintype.card A) (x y : I × K) :
    ∃ i : Fin (p.period x), p.g^[i.val] x = y := by
  obtain ⟨n,h,-⟩ := live (y,0)
  rw [iter] at h
  change (p.g^[n] y).1 = v at h
  obtain ⟨d,ed⟩ := (p.tight reverse live min x 0).2.2 ((p.g^[n] y).2,false)
  have e : p.point d.val = p.g^[n] y :=
    Prod.ext (d.property.trans h.symm) (congrArg Prod.fst ed)
  let l := p.period x
  let j := d.val.1.val
  have pos : 0 < l := lt_of_le_of_lt (Nat.zero_le _) d.val.1.isLt
  have big : n ≤ j + l*n := by
    have a : n ≤ l*n := Nat.le_mul_of_pos_left n pos
    omega
  let m := j + l*n - n
  have back : p.g^[m] x = y := by
    apply (p.local_inj reverse).iterate n
    rw [← iterate_add_apply,show n+m=j+l*n by unfold m; omega,iterate_add_apply]
    have z : p.g^[l*n] x = x := (isPeriodicPt_minimalPeriod p.g x).mul_const n
    rw [z]
    exact e
  exact ⟨⟨m%l,Nat.mod_lt _ pos⟩, iterate_mod_minimalPeriod_eq.trans back⟩

/-- Every address, even one without a return target, has 2K preimages. -/
theorem each {v : I} (reverse : Injective p.step) (live : p.Live v)
    (min : Fintype.card K * 2 = Fintype.card A) (x : I × K) (f : I) :
    Bijective (p.slot (v:=f) (x:=x)) := by
  refine ⟨p.slot_inj, ?_⟩
  rintro ⟨k,b⟩
  obtain ⟨i,e⟩ := p.covers reverse live min x (f,k)
  have h : p.point (x:=x) (i,b) = (f,k) := e
  exact ⟨⟨(i,b),congrArg Prod.fst h⟩,Prod.ext (congrArg Prod.snd h) rfl⟩

#print axioms local_inj
#print axioms iter
#print axioms full
#print axioms visit
#print axioms twice
#print axioms index
#print axioms slot_inj
#print axioms onto
#print axioms capacity
#print axioms tight
#print axioms covers
#print axioms each
end Policy
end ObeliskReturn
