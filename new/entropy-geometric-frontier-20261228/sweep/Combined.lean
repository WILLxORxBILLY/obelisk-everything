import Return
import Tree
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.EquivFin

/-! A test on one fibre and one probe forces exact visits over all
    records at every prefix of a minimally connected sweep. -/
open Function Equiv
set_option autoImplicit false
namespace PacketCombined

variable {I A : Type} [Fintype I] [Fintype A] {d : ℕ}

theorem whole (size : Fintype.card A = 2^(d+1))
    (g : Perm I) (P : Perm (I × A))
    (lift : ∀ z, (P z).1 = g z.1)
    (c : I) (all : Bijective (fun i : Fin (Fintype.card I) => (g^i.val) c))
    (R : A → A) (lap : ∀ a, (P^Fintype.card I) (c,a) = (c,R a))
    (h : A → Bool) (flip : SweepReturn.Test R h d) (a : A) (Q : Perm (I × A)) :
    Bijective (fun ij : Fin (Fintype.card I) × Fin (2^(d+1)) =>
       Q ((P^(ij.1.val+Fintype.card I*ij.2.val)) (c,a))) := by
  have first (n : ℕ) (u : A) : ((P^n) (c,u)).1 = (g^n) c := by
    induction n with
    | zero => rfl
    | succ n ih => rw [pow_succ',pow_succ' g,Perm.mul_apply,Perm.mul_apply,lift,ih]
  have back (j : ℕ) : (P^(Fintype.card I*j)) (c,a) = (c,R^[j] a) := by
    induction j with
    | zero => simp
    | succ j ih =>
      rw [Nat.mul_succ,add_comm,pow_add,Perm.mul_apply,ih,lap,iterate_succ_apply']
  refine (Fintype.bijective_iff_injective_and_card _).mpr ⟨?_, ?_⟩
  · rintro ⟨i,j⟩ ⟨k,l⟩ e
    have de := Q.injective e
    dsimp only at de
    rw [pow_add,pow_add P k.val,Perm.mul_apply,Perm.mul_apply,back,back] at de
    have ik : i = k := all.1 (by
      have x := congrArg Prod.fst de
      rw [first,first] at x
      exact x)
    subst k
    have jl : j = l := (SweepReturn.visits R h size flip a).1
      (congrArg Prod.snd ((P^i.val).injective de))
    rw [jl]
  · simp [Fintype.card_prod,size]

theorem from_tree [DecidableEq I] (L : List (I × I))
    (conn : PacketSweep.Connected L) (short : L.length + 1 = Fintype.card I)
    (size : Fintype.card A = 2^(d+1)) (P : Perm (I × A))
    (lift : ∀ z, (P z).1 = PacketSweep.run L z.1)
    (c : I) (R : A → A) (lap : ∀ a, (P^Fintype.card I) (c,a) = (c,R a))
    (h : A → Bool) (flip : SweepReturn.Test R h d) (a : A) (Q : Perm (I × A)) :
    Bijective (fun ij : Fin (Fintype.card I) × Fin (2^(d+1)) =>
       Q ((P^(ij.1.val+Fintype.card I*ij.2.val)) (c,a))) :=
  whole size (PacketSweep.run L) P lift c
    (PacketSweep.phase_bijective conn short 1 c) R lap h flip a Q

/-- Adding m once per lap complements the high bit after 256 laps
    exactly for odd m, regardless of the memory's initial content. -/
def step (m : ℕ) (a : Fin 512) : Fin 512 := ⟨(a.val+m)%512, Nat.mod_lt _ (by decide)⟩
def high (a : Fin 512) : Bool := decide (256 ≤ a.val)

theorem step_iter (m t : ℕ) (a : Fin 512) :
    ((step m)^[t] a).val = (a.val+t*m)%512 := by
  induction t with
  | zero => simp [Nat.mod_eq_of_lt a.isLt]
  | succ t ih =>
    rw [iterate_succ_apply']
    change (((step m)^[t] a).val+m)%512 = _
    rw [ih,Nat.mod_add_mod, Nat.succ_mul,add_assoc]

theorem odd_iff (m : ℕ) : SweepReturn.Test (step m) high 8 ↔ m%2=1 := by
  unfold SweepReturn.Test high
  simp only [step_iter, show (2:ℕ)^8=256 from rfl]
  constructor
  · intro test
    have e := test 0
    simp at e
    omega
  · intro h a
    by_cases q : 256 ≤ a.val
    · have l : ¬256 ≤ (a.val+256*m)%512 := by omega
      simp [l,q]
    · have l : 256 ≤ (a.val+256*m)%512 := by omega
      simp [l,q]

theorem mixed : SweepReturn.Test (step 17) high 8 := (odd_iff 17).mpr rfl

#print axioms whole
#print axioms from_tree
#print axioms step_iter
#print axioms odd_iff
#print axioms mixed
end PacketCombined
