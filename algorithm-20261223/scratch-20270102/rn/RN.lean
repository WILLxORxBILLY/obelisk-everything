namespace RankCount
/-- Componentwise XOR of two bit lists. -/
def xorL : List Bool → List Bool → List Bool
  | a :: l, b :: l' => xor a b :: xorL l l'
  | _, _ => []
def zeros (m : Nat) : List Bool := List.replicate m false
theorem xorL_length : ∀ (u v : List Bool), u.length = v.length → (xorL u v).length = u.length
  | [], [], _ => rfl
  | _ :: u, _ :: v, h => by simp only [xorL, List.length_cons]; rw [xorL_length u v (by simpa using h)]
  | [], _ :: _, h => by simp at h
  | _ :: _, [], h => by simp at h
theorem xorL_comm : ∀ (u v : List Bool), xorL u v = xorL v u
  | [], [] => rfl
  | [], _ :: _ => rfl
  | _ :: _, [] => rfl
  | a :: u, b :: v => by simp only [xorL]; rw [xorL_comm u v, Bool.xor_comm]
theorem xorL_assoc : ∀ (u v w : List Bool), u.length = v.length → v.length = w.length →
    xorL (xorL u v) w = xorL u (xorL v w)
  | [], [], [], _, _ => rfl
  | a :: u, b :: v, c :: w, h1, h2 => by
    simp only [xorL]; rw [xorL_assoc u v w (by simpa using h1) (by simpa using h2), Bool.xor_assoc]
  | [], _ :: _, _, h, _ => by simp at h
  | _ :: _, [], _, h, _ => by simp at h
  | _, [], _ :: _, _, h => by simp at h
  | _, _ :: _, [], _, h => by simp at h
theorem xorL_self : ∀ (u : List Bool), xorL u u = zeros u.length
  | [] => rfl
  | a :: u => by simp only [xorL, Bool.xor_self, List.length_cons, zeros, List.replicate_succ]; rw [xorL_self u]; rfl
theorem xorL_zeros : ∀ (u : List Bool), xorL u (zeros u.length) = u
  | [] => rfl
  | a :: u => by simp only [List.length_cons, zeros, List.replicate_succ, xorL, Bool.xor_false]; rw [← zeros, xorL_zeros u]
theorem zeros_xorL (u : List Bool) : xorL (zeros u.length) u = u := by rw [xorL_comm, xorL_zeros]
/-- xorL u v = w exactly when v = xorL u w (equal lengths). -/
theorem xorL_eq_iff (u v w : List Bool) (h1 : u.length = v.length) (h2 : v.length = w.length) :
    xorL u v = w ↔ v = xorL u w := by
  constructor
  · intro e; rw [← e, ← xorL_assoc u u v rfl h1, xorL_self, h1, zeros_xorL]
  · intro e; rw [e, ← xorL_assoc u u w rfl (h1.trans h2), xorL_self, h1, h2, zeros_xorL]
/-- Count the bit lists of length n satisfying P. -/
def cnt : Nat → (List Bool → Bool) → Nat
  | 0, P => if P [] then 1 else 0
  | n + 1, P => cnt n (fun v => P (false :: v)) + cnt n (fun v => P (true :: v))
theorem cnt_congr : ∀ (n : Nat) (P Q : List Bool → Bool), (∀ v, v.length = n → P v = Q v) → cnt n P = cnt n Q
  | 0, P, Q, h => by simp only [cnt]; rw [h [] rfl]
  | n + 1, P, Q, h => by
    simp only [cnt]
    rw [cnt_congr n _ (fun v => Q (false :: v)) (fun v hv => h _ (by simp [hv])),
      cnt_congr n _ (fun v => Q (true :: v)) (fun v hv => h _ (by simp [hv]))]
theorem cnt_zero : ∀ (n : Nat) (P : List Bool → Bool), (∀ v, v.length = n → P v = false) → cnt n P = 0
  | 0, P, h => by simp only [cnt]; rw [h [] rfl]; rfl
  | n + 1, P, h => by
    simp only [cnt]
    rw [cnt_zero n _ (fun v hv => h _ (by simp [hv])), cnt_zero n _ (fun v hv => h _ (by simp [hv]))]
