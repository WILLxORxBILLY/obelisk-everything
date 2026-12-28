/- Agent-written, 2026-12-28. The axis count of steps 25 and 26, for every number of wires (README, "How many axes"). On n ≥ 1
wires, the largest set of mutually other questions has exactly rule n members: 2, 3, 5, 9, then 8 more every 4 wires
(axis_count). Charges, own and BB are Obl.lean's, copied word for word. Core Lean only; no classical theorem is assumed.
Upper bound (bound): an even number of them is independent, so their subset sums are all different (sums_inj) and fit among
the 4^n charges (fits). When there are 2 n, their subset sums are all the charges (fills), and the signs (-1)^own add up to
2^n over all charges (G_allC) and to 2^n (-1)^⌊n/2⌋ over the subset sums (FL_closed), so n ≡ 0 or 1 mod 4 (full_case): the
Arf invariant, computed. One more, odd, needs n even (odd_case). Lower bound: base sets on 1 to 4 wires (base_Qs), and for 4
more wires, 8 more (step_Qs, construct_Qs). -/
set_option autoImplicit false
set_option linter.unusedSimpArgs false
set_option linter.deprecated false
namespace AxisCount
/-! Charges: Obl.lean's definitions, copied word for word (its B is Bc here) -/
abbrev C := Bool × Bool
def Bc (u v : C) : Bool := (u.1 && v.2) ^^ (u.2 && v.1)
def plus (u v : C) : C := (u.1 ^^ v.1, u.2 ^^ v.2)
def left (u v : C) : Bool := u.2 && v.1
abbrev Many := Nat → C
def padd (u v : Many) : Many := fun i => plus (u i) (v i)
def own : Nat → Many → Bool
  | 0, _ => false
  | n+1, u => own n u ^^ left (u n) (u n)
def BB : Nat → Many → Many → Bool
  | 0, _, _ => false
  | n+1, u, v => BB n u v ^^ Bc (u n) (v n)
theorem own_add : ∀ n u v, own n (padd u v) = (own n u ^^ own n v ^^ BB n u v)
  | 0, _, _ => rfl
  | n+1, u, v => by
    simp only [own, BB, own_add n u v, padd]
    generalize own n u = a; generalize own n v = b; generalize BB n u v = c
    obtain ⟨p, q⟩ := u n; obtain ⟨r, t⟩ := v n
    revert a b c p q r t; decide
theorem BB_add : ∀ n u v w, BB n (padd u v) w = (BB n u w ^^ BB n v w)
  | 0, _, _, _ => rfl
  | n+1, u, v, w => by
    simp only [BB, BB_add n u v w, padd]
    generalize BB n u w = a; generalize BB n v w = b
    obtain ⟨p, q⟩ := u n; obtain ⟨r, t⟩ := v n; obtain ⟨x, y⟩ := w n
    revert a b p q r t x y; decide
theorem BB_symm : ∀ n u v, BB n u v = BB n v u
  | 0, _, _ => rfl
  | n+1, u, v => by
    simp only [BB, BB_symm n u v]
    generalize BB n v u = a; obtain ⟨p, q⟩ := u n; obtain ⟨r, t⟩ := v n; revert a p q r t; decide
theorem BB_self : ∀ n u, BB n u u = false
  | 0, _ => rfl
  | n+1, u => by simp only [BB, BB_self n u]; obtain ⟨p, q⟩ := u n; revert p q; decide
def zeroC : Many := fun _ => (false, false)
theorem own_zero : ∀ n, own n zeroC = false
  | 0 => rfl
  | n+1 => by simp only [own, own_zero n, left, zeroC]; rfl
theorem BB_zero : ∀ n u, BB n zeroC u = false
  | 0, _ => rfl
  | n+1, u => by simp only [BB, BB_zero n u, Bc, zeroC]; obtain ⟨p, q⟩ := u n; revert p q; decide
theorem own_congr : ∀ n (u w : Many), (∀ i, i < n → u i = w i) → own n u = own n w
  | 0, _, _, _ => rfl
  | n+1, u, w, h => by simp only [own]; rw [own_congr n u w (fun i hi => h i (by omega)), h n (by omega)]
theorem BB_congr : ∀ n (u u' w w' : Many), (∀ i, i < n → u i = u' i) → (∀ i, i < n → w i = w' i) → BB n u w = BB n u' w'
  | 0, _, _, _, _, _, _ => rfl
  | n+1, u, u', w, w', h1, h2 => by
    simp only [BB]; rw [BB_congr n u u' w w' (fun i hi => h1 i (by omega)) (fun i hi => h2 i (by omega)), h1 n (by omega), h2 n (by omega)]
/-! All charges on n wires -/
def supp (n : Nat) (u : Many) : Prop := ∀ i, n ≤ i → u i = (false, false)
def upd (u : Many) (n : Nat) (c : C) : Many := fun i => if i = n then c else u i
def cs : List C := [(false, false), (true, false), (false, true), (true, true)]
def allC : Nat → List Many
  | 0 => [zeroC]
  | n + 1 => cs.flatMap (fun c => (allC n).map (fun u => upd u n c))
theorem allC_supp (n : Nat) (u : Many) (h : u ∈ allC n) : supp n u := by
  induction n generalizing u with
  | zero => simp only [allC, List.mem_singleton] at h; subst h; intro i _; rfl
  | succ n ih =>
    simp only [allC, List.mem_flatMap, List.mem_map] at h
    obtain ⟨c, _, w, hw, rfl⟩ := h
    intro i hi; simp only [upd]; rw [if_neg (by omega)]; exact ih w hw i (by omega)
