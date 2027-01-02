
/-! ## 55. Premise 2 removed: compositionality and bilinearity follow from the price of `compare`. The dictionary prices
    `compare` at 0 paid changes (row 08). With one side fixed as the anchor, the reading of the other side is then a
    formula of free words only: bits, reads and `other`. Such a formula is affine (`free_affine`). With the symmetry and
    self-silence the dictionary states, and names carrying only equality (row 02), the wire comparison is silence or
    the parity of shared endpoints: no bilinearity, compositionality or silence of the empty profile is assumed. -/
namespace FreeCompare
/-- The dictionary's formula words (rows 06, 07, 09, 10). -/
inductive Fm where
  | bit (b : Bool)
  | read (i : Nat)
  | other (p q : Fm)
  | change (p q : Fm)
/-- Paid `change` cost (rows 09 and 10: `other` costs 0, `change` costs 1). -/
def Fm.cost : Fm → Nat
  | .bit _ => 0
  | .read _ => 0
  | .other p q => p.cost + q.cost
  | .change p q => p.cost + q.cost + 1
def Fm.eval (v : Nat → Bool) : Fm → Bool
  | .bit b => b
  | .read i => v i
  | .other p q => xor (p.eval v) (q.eval v)
  | .change p q => p.eval v && q.eval v
/-- A formula with no paid change is affine. -/
theorem free_affine (φ : Fm) (h : φ.cost = 0) (v w : Nat → Bool) :
    φ.eval (vplus v w) = xor (xor (φ.eval v) (φ.eval w)) (φ.eval (fun _ => false)) := by
  induction φ with
  | bit b => show b = xor (xor b b) b; cases b <;> rfl
  | read i => show xor (v i) (w i) = xor (xor (v i) (w i)) false; cases v i <;> cases w i <;> rfl
  | other p q ihp ihq =>
    simp only [Fm.cost] at h
    have hp : p.cost = 0 := by omega
    have hq : q.cost = 0 := by omega
    show xor (p.eval (vplus v w)) (q.eval (vplus v w)) = _
    rw [ihp hp, ihq hq]; simp only [Fm.eval]
    cases p.eval v <;> cases p.eval w <;> cases q.eval v <;> cases q.eval w <;>
      cases p.eval (fun _ => false) <;> cases q.eval (fun _ => false) <;> rfl
  | change p q _ _ => simp only [Fm.cost] at h; omega
theorem swap_zero (a b : Nat) : swapv a b (fun _ => false) = (fun _ => false) := funext fun _ => rfl
theorem wire21 : wire 2 1 = vplus (wire 0 2) (wire 0 1) := by
  funext k; simp only [wire, vplus]
  cases decide (k = 0) <;> cases decide (k = 2) <;> cases decide (k = 1) <;> rfl
theorem swap02 : swapv 0 2 (wire 0 1) = wire 2 1 := by
  funext k; simp only [swapv, wire]
  by_cases h0 : k = 0
  · subst h0; rfl
  · by_cases h2 : k = 2
    · subst h2; rfl
    · rw [if_neg h0, if_neg h2]; simp [h0, h2]
