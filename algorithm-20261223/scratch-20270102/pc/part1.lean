
/-! ## 38. The width-w panel cost J_w (`encode`), with the dictionary's Build recursion
    (1-obl-language/.../fundamental-9d56c052/DICTIONARY.md, section 3.4). `other` is free; each `change` a ∧ b costs 1. -/
section PanelCost
open Classical
/-- An affine combination of wires: a constant plus the sum of the listed wires. -/
def affv {X : Type} (c : Bool) (U : List (X → Bool)) (x : X) : Bool := xor c (xs U (fun v => v x))
def Aff {X : Type} (V : List (X → Bool)) (t : X → Bool) : Prop := ∃ c U, (∀ v ∈ U, v ∈ V) ∧ ∀ x, t x = affv c U x
/-- Build(0, V, T) iff T ⊆ Aff(V); Build(k + 1, V, T) iff some a, b ∈ Aff(V) give Build(k, V ∪ {a ∧ b}, T). -/
def Build {X : Type} : Nat → List (X → Bool) → List (X → Bool) → Prop
  | 0, V, T => ∀ t ∈ T, Aff V t
  | k + 1, V, T => ∃ a b, Aff V a ∧ Aff V b ∧ Build k (V ++ [fun x => a x && b x]) T
/-- Covers(Q, f): equal panel readings force equal answers; the decoder is free. -/
def PCovers {X : Type} (Q : List (X → Bool)) (f : X → Bool) : Prop :=
  ∀ x y, Q.map (fun q => q x) = Q.map (fun q => q y) → f x = f y
theorem xs_map {U W : Type} (h : U → W) (f : W → Bool) : ∀ L : List U, xs (L.map h) f = xs L (fun u => f (h u))
  | [] => rfl
  | a :: L => by show xor (f (h a)) (xs (L.map h) f) = xor (f (h a)) (xs L _); rw [xs_map h f L]
theorem xs_append {U : Type} (f : U → Bool) : ∀ A B : List U, xs (A ++ B) f = xor (xs A f) (xs B f)
  | [], B => by simp [xs]
  | a :: A, B => by
    show xor (f a) (xs (A ++ B) f) = xor (xor (f a) (xs A f)) (xs B f)
    rw [xs_append f A B, Bool.xor_assoc]
theorem aff_comp {X Y : Type} (φ : Y → X) (V : List (X → Bool)) (t : X → Bool) (h : Aff V t) :
    Aff (V.map (fun v => fun y => v (φ y))) (fun y => t (φ y)) := by
  obtain ⟨c, U, hU, ht⟩ := h
  refine ⟨c, U.map (fun v => fun y => v (φ y)), fun v hv => ?_, fun y => ?_⟩
  · obtain ⟨v', hv', rfl⟩ := List.mem_map.mp hv; exact List.mem_map.mpr ⟨v', hU v' hv', rfl⟩
  · show t (φ y) = _; rw [ht]; unfold affv; rw [xs_map]
theorem build_comp {X Y : Type} (φ : Y → X) : ∀ k (V T : List (X → Bool)), Build k V T →
    Build k (V.map (fun v => fun y => v (φ y))) (T.map (fun t => fun y => t (φ y)))
  | 0, V, T, h => fun t ht => by
    obtain ⟨t', ht', rfl⟩ := List.mem_map.mp ht; exact aff_comp φ V t' (h t' ht')
  | k + 1, V, T, ⟨a, b, ha, hb, h⟩ => by
    refine ⟨fun y => a (φ y), fun y => b (φ y), aff_comp φ V a ha, aff_comp φ V b hb, ?_⟩
    have := build_comp φ k _ T h
    rwa [List.map_append] at this
/-- On the cube of the coordinates l, t is affine: a constant plus a parity of coordinates. -/
def IsAffOn {I : Type} [DecidableEq I] (l : List I) (t : (I → Bool) → Bool) : Prop :=
  ∃ (c : Bool) (α : I → Bool), ∀ u ∈ allAssign l, t u = xor c (xs l (fun j => α j && u j))
