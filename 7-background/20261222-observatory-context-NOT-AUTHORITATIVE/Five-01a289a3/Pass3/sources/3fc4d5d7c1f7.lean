import Mathlib.Tactic.Ring
import Obelisk
import Obelisk.Readings.Continuations
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic.Linarith

namespace SharpCut
/-- Constancy of one nonconstant word parity contradicts coverage. -/
theorem parity_obstruction {X W : Type} (read : X → W) (parity : W → Bool)
    (nontrivial : Function.Surjective parity)
    (recovers : ∃ d : {b // ∃ _ : X, () = b} → Bool,
      ∀ x : X, d ⟨(),x,rfl⟩ = parity (read x)) :
    ¬ Function.Surjective read := by
  intro sur
  have h := (Obelisk.recovery_iff_constant_on_fibres
    (fun _ : X => ()) (fun x => parity (read x))).mp recovers
  obtain ⟨u,hu⟩ := nontrivial true
  obtain ⟨v,hv⟩ := nontrivial false
  obtain ⟨x,rfl⟩ := sur u
  obtain ⟨y,rfl⟩ := sur v
  have e := h x y rfl
  simp [hu,hv] at e
open ObeliskSearch
theorem future {I P : Type} (E : I → P → Prop) (h : Irredundant E)
    (s t : P → Prop) (same : ∀ i, Hit (E i) s ↔ Hit (E i) t) :
    SameFuture E s t := (memory_iff h s t).mpr same
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms parity_obstruction
#print axioms future

/-- Orthogonality on squares of four edges isolates an active triangle. -/
theorem fourthEdge (a b c d : Bool)
    (identity : (a ^^ b ^^ c ^^ d) = false)
    (hb : b = false) (hc : c = false) (hd : d = false) : a = false := by
  simpa [hb,hc,hd] using identity

/-- If a translation vanishes off an internal set, injectivity on its
complement kills the translation. -/
theorem singleCut {X Y : Type} (A : X → Prop) (read : X → Y)
    (move : X → X) (inj : ∀ x y, A x → A y → read x = read y → x=y)
    (pres : ∀ x, A x → A (move x)) (blind : ∀ x, read x = read (move x)) :
    ∀ x, A x → x = move x :=
  fun x h => inj x (move x) h (pres x h) (blind x)

/-- An affine half is enough for a simultaneous linear decoder on
balanced cuts. The two layers can be replaced by parallel translates. -/
theorem twoLayers {V Y : Type} [AddCommGroup V] [AddCommGroup Y]
    (f : V →+ Y) (S : Set V) (D : Set Y) (t : V)
    (first : ∀ y, y ∈ D → ∃ x ∈ S, f x = y)
    (other : ∀ y, y ∉ D → y - f t ∈ D) :
    ∀ y, ∃ x ∈ S, f x = y ∨ f (x+t) = y := by
  intro y
  by_cases hy : y ∈ D
  · obtain ⟨x,hx,h⟩ := first y hy
    exact ⟨x,hx,Or.inl h⟩
  · obtain ⟨x,hx,h⟩ := first (y-f t) (other y hy)
    exact ⟨x,hx,Or.inr (by rw [map_add,h,sub_add_cancel])⟩

theorem halfBound (r d edges : ℕ) (h : r+d=56)
    (pivot : edges ≤ d) (visible : 6 ≤ edges) : r ≤ 50 := by omega

theorem outsideSquare (n inside small : ℕ) (hn : 8 ≤ n)
    (hi : 2 * inside ≤ n) (hu : 4 * small ≤ 2*n+inside)
    (avg : 16*n < 12*small+3+8*n) : False := by omega

theorem largeQuadratic (m k : ℕ) (hm : 32 ≤ m) (hk : 3 ≤ k) :
    8*(m+k*m) ≤ 4*m-3+k*(10*m-16) := by
  have h := Nat.mul_le_mul_right (10*m-16-8*m) hk
  have l : k * (10*m-16-8*m) + k*(8*m) = k*(10*m-16) := by
    rw [← Nat.mul_add,Nat.sub_add_cancel (by omega)]
  rw [show k * (8*m) = 8*(k*m) by ring] at l
  omega

theorem sparseBranch (t lost : ℕ) (hr : 30 + t ≤ 50)
    (cost : lost ≤ t+3) : 7 ≤ 30-lost := by omega

theorem dichotomy (r p s : ℕ)
    (bridge : s < 268435456 → r ≤ 50 ∧ 7 ≤ p)
    (escape : 50 < r ∨ p < 7) : 268435456 ≤ s := by
  by_contra! h
  have := bridge h
  omega

#print axioms fourthEdge
#print axioms singleCut
#print axioms twoLayers
#print axioms halfBound
#print axioms outsideSquare
#print axioms largeQuadratic
#print axioms sparseBranch
#print axioms dichotomy
end SharpCut

namespace SharpCut
theorem separation (n m : ℕ) (count : 462 ≤ n*46 + m*22)
    (pack : n ≤ 7) : 14 ≤ n+m := by omega
theorem separationSmall (r n : ℕ) (h : (r=1 ∧ 462 ≤ 210+n*10) ∨
    (r=2 ∧ 462 ≤ 98+n*22)) : 14 ≤ n+1 := by omega
theorem switch {X : Type} (read : X → X) (move : X → X)
    (constant : ∀ x, read (move x) = read x)
    (f : X → Bool) (flip : ∀ x, f (move x) = !f x) (x : X) :
    ¬ ∃ g : X → Bool, ∀ y, g (read y) = f y := by
  rintro ⟨g,h⟩
  have e := h (move x)
  rw [constant, h, flip] at e
  cases hfx : f x <;> simp [hfx] at e
#print axioms separation
#print axioms separationSmall
#print axioms switch
end SharpCut
