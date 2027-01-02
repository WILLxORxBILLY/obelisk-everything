import Mathlib

/-!
The linear test below is for the discrepancy of two comparison Laplacians
over F₂. A cut S returns the sum of the S columns. The proof only needs
symmetry. The second lemma identifies complementary equality patterns.
-/
namespace BoundaryExchange
open Finset
variable {V : Type} [DecidableEq V]

def Silent (D : V → V → ZMod 2) (S : Finset V) : Prop :=
  ∀ x, ∑ y ∈ S, D x y = 0

theorem exchange_test (D : V → V → ZMod 2) (sym : ∀ x y, D x y = D y x)
    (S : Finset V) (inside : S.Nonempty) (outside : ∃ b, b ∉ S) :
    (Silent D S ∧ ∀ a ∈ S, ∀ b ∉ S, Silent D (insert b (S.erase a))) ↔
    ∃ c : ZMod 2, (∀ x y, D x y = c) ∧ S.card • c = 0 := by
  constructor
  · rintro ⟨base,sw⟩
    obtain ⟨i,hi⟩ := inside
    obtain ⟨j,hj⟩ := outside
    have cross (x a b : V) (ha : a ∈ S) (hb : b ∉ S) : D x a = D x b := by
      have h := sw a ha b hb x
      rw [sum_insert (fun h' => hb (mem_of_mem_erase h')), add_comm] at h
      exact add_left_cancel (((S.sum_erase_add (D x) ha).trans (base x)).trans h.symm)
    have row (x y : V) : D x y = D x i := by
      by_cases hy : y ∈ S
      · exact (cross x y j hy hj).trans (cross x i j hi hj).symm
      · exact (cross x i y hi hy).symm
    refine ⟨D i i, fun x y => (row x y).trans ((sym x i).trans (row i x)), ?_⟩
    simpa only [fun y => row i y, sum_const] using base i
  · rintro ⟨c, hc, hn⟩
    constructor
    · intro x
      simp only [hc, sum_const, hn]
    · intro a ha b hb x
      have h : b ∉ S.erase a := fun h' => hb (mem_of_mem_erase h')
      have hs : (insert b (S.erase a)).card = S.card := by
        rw [card_insert_of_notMem h, card_erase_add_one ha]
      simp only [hc, sum_const, hs, hn]

theorem alternatives (c : ZMod 2) (n : ℕ) (h : n • c = 0) :
    c = 0 ∨ (c = 1 ∧ 2 ∣ n) := by
  have hc : c = 0 ∨ c = 1 := (by decide : ∀ t : ZMod 2, t = 0 ∨ t = 1) c
  rcases hc with h0 | h1
  · exact Or.inl h0
  · rw [h1, nsmul_eq_mul, mul_one] at h
    exact Or.inr ⟨h1, (ZMod.natCast_eq_zero_iff n 2).mp h⟩

def Constant {L : Type} (f : V → L) := ∀ x y, f x = f y

omit [DecidableEq V] in
theorem complementary {L M : Type} (f : V → L) (g : V → M)
    (h : ∀ x y, x ≠ y → (f x = f y ↔ g x ≠ g y)) :
    (Function.Injective f ∧ Constant g) ∨ (Constant f ∧ Function.Injective g) := by
  classical
  by_cases inj : Function.Injective f
  · left
    refine ⟨inj, ?_⟩
    intro x y
    by_contra hxy
    have ne : x ≠ y := fun e => hxy (congrArg g e)
    exact ne (inj ((h x y ne).mpr hxy))
  · unfold Function.Injective at inj
    push Not at inj
    obtain ⟨x,y,e,ne⟩ := inj
    have fixed (z : V) : f x = f z := by
      by_contra hz
      have hxz : x ≠ z := fun eq => hz (congrArg f eq)
      have hyz : y ≠ z := fun eq => hz (e.trans (congrArg f eq))
      have a : g x = g z := Classical.byContradiction fun ng => hz ((h x z hxz).mpr ng)
      have b : g y = g z := Classical.byContradiction fun ng => hz (e.trans ((h y z hyz).mpr ng))
      exact (h x y ne).mp e (a.trans b.symm)
    have cf : Constant f := fun u v => (fixed u).symm.trans (fixed v)
    right
    refine ⟨cf, ?_⟩
    intro u v huv
    by_contra nuv
    exact (h u v nuv).mp (cf u v) huv

#print axioms exchange_test
#print axioms alternatives
#print axioms complementary
end BoundaryExchange
