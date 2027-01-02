/-! ## Every kind at every late depth -/
/-- N distinct things of kind m, all just d deep, in the world of T -/
def Many (T : Rec N) (m : N) (d k : Nat) : Prop := ∃ l : List (Thing N), l.Nodup ∧ k ≤ l.length ∧ ∀ c ∈ l, From G T c ∧ mean G c = m ∧ depth c = d
/-- m is a kind of the world of T -/
def Kind (T : Rec N) (m : N) : Prop := ∃ c, From G T c ∧ mean G c = m
theorem deeper {c p : Thing N} (h : depth p ≤ depth c) : depth (made c p) = depth c + 1 ∧ depth (made p c) = depth c + 1 :=
  ⟨by show max _ _ + 1 = _; rw [Nat.max_eq_left h], by show max _ _ + 1 = _; rw [Nat.max_eq_right h]⟩
/-- one more beat, twice as many: each of them with p, and p with each of them -/
theorem twice {T : Rec N} {m n : N} {p : Thing N} (hp : From G T p) (e : mean G p = n) (o : G.B m n = true) {d k : Nat} (dp : depth p ≤ d) (h : Many G T m d k) : Many G T (G.add m n) (d+1) (2 * k) := by
  obtain ⟨l, nd, len, all⟩ := h
  have ne : ∀ c ∈ l, c ≠ p := fun c hc q => by have := (all c hc).2.1; rw [q, e] at this; rw [this, G.self] at o; exact absurd o (by decide)
  refine ⟨l.map (fun c => made c p) ++ l.map (fun c => made p c), ?_, ?_, fun c hc => ?_⟩
  · refine List.nodup_append.2 ⟨?_, ?_, ?_⟩
    · exact List.Pairwise.map _ (fun a b h q => h (by injection q)) nd
    · exact List.Pairwise.map _ (fun a b h q => h (by injection q)) nd
    · intro c h1 h2
      obtain ⟨a, ha, q⟩ := List.mem_map.1 h1; obtain ⟨b, _, q'⟩ := List.mem_map.1 h2
      rw [← q] at q'; injection q' with q1 q2; exact ne a ha q1.symm
  · rw [List.length_append, List.length_map, List.length_map, ← Nat.two_mul]; exact Nat.mul_le_mul_left 2 len
  · rcases List.mem_append.1 hc with h | h
    · obtain ⟨a, ha, q⟩ := List.mem_map.1 h; obtain ⟨f, k, dd⟩ := all a ha; rw [← q]
      exact ⟨.made f hp (by rw [k, e]; exact o), by show G.add _ _ = _; rw [k, e], by rw [(deeper (by rw [dd]; exact dp)).1, dd]⟩
    · obtain ⟨a, ha, q⟩ := List.mem_map.1 h; obtain ⟨f, k, dd⟩ := all a ha; rw [← q]
      exact ⟨.made hp f (by rw [k, e, G.symm]; exact o), by show G.add _ _ = _; rw [k, e, G.comm], by rw [(deeper (by rw [dd]; exact dp)).2, dd]⟩
theorem fewer {T : Rec N} {m : N} {d k j : Nat} (h : Many G T m d k) (l : j ≤ k) : Many G T m d j := by obtain ⟨a, b, c, e⟩ := h; exact ⟨a, b, Nat.le_trans l c, e⟩
/-- **As many as one likes, at every depth from some depth on.** For a kind that is other to another kind there. -/
theorem as_many {T : Rec N} {m n : N} (hm : Kind G T m) (hn : Kind G T n) (o : G.B m n = true) : ∀ k, ∃ D, ∀ d, D ≤ d → Many G T m d (2 ^ k) := by
  obtain ⟨p, fp, ep⟩ := hm; obtain ⟨q, fq, eq⟩ := hn
  -- the three kinds go round: r is made of p and q
  have fr : From G T (made p q) := .made fp fq (by rw [ep, eq]; exact o)
  have er : mean G (made p q) = G.add m n := by show G.add _ _ = _; rw [ep, eq]
  have o1 : G.B m (G.add m n) = true := by rw [G.B_add, G.self, o]; rfl
  have o2 : G.B n (G.add m n) = true := by rw [G.B_add, G.self, G.symm, o]; rfl
  have nm : G.add n (G.add m n) = m := by rw [G.comm n]; exact G.back m n
  have mm : G.add m (G.add m n) = n := by rw [G.comm m n, G.comm m]; exact G.back n m
  have rm : G.add (G.add m n) m = n := by rw [G.comm]; exact mm
  have rn : G.add (G.add m n) n = m := G.back m n
  let D := depth (made p q)
  have dp : depth p ≤ D := Nat.le_succ_of_le (Nat.le_max_left _ _)
  have dq : depth q ≤ D := Nat.le_succ_of_le (Nat.le_max_right _ _)
  -- all three at one depth: all three at the next, twice as many
  have all_next : ∀ d k, D ≤ d → Many G T m d k ∧ Many G T n d k ∧ Many G T (G.add m n) d k → Many G T m (d+1) (2*k) ∧ Many G T n (d+1) (2*k) ∧ Many G T (G.add m n) (d+1) (2*k) := by
    rintro d k h ⟨a, b, _⟩
    refine ⟨?_, ?_, twice G fq eq o (Nat.le_trans dq h) a⟩
    · have := twice G fr er o2 h b; rwa [nm] at this
    · have := twice G fr er o1 h a; rwa [mm] at this
  have base : Many G T m (D+2) 1 ∧ Many G T n (D+2) 1 ∧ Many G T (G.add m n) (D+2) 1 := by
    have r0 : Many G T (G.add m n) D 1 := ⟨[made p q], List.nodup_cons.2 ⟨List.not_mem_nil _, List.nodup_nil⟩, Nat.le_refl _, fun c h => by rw [List.mem_singleton.1 h]; exact ⟨fr, er, rfl⟩⟩
    have m1 : Many G T m (D+1) 2 := by have := twice G fq eq (by rw [G.symm]; exact o2) dq r0; rwa [rn] at this
    have n1 : Many G T n (D+1) 2 := by have := twice G fp ep (by rw [G.symm]; exact o1) dp r0; rwa [rm] at this
    have l : ∀ {x : Nat}, x ≤ D → x ≤ D + 1 := Nat.le_succ_of_le
    refine ⟨?_, ?_, fewer G (twice G fq eq o (l dq) m1) (by decide)⟩
    · have := twice G fr er o2 (l (Nat.le_refl D)) n1; rw [nm] at this; exact fewer G this (by decide)
    · have := twice G fr er o1 (l (Nat.le_refl D)) m1; rw [mm] at this; exact fewer G this (by decide)
  have three : ∀ k d, D + 2 + k ≤ d → Many G T m d (2^k) ∧ Many G T n d (2^k) ∧ Many G T (G.add m n) d (2^k) := by
    intro k; induction k with
    | zero =>
      intro d h
      obtain ⟨j, e⟩ := Nat.le.dest h
      rw [← e]; clear e h; induction j with
      | zero => exact base
      | succ j ih => have ⟨a, b, c⟩ := all_next _ _ (by omega) ih; exact ⟨fewer G a (by decide), fewer G b (by decide), fewer G c (by decide)⟩
    | succ k ih =>
      intro d h
      cases d with
      | zero => omega
      | succ d => have := all_next d _ (by omega) (ih d (by omega)); rw [Nat.pow_succ, Nat.mul_comm]; exact this
  exact fun k => ⟨D + 2 + k, fun d h => (three k d h).1⟩