theorem mem_allC (n : Nat) (u : Many) (h : supp n u) : u ∈ allC n := by
  induction n generalizing u with
  | zero => simp only [allC, List.mem_singleton]; funext i; exact h i (by omega)
  | succ n ih =>
    simp only [allC, List.mem_flatMap, List.mem_map]
    refine ⟨u n, ?_, upd u n (false, false), ih _ (fun i hi => ?_), ?_⟩
    · obtain ⟨p, q⟩ := u n; revert p q; decide
    · simp only [upd]; by_cases e : i = n
      · rw [if_pos e]
      · rw [if_neg e]; exact h i (by omega)
    · funext i; simp only [upd]; by_cases e : i = n
      · rw [if_pos e, e]
      · rw [if_neg e, if_neg e]
theorem allC_length (n : Nat) : (allC n).length = 4 ^ n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [allC, cs, List.length_flatMap, ih, Nat.pow_succ]; omega
theorem nodup_map_upd (n : Nat) (c : C) (l : List Many) (hl : l.Nodup) (hs : ∀ u, u ∈ l → supp n u) :
    (l.map (fun u => upd u n c)).Nodup := by
  induction l with
  | nil => simp
  | cons x l ih =>
    have hl' := List.nodup_cons.mp hl
    simp only [List.map_cons]
    refine List.nodup_cons.mpr ⟨?_, ih hl'.2 (fun u hu => hs u (List.mem_cons_of_mem x hu))⟩
    intro m; simp only [List.mem_map] at m; obtain ⟨y, hy, e⟩ := m
    apply hl'.1
    have : y = x := by
      funext i; have := congrFun e i; simp only [upd] at this
      by_cases ei : i = n
      · subst ei; rw [hs y (List.mem_cons_of_mem x hy) i (Nat.le_refl _), hs x List.mem_cons_self i (Nat.le_refl _)]
      · rw [if_neg ei, if_neg ei] at this; exact this
    rw [← this]; exact hy
theorem disj_upd (n : Nat) (c c' : C) (hc : c ≠ c') (l l' : List Many) :
    ∀ a, a ∈ l.map (fun u => upd u n c) → ∀ b, b ∈ l'.map (fun u => upd u n c') → a ≠ b := by
  intro a ha b hb e
  simp only [List.mem_map] at ha hb; obtain ⟨x, _, rfl⟩ := ha; obtain ⟨y, _, rfl⟩ := hb
  have := congrFun e n; simp only [upd, if_pos] at this; exact hc this
theorem allC_nodup (n : Nat) : (allC n).Nodup := by
  induction n with
  | zero => simp [allC]
  | succ n ih =>
    have hs : ∀ u, u ∈ allC n → supp n u := fun u hu => allC_supp n u hu
    simp only [allC, cs, List.flatMap_cons, List.flatMap_nil, List.append_nil]
    refine List.nodup_append.mpr ⟨nodup_map_upd n _ _ ih hs, List.nodup_append.mpr ⟨nodup_map_upd n _ _ ih hs,
      List.nodup_append.mpr ⟨nodup_map_upd n _ _ ih hs, nodup_map_upd n _ _ ih hs, ?_⟩, ?_⟩, ?_⟩
    · exact disj_upd n _ _ (by decide) _ _
    · intro a ha b hb; simp only [List.mem_append] at hb
      rcases hb with hb | hb
      · exact disj_upd n _ _ (by decide) _ _ a ha b hb
      · exact disj_upd n _ _ (by decide) _ _ a ha b hb
    · intro a ha b hb; simp only [List.mem_append] at hb
      rcases hb with hb | hb | hb
      · exact disj_upd n _ _ (by decide) _ _ a ha b hb
      · exact disj_upd n _ _ (by decide) _ _ a ha b hb
      · exact disj_upd n _ _ (by decide) _ _ a ha b hb
