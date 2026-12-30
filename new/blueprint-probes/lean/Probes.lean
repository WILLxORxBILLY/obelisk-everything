import Init

/- Finite observations of an already supplied last-stop record. A list of length
   n stores one natural coefficient at each stop 0,...,n-1. Use the same argument
   separately for counts and masses. Each query starts at the same fixed word,
   reuses the retained stop once at origin zero, and tests a single allowed site.
   No claim is made about obtaining a record or about other continuations. -/
namespace Blueprint.Probes

def tail (u : List Nat) (k : Nat) : Nat := (u.drop k).sum

theorem total (u : List Nat) : tail u 0 = u.sum := by simp [tail]

theorem terminal (u : List Nat) : tail u u.length = 0 := by simp [tail]

/-- Sum the coefficients passing a test, starting at stop j. -/
def select (test : Nat → Bool) : Nat → List Nat → Nat
  | _, [] => 0
  | j, v :: vs => (if test j then v else 0) + select test (j + 1) vs

def probe (u : List Nat) (old : Bool) (x : Nat) : Nat :=
  select (fun j => (old ^^ decide (x < j)) != old) 0 u

theorem select_tail (u : List Nat) (k j : Nat) :
    select (fun i => decide (k ≤ i)) j u = tail u (k - j) := by
  induction u generalizing j with
  | nil => simp [select, tail]
  | cons v vs ih =>
    rw [select, ih]
    by_cases h : k ≤ j
    · have h' : k ≤ j + 1 := by omega
      simp [h, tail, Nat.sub_eq_zero_of_le h, Nat.sub_eq_zero_of_le h']
    · have hs : k - j = (k - (j + 1)) + 1 := by omega
      simp [h, hs, tail]

theorem probe_eq (u : List Nat) (old : Bool) (x : Nat) :
    probe u old x = tail u (x + 1) := by
  have test : (fun j => (old ^^ decide (x < j)) != old) =
      (fun j => decide (x + 1 ≤ j)) := by
    funext j
    change ((old ^^ decide (x + 1 ≤ j)) != old) = decide (x + 1 ≤ j)
    cases old <;> cases h : decide (x + 1 ≤ j) <;> decide
  unfold probe
  rw [test, select_tail, Nat.sub_zero]

def Agrees (word : Nat → Bool) (sites u v : List Nat) : Prop :=
  u.sum = v.sum ∧ ∀ x ∈ sites, probe u (word x) x = probe v (word x) x

theorem agrees_iff_tails (word : Nat → Bool) (sites u v : List Nat) :
    Agrees word sites u v ↔
    ∀ k ∈ 0 :: sites.map Nat.succ, tail u k = tail v k := by
  simp only [Agrees, List.forall_mem_cons, List.forall_mem_map, probe_eq, total]

/-- Sum of the raw entries in the half-open interval [a,b). -/
def block (u : List Nat) (a b : Nat) : Nat := ((u.drop a).take (b - a)).sum

theorem split (u : List Nat) {a b : Nat} (hab : a ≤ b) :
    tail u a = block u a b + tail u b := by
  have h := congrArg List.sum (List.take_append_drop (b - a) (u.drop a))
  rw [List.sum_append, List.drop_drop, Nat.add_sub_of_le hab] at h
  exact h.symm

/-- Include the final block ending at the known zero tail at n. -/
def blocks (u : List Nat) (n a : Nat) : List Nat → List Nat
  | [] => [block u a n]
  | b :: rest => block u a b :: blocks u n b rest

theorem tails_iff_blocks {u v : List Nat} {n a : Nat} {cuts : List Nat}
    (hu : u.length = n) (hv : v.length = n)
    (ordered : (a :: (cuts ++ [n])).Pairwise (· ≤ ·)) :
    (∀ k ∈ a :: cuts, tail u k = tail v k) ↔ blocks u n a cuts = blocks v n a cuts := by
  induction cuts generalizing a with
  | nil =>
    have han : a ≤ n := (List.pairwise_cons.mp ordered).1 n (by simp)
    have tu : tail u n = 0 := hu ▸ terminal u
    have tv : tail v n = 0 := hv ▸ terminal v
    simp [blocks, split u han, split v han, tu, tv]
  | cons b rest ih =>
    have hab : a ≤ b := (List.pairwise_cons.mp ordered).1 b (by simp)
    have next := ih (a := b) (List.pairwise_cons.mp ordered).2
    rw [List.forall_mem_cons, blocks, blocks, List.cons.injEq, ← next]
    rw [split u hab, split v hab]
    constructor
    · rintro ⟨hsum, h⟩
      rw [h b (by simp)] at hsum
      exact ⟨Nat.add_right_cancel hsum, h⟩
    · rintro ⟨hb, h⟩
      rw [hb, h b (by simp)]
      exact ⟨rfl, h⟩

theorem agrees_iff_blocks (word : Nat → Bool) {sites u v : List Nat} {n : Nat}
    (hu : u.length = n) (hv : v.length = n)
    (ordered : (0 :: (sites.map Nat.succ ++ [n])).Pairwise (· ≤ ·)) :
    Agrees word sites u v ↔
    blocks u n 0 (sites.map Nat.succ) = blocks v n 0 (sites.map Nat.succ) :=
  (agrees_iff_tails word sites u v).trans (tails_iff_blocks hu hv ordered)

theorem read_bin {u : List Nat} {i : Nat} (hi : i < u.length) :
    u[i] = tail u i - tail u (i + 1) := by
  unfold tail
  rw [List.drop_eq_getElem_cons hi, List.sum_cons, Nat.add_sub_cancel]

theorem recover_all {word : Nat → Bool} {sites u v : List Nat}
    (len : u.length = v.length)
    (full : ∀ x, x + 1 < u.length → x ∈ sites)
    (agreement : Agrees word sites u v) : u = v := by
  have h := (agrees_iff_tails word sites u v).mp agreement
  have ht (k : Nat) : tail u k = tail v k := by
    by_cases hk : k < u.length
    · apply h
      cases k with
      | zero => simp
      | succ x => exact List.mem_cons.mpr (.inr (List.mem_map.mpr ⟨x, full x hk, rfl⟩))
    · have hu : u.length ≤ k := by omega
      have hv : v.length ≤ k := by omega
      simp [tail, List.drop_eq_nil_of_le hu, List.drop_eq_nil_of_le hv]
  apply List.ext_getElem len
  intro i hi hj
  rw [read_bin hi, read_bin hj, ht i, ht (i + 1)]

def point (n i : Nat) : List Nat :=
  List.replicate i 0 ++ 1 :: List.replicate (n - (i + 1)) 0

theorem point_length {n i : Nat} (hi : i < n) : (point n i).length = n := by
  simp [point]
  omega

theorem zero_sum (n : Nat) : (List.replicate n (0 : Nat)).sum = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ, ih]