theorem no_longer {α : Type} : ∀ {l l' : List α}, l.Nodup → (∀ c ∈ l, c ∈ l') → l.length ≤ l'.length
  | [], _, _, _ => Nat.zero_le _
  | a :: l, l', nd, h => by
    obtain ⟨s, t, e⟩ := List.append_of_mem (h a (.head _))
    have nd := List.nodup_cons.1 nd
    have := no_longer (l' := s ++ t) nd.2 fun c hc => by
      have := h c (.tail _ hc); rw [e] at this
      rcases List.mem_append.1 this with k | k
      · exact List.mem_append.2 (.inl k)
      · rcases List.mem_cons.1 k with k | k
        · exact absurd (k ▸ hc) nd.1
        · exact List.mem_append.2 (.inr k)
    rw [e]; simp only [List.length_append, List.length_cons] at this ⊢; omega
/-- **Which world holds a copy of which.** Let each start item of S have another that is other to it. If the items can be given kinds of the world of T with the same otherness, the world of T holds a copy of the world of S. (The other way is plain: a copy gives such kinds.) -/
theorem holds_if_it_fits {S : Rec M} {T : Rec N} (st : Start S) (link : ∀ s ∈ S, ∃ t ∈ S, F.B (mean F s) (mean F t) = true) (g : Thing M → N) (kind : ∀ s ∈ S, Kind G T (g s))
    (fits : ∀ s ∈ S, ∀ t ∈ S, G.B (g s) (g t) = F.B (mean F s) (mean F t)) :
    ∃ p : Thing M → Thing N, (∀ c, From F S c → From G T (p c)) ∧ (∀ c d, From F S c → From F S d → p c = p d → c = d) ∧ (∀ u v, From F S u → From F S v → G.B (mean G (p u)) (mean G (p v)) = F.B (mean F u) (mean F v)) ∧
      ∀ u v, p (made u v) = made (p u) (p v) := by
  classical
  -- one depth for all items of a part of S
  have level : ∀ k, ∀ S' : Rec M, (∀ s ∈ S', s ∈ S) → ∃ D, ∀ s ∈ S', ∀ d, D ≤ d → Many G T (g s) d (2^k) := by
    intro k S'; induction S' with
    | nil => exact fun _ => ⟨0, fun _ h => absurd h (List.not_mem_nil _)⟩
    | cons a S' ih =>
      intro sub
      obtain ⟨D, hD⟩ := ih fun s h => sub s (.tail _ h)
      obtain ⟨t, ht, o⟩ := link a (sub a (.head _))
      obtain ⟨E, hE⟩ := as_many G (kind a (sub a (.head _))) (kind t ht) (by rw [fits a (sub a (.head _)) t ht]; exact o) k
      refine ⟨D + E, fun s h d l => ?_⟩
      rcases List.mem_cons.1 h with h | h
      · rw [h]; exact hE d (by omega)
      · exact hD s h d (by omega)
  obtain ⟨D, hD⟩ := level S.length S fun _ h => h
  -- choose, one after the other, things not chosen before
  have pick : ∀ S' : Rec M, (∀ s ∈ S', s ∈ S) → S'.length ≤ S.length → ∃ f : Thing M → Thing N, (∀ s ∈ S', From G T (f s) ∧ mean G (f s) = g s ∧ depth (f s) = D) ∧ ∀ s ∈ S', ∀ t ∈ S', f s = f t → s = t := by
    intro S'; induction S' with
    | nil => exact fun _ _ => ⟨fun _ => .start (g (.start (mean F (made (.start (F.add (mean F (S.headD (.start (F.add (F.add (Classical.choice ⟨by exact (S.headD (Classical.choice ⟨by exact Classical.choice (by classical exact ⟨(Classical.choice ⟨by assumption⟩)⟩)⟩)) |> mean F⟩) (by assumption)) (by assumption)) 0))) (by assumption)) 0) (by assumption))) 0)) 0, by simp, by simp⟩
    | cons a S' ih => sorry
  sorry