/-- The Free Comparison Theorem on wires. -/
theorem free_wire_forms (n : Nat) (hn : 3 ≤ n) (f : (Nat → Bool) → (Nat → Bool) → Bool)
    (price : ∀ u, EvenIn n u → ∃ φ : Fm, φ.cost = 0 ∧ ∀ v, EvenIn n v → f u v = φ.eval v)
    (symm : ∀ u v, EvenIn n u → EvenIn n v → f u v = f v u)
    (self : ∀ u, EvenIn n u → f u u = false)
    (names : ∀ a b u v, a < n → b < n → EvenIn n u → EvenIn n v → f (swapv a b u) (swapv a b v) = f u v) :
    (∀ u v, EvenIn n u → EvenIn n v → f u v = false) ∨
    (∀ u v, EvenIn n u → EvenIn n v → f u v = xs (List.range n) (fun k => u k && v k)) := by
  have E0 := even_zero n
  have aff : ∀ u v w, EvenIn n u → EvenIn n v → EvenIn n w →
      f u (vplus v w) = xor (xor (f u v) (f u w)) (f u (fun _ => false)) := by
    intro u v w hu hv hw
    obtain ⟨φ, hc, hφ⟩ := price u hu
    rw [hφ _ (even_plus n v w hv hw), hφ v hv, hφ w hw, hφ _ E0, free_affine φ hc]
  -- the comparison with the empty profile
  let lam := fun u => f u (fun _ => false)
  have lam_add : ∀ u v, EvenIn n u → EvenIn n v → lam (vplus u v) = xor (lam u) (lam v) := by
    intro u v hu hv
    show f (vplus u v) _ = xor (f u _) (f v _)
    rw [symm _ _ (even_plus n u v hu hv) E0, aff _ u v E0 hu hv, self _ E0, symm _ u E0 hu, symm _ v E0 hv]
    cases f u (fun _ => false) <;> cases f v (fun _ => false) <;> rfl
  have lam_swap : ∀ a b u, a < n → b < n → EvenIn n u → lam (swapv a b u) = lam u := by
    intro a b u ha hb hu
    show f (swapv a b u) _ = f u _
    rw [← swap_zero a b]; exact names a b u _ ha hb hu E0
  have w01 : lam (wire 0 1) = false := by
    have e1 := lam_swap 0 2 (wire 0 1) (by omega) (by omega) (even_wire n 0 1 (by omega) (by omega))
    rw [swap02, wire21, lam_add _ _ (even_wire n 0 2 (by omega) (by omega)) (even_wire n 0 1 (by omega) (by omega))] at e1
    have e2 := lam_swap 1 2 (wire 0 1) (by omega) (by omega) (even_wire n 0 1 (by omega) (by omega))
    rw [swap_wire_move 1 2 (by omega) (by omega) (by omega)] at e2
    rw [e2] at e1; revert e1; cases lam (wire 0 1) <;> simp
  have wi : ∀ i, i < n → i ≠ 0 → lam (wire 0 i) = false := by
    intro i hi h0
    by_cases h1 : i = 1
    · rw [h1]; exact w01
    · have := lam_swap 1 i (wire 0 1) (by omega) hi (even_wire n 0 1 (by omega) (by omega))
      rw [swap_wire_move 1 i (by omega) h0 (fun e => h1 e.symm)] at this
      rw [this]; exact w01
  have lam_sum : ∀ L : List Nat, (∀ i ∈ L, i < n ∧ i ≠ 0) → lam (vsumL L) = false := by
    intro L hL
    induction L with
    | nil => show f _ _ = false; exact self _ E0
    | cons i L ih =>
      have hi := hL i (List.mem_cons_self i L)
      have hL' : ∀ j ∈ L, j < n ∧ j ≠ 0 := fun j hj => hL j (List.mem_cons_of_mem i hj)
      show lam (vplus (wire 0 i) (vsumL L)) = false
      rw [lam_add _ _ (even_wire n 0 i (by omega) hi.1) (even_vsumL n (by omega) L fun j hj => (hL' j hj).1),
        wi i hi.1 hi.2, ih hL']; rfl
  have lam0 : ∀ u, EvenIn n u → lam u = false := by
    intro u hu
    rw [decomp n (by omega) u hu]
    exact lam_sum _ fun i hi => by
      have := (List.mem_filter.mp hi).1; exact (nz_mem n i).mp this
  have hr : ∀ u v w, EvenIn n u → EvenIn n v → EvenIn n w → f w (vplus u v) = xor (f w u) (f w v) := by
    intro u v w hu hv hw
    rw [aff w u v hw hu hv]
    have : f w (fun _ => false) = false := lam0 w hw
    rw [this]; cases f w u <;> cases f w v <;> rfl
  have hl : ∀ u v w, EvenIn n u → EvenIn n v → EvenIn n w → f (vplus u v) w = xor (f u w) (f v w) := by
    intro u v w hu hv hw
    rw [symm _ _ (even_plus n u v hu hv) hw, hr u v w hu hv hw, symm w u hw hu, symm w v hw hv]
  exact wire_forms n hn f hl hr self fun a b u v _ ha _ hb hu hv => names a b u v ha hb hu hv
/-- Both laws have price 0: for a fixed anchor u, the dot product with u is a formula of `other` and reads. -/
def dotFm (u : Nat → Bool) : List Nat → Fm
  | [] => .bit false
  | k :: L => if u k then .other (.read k) (dotFm u L) else dotFm u L
theorem dotFm_ok (u v : Nat → Bool) (L : List Nat) :
    (dotFm u L).cost = 0 ∧ (dotFm u L).eval v = xs L (fun k => u k && v k) := by
  induction L with
  | nil => exact ⟨rfl, rfl⟩
  | cons k L ih =>
    unfold dotFm
    cases hu : u k
    · simp only [Bool.false_eq_true, if_false]
      refine ⟨ih.1, ?_⟩; rw [ih.2]; show _ = xor (u k && v k) _; rw [hu, Bool.false_and, Bool.false_xor]; rfl
    · simp only [if_true]
      refine ⟨by simp only [Fm.cost]; rw [ih.1], ?_⟩
      show xor (v k) ((dotFm u L).eval v) = xor (u k && v k) _; rw [hu, ih.2]; rfl
/-- Sharp: renamings that fix endpoint 0 are not enough. f(u, v) = u₀ ⊕ v₀ has price 0, is symmetric, self-silent
    and unchanged by every swap of two endpoints other than 0, yet it is neither silence nor the dot product. -/
theorem names_needed : let f := fun (u v : Nat → Bool) => xor (u 0) (v 0)
    (∀ u, ∃ φ : Fm, φ.cost = 0 ∧ ∀ v, f u v = φ.eval v) ∧ (∀ u v, f u v = f v u) ∧ (∀ u, f u u = false) ∧
    (∀ a b u v, a ≠ 0 → b ≠ 0 → f (swapv a b u) (swapv a b v) = f u v) ∧
    f (wire 0 1) (wire 1 2) = true ∧ f (wire 0 1) (wire 0 2) ≠ xs (List.range 3) (fun k => wire 0 1 k && wire 0 2 k) := by
  intro f
  refine ⟨fun u => ⟨.other (.bit (u 0)) (.read 0), rfl, fun v => rfl⟩, fun u v => ?_, fun u => ?_,
    fun a b u v ha hb => ?_, by decide, by decide⟩
  · show xor (u 0) (v 0) = xor (v 0) (u 0); cases u 0 <;> cases v 0 <;> rfl
  · show xor (u 0) (u 0) = false; cases u 0 <;> rfl
  · show xor (u (if 0 = a then b else if 0 = b then a else 0)) (v (if 0 = a then b else if 0 = b then a else 0)) = _
    rw [if_neg (Ne.symm ha), if_neg (Ne.symm hb)]
/-- On profiles of any kind: price 0, symmetry and a silent empty profile make the comparison compositional with XOR,
    the hypothesis of row 72, which then gives bilinearity. -/
theorem free_compositional (f : (Nat → Bool) → (Nat → Bool) → Bool)
    (price : ∀ u, ∃ φ : Fm, φ.cost = 0 ∧ ∀ v, f u v = φ.eval v)
    (symm : ∀ u v, f u v = f v u) (empty : ∀ u, f (fun _ => false) u = false) :
    ∀ u v w, f (vplus u v) w = xor (f u w) (f v w) := by
  intro u v w
  obtain ⟨φ, hc, hφ⟩ := price w
  rw [symm, hφ, free_affine φ hc, ← hφ, ← hφ, ← hφ, symm w u, symm w v, symm w, empty]
  cases f u w <;> cases f v w <;> rfl
end FreeCompare