/-- The sign of a charge on n wires: -1 when its own change is 1 -/
def sgn (n : Nat) (u : Many) : Int := if own n u then -1 else 1
def G (n : Nat) (l : List Many) : Int := (l.map (sgn n)).sum
/-- **Over all charges on n wires, the signs add up to 2^n** (G_allC) -/
theorem G_allC (n : Nat) : G n (allC n) = 2 ^ n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have blk : ∀ c : C, ((allC n).map (fun u => upd u n c)).map (sgn (n + 1)) =
        (allC n).map (fun u => (if left c c then -1 else 1) * sgn n u) := by
      intro c; simp only [List.map_map]; apply List.map_congr_left; intro u hu
      have h1 : own n (upd u n c) = own n u := own_congr n (upd u n c) u (fun i hi => by simp only [upd]; rw [if_neg (by omega)])
      have h2 : upd u n c n = c := by simp [upd]
      simp only [Function.comp, sgn, own, h1, h2]; cases own n u <;> cases left c c <;> rfl
    simp only [G, allC, cs, List.flatMap_cons, List.flatMap_nil, List.append_nil, List.map_append, List.sum_append, blk]
    simp only [left, Bool.and_false, Bool.and_true, Bool.false_eq_true, if_false, if_true, Int.one_mul, List.map_id']
    have neg : ((allC n).map (fun u => (-1 : Int) * sgn n u)).sum = - ((allC n).map (sgn n)).sum := by
      induction allC n with
      | nil => rfl
      | cons x l ih2 => simp only [List.map_cons, List.sum_cons, ih2]; omega
    simp only [G] at ih
    rw [neg]; simp only [show (fun u => sgn n u) = sgn n from rfl, ih, Int.pow_succ]; omega
/-! Mutually other questions and their subset sums -/
/-- v 0, ..., v (N-1): questions on n wires (own change 0), every two other -/
structure Qs (n N : Nat) (v : Nat → Many) : Prop where
  sp : ∀ i, i < N → supp n (v i)
  q : ∀ i, i < N → own n (v i) = false
  ot : ∀ i j, i < N → j < N → i ≠ j → BB n (v i) (v j) = true
theorem Qs.mono {n N M : Nat} {v : Nat → Many} (h : Qs n N v) (hM : M ≤ N) : Qs n M v :=
  ⟨fun i hi => h.sp i (by omega), fun i hi => h.q i (by omega), fun i j hi hj e => h.ot i j (by omega) (by omega) e⟩
def sumL (v : Nat → Many) : List Nat → Many
  | [] => zeroC
  | i :: s => padd (v i) (sumL v s)
def tri : Nat → Bool | 0 => false | k + 1 => xor (tri k) (k % 2 == 1)
theorem supp_sumL (n : Nat) (v : Nat → Many) (s : List Nat) (h : ∀ i, i ∈ s → supp n (v i)) : supp n (sumL v s) := by
  induction s with
  | nil => intro i _; rfl
  | cons a s ih =>
    intro i hi; simp only [sumL, padd]; rw [h a List.mem_cons_self i hi, ih (fun j hj => h j (List.mem_cons_of_mem a hj)) i hi]; rfl
/-- The change between a subset sum and one of the questions: the parity of the others in the subset -/
theorem BB_sumL (n N : Nat) (v : Nat → Many) (hv : Qs n N v) (s : List Nat) (hs : s.Nodup) (hsN : ∀ i, i ∈ s → i < N)
    (j : Nat) (hj : j < N) : BB n (sumL v s) (v j) = decide ((s.length + (if j ∈ s then 1 else 0)) % 2 = 1) := by
  induction s with
  | nil => simp only [sumL, BB_zero]; simp
  | cons a s ih =>
    have hs' := List.nodup_cons.mp hs
    have ih' := ih hs'.2 (fun i hi => hsN i (List.mem_cons_of_mem a hi))
    simp only [sumL, BB_add, ih', List.length_cons, List.mem_cons]
    by_cases e : a = j
    · subst e; rw [BB_self]
      have : a ∉ s := hs'.1
      simp only [this, if_false, true_or, if_true, Bool.false_xor]
      rw [decide_eq_decide]; omega
    · rw [hv.ot a j (hsN a List.mem_cons_self) hj e]
      have e' : (j = a) = False := by simp; omega
      simp only [e', false_or]
      by_cases m : j ∈ s
      · simp only [m, if_true]; cases h : decide ((s.length + 1) % 2 = 1) <;> simp_all <;> omega
      · simp only [m, if_false]; cases h : decide ((s.length + 0) % 2 = 1) <;> simp_all <;> omega
/-- **The own change of a sum of s mutually other questions is s (s - 1)/2, mod 2** (own_sumL) -/
theorem own_sumL (n N : Nat) (v : Nat → Many) (hv : Qs n N v) (s : List Nat) (hs : s.Nodup) (hsN : ∀ i, i ∈ s → i < N) :
    own n (sumL v s) = tri s.length := by
  induction s with
  | nil => simp only [sumL, own_zero, List.length_nil, tri]
  | cons a s ih =>
    have hs' := List.nodup_cons.mp hs
    have ha : a < N := hsN a List.mem_cons_self
    simp only [sumL, own_add, hv.q a ha, ih hs'.2 (fun i hi => hsN i (List.mem_cons_of_mem a hi)), List.length_cons, tri]
    rw [BB_symm, BB_sumL n N v hv s hs'.2 (fun i hi => hsN i (List.mem_cons_of_mem a hi)) a ha]
    simp only [hs'.1, if_false, Nat.add_zero, Bool.false_xor]
    cases tri s.length <;> by_cases p : s.length % 2 = 1 <;> simp [p]
/-! Subsets of the first N indices -/
def subs : Nat → List (List Nat)
  | 0 => [[]]
  | n + 1 => subs n ++ (subs n).map (· ++ [n])
theorem subs_length (n : Nat) : (subs n).length = 2 ^ n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [subs, List.length_append, List.length_map, ih]; rw [Nat.pow_succ]; omega
theorem subs_mem (n : Nat) (s : List Nat) (h : s ∈ subs n) : s.Pairwise (· < ·) ∧ ∀ j, j ∈ s → j < n := by
  induction n generalizing s with
  | zero => simp only [subs, List.mem_singleton] at h; subst h; simp
  | succ n ih =>
    simp only [subs, List.mem_append, List.mem_map] at h
    rcases h with h | ⟨s', hs', rfl⟩
    · obtain ⟨a, b⟩ := ih s h; exact ⟨a, fun j hj => by have := b j hj; omega⟩
    · obtain ⟨a, b⟩ := ih s' hs'
      refine ⟨List.pairwise_append.mpr ⟨a, by simp, fun x hx y hy => ?_⟩, fun j hj => ?_⟩
      · simp only [List.mem_singleton] at hy; subst hy; exact b x hx
      · simp only [List.mem_append, List.mem_singleton] at hj; rcases hj with hj | hj
        · have := b j hj; omega
        · omega
theorem nodup_map_snoc (n : Nat) (l : List (List Nat)) (hl : l.Nodup) : (l.map (· ++ [n])).Nodup := by
  induction l with
  | nil => simp
  | cons x l ih =>
    have hl' := List.nodup_cons.mp hl
    simp only [List.map_cons]
    refine List.nodup_cons.mpr ⟨?_, ih hl'.2⟩
    intro m; simp only [List.mem_map] at m; obtain ⟨y, hy, e⟩ := m
    have : y = x := List.append_cancel_right e
    subst this; exact hl'.1 hy
theorem subs_nodup (n : Nat) : (subs n).Nodup := by
  induction n with
  | zero => simp [subs]
  | succ n ih =>
    simp only [subs]
    refine List.nodup_append.mpr ⟨ih, nodup_map_snoc n _ ih, ?_⟩
    intro x hx y hy e; subst e
    simp only [List.mem_map] at hy; obtain ⟨s', _, rfl⟩ := hy
    have := (subs_mem n _ hx).2 n (by simp); omega
theorem range_mem_subs (n : Nat) : List.range n ∈ subs n := by
  induction n with
  | zero => simp [subs]
  | succ n ih => simp only [subs, List.range_succ, List.mem_append, List.mem_map]; exact Or.inr ⟨_, ih, rfl⟩
theorem sorted_eq (l1 l2 : List Nat) (h1 : l1.Pairwise (· < ·)) (h2 : l2.Pairwise (· < ·)) (h : ∀ x, x ∈ l1 ↔ x ∈ l2) :
    l1 = l2 := by
  induction l1 generalizing l2 with
  | nil => cases l2 with
    | nil => rfl
    | cons b l2 => exact absurd ((h b).2 List.mem_cons_self) (by simp)
  | cons a l1 ih => cases l2 with
    | nil => exact absurd ((h a).1 List.mem_cons_self) (by simp)
    | cons b l2 =>
      have p1 := List.pairwise_cons.mp h1; have p2 := List.pairwise_cons.mp h2
      have hab : a = b := by
        have ha := (h a).1 List.mem_cons_self; have hb := (h b).2 List.mem_cons_self
        simp only [List.mem_cons] at ha hb
        rcases ha with ha | ha
        · exact ha
        · rcases hb with hb | hb
          · exact hb.symm
          · have := p2.1 a ha; have := p1.1 b hb; omega
      subst hab; congr 1
      apply ih l2 p1.2 p2.2; intro x
      constructor
      · intro hx; have := (h x).1 (List.mem_cons_of_mem a hx); simp only [List.mem_cons] at this
        rcases this with e | e
        · have := p1.1 x hx; omega
        · exact e
      · intro hx; have := (h x).2 (List.mem_cons_of_mem a hx); simp only [List.mem_cons] at this
        rcases this with e | e
        · have := p2.1 x hx; omega
        · exact e
theorem perm_len_range (N : Nat) (s : List Nat) (hs : s.Nodup) (h : ∀ x, x ∈ s ↔ x < N) : s.length = N := by
  have p : s.Perm (List.range N) := (List.perm_ext_iff_of_nodup hs List.nodup_range).2 (fun x => by rw [List.mem_range]; exact h x)
  rw [p.length_eq, List.length_range]
/-- **Even in number, different subsets give different sums** (sums_inj) -/
theorem sums_inj (n N : Nat) (v : Nat → Many) (hv : Qs n N v) (hN : N % 2 = 0) (s t : List Nat) (hs : s ∈ subs N)
    (ht : t ∈ subs N) (e : sumL v s = sumL v t) : s = t := by
  obtain ⟨ss, sN⟩ := subs_mem N s hs; obtain ⟨ts, tN⟩ := subs_mem N t ht
  have sn : s.Nodup := ss.imp (fun h => Nat.ne_of_lt h); have tn : t.Nodup := ts.imp (fun h => Nat.ne_of_lt h)
  have key : ∀ j, j < N → (s.length + (if j ∈ s then 1 else 0)) % 2 = (t.length + (if j ∈ t then 1 else 0)) % 2 := by
    intro j hj
    have := BB_sumL n N v hv s sn sN j hj; rw [e, BB_sumL n N v hv t tn tN j hj] at this
    have := decide_eq_decide.1 this.symm; omega
  by_cases c : (s.length + t.length) % 2 = 0
  · apply sorted_eq s t ss ts; intro x
    by_cases hx : x < N
    · have := key x hx; by_cases a : x ∈ s <;> by_cases b : x ∈ t <;> simp only [a, b, if_true, if_false] at this ⊢ <;> omega
    · exact ⟨fun m => absurd (sN x m) hx, fun m => absurd (tN x m) hx⟩
  · exfalso
    have disj : ∀ x, x ∈ s → x ∉ t := by
      intro x hxs hxt; have := key x (sN x hxs); simp only [hxs, hxt, if_true] at this; omega
    have both : ∀ x, x < N → x ∈ s ∨ x ∈ t := by
      intro x hx; have := key x hx
      by_cases a : x ∈ s
      · exact Or.inl a
      · by_cases b : x ∈ t
        · exact Or.inr b
        · simp only [a, b, if_false] at this; omega
    have := perm_len_range N (s ++ t) (List.nodup_append.mpr ⟨sn, tn, fun a ha b hb e => disj a ha (e ▸ hb)⟩)
      (fun x => by
        simp only [List.mem_append]
        constructor
        · intro h; rcases h with h | h
          · exact sN x h
          · exact tN x h
        · exact both x)
    simp only [List.length_append] at this; omega
theorem nodup_map_inj {α β : Type} (f : α → β) (l : List α) (hl : l.Nodup) (hi : ∀ x, x ∈ l → ∀ y, y ∈ l → f x = f y → x = y) :
    (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have hl' := List.nodup_cons.mp hl
    simp only [List.map_cons]
    refine List.nodup_cons.mpr ⟨?_, ih hl'.2 (fun x hx y hy => hi x (List.mem_cons_of_mem a hx) y (List.mem_cons_of_mem a hy))⟩
    intro m; simp only [List.mem_map] at m; obtain ⟨y, hy, e⟩ := m
    have := hi y (List.mem_cons_of_mem a hy) a List.mem_cons_self e; subst this; exact hl'.1 hy
def SS (N : Nat) (v : Nat → Many) : List Many := (subs N).map (sumL v)
theorem SS_nodup (n N : Nat) (v : Nat → Many) (hv : Qs n N v) (hN : N % 2 = 0) : (SS N v).Nodup :=
  nodup_map_inj _ _ (subs_nodup N) (fun x hx y hy e => sums_inj n N v hv hN x y hx hy e)
theorem SS_sub (n N : Nat) (v : Nat → Many) (hv : Qs n N v) : SS N v ⊆ allC n := by
  intro u hu; simp only [SS, List.mem_map] at hu; obtain ⟨s, hs, rfl⟩ := hu
  exact mem_allC n _ (supp_sumL n v s (fun i hi => hv.sp i ((subs_mem N s hs).2 i hi)))
/-- **They fit** (fits): an even number N of mutually other questions on n wires has N ≤ 2 n -/
theorem fits (n N : Nat) (v : Nat → Many) (hv : Qs n N v) (hN : N % 2 = 0) : N ≤ 2 * n := by
  have := List.Nodup.length_le_of_subset (SS_nodup n N v hv hN) (SS_sub n N v hv)
  simp only [SS, List.length_map, subs_length, allC_length] at this
  rw [show 4 ^ n = 2 ^ (2 * n) by rw [Nat.pow_mul]] at this
  exact (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).1 this
theorem fill {α : Type} (l1 l2 : List α) (h1 : l1.Nodup) (hsub : l1 ⊆ l2) (hlen : l2.length ≤ l1.length) (a : α)
    (ha : a ∈ l2) : a ∈ l1 := by
  apply Classical.byContradiction; intro hn
  have := List.Nodup.length_le_of_subset (List.nodup_cons.mpr ⟨hn, h1⟩)
    (fun x hx => by simp only [List.mem_cons] at hx; rcases hx with rfl | hx; exact ha; exact hsub hx)
  simp only [List.length_cons] at this; omega
/-- **2 n of them fill all the charges** (fills) -/
theorem fills (n : Nat) (v : Nat → Many) (hv : Qs n (2 * n) v) (u : Many) (hu : u ∈ allC n) : u ∈ SS (2 * n) v :=
  fill _ _ (SS_nodup n _ v hv (by omega)) (SS_sub n _ v hv)
    (by simp only [SS, List.length_map, subs_length, allC_length]; rw [Nat.pow_mul]; exact Nat.le_refl _) u hu
theorem perm_sum (l1 l2 : List Int) (h : l1.Perm l2) : l1.sum = l2.sum := by
  induction h with
  | nil => rfl
  | cons x _ ih => simp only [List.sum_cons, ih]
  | swap x y l => simp only [List.sum_cons]; omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2
/-! The signed count over the subset sums -/
def sg (m : Nat) : Int := if tri m then -1 else 1
theorem tri_four (k : Nat) : tri (k + 4) = tri k := by
  simp only [tri]; cases Nat.mod_two_eq_zero_or_one k <;> rename_i h <;>
    simp [h, Nat.add_mod] <;> cases tri k <;> simp_all <;> omega
theorem tri_mod (k : Nat) : tri k = (k % 4 == 2 || k % 4 == 3) := by
  induction k using Nat.strongRecOn with
  | _ k ih =>
    match k with
    | 0 => rfl | 1 => rfl | 2 => rfl | 3 => rfl
    | k + 4 => rw [tri_four, ih k (by omega)]; simp [Nat.add_mod]
theorem sg_comb (m : Nat) : sg m + 4 * sg (m + 1) + 6 * sg (m + 2) + 4 * sg (m + 3) + sg (m + 4) = -4 * sg m := by
  simp only [sg, tri_mod]
  have : m % 4 = 0 ∨ m % 4 = 1 ∨ m % 4 = 2 ∨ m % 4 = 3 := by omega
  rcases this with h | h | h | h <;>
    simp [h, show (m + 1) % 4 = (m % 4 + 1) % 4 by omega, show (m + 2) % 4 = (m % 4 + 2) % 4 by omega,
      show (m + 3) % 4 = (m % 4 + 3) % 4 by omega, show (m + 4) % 4 = m % 4 by omega]
def FL (L : List (List Nat)) (j : Nat) : Int := (L.map (fun s => sg (s.length + j))).sum
theorem FL_comb (L : List (List Nat)) (j : Nat) :
    FL L j + 4 * FL L (j + 1) + 6 * FL L (j + 2) + 4 * FL L (j + 3) + FL L (j + 4) = -4 * FL L j := by
  induction L with
  | nil => simp [FL]
  | cons s L ih =>
    simp only [FL, List.map_cons, List.sum_cons] at ih ⊢
    have := sg_comb (s.length + j)
    simp only [Nat.add_assoc] at this ih ⊢; omega
theorem FL_succ (N j : Nat) : FL (subs (N + 1)) j = FL (subs N) j + FL (subs N) (j + 1) := by
  simp only [FL, subs, List.map_append, List.sum_append, List.map_map]
  congr 2; apply List.map_congr_left; intro s _; simp only [Function.comp, List.length_append, List.length_singleton]
  rw [show s.length + 1 + j = s.length + (j + 1) by omega]
theorem FL_four (N j : Nat) : FL (subs (N + 4)) j = -4 * FL (subs N) j := by
  simp only [FL_succ]; have := FL_comb (subs N) j; simp only [Nat.add_assoc, Nat.reduceAdd] at this ⊢; omega
def eps (n : Nat) : Int := if n % 4 = 0 ∨ n % 4 = 1 then 1 else -1
/-- **The signed count over the subset sums of 2 n of them is 2^n (-1)^⌊n/2⌋** (FL_closed) -/
theorem FL_closed (n : Nat) : FL (subs (2 * n)) 0 = 2 ^ n * eps n := by
  induction n using Nat.strongRecOn with
  | _ n ih =>
    match n with
    | 0 => rfl
    | 1 => rfl
    | n + 2 =>
      rw [show 2 * (n + 2) = 2 * n + 4 by omega, FL_four, ih n (by omega)]
      simp only [eps, Int.pow_succ]
      have : (n + 2) % 4 = (n % 4 + 2) % 4 := by omega
      by_cases h : n % 4 = 0 ∨ n % 4 = 1 <;> simp only [h, if_true, if_false]
      · rw [if_neg (by omega)]; simp only [Int.mul_neg, Int.mul_one]; omega
      · rw [if_pos (by omega)]; simp only [Int.mul_neg, Int.mul_one]; omega
/-- **2 n mutually other questions on n wires force n ≡ 0 or 1 mod 4** (full_case): count the signs over all charges
(2^n) and over the subset sums (2^n (-1)^⌊n/2⌋); they are the same charges -/
theorem full_case (n : Nat) (v : Nat → Many) (hv : Qs n (2 * n) v) : n % 4 = 0 ∨ n % 4 = 1 := by
  have p : (SS (2 * n) v).Perm (allC n) := (List.perm_ext_iff_of_nodup (SS_nodup n _ v hv (by omega)) (allC_nodup n)).2
    (fun u => ⟨fun h => SS_sub n _ v hv h, fun h => fills n v hv u h⟩)
  have e := perm_sum _ _ (p.map (sgn n))
  have g := G_allC n; simp only [G] at g; rw [← e] at g
  have hm : (SS (2 * n) v).map (sgn n) = (subs (2 * n)).map (fun s => sg (s.length + 0)) := by
    simp only [SS, List.map_map]; apply List.map_congr_left; intro s hs
    obtain ⟨ss, sN⟩ := subs_mem _ s hs
    simp only [Function.comp, sgn, sg, Nat.add_zero, own_sumL n (2 * n) v hv s (ss.imp (fun h => Nat.ne_of_lt h)) sN]
  rw [hm] at g; have c := FL_closed n; simp only [FL] at c; rw [c] at g
  have pos : (0 : Int) < 2 ^ n := Int.pow_pos (by decide)
  simp only [eps] at g; by_cases h : n % 4 = 0 ∨ n % 4 = 1
  · exact h
  · rw [if_neg h] at g; exfalso
    have : (2 : Int) ^ n * -1 = 2 ^ n := g
    omega
/-- **One more, an odd one, needs room to spare** (odd_case): 2 n + 1 mutually other questions on n wires force n even.
The last plus the sum of the first 2 n is at a right angle to all of the first 2 n, so it is zero; its own change is then
n mod 2 -/
theorem odd_case (n : Nat) (v : Nat → Many) (hv : Qs n (2 * n + 1) v) : n % 2 = 0 := by
  have hv2 := hv.mono (show 2 * n ≤ 2 * n + 1 by omega)
  have Rn : (List.range (2 * n)).Nodup := List.nodup_range
  have RN : ∀ i, i ∈ List.range (2 * n) → i < 2 * n + 1 := fun i hi => by rw [List.mem_range] at hi; omega
  have tsupp : supp n (padd (v (2 * n)) (sumL v (List.range (2 * n)))) := by
    intro i hi; simp only [padd]
    rw [hv.sp (2 * n) (by omega) i hi, supp_sumL n v _ (fun j hj => hv.sp j (RN j hj)) i hi]; rfl
  have hm := fills n v hv2 _ (mem_allC n _ tsupp)
  simp only [SS, List.mem_map] at hm
  obtain ⟨s, hs, hst⟩ := hm
  obtain ⟨ss, sN⟩ := subs_mem _ s hs
  have sn : s.Nodup := ss.imp (fun h => Nat.ne_of_lt h)
  have tB : ∀ j, j < 2 * n → BB n (padd (v (2 * n)) (sumL v (List.range (2 * n)))) (v j) = false := by
    intro j hj
    rw [BB_add, hv.ot (2 * n) j (by omega) (by omega) (by omega), BB_sumL n (2 * n + 1) v hv _ Rn RN j (by omega)]
    simp only [List.mem_range, hj, if_true, List.length_range]
    have : (2 * n + 1) % 2 = 1 := by omega
    simp [this]
  have sB : ∀ j, j < 2 * n → (s.length + (if j ∈ s then 1 else 0)) % 2 = 0 := by
    intro j hj
    have := BB_sumL n (2 * n) v hv2 s sn sN j hj
    rw [hst, tB j hj] at this
    have := (decide_eq_false_iff_not.mp this.symm); omega
  by_cases hs0 : s = []
  · subst hs0
    have own0 : own n (padd (v (2 * n)) (sumL v (List.range (2 * n)))) = false := by rw [← hst]; simp only [sumL, own_zero]
    rw [own_add, hv.q (2 * n) (by omega), own_sumL n (2 * n + 1) v hv _ Rn RN, BB_symm,
      BB_sumL n (2 * n + 1) v hv _ Rn RN (2 * n) (by omega)] at own0
    simp only [List.length_range, List.mem_range, Nat.lt_irrefl, if_false, Nat.add_zero, tri_mod] at own0
    have : (2 * n) % 2 = 0 := by omega
    simp only [this, Bool.false_xor] at own0
    by_cases h : n % 2 = 0
    · exact h
    · exfalso; have : (2 * n) % 4 = 2 := by omega
      simp [this] at own0
  · exfalso
    have j0 := List.head_mem hs0
    have odd := sB _ (sN _ j0); simp only [j0, if_true] at odd
    by_cases hall : ∀ j, j < 2 * n → j ∈ s
    · have := perm_len_range (2 * n) s sn (fun x => ⟨sN x, hall x⟩); omega
    · have : ∃ j, j < 2 * n ∧ j ∉ s := by
        apply Classical.byContradiction; intro hn; apply hall; intro j hj
        apply Classical.byContradiction; intro hj'; exact hn ⟨j, hj, hj'⟩
      obtain ⟨j, hj, hj'⟩ := this
      have := sB j hj; simp only [hj', if_false] at this; omega
/-- The count: 2, 3, 5, 9, 10, 11, 13, 17, ... for 1, 2, 3, 4, 5, 6, 7, 8, ... wires -/
def rule (n : Nat) : Nat := if n % 4 = 1 then 2 * n else if n % 4 = 0 then 2 * n + 1 else 2 * n - 1
/-- **No more than rule n** (bound): any set of mutually other questions on n wires has at most rule n members -/
theorem bound (n m : Nat) (v : Nat → Many) (hv : Qs n m v) : m ≤ rule n := by
  have h2 := fits n (2 * (m / 2)) v (hv.mono (by omega)) (by omega)
  have hfull : m / 2 = n → n % 4 = 0 ∨ n % 4 = 1 := fun e => full_case n v (hv.mono (by omega))
  have hodd : m % 2 = 1 → m / 2 = n → n % 2 = 0 := fun h1 e => odd_case n v (hv.mono (by omega))
  simp only [rule]
  by_cases a : n % 4 = 1
  · rw [if_pos a]; by_cases e : m / 2 = n
    · by_cases o : m % 2 = 1
      · have := hodd o e; omega
      · omega
    · omega
  · rw [if_neg a]; by_cases b : n % 4 = 0
    · rw [if_pos b]; omega
    · rw [if_neg b]; by_cases e : m / 2 = n
      · have := hfull e; omega
      · omega
/-! The sets that reach the count. Base sets on 1 to 4 wires (the frames of axes_checks.py), each charge listed wire by
wire as (swap, mark); then, for 4 more wires, 8 more -/
def chgL (l : List C) : Many := fun i => l.getD i (false, false)
def baseLL : Nat → List (List C)
  | 1 => [[(true, false)], [(false, true)]]
  | 2 => [[(true, false), (false, false)], [(false, true), (false, false)], [(true, true), (true, true)]]
  | 3 => [[(true, false), (false, false), (false, false)], [(false, true), (false, false), (false, false)], [(true, true), (true, true), (false, false)], [(true, true), (false, true), (true, true)], [(true, true), (true, false), (true, true)]]
  | 4 => [[(true, false), (false, false), (false, false), (false, false)], [(false, true), (false, false), (false, false), (false, false)], [(true, true), (true, true), (false, false), (false, false)], [(true, true), (false, true), (true, true), (false, false)], [(true, true), (true, false), (true, true), (false, true)], [(true, true), (false, true), (false, true), (true, true)], [(true, true), (true, false), (false, false), (true, true)], [(true, true), (false, true), (true, false), (true, true)], [(true, true), (true, false), (true, true), (true, false)]]
  | _ => []
def base (n : Nat) : Nat → Many := fun i => chgL ((baseLL n).getD i [])
theorem getD_long {α : Type} (l : List α) (i : Nat) (d : α) (h : l.length ≤ i) : l.getD i d = d := by
  simp [List.getD, List.getElem?_eq_none h]
theorem getD_len (n : Nat) (L : List (List C)) (hlen : ∀ l, l ∈ L → l.length = n) (i : Nat) : (L.getD i []).length ≤ n := by
  simp only [List.getD]
  cases h : L[i]? with
  | none => simp
  | some l => simp only [Option.getD_some]; rw [hlen l (List.mem_of_getElem? h)]; exact Nat.le_refl _
theorem supp_base (n : Nat) (hlen : ∀ l, l ∈ baseLL n → l.length = n) (i : Nat) : supp n (base n i) := by
  intro w hw; simp only [base, chgL]
  exact getD_long _ _ _ (Nat.le_trans (getD_len n _ hlen i) hw)
theorem from_check (k : Nat) (P : Nat → Nat → Bool)
    (h : (List.range k).all (fun i => (List.range k).all (fun j => i == j || P i j)) = true) :
    ∀ i j, i < k → j < k → i ≠ j → P i j = true := by
  intro i j hi hj e
  have := List.all_eq_true.1 h i (List.mem_range.2 hi)
  have := List.all_eq_true.1 this j (List.mem_range.2 hj)
  simp only [Bool.or_eq_true, beq_iff_eq] at this; rcases this with h' | h'
  · exact absurd h' e
  · exact h'
theorem base_Qs (n : Nat) (h1 : 1 ≤ n) (h4 : n ≤ 4) : Qs n (rule n) (base n) := by
  have hlen : ∀ l, l ∈ baseLL n → l.length = n := by
    obtain rfl | rfl | rfl | rfl : n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 := by omega
    all_goals decide
  refine ⟨fun i _ => supp_base n hlen i, ?_, from_check _ (fun i j => BB n (base n i) (base n j)) ?_⟩
  · obtain rfl | rfl | rfl | rfl : n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 := by omega
    all_goals decide
  · obtain rfl | rfl | rfl | rfl : n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 := by omega
    all_goals decide
def concat (u : Many) (n : Nat) (w : Many) : Many := fun i => if i < n then u i else w (i - n)
theorem own_concat (n : Nat) (u w : Many) : ∀ m, own (n + m) (concat u n w) = (own n u ^^ own m w)
  | 0 => by simp only [Nat.add_zero, own, Bool.xor_false]; exact own_congr n _ _ (fun i hi => by simp only [concat, if_pos hi])
  | m + 1 => by
    rw [show n + (m + 1) = (n + m) + 1 by omega]; simp only [own, own_concat n u w m]
    have : concat u n w (n + m) = w m := by simp only [concat]; rw [if_neg (by omega)]; congr 1; omega
    rw [this]; generalize own n u = a; generalize own m w = b; generalize left (w m) (w m) = c; revert a b c; decide
theorem BB_concat (n : Nat) (u u' w w' : Many) : ∀ m, BB (n + m) (concat u n w) (concat u' n w') = (BB n u u' ^^ BB m w w')
  | 0 => by simp only [Nat.add_zero, BB, Bool.xor_false]
            exact BB_congr n _ _ _ _ (fun i hi => by simp only [concat, if_pos hi]) (fun i hi => by simp only [concat, if_pos hi])
  | m + 1 => by
    rw [show n + (m + 1) = (n + m) + 1 by omega]; simp only [BB, BB_concat n u u' w w' m]
    have h1 : concat u n w (n + m) = w m := by simp only [concat]; rw [if_neg (by omega)]; congr 1; omega
    have h2 : concat u' n w' (n + m) = w' m := by simp only [concat]; rw [if_neg (by omega)]; congr 1; omega
    rw [h1, h2]; generalize BB n u u' = a; generalize BB m w w' = b; generalize Bc (w m) (w' m) = c; revert a b c; decide
theorem supp_concat (n m : Nat) (u w : Many) (hw : supp m w) : supp (n + m) (concat u n w) := by
  intro i hi; simp only [concat]; rw [if_neg (by omega)]; exact hw (i - n) (by omega)
/-- The 8 of the 4-wire set, and their sum ω -/
def om : Many := sumL (base 4) (List.range 8)
theorem b4 : Qs 4 9 (base 4) := base_Qs 4 (by decide) (by decide)
theorem om_facts : supp 4 om ∧ own 4 om = false ∧ (∀ l, l < 8 → BB 4 om (base 4 l) = true) := by
  have R8 : (List.range 8).Nodup := List.nodup_range
  have RN : ∀ i, i ∈ List.range 8 → i < 9 := fun i hi => by rw [List.mem_range] at hi; omega
  refine ⟨supp_sumL 4 _ _ (fun i hi => b4.sp i (RN i hi)), ?_, ?_⟩
  · simp only [om]; rw [own_sumL 4 9 _ b4 _ R8 RN]; decide
  · intro l hl; simp only [om]; rw [BB_sumL 4 9 _ b4 _ R8 RN l (by omega)]; simp [List.mem_range, hl]
def step (n k : Nat) (a : Nat → Many) : Nat → Many :=
  fun i => if i < k then concat (a i) n om else concat zeroC n (base 4 (i - k))
/-- **Four more wires, eight more questions** (step_Qs) -/
theorem step_Qs (n k : Nat) (a : Nat → Many) (ha : Qs n k a) : Qs (n + 4) (k + 8) (step n k a) := by
  obtain ⟨osp, oq, oot⟩ := om_facts
  refine ⟨fun i hi => ?_, fun i hi => ?_, fun i j hi hj e => ?_⟩
  · simp only [step]; split
    · exact supp_concat n 4 _ _ osp
    · exact supp_concat n 4 _ _ (b4.sp _ (by omega))
  · simp only [step]; split
    · rename_i h; rw [own_concat, ha.q i h, oq]; rfl
    · rw [own_concat, own_zero, b4.q _ (by omega)]; rfl
  · simp only [step]
    by_cases a1 : i < k <;> by_cases a2 : j < k <;> simp only [a1, a2, if_true, if_false] <;> rw [BB_concat]
    · rw [ha.ot i j a1 a2 e, BB_self]; rfl
    · rw [BB_symm n (a i) zeroC, BB_zero, oot (j - k) (by omega)]; rfl
    · rw [BB_zero, BB_symm 4 _ om, oot (i - k) (by omega)]; rfl
    · rw [BB_zero, b4.ot _ _ (by omega) (by omega) (by omega)]; rfl
def construct : Nat → Nat → Nat → Many
  | 0, r => base r
  | q + 1, r => step (4 * q + r) (rule (4 * q + r)) (construct q r)
theorem rule_add4 (n : Nat) : rule (n + 4) = rule n + 8 := by
  simp only [rule]; have : (n + 4) % 4 = n % 4 := by omega
  rw [this]; by_cases a : n % 4 = 1
  · rw [if_pos a, if_pos a]; omega
  · rw [if_neg a, if_neg a]; by_cases b : n % 4 = 0
    · rw [if_pos b, if_pos b]; omega
    · rw [if_neg b, if_neg b]; omega
theorem construct_Qs (q r : Nat) (h1 : 1 ≤ r) (h4 : r ≤ 4) : Qs (4 * q + r) (rule (4 * q + r)) (construct q r) := by
  induction q with
  | zero => simp only [Nat.mul_zero, Nat.zero_add, construct]; exact base_Qs r h1 h4
  | succ q ih =>
    simp only [construct]
    have := step_Qs _ _ _ ih
    rw [show 4 * (q + 1) + r = 4 * q + r + 4 by omega, rule_add4]; exact this
/-- **The axis count, for every number of wires** (axis_count). On n ≥ 1 wires, the largest set of mutually other questions
has exactly rule n members: 2, 3, 5, 9, then 8 more every 4 wires. Some set has that many, and none has more -/
theorem axis_count (n : Nat) (hn : 1 ≤ n) :
    (∃ v : Nat → Many, Qs n (rule n) v) ∧ (∀ m (v : Nat → Many), Qs n m v → m ≤ rule n) := by
  refine ⟨⟨construct ((n - 1) / 4) ((n - 1) % 4 + 1), ?_⟩, fun m v hv => bound n m v hv⟩
  have := construct_Qs ((n - 1) / 4) ((n - 1) % 4 + 1) (by omega) (by omega)
  rw [show 4 * ((n - 1) / 4) + ((n - 1) % 4 + 1) = n by omega] at this; exact this
theorem rule_values : (List.range 16).map (fun n => rule (n + 1)) = [2, 3, 5, 9, 10, 11, 13, 17, 18, 19, 21, 25, 26, 27, 29, 33] := by decide
end AxisCount
#print axioms AxisCount.G_allC
#print axioms AxisCount.allC_nodup
#print axioms AxisCount.mem_allC
#print axioms AxisCount.own_sumL
#print axioms AxisCount.sums_inj
#print axioms AxisCount.fits
#print axioms AxisCount.fills
#print axioms AxisCount.FL_closed
#print axioms AxisCount.full_case
#print axioms AxisCount.odd_case
#print axioms AxisCount.bound
#print axioms AxisCount.base_Qs
#print axioms AxisCount.step_Qs
#print axioms AxisCount.construct_Qs
#print axioms AxisCount.axis_count
#print axioms AxisCount.rule_values