theorem isaff_const {I : Type} [DecidableEq I] (l : List I) (c : Bool) : IsAffOn l (fun _ => c) :=
  ⟨c, fun _ => false, fun u _ => by
    show c = xor c (xs l (fun j => false && u j)); rw [xs_zero (fun j => false && u j) l (fun _ _ => rfl)]; simp⟩
theorem isaff_xor {I : Type} [DecidableEq I] (l : List I) (t1 t2 : (I → Bool) → Bool) (h1 : IsAffOn l t1)
    (h2 : IsAffOn l t2) : IsAffOn l (fun u => xor (t1 u) (t2 u)) := by
  obtain ⟨c1, α1, e1⟩ := h1; obtain ⟨c2, α2, e2⟩ := h2
  refine ⟨xor c1 c2, fun j => xor (α1 j) (α2 j), fun u hu => ?_⟩
  show xor (t1 u) (t2 u) = xor (xor c1 c2) (xs l (fun j => xor (α1 j) (α2 j) && u j))
  rw [e1 u hu, e2 u hu]
  have : xs l (fun j => xor (α1 j) (α2 j) && u j) = xor (xs l (fun j => α1 j && u j)) (xs l (fun j => α2 j && u j)) := by
    rw [← xs_xor]; apply xs_congr; intro j; cases α1 j <;> cases α2 j <;> cases u j <;> rfl
  rw [this]; cases c1 <;> cases c2 <;> cases xs l (fun j => α1 j && u j) <;> cases xs l (fun j => α2 j && u j) <;> rfl
theorem isaff_of_aff {I : Type} [DecidableEq I] (l : List I) (V : List ((I → Bool) → Bool))
    (hV : ∀ v ∈ V, IsAffOn l v) (t : (I → Bool) → Bool) (ht : Aff V t) : IsAffOn l t := by
  obtain ⟨c, U, hU, e⟩ := ht
  have key : ∀ U : List ((I → Bool) → Bool), (∀ v ∈ U, v ∈ V) → ∀ c, IsAffOn l (fun u => affv c U u) := by
    intro U; induction U with
    | nil => intro _ c; exact ⟨c, fun _ => false, fun u _ => by
        show xor c (xs [] (fun (v : (I → Bool) → Bool) => v u)) = xor c (xs l (fun j => false && u j))
        rw [xs_zero (fun j => false && u j) l (fun _ _ => rfl)]; rfl⟩
    | cons v U ih =>
      intro hU c
      have h1 := ih (fun w hw => hU w (List.mem_cons_of_mem v hw)) c
      have h2 := hV v (hU v (List.mem_cons_self v U))
      obtain ⟨c3, α3, e3⟩ := isaff_xor l _ _ h1 h2
      refine ⟨c3, α3, fun u hu => ?_⟩
      rw [← e3 u hu]
      show xor c (xor (v u) (xs U (fun w => w u))) = xor (xor c (xs U (fun w => w u))) (v u)
      cases c <;> cases v u <;> cases xs U (fun w => w u) <;> rfl
  obtain ⟨c', α', e'⟩ := key U hU c
  exact ⟨c', α', fun u hu => by rw [e u]; exact e' u hu⟩
/-- Involution counting: a σ that is an involution on a nodup list and swaps p with q equalizes their counts. -/
theorem filter_invol {Y : Type} (L : List Y) (hnd : L.Nodup) (σ : Y → Y) (hσ : ∀ y ∈ L, σ y ∈ L)
    (hinv : ∀ y ∈ L, σ (σ y) = y) (p q : Y → Bool) (hpq : ∀ y ∈ L, p y = true → q (σ y) = true)
    (hqp : ∀ y ∈ L, q y = true → p (σ y) = true) : (L.filter p).length = (L.filter q).length := by
  have inj : ∀ (r : Y → Bool), ∀ y ∈ L.filter r, ∀ y' ∈ L.filter r, σ y = σ y' → y = y' := fun r y hy y' hy' e => by
    rw [← hinv y (List.mem_filter.mp hy).1, ← hinv y' (List.mem_filter.mp hy').1, e]
  apply Nat.le_antisymm
  · have := nodup_length_le ((L.filter p).map σ) (L.filter q) (nodup_map_on σ _ (inj p) ((List.filter_sublist _).nodup hnd))
      (fun z hz => by
        obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hz
        obtain ⟨hyL, hyp⟩ := List.mem_filter.mp hy
        exact List.mem_filter.mpr ⟨hσ y hyL, hpq y hyL hyp⟩)
    rwa [List.length_map] at this
  · have := nodup_length_le ((L.filter q).map σ) (L.filter p) (nodup_map_on σ _ (inj q) ((List.filter_sublist _).nodup hnd))
      (fun z hz => by
        obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hz
        obtain ⟨hyL, hyq⟩ := List.mem_filter.mp hy
        exact List.mem_filter.mpr ⟨hσ y hyL, hqp y hyL hyq⟩)
    rwa [List.length_map] at this