theorem cnt_pos : ∀ (n : Nat) (P : List Bool → Bool), 0 < cnt n P → ∃ v, v.length = n ∧ P v = true
  | 0, P, h => by
    simp only [cnt] at h; cases e : P []
    · rw [e] at h; simp at h
    · exact ⟨[], rfl, e⟩
  | n + 1, P, h => by
    simp only [cnt] at h
    by_cases h0 : 0 < cnt n (fun v => P (false :: v))
    · obtain ⟨v, hv, e⟩ := cnt_pos n _ h0; exact ⟨false :: v, by simp [hv], e⟩
    · obtain ⟨v, hv, e⟩ := cnt_pos n (fun v => P (true :: v)) (by omega); exact ⟨true :: v, by simp [hv], e⟩
theorem cnt_pos_of : ∀ (n : Nat) (P : List Bool → Bool) (v : List Bool), v.length = n → P v = true → 0 < cnt n P
  | 0, P, v, hv, e => by
    have : v = [] := List.eq_nil_of_length_eq_zero hv
    subst this; simp only [cnt]; rw [e]; decide
  | n + 1, P, b :: v, hv, e => by
    simp only [cnt]
    have hv' : v.length = n := by simpa using hv
    cases b
    · have := cnt_pos_of n (fun v => P (false :: v)) v hv' e; omega
    · have := cnt_pos_of n (fun v => P (true :: v)) v hv' e; omega
  | n + 1, P, [], hv, _ => by simp at hv
/-- Disjoint predicates add. -/
theorem cnt_or : ∀ (n : Nat) (P Q : List Bool → Bool), (∀ v, v.length = n → (P v && Q v) = false) →
    cnt n (fun v => P v || Q v) = cnt n P + cnt n Q
  | 0, P, Q, h => by
    have := h [] rfl; simp only [cnt]
    by_cases hp : P [] = true <;> by_cases hq : Q [] = true <;> simp_all
  | n + 1, P, Q, h => by
    simp only [cnt]
    rw [cnt_or n (fun v => P (false :: v)) (fun v => Q (false :: v)) (fun v hv => h _ (by simp [hv])),
      cnt_or n (fun v => P (true :: v)) (fun v => Q (true :: v)) (fun v hv => h _ (by simp [hv]))]
    omega
/-- Translation by a fixed list of the same length does not change a count. -/
theorem cnt_translate : ∀ (n : Nat) (u : List Bool) (P : List Bool → Bool), u.length = n →
    cnt n (fun v => P (xorL u v)) = cnt n P
  | 0, u, P, hu => by
    have : u = [] := List.eq_nil_of_length_eq_zero hu
    subst this; rfl
  | n + 1, b :: u, P, hu => by
    have hu' : u.length = n := by simpa using hu
    simp only [cnt, xorL]
    rw [cnt_translate n u (fun v => P (xor b false :: v)) hu', cnt_translate n u (fun v => P (xor b true :: v)) hu']
    cases b <;> simp [Nat.add_comm]
  | n + 1, [], P, hu => by simp at hu

theorem xorL_swap4 (a b c d : List Bool) (ha : a.length = b.length) (hb : b.length = c.length) (hc : c.length = d.length) :
    xorL (xorL a b) (xorL c d) = xorL (xorL a c) (xorL b d) := by
  have lab : (xorL a b).length = c.length := by rw [xorL_length a b ha]; omega
  have lcd : (xorL c d).length = c.length := xorL_length c d hc
  have lbd : (xorL b d).length = b.length := xorL_length b d (by omega)
  rw [xorL_assoc a b (xorL c d) ha (by rw [lcd]; omega), ← xorL_assoc b c d hb hc, xorL_comm b c,
    xorL_assoc c b d (by omega) (by omega), ← xorL_assoc a c (xorL b d) (by omega) (by rw [lbd]; omega)]
/-- The column combination: v selects columns of the matrix and adds them. -/
def apply (m : Nat) : List (List Bool) → List Bool → List Bool
  | [], _ => zeros m
  | c :: cs, b :: v => xorL (if b then c else zeros m) (apply m cs v)
  | _ :: _, [] => zeros m
