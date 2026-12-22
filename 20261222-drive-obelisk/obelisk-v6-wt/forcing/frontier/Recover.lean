import Returns
import Counter

/-! Recover the moves and the generated subgroup from the silence
relation on signed histories alone. No additivity is assumed of a move. -/
namespace Obelisk.Frontier
open Obelisk.Grouping Obelisk.Grouping.CountFromContrast Obelisk.Grouping.Orbit
open Obelisk.Grouping.Bags (a b s t)

def Move (D : RelationOnBags) (F : Bag → Bag) :=
  F 0 = 0 ∧ ∀ x y, D (x-y) (F x - F y)

def Reach (D : RelationOnBags) (z v w : Bag) :=
  ∃ F G, Move D F ∧ Move D G ∧ F z + G v = w

def scalar (m n : ℤ) (x : Bag) := m • x + n • H x

theorem subH (x y : Bag) : H (x-y) = H x - H y := by
  funext i
  fin_cases i <;> simp [H] <;> ring

theorem scalar_move (m n : ℤ) : Move dark (scalar m n) := by
  constructor
  · simp [scalar,show H 0 = 0 by funext i; fin_cases i <;> decide]
  · intro x y
    have eq : scalar m n x - scalar m n y = scalar m n (x-y) := by
      simp only [scalar,subH,smul_sub]
      abel
    rw [eq]
    exact dark_law.add (dark_law.signed (dark_law.self _) m)
      (dark_law.signed (dark_law.step (dark_law.self _)) n)

theorem independent {x y w : Bag} (live : ¬dark x y)
    (p : dark x w) (q : dark y w) : w = 0 := by
  let n := (closure x y).toAddSubgroup.index
  have each (u : Bag) : dark w (n • u) := by
    have hu : n • u ∈ closure x y := (closure x y).toAddSubgroup.nsmul_index_mem u
    obtain ⟨r,k,l,j,eq⟩ := (mem _ _ _).mp hu
    rw [← eq]
    have h := dark_law
    exact h.add (h.add (h.signed (h.swap p) r) (h.signed (h.step (h.swap p)) k))
      (h.add (h.signed (h.swap q) l) (h.signed (h.step (h.swap q)) j))
  have all (u : Bag) := dark_law.across n (each u)
  have nz : n ≠ 0 := by
    intro e
    apply live
    unfold dark
    rw [← quotient_size, show Nat.card (State x y) = 0 from e,Int.natCast_zero]
  exact (smul_eq_zero.mp (dark_law.detects _ all)).resolve_left nz

theorem live_ab : ¬dark a b := by unfold dark; decide

def Three (F : Bag → Bag) := F 0 = 0 ∧
    (∀ x, dark x (F x)) ∧
    (∀ x, dark (x-a) (F x-F a)) ∧
    (∀ x, dark (x-b) (F x-F b))

theorem at_a {w : Bag} (p : dark a w) : w = scalar (w 0) (w 2) a := by
  have h := (dark_iff _ _).mp p
  simp [a,dot_raw,flipPair,H] at h
  funext i
  fin_cases i <;> simp only [scalar,Pi.add_apply,Pi.smul_apply,smul_eq_mul] <;>
    simp [a,H] <;> omega

theorem pin {x y : Bag} {F : Bag → Bag} {m n : ℤ} (known : F y = scalar m n y)
    (self : dark x (F x)) (other : dark (x-y) (F x-F y)) (live : ¬dark y x) :
    F x = scalar m n x := by
  have p (z : Bag) : dark z (scalar m n z) := by
    have h := scalar_move m n
    simpa only [h.1,sub_zero] using h.2 z 0
  have u := dark_law.sub self (p x)
  have q := dark_law.sub other ((scalar_move m n).2 x y)
  rw [known,sub_sub_sub_cancel_right] at q
  have r := dark_law.sub (dark_law.swap u) (dark_law.swap q)
  rw [sub_sub_cancel] at r
  exact sub_eq_zero.mp (independent live (dark_law.swap r) u)

theorem three_form {F : Bag → Bag} (h : Three F) :
    ∃ m n : ℤ, F = scalar m n := by
  have fa := at_a (h.2.1 a)
  have fb := pin fa (h.2.1 b) (h.2.2.1 b) live_ab
  refine ⟨F a 0,F a 2,?_⟩
  funext x
  by_cases ax : dark a x
  · by_cases bx : dark b x
    · rw [independent live_ab ax bx,h.1,(scalar_move (F a 0) (F a 2)).1]
    · exact pin fb (h.2.1 x) (h.2.2.2 x) bx
  · exact pin fa (h.2.1 x) (h.2.2.1 x) ax

theorem move_iff (F : Bag → Bag) :
    Move dark F ↔ ∃ m n : ℤ, F = scalar m n := by
  constructor
  · intro h
    exact three_form ⟨h.1, fun x => by simpa only [h.1,sub_zero] using h.2 x 0,
      fun x => h.2 x a, fun x => h.2 x b⟩
  · rintro ⟨m,n,rfl⟩
    exact scalar_move m n

theorem intrinsic (z v w : Bag) : Reach dark z v w ↔ w ∈ closure z v := by
  rw [mem]
  constructor
  · rintro ⟨F,G,h,k,eq⟩
    obtain ⟨m,n,rfl⟩ := (move_iff _).mp h
    obtain ⟨r,l,rfl⟩ := (move_iff _).mp k
    exact ⟨m,n,r,l,eq⟩
  · rintro ⟨m,n,r,l,eq⟩
    exact ⟨_,_,scalar_move m n,scalar_move r l,eq⟩

end Obelisk.Frontier
#print axioms Obelisk.Frontier.three_form
#print axioms Obelisk.Frontier.move_iff
#print axioms Obelisk.Frontier.intrinsic