/-- A parity sum is unchanged by an involution of the list. -/
theorem xs_invol {Y : Type} (L : List Y) (hnd : L.Nodup) (σ : Y → Y) (hσ : ∀ y ∈ L, σ y ∈ L)
    (hinv : ∀ y ∈ L, σ (σ y) = y) (G : Y → Bool) : xs L (fun y => G (σ y)) = xs L G := by
  rw [xs_count, xs_count, filter_invol L hnd σ hσ hinv (fun y => G (σ y)) G (fun y _ h => h)
    (fun y hy h => by show G (σ (σ y)) = true; rw [hinv y hy]; exact h)]
/-- A parity sum vanishes when a fixed-point-free involution keeps G and flips a side bit s. -/
theorem xs_pair_zero {Y : Type} (L : List Y) (hnd : L.Nodup) (σ : Y → Y) (hσ : ∀ y ∈ L, σ y ∈ L)
    (hinv : ∀ y ∈ L, σ (σ y) = y) (G s : Y → Bool) (hG : ∀ y ∈ L, G (σ y) = G y) (hs : ∀ y ∈ L, s (σ y) = !s y) :
    xs L G = false := by
  have e := filter_invol L hnd σ hσ hinv (fun y => G y && s y) (fun y => G y && !s y)
    (fun y hy h => by simp only [Bool.and_eq_true] at h ⊢; rw [hG y hy, hs y hy]; simp [h.1, h.2])
    (fun y hy h => by simp only [Bool.and_eq_true, Bool.not_eq_true'] at h ⊢; rw [hG y hy, hs y hy]; simp [h.1, h.2])
  have sp := filter_compl_len s (L.filter G)
  rw [List.filter_filter, List.filter_filter] at sp
  have e1 : (L.filter (fun y => s y && G y)) = L.filter (fun y => G y && s y) := by
    congr 1; funext y; exact Bool.and_comm _ _
  have e2 : (L.filter (fun y => !s y && G y)) = L.filter (fun y => G y && !s y) := by
    congr 1; funext y; exact Bool.and_comm _ _
  rw [e1, e2] at sp
  rw [xs_count]; simp; omega
/-- Parity sums over two nodup lists with the same members agree. -/
theorem xs_same_members {Y : Type} (L1 L2 : List Y) (h1 : L1.Nodup) (h2 : L2.Nodup) (hm : ∀ y, y ∈ L1 ↔ y ∈ L2)
    (G : Y → Bool) : xs L1 G = xs L2 G := by
  rw [xs_count, xs_count]
  have : (L1.filter G).length = (L2.filter G).length := Nat.le_antisymm
    (nodup_length_le _ _ ((List.filter_sublist _).nodup h1) (fun y hy => by
      obtain ⟨a, b⟩ := List.mem_filter.mp hy; exact List.mem_filter.mpr ⟨(hm y).mp a, b⟩))
    (nodup_length_le _ _ ((List.filter_sublist _).nodup h2) (fun y hy => by
      obtain ⟨a, b⟩ := List.mem_filter.mp hy; exact List.mem_filter.mpr ⟨(hm y).mpr a, b⟩))
  rw [this]
end PanelCost