theorem apply_length (m : Nat) : ∀ (cs : List (List Bool)) (v : List Bool), (∀ c ∈ cs, c.length = m) →
    (apply m cs v).length = m
  | [], _, _ => by simp [apply, zeros]
  | c :: cs, b :: v, h => by
    simp only [apply]
    have hc := h c (List.mem_cons_self c cs)
    have ih := apply_length m cs v (fun c' hc' => h c' (List.mem_cons_of_mem c hc'))
    rw [xorL_length _ _ (by cases b <;> simp [hc, ih, zeros])]; cases b <;> simp [hc, zeros]
  | _ :: _, [], _ => by simp [apply, zeros]
theorem sel_xor (m : Nat) (c : List Bool) (hc : c.length = m) (b b' : Bool) :
    (if xor b b' then c else zeros m) = xorL (if b then c else zeros m) (if b' then c else zeros m) := by
  have z := xorL_zeros c; have z' := zeros_xorL c; have zz := xorL_self c; have z0 := xorL_self (zeros m)
  rw [hc] at z z' zz
  have lz : (zeros m).length = m := by simp [zeros]
  rw [lz] at z0
  cases b <;> cases b' <;> simp only [Bool.xor_false, Bool.xor_true, Bool.not_false, Bool.not_true,
    Bool.false_xor, Bool.true_xor, if_true, if_false, Bool.false_eq_true] <;>
    first | exact z0.symm | exact z'.symm | exact z.symm | exact zz.symm
