import Obelisk.Recovery
import Mathlib.LinearAlgebra.BilinearForm.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.Option
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Fintype.Prod
set_option autoImplicit false
namespace Interior
open Obelisk
noncomputable section
variable {X Y Z M : Type}

def Recovers (read : X → Y) (target : X → Z) :=
  ∃ decode : {y // ∃ x, read x = y} → Z, ∀ x, decode ⟨read x, x, rfl⟩ = target x

theorem collision (read : X → Y) (target : X → Z) (x y : X)
    (same : read x = read y) (diff : target x ≠ target y) : ¬ Recovers read target :=
  fun h => diff ((Obelisk.recovery_iff_constant_on_fibres read target).mp h x y same)

theorem constant_min [Fintype X] [Fintype M] (y : Y) :
    (∃ save : X → M, Recovers (fun x => (y,save x)) id) ↔
    Fintype.card X ≤ Fintype.card M := by
  constructor
  · rintro ⟨save,h⟩
    apply Fintype.card_le_of_injective save
    intro a b e
    exact (Obelisk.recovery_iff_constant_on_fibres _ _).mp h a b (by simp [e])
  · intro h
    obtain ⟨f⟩ := Function.Embedding.nonempty_of_card_le h
    exact ⟨f,(Obelisk.recovery_iff_constant_on_fibres _ _).mpr
      (fun _ _ e => f.injective (congrArg Prod.snd e))⟩

theorem capacity [Fintype X] [Fintype Y] [Fintype M] :
    (∃ inside : X → Y, ∃ save : X → M, Recovers (fun x => (inside x,save x)) id) ↔
    Fintype.card X ≤ Fintype.card Y * Fintype.card M := by
  rw [← Fintype.card_prod]
  constructor
  · rintro ⟨inside,save,h⟩
    exact Fintype.card_le_of_injective (fun x => (inside x,save x))
      ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h)
  · intro h
    obtain ⟨f⟩ := Function.Embedding.nonempty_of_card_le h
    exact ⟨fun x => (f x).1,fun x => (f x).2,
      (Obelisk.recovery_iff_constant_on_fibres _ _).mpr f.injective⟩

theorem idle_min [Fintype X] [Nonempty X] [Fintype M] :
    (∃ inside : Option X → X, ∃ save : Option X → M,
      Recovers (fun x => (inside x,save x)) id) ↔ 2 ≤ Fintype.card M := by
  rw [capacity, Fintype.card_option]
  have p := Fintype.card_pos (α := X)
  constructor
  · intro h
    by_contra! e
    have l := Nat.mul_le_mul_left (Fintype.card X) (show Fintype.card M ≤ 1 by omega)
    rw [Nat.mul_one] at l
    omega
  · intro h
    have l := Nat.mul_le_mul_left (Fintype.card X) h
    omega

theorem full_min [Fintype X] [Fintype Y] [Nonempty Y] [Fintype M] :
    (∃ inside : X × Y → Y, ∃ save : X × Y → M,
      Recovers (fun x => (inside x,save x)) id) ↔ Fintype.card X ≤ Fintype.card M := by
  rw [capacity, Fintype.card_prod, Nat.mul_comm (Fintype.card X)]
  exact Nat.mul_le_mul_left_iff (Fintype.card_pos (α := Y))

abbrev F := ZMod 2
variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V)
def turn (q x : V) := x + B x q • q
theorem twice (x : V) : x+x = 0 := by
  have h : ((1:F)+1) • x = 0 := by rw [show (1:F)+1=0 by decide,zero_smul]
  simpa only [add_smul,one_smul] using h

def step (p : V × V) := (turn B p.2 p.1,p.2)
theorem undo (alt : ∀ x, B x x = 0) (p : V × V) : step B (step B p) = p := by
  rcases p with ⟨x,y⟩
  simp only [step,turn,map_add,map_smul,LinearMap.add_apply,LinearMap.smul_apply,
    alt,smul_zero,add_zero,add_assoc,twice]

theorem active (alt : ∀ x, B x x = 0) (s r : V) (h : B s r = 1) :
    B s (s+r) = 1 ∧ step B (s,s+r) = (r,s+r) ∧
    B r (s+r) = 1 ∧ r+(s+r) = s := by
  have e : s+(s+r) = r := by rw [← add_assoc,twice,zero_add]
  have l : B s (s+r) = 1 := by rw [map_add,alt,zero_add,h]
  have k : B r (s+r) = 1 := by
    calc
      _ = B (s+(s+r)) (s+r) := by rw [e]
      _ = 1 := by rw [map_add B,LinearMap.add_apply,alt,add_zero,l]
  exact ⟨l,by simp [step,turn,l,e],k,by rw [add_left_comm,twice,add_zero]⟩

theorem internal (alt : ∀ x, B x x = 0) : Recovers (step B) id := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro p q e
  simpa only [undo B alt,id] using congrArg (step B) e

-- Two alternative transformations from one ordered pair, then the same repair.
def branch (a b : V) (bit : Bool) := (a+b,if bit then a else b)
theorem fork (alt : ∀ x, B x x = 0) (a b : V) (h : B a b = 1) :
    (∀ i, step B (branch a b i) = if i then (b,a) else (a,b)) ∧
    Recovers (fun i => step B (branch a b i)) id ∧
    ¬ Recovers (fun i => let p := step B (branch a b i); p.1+p.2) id := by
  have ne : a ≠ b := by
    intro e
    rw [e,alt] at h
    exact zero_ne_one h
  have k : B (a+b) b = 1 := by rw [map_add B,LinearMap.add_apply,h,alt,add_zero]
  have l : B (a+b) a = 1 := by
    have z := alt (a+b)
    rw [map_add (B (a+b)),k] at z
    exact (by decide +kernel : ∀ t : F, t+1=0 → t=1) _ z
  have out : ∀ i, step B (branch a b i) = if i then (b,a) else (a,b) := by
    intro i
    cases i
    · simp only [branch,step,turn,Bool.false_eq_true,ite_false,k,one_smul,add_assoc,twice,add_zero]
    · simp only [branch,step,turn,ite_true,l,one_smul]
      rw [add_comm a b,add_assoc,twice,add_zero]
  refine ⟨out, (Obelisk.recovery_iff_constant_on_fibres _ _).mpr ?_, ?_⟩
  · intro i j e
    rw [out,out] at e
    cases i <;> cases j
    · rfl
    · exact (ne (congrArg Prod.fst e)).elim
    · exact (ne (congrArg Prod.fst e.symm)).elim
    · rfl
  · intro dec
    have bad := (Obelisk.recovery_iff_constant_on_fibres _ _).mp dec false true
    simp [out,add_comm] at bad

#print axioms fork

#print axioms collision
#print axioms constant_min
#print axioms capacity
#print axioms idle_min
#print axioms full_min
#print axioms active
#print axioms internal
end
end Interior
