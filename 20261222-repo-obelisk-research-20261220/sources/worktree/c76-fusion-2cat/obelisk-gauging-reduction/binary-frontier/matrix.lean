namespace Channel
open Imbalance
-- Integer C4 coordinate change of sum of oriented e-coordinate over one cut.
theorem cyctile (a : Window) (n : ℤ) (h : admissible a) :
    (n * d a - 2 * localBit a (decide (n % 2 = 1))) % 4 = 0 := by
  have hh : d a = 2 * (d a / 2) := by
    unfold admissible at h
    unfold d
    omega
  have hn : n = n%2 + 2*(n/2) := by omega
  have he : n*d a = (n%2)*(2*(d a/2)) + 4*((n/2)*(d a/2)) := by
    calc
      n*d a = (n%2+2*(n/2))*(2*(d a/2)) := congrArg₂ (· * ·) hn hh
      _ = _ := by ring
  rw [he]
  rcases (show n%2 = 0 ∨ n%2 = 1 by omega) with hz|hz <;>
    simp [hz,localBit]

theorem along (xs : List (Window × ℤ)) (h : ∀ z ∈ xs, admissible z.1) :
    ((xs.map fun z => z.2 * d z.1).sum -
      2 * (xs.map fun z => localBit z.1 (decide (z.2 % 2 = 1))).sum) % 4 = 0 := by
  induction xs with
  | nil => rfl
  | cons z xs ih =>
    have t := cyctile z.1 z.2 (h z (by simp))
    have u := ih (fun x hx => h x (by simp [hx]))
    simp only [List.map_cons,List.sum_cons]
    omega

theorem abelian (xs : List (Window × ℤ)) (h : ∀ z ∈ xs, admissible z.1)
    (closed : (xs.map fun z => z.2 * d z.1).sum % 4 = 0) :
    (xs.map fun z => localBit z.1 (decide (z.2 % 2 = 1))).sum % 2 = 0 := by
  have w := along xs h
  omega

-- Lower subspaces for a forward obstruction. No transitivity or group
-- assumption on the operations is used.
variable {V A : Type} [Preorder V]
theorem forward (f : V → A → V) (mon : ∀ a, Monotone (fun s => f s a))
    (family : Set V) (stable : ∀ s ∈ family, ∀ a, ∃ u ∈ family, u ≤ f s a)
    (s : V) (init : ∃ b ∈ family, b ≤ s) (w : List A) :
    ∃ b ∈ family, b ≤ w.foldl f s := by
  induction w generalizing s with
  | nil => exact init
  | cons a w ih =>
    obtain ⟨b,hb,le⟩ := init
    obtain ⟨u,hu,h⟩ := stable b hb a
    exact ih (f s a) ⟨u,hu,h.trans (mon a le)⟩

theorem unbounded (f : V → A → V) (mon : ∀ a, Monotone (fun s => f s a))
    (family : Set V) (stable : ∀ s ∈ family, ∀ a, ∃ u ∈ family, u ≤ f s a)
    (s k : V) (init : ∃ b ∈ family, b ≤ s) (live : ∀ b ∈ family, ¬ b ≤ k)
    (w : List A) : ¬ w.foldl f s ≤ k := by
  obtain ⟨b,hb,le⟩ := forward f mon family stable s init w
  exact fun h => live b hb (le.trans h)
open BareContinuation
def sectors : Array (ℤ × ℤ × ℤ × ℤ) := #[(18368, 0, 0, 0), (18368, 0, 0, 0), (14400, 0, 0, 0), (14400, 0, 0, 0), (18368, 0, 0, 0), (18368, 0, 0, 0), (14400, 0, 0, 0), (14400, 0, 0, 0), (-64, 0, 0, 0), (-64, 0, 0, 0), (64, 16384, 0, 0), (64, 16384, 0, 0), (-64, 0, 0, 0), (-64, 0, 0, 0), (64, 16384, 0, 0), (64, 16384, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (16320, 0, 0, 0), (16320, 0, 0, 0), (16448, 0, 0, 0), (16448, 0, 0, 0), (16320, 0, 0, 0), (16320, 0, 0, 0), (16448, 0, 0, 0), (16448, 0, 0, 0), (-64, 0, 0, 0), (-64, 0, 0, 0), (64, 16384, 0, 0), (64, 16384, 0, 0), (-64, 0, 0, 0), (-64, 0, 0, 0), (64, 16384, 0, 0), (64, 16384, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0)]
theorem localizes : ∀ i : Fin 64,
    let (a,b,c,d) := sectors[i.val]!
    c = 0 ∧ d = 0 ∧ rawNum false i = a+b ∧ rawNum true i = a-b ∧
    (b ≠ 0 ↔ exception i = true) := by decide +kernel
end Channel