theorem apply_xor (m : Nat) : ∀ (cs : List (List Bool)) (v v' : List Bool), (∀ c ∈ cs, c.length = m) →
    v.length = cs.length → v'.length = cs.length →
    apply m cs (xorL v v') = xorL (apply m cs v) (apply m cs v')
  | [], _, _, _, _, _ => by simp only [apply]; have := xorL_self (zeros m); simp [zeros] at this ⊢; exact this.symm
  | c :: cs, b :: v, b' :: v', h, hv, hv' => by
    have hc := h c (List.mem_cons_self c cs)
    have h' : ∀ c' ∈ cs, c'.length = m := fun c' hc' => h c' (List.mem_cons_of_mem c hc')
    simp only [xorL, apply]
    rw [apply_xor m cs v v' h' (by simpa using hv) (by simpa using hv'), sel_xor m c hc b b']
    have l1 : (if b then c else zeros m).length = m := by cases b <;> simp [hc, zeros]
    have l2 : (if b' then c else zeros m).length = m := by cases b' <;> simp [hc, zeros]
    rw [xorL_swap4 _ _ _ _ (by rw [l1, l2]) (by rw [l2, apply_length m cs v h']) (by rw [apply_length m cs v h', apply_length m cs v' h'])]
  | _ :: _, [], _, _, hv, _ => by simp at hv
  | _ :: _, _ :: _, [], _, _, hv' => by simp at hv'

theorem cnt_single : ∀ (m : Nat) (u : List Bool), u.length = m → cnt m (fun w => w == u) = 1
  | 0, u, hu => by
    have : u = [] := List.eq_nil_of_length_eq_zero hu
    subst this; rfl
  | m + 1, b :: u, hu => by
    have hu' : u.length = m := by simpa using hu
    simp only [cnt]
    cases b
    · rw [cnt_congr m (fun v => (false :: v) == (false :: u)) (fun w => w == u) (fun v _ => by simp),
        cnt_zero m (fun v => (true :: v) == (false :: u)) (fun v _ => by simp), cnt_single m u hu']
    · rw [cnt_congr m (fun v => (true :: v) == (true :: u)) (fun w => w == u) (fun v _ => by simp),
        cnt_zero m (fun v => (false :: v) == (true :: u)) (fun v _ => by simp), cnt_single m u hu']
  | _ + 1, [], hu => by simp at hu
/-- Records reached: the target vectors some selection of columns gives. -/
def imC (m : Nat) (cs : List (List Bool)) : Nat :=
  cnt m (fun w => decide (0 < cnt cs.length (fun v => apply m cs v == w)))
/-- The radical: selections that give zero. -/
def kerC (m : Nat) (cs : List (List Bool)) : Nat := cnt cs.length (fun v => apply m cs v == zeros m)
theorem inIm_iff (m : Nat) (cs : List (List Bool)) (w : List Bool) :
    decide (0 < cnt cs.length (fun v => apply m cs v == w)) = true ↔ ∃ v, v.length = cs.length ∧ apply m cs v = w := by
  simp only [decide_eq_true_eq]
  constructor
  · intro h; obtain ⟨v, hv, e⟩ := cnt_pos _ _ h; exact ⟨v, hv, by simpa using e⟩
  · intro ⟨v, hv, e⟩; exact cnt_pos_of _ _ v hv (by simp [e])
theorem xorL_cancel (c w : List Bool) (h : c.length = w.length) : xorL c (xorL c w) = w := by
  rw [← xorL_assoc c c w rfl h, xorL_self, h, zeros_xorL]
theorem xorL_zeros' (c : List Bool) (m : Nat) (h : c.length = m) : xorL c (zeros m) = c := by
  rw [← h, xorL_zeros]
theorem zeros_xorL' (c : List Bool) (m : Nat) (h : c.length = m) : xorL (zeros m) c = c := by
  rw [← h, zeros_xorL]
/-- Rank–nullity, counted: some r ≤ n makes the records 2^r and the radical 2^(n − r). -/
theorem rank_count (m : Nat) : ∀ cs : List (List Bool), (∀ c ∈ cs, c.length = m) →
    ∃ r, r ≤ cs.length ∧ imC m cs = 2 ^ r ∧ kerC m cs = 2 ^ (cs.length - r)
  | [], _ => by
    refine ⟨0, Nat.le_refl _, ?_, ?_⟩
    · show cnt m (fun w => decide (0 < cnt 0 (fun v => zeros m == w))) = 1
      rw [cnt_congr m _ (fun w => w == zeros m) (fun w _ => by
        simp only [cnt]; by_cases e : w = zeros m
        · subst e; simp
        · have : (zeros m == w) = false := by simp; exact fun h => e h.symm
          simp [this, e])]
      exact cnt_single m _ (by simp [zeros])
    · show cnt 0 (fun v => zeros m == zeros m) = 2 ^ 0; simp [cnt]
  | c :: cs, h => by
    have hc := h c (List.mem_cons_self c cs)
    have h' : ∀ c' ∈ cs, c'.length = m := fun c' hc' => h c' (List.mem_cons_of_mem c hc')
    obtain ⟨r, hr, him, hker⟩ := rank_count m cs h'
    have AL := fun v => apply_length m cs v h'
    have ker_split : kerC m (c :: cs) = kerC m cs + cnt cs.length (fun v => xorL c (apply m cs v) == zeros m) := by
      show cnt (cs.length + 1) _ = _
      simp only [cnt, apply, Bool.false_eq_true, if_false, if_true, ite_true]
      congr 1
      apply cnt_congr; intro v _
      rw [zeros_xorL' _ m (AL v)]
    have im_split : imC m (c :: cs) = cnt m (fun w =>
        decide (0 < cnt cs.length (fun v => apply m cs v == w)) ||
        decide (0 < cnt cs.length (fun v => apply m cs v == xorL c w))) := by
      show cnt m _ = _
      apply cnt_congr; intro w hw
      show decide (0 < cnt (cs.length + 1) _) = _
      simp only [cnt, apply, Bool.false_eq_true, if_false, if_true, ite_true]
      have e0 : cnt cs.length (fun v => xorL (zeros m) (apply m cs v) == w) = cnt cs.length (fun v => apply m cs v == w) :=
        cnt_congr _ _ _ fun v _ => by rw [zeros_xorL' _ m (AL v)]
      have e1 : cnt cs.length (fun v => xorL c (apply m cs v) == w) = cnt cs.length (fun v => apply m cs v == xorL c w) :=
        cnt_congr _ _ _ fun v _ => by
          apply Bool.eq_iff_iff.mpr; simp only [beq_iff_eq]
          exact xorL_eq_iff c (apply m cs v) w (by rw [hc, AL]) (by rw [AL, hw])
      rw [e0, e1]
      by_cases p1 : 0 < cnt cs.length (fun v => apply m cs v == w) <;>
        by_cases p2 : 0 < cnt cs.length (fun v => apply m cs v == xorL c w) <;> simp [p1, p2] <;> omega
    by_cases reach : ∃ v0, v0.length = cs.length ∧ apply m cs v0 = c
    · obtain ⟨v0, hv0, e0⟩ := reach
      refine ⟨r, by simp; omega, ?_, ?_⟩
      · rw [im_split, ← him]
        apply cnt_congr; intro w hw
        have same : decide (0 < cnt cs.length (fun v => apply m cs v == xorL c w)) =
            decide (0 < cnt cs.length (fun v => apply m cs v == w)) := by
          apply Bool.eq_iff_iff.mpr
          rw [inIm_iff, inIm_iff]
          constructor
          · intro ⟨v, hv, e⟩
            refine ⟨xorL v v0, by rw [xorL_length v v0 (by rw [hv, hv0]), hv], ?_⟩
            rw [apply_xor m cs v v0 h' hv hv0, e, e0, xorL_comm, xorL_cancel c w (by rw [hc, hw])]
          · intro ⟨v, hv, e⟩
            refine ⟨xorL v v0, by rw [xorL_length v v0 (by rw [hv, hv0]), hv], ?_⟩
            rw [apply_xor m cs v v0 h' hv hv0, e, e0, xorL_comm]
        rw [same]; cases decide (0 < cnt cs.length (fun v => apply m cs v == w)) <;> rfl
      · rw [ker_split]
        have tr : cnt cs.length (fun v => xorL c (apply m cs v) == zeros m) = kerC m cs := by
          show _ = cnt cs.length (fun v => apply m cs v == zeros m)
          have t := cnt_translate cs.length v0 (fun v => apply m cs v == zeros m) hv0
          simp only at t
          rw [← t]
          apply cnt_congr; intro v hv
          rw [apply_xor m cs v0 v h' hv0 hv, e0]
        rw [tr, hker]
        have : cs.length + 1 - r = (cs.length - r) + 1 := by omega
        simp only [List.length_cons]; rw [this, Nat.pow_succ]; omega
    · refine ⟨r + 1, by simp; omega, ?_, ?_⟩
      · have t := cnt_translate m c (fun w => decide (0 < cnt cs.length (fun v => apply m cs v == w))) hc
        simp only at t
        rw [im_split, cnt_or, t, ← imC, him, Nat.pow_succ]
        · omega
        · intro w hw
          apply Bool.eq_false_iff.mpr; intro both
          simp only [Bool.and_eq_true] at both
          obtain ⟨v1, hv1, e1⟩ := (inIm_iff m cs w).mp both.1
          obtain ⟨v2, hv2, e2⟩ := (inIm_iff m cs _).mp both.2
          apply reach
          refine ⟨xorL v1 v2, by rw [xorL_length v1 v2 (by rw [hv1, hv2]), hv1], ?_⟩
          rw [apply_xor m cs v1 v2 h' hv1 hv2, e1, e2, xorL_comm w (xorL c w),
            xorL_assoc c w w (by rw [hc, hw]) rfl, xorL_self, xorL_zeros' c _ (by rw [hc, hw])]
      · rw [ker_split, cnt_zero _ _ (fun v hv => by
          apply Bool.eq_false_iff.mpr; intro e
          simp only [beq_iff_eq] at e
          have := (xorL_eq_iff c (apply m cs v) (zeros m) (by rw [hc, AL]) (by rw [AL]; simp [zeros])).mp e
          rw [xorL_zeros' c m hc] at this
          exact reach ⟨v, hv, this⟩), hker]
        simp only [List.length_cons, Nat.add_zero]
        rw [show cs.length + 1 - (r + 1) = cs.length - r by omega]
/-- The index formula: records times radical is 2^n, both powers of two; so the records number 2^(n − d) when the
    radical has 2^d elements (section 1.12's Theorem B, "2^(dim V − dim rad B)"). -/
theorem index_formula (m : Nat) (cs : List (List Bool)) (h : ∀ c ∈ cs, c.length = m) :
    imC m cs * kerC m cs = 2 ^ cs.length ∧ ∃ d, d ≤ cs.length ∧ kerC m cs = 2 ^ d ∧ imC m cs = 2 ^ (cs.length - d) := by
  obtain ⟨r, hr, him, hker⟩ := rank_count m cs h
  refine ⟨by rw [him, hker, ← Nat.pow_add]; congr 1; omega, cs.length - r, by omega, hker, ?_⟩
  rw [him]; congr 1; omega
end RankCount