theorem point_tail (n i k : Nat) :
    tail (point n i) k = if k ≤ i then 1 else 0 := by
  unfold tail point
  rw [List.drop_append, List.sum_append, List.drop_replicate, zero_sum,
    List.length_replicate, Nat.zero_add]
  by_cases h : k ≤ i
  · rw [Nat.sub_eq_zero_of_le h, List.drop_zero, List.sum_cons, zero_sum, ite_eq_left h]
  · have hs : k - i = (k - i - 1) + 1 := by omega
    rw [hs, List.drop_succ_cons, List.drop_replicate, zero_sum, ite_eq_right h]

/-- Omit the interior cut x+1. Moving a unit from x to x+1 leaves every
    allowed reading unchanged. The omitted reading distinguishes the two. -/
theorem missing_cut (word : Nat → Bool) {sites : List Nat} {n x : Nat}
    (interior : x + 1 < n) (absent : x ∉ sites) :
    (point n x).length = n ∧ (point n (x + 1)).length = n ∧
    Agrees word sites (point n x) (point n (x + 1)) ∧
    probe (point n x) (word x) x ≠ probe (point n (x + 1)) (word x) x := by
  refine ⟨point_length (by omega), point_length interior, ?_, ?_⟩
  · apply (agrees_iff_tails word sites _ _).mpr
    intro k hk
    have hk' : k ≠ x + 1 := by
      intro he
      subst k
      rcases List.mem_cons.mp hk with impossible | member
      · exact Nat.succ_ne_zero x impossible
      · obtain ⟨y, hy, hyx⟩ := List.mem_map.mp member
        exact absent (Nat.succ.inj hyx ▸ hy)
    have h : k ≤ x ↔ k ≤ x + 1 :=
      ⟨Nat.le_succ_of_le, fun h => Nat.le_of_lt_succ (Nat.lt_of_le_of_ne h hk')⟩
    simp only [point_tail, h]
  · simp [probe_eq, point_tail]

/-- Exact criterion over all raw lists of the supplied length. -/
theorem distinguish_iff (word : Nat → Bool) (sites : List Nat) (n : Nat) :
    (∀ u v : List Nat, u.length = n → v.length = n → Agrees word sites u v → u = v) ↔
      ∀ x, x + 1 < n → x ∈ sites := by
  constructor
  · intro sep x hx
    have mem (s : List Nat) : x ∈ s ∨ x ∉ s := by
      induction s with
      | nil => exact .inr (by simp)
      | cons y ys ih =>
        rw [List.mem_cons]
        by_cases he : x = y
        · exact .inl (.inl he)
        · simpa only [he, false_or] using ih
    rcases mem sites with yes | hm
    · exact yes
    exfalso
    obtain ⟨ha, hb, hagree, hne⟩ := missing_cut word hx hm
    exact hne (congrArg (fun u => probe u (word x) x)
      (sep _ _ ha hb hagree))
  · intro ufull u v hu hv ha
    exact recover_all (hu.trans hv.symm) (fun x hx => ufull x (hu ▸ hx)) ha

/-- Count and mass are independent sums taken over the same cuts. -/
theorem count_mass_iff (word : Nat → Bool) {sites c d m w : List Nat} {n : Nat}
    (hc : c.length = n) (hd : d.length = n) (hm : m.length = n) (hw : w.length = n)
    (ordered : (0 :: (sites.map Nat.succ ++ [n])).Pairwise (· ≤ ·)) :
    (Agrees word sites c d ∧ Agrees word sites m w) ↔
    (blocks c n 0 (sites.map Nat.succ) = blocks d n 0 (sites.map Nat.succ) ∧
     blocks m n 0 (sites.map Nat.succ) = blocks w n 0 (sites.map Nat.succ)) :=
  and_congr (agrees_iff_blocks word hc hd ordered) (agrees_iff_blocks word hm hw ordered)

#print axioms total
#print axioms terminal
#print axioms select_tail
#print axioms probe_eq
#print axioms agrees_iff_tails
#print axioms split
#print axioms tails_iff_blocks
#print axioms agrees_iff_blocks
#print axioms read_bin
#print axioms recover_all
#print axioms point_length
#print axioms zero_sum
#print axioms point_tail
#print axioms missing_cut
#print axioms distinguish_iff
#print axioms count_mass_iff
end Blueprint.Probes
