/- Agent-written, 2026-12-28. G and K fix the wiring, for any number of expressions: the whole proof (README, "G and K fix
the wiring, for any number"). An expression is a pair of distinct ports (natural numbers). Two wirings es and fs of n
expressions are compared. The main theorem (determined) gives a renaming of ports, one to one between the used ports of es
and those of fs, that carries each expression of es to the same expression of fs. Its hypotheses are the same overlaps of
every pair, and the same cancelling for every triple that meets pairwise once. from_G_K and from_turns get them from the
record's two forms: G with the pairs and triples of K, and one turn with another reading. -/
set_option autoImplicit false
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
namespace WiringAll
abbrev Pair := Nat × Nat
def ind (p : Prop) [Decidable p] : Nat := if p then 1 else 0
abbrev mem (v : Nat) (e : Pair) : Prop := v = e.1 ∨ v = e.2
def valid (e : Pair) : Prop := e.1 ≠ e.2
def ov (e f : Pair) : Nat := ind (e.1 = f.1 ∨ e.1 = f.2) + ind (e.2 = f.1 ∨ e.2 = f.2)
def tri (e f g : Pair) : Prop :=
  ∀ x, (ind (x = e.1 ∨ x = e.2) + ind (x = f.1 ∨ x = f.2) + ind (x = g.1 ∨ x = g.2)) % 2 = 0
macro "crunch" : tactic => `(tactic| (dsimp only [ov, ind, mem, valid] at *; (repeat' split) <;> (try intros) <;> omega))
theorem ov_le (e f : Pair) : ov e f ≤ 2 := by
  obtain ⟨a1, a2⟩ := e; obtain ⟨b1, b2⟩ := f; dsimp only [ov, ind]; (repeat' split) <;> omega
theorem ov_self (e : Pair) (h : valid e) : ov e e = 2 := by
  obtain ⟨a1, a2⟩ := e; revert h; dsimp only [ov, ind, valid]; (repeat' split) <;> intros <;> omega
theorem t_ov_comm (e f : Pair) (he : valid e) (hf : valid f) : ov e f = ov f e := by
  obtain ⟨a1, a2⟩ := e; obtain ⟨b1, b2⟩ := f; revert he hf; dsimp only [ov, ind, valid]; (repeat' split) <;> intros <;> omega
macro "crush" : tactic => `(tactic| ((repeat' split) <;> (try intros) <;> omega))
theorem par (e f : Pair) (he : valid e) (hf : valid f) (h : ov e f = 2) (x : Nat) : mem x e ↔ mem x f := by
  obtain ⟨a1, a2⟩ := e; obtain ⟨b1, b2⟩ := f; revert he hf h; dsimp only [ov, ind, valid, mem]; crush
theorem meet_of_common (e f : Pair) (x : Nat) (h1 : mem x e) (h2 : mem x f) : 1 ≤ ov e f := by
  obtain ⟨a1, a2⟩ := e; obtain ⟨b1, b2⟩ := f; revert h1 h2; dsimp only [ov, ind, mem]; crush
theorem common_of_meet (e f : Pair) (h : 1 ≤ ov e f) : ∃ x, mem x e ∧ mem x f := by
  obtain ⟨a1, a2⟩ := e; obtain ⟨b1, b2⟩ := f
  by_cases c : a1 = b1 ∨ a1 = b2
  · exact ⟨a1, Or.inl rfl, c⟩
  · refine ⟨a2, Or.inr rfl, ?_⟩; revert h c; dsimp only [ov, ind, mem]; crush
theorem two_common (e f : Pair) (x y : Nat) (he : valid e) (hf : valid f) (hxe : mem x e) (hye : mem y e) (hxf : mem x f)
    (hyf : mem y f) (hxy : x ≠ y) : ov e f = 2 := by
  obtain ⟨a1, a2⟩ := e; obtain ⟨b1, b2⟩ := f; revert he hf hxe hye hxf hyf hxy; dsimp only [ov, ind, valid, mem]; crush
theorem three_in_two (e : Pair) (x y z : Nat) (hx : mem x e) (hy : mem y e) (hz : mem z e) : x = y ∨ x = z ∨ y = z := by
  obtain ⟨a1, a2⟩ := e; revert hx hy hz; dsimp only [mem]; omega
theorem common_not_tri (e f g : Pair) (x : Nat) (h1 : mem x e) (h2 : mem x f) (h3 : mem x g) : ¬ tri e f g := by
  intro ht; have h := ht x; obtain ⟨a1, a2⟩ := e; obtain ⟨b1, b2⟩ := f; obtain ⟨c1, c2⟩ := g
  revert h h1 h2 h3; dsimp only [ind, mem]; crush
theorem other_end (e g : Pair) (v : Nat) (he : valid e) (hv : mem v e) (hm : 1 ≤ ov e g) (hvg : ¬ mem v g) :
    ∃ u, mem u e ∧ u ≠ v ∧ mem u g := by
  obtain ⟨a1, a2⟩ := e; obtain ⟨c1, c2⟩ := g
  by_cases c : v = a1
  · refine ⟨a2, Or.inr rfl, ?_, ?_⟩ <;> revert he hv hm hvg c <;> dsimp only [ov, ind, valid, mem] <;> crush
  · refine ⟨a1, Or.inl rfl, ?_, ?_⟩ <;> revert he hv hm hvg c <;> dsimp only [ov, ind, valid, mem] <;> crush
theorem ends (e : Pair) (p q : Nat) (he : valid e) (hp : mem p e) (hq : mem q e) (hpq : p ≠ q) (y : Nat) :
    mem y e ↔ (y = p ∨ y = q) := by
  obtain ⟨a1, a2⟩ := e; revert he hp hq hpq; dsimp only [valid, mem]; omega
theorem second_end (e : Pair) (p : Nat) (he : valid e) (hp : mem p e) : ∃ q, q ≠ p ∧ mem q e := by
  obtain ⟨a1, a2⟩ := e
  by_cases c : p = a1
  · exact ⟨a2, by revert he c; dsimp only [valid]; omega, Or.inr rfl⟩
  · exact ⟨a1, by revert hp c; dsimp only [mem]; omega, Or.inl rfl⟩
theorem ov_by_ends (e f : Pair) (p q : Nat) (he : valid e) (hp : mem p e) (hq : mem q e) (hpq : p ≠ q) :
    ov e f = ind (p = f.1 ∨ p = f.2) + ind (q = f.1 ∨ q = f.2) := by
  obtain ⟨a1, a2⟩ := e; obtain ⟨b1, b2⟩ := f; revert he hp hq hpq; dsimp only [ov, ind, valid, mem]; crush
theorem ind_t {p : Prop} [Decidable p] (h : p) : ind p = 1 := by simp [ind, h]
theorem ind_f {p : Prop} [Decidable p] (h : ¬ p) : ind p = 0 := by simp [ind, h]
theorem tri_by_sets (e f g : Pair) (x u w : Nat) (hE : ∀ y, mem y e ↔ (y = x ∨ y = u)) (hF : ∀ y, mem y f ↔ (y = x ∨ y = w))
    (hG : ∀ y, mem y g ↔ (y = u ∨ y = w)) (hxu : x ≠ u) (hxw : x ≠ w) (huw : u ≠ w) : tri e f g := by
  intro y
  have c1 := hE y; have c2 := hF y; have c3 := hG y
  unfold mem at c1 c2 c3
  by_cases hx : y = x
  · rw [ind_t (c1.2 (Or.inl hx)), ind_t (c2.2 (Or.inl hx)), ind_f (fun h => by rcases c3.1 h with h | h <;> omega)]
  · by_cases hu : y = u
    · rw [ind_t (c1.2 (Or.inr hu)), ind_f (fun h => by rcases c2.1 h with h | h <;> omega), ind_t (c3.2 (Or.inl hu))]
    · by_cases hw : y = w
      · rw [ind_f (fun h => by rcases c1.1 h with h | h <;> omega), ind_t (c2.2 (Or.inr hw)), ind_t (c3.2 (Or.inr hw))]
      · rw [ind_f (fun h => by rcases c1.1 h with h | h <;> omega), ind_f (fun h => by rcases c2.1 h with h | h <;> omega),
          ind_f (fun h => by rcases c3.1 h with h | h <;> omega)]
theorem star_gen (e f g : Pair) (x : Nat) (he : valid e) (hf : valid f) (hg : valid g) (hef : ov e f = 1)
    (hxe : mem x e) (hxf : mem x f) (heg : 1 ≤ ov e g) (hfg : 1 ≤ ov f g) :
    mem x g ↔ ¬ (ov e g = 1 ∧ ov f g = 1 ∧ tri e f g) := by
  constructor
  · intro hxg ⟨_, _, ht⟩; exact common_not_tri e f g x hxe hxf hxg ht
  · intro hn; by_cases hxg : mem x g
    · exact hxg
    · exfalso; apply hn
      obtain ⟨u, hue, hux, hug⟩ := other_end e g x he hxe heg hxg
      obtain ⟨w, hwf, hwx, hwg⟩ := other_end f g x hf hxf hfg hxg
      have huw : u ≠ w := by
        intro h; subst h; have := two_common e f x u he hf hxe hue hxf hwf (Ne.symm hux); omega
      have i1 : ind (x = g.1 ∨ x = g.2) = 0 := ind_f hxg
      have i2 : ind (u = g.1 ∨ u = g.2) = 1 := ind_t hug
      have i3 : ind (w = g.1 ∨ w = g.2) = 1 := ind_t hwg
      refine ⟨?_, ?_, ?_⟩
      · rw [ov_by_ends e g x u he hxe hue (Ne.symm hux), i1, i2]
      · rw [ov_by_ends f g x w hf hxf hwf (Ne.symm hwx), i1, i3]
      · exact tri_by_sets e f g x u w (ends e x u he hxe hue (Ne.symm hux)) (ends f x w hf hxf hwf (Ne.symm hwx))
          (ends g u w hg hug hwg huw) (Ne.symm hux) (Ne.symm hwx) huw
theorem diff_ends (e k k' : Pair) (u v : Nat) (he : valid e) (hk : valid k) (hk' : valid k') (hue : mem u e) (hve : mem v e)
    (huv : u ≠ v) (huk : mem u k) (hvk : ¬ mem v k) (hvk' : mem v k') (huk' : ¬ mem u k') (hm : 1 ≤ ov k k') :
    ov k k' = 1 ∧ tri e k k' := by
  obtain ⟨z, hzk, hzk'⟩ := common_of_meet k k' hm
  have hzu : z ≠ u := by intro h; subst h; exact huk' hzk'
  have hzv : z ≠ v := by intro h; subst h; exact hvk hzk
  have i1 : ind (u = k'.1 ∨ u = k'.2) = 0 := ind_f huk'
  have i2 : ind (z = k'.1 ∨ z = k'.2) = 1 := ind_t hzk'
  constructor
  · rw [ov_by_ends k k' u z hk huk hzk (Ne.symm hzu), i1, i2]
  · exact tri_by_sets e k k' u v z (ends e u v he hue hve huv) (ends k u z hk huk hzk (Ne.symm hzu))
      (ends k' v z hk' hvk' hzk' (Ne.symm hzv)) huv (Ne.symm hzu) (Ne.symm hzv)
/-! Wirings. A wiring is n expressions es 0, ..., es (n - 1). -/
structure Same (n : Nat) (es fs : Nat → Pair) : Prop where
  ve : ∀ i, i < n → valid (es i)
  vf : ∀ i, i < n → valid (fs i)
  hO : ∀ i j, i < n → j < n → ov (es i) (es j) = ov (fs i) (fs j)
  hT : ∀ i j k, i < n → j < n → k < n → ov (es i) (es j) = 1 → ov (es i) (es k) = 1 → ov (es j) (es k) = 1 →
    (tri (es i) (es j) (es k) ↔ tri (fs i) (fs j) (fs k))
theorem Same.symm {n : Nat} {es fs : Nat → Pair} (H : Same n es fs) : Same n fs es :=
  ⟨H.vf, H.ve, fun i j hi hj => (H.hO i j hi hj).symm,
   fun i j k hi hj hk h1 h2 h3 => (H.hT i j k hi hj hk (by rw [H.hO i j hi hj]; exact h1) (by rw [H.hO i k hi hk]; exact h2)
     (by rw [H.hO j k hj hk]; exact h3)).symm⟩
def used (n : Nat) (es : Nat → Pair) (v : Nat) : Prop := ∃ i, i < n ∧ mem v (es i)
def sameStar (n : Nat) (es fs : Nat → Pair) (v w : Nat) : Prop := ∀ k, k < n → (mem v (es k) ↔ mem w (fs k))
/-- **(A) Every star is found again** (star_found): for a port of es there is a port of fs with the same star -/
theorem star_found (n : Nat) (es fs : Nat → Pair) (H : Same n es fs) (v : Nat) (hv : used n es v) :
    ∃ w, used n fs w ∧ sameStar n es fs v w := by
  obtain ⟨i, hi, hvi⟩ := hv
  by_cases hc : ∃ j, j < n ∧ mem v (es j) ∧ ov (es i) (es j) = 1
  · obtain ⟨j, hj, hvj, hij⟩ := hc
    have hij' : ov (fs i) (fs j) = 1 := by rw [← H.hO i j hi hj]; exact hij
    obtain ⟨w, hwi, hwj⟩ := common_of_meet (fs i) (fs j) (by omega)
    refine ⟨w, ⟨i, hi, hwi⟩, ?_⟩
    intro k hk
    have hik := H.hO i k hi hk; have hjk := H.hO j k hj hk
    by_cases m1 : 1 ≤ ov (es i) (es k)
    · by_cases m2 : 1 ≤ ov (es j) (es k)
      · rw [star_gen (es i) (es j) (es k) v (H.ve i hi) (H.ve j hj) (H.ve k hk) hij hvi hvj m1 m2,
          star_gen (fs i) (fs j) (fs k) w (H.vf i hi) (H.vf j hj) (H.vf k hk) hij' hwi hwj (by omega) (by omega)]
        constructor
        · intro h ⟨a, b, c⟩; exact h ⟨by omega, by omega, (H.hT i j k hi hj hk hij (by omega) (by omega)).2 c⟩
        · intro h ⟨a, b, c⟩; exact h ⟨by omega, by omega, (H.hT i j k hi hj hk hij a b).1 c⟩
      · constructor
        · intro h; exact absurd (meet_of_common _ _ v hvj h) m2
        · intro h; exact absurd (meet_of_common _ _ w hwj h) (by omega)
    · constructor
      · intro h; exact absurd (meet_of_common _ _ v hvi h) m1
      · intro h; exact absurd (meet_of_common _ _ w hwi h) (by omega)
  · have key : ∀ k, k < n → (mem v (es k) ↔ ov (es i) (es k) = 2) := by
      intro k hk; constructor
      · intro hvk
        have h1 := meet_of_common _ _ v hvi hvk; have h2 := ov_le (es i) (es k)
        have h3 : ov (es i) (es k) ≠ 1 := fun h => hc ⟨k, hk, hvk, h⟩
        omega
      · intro h2; exact (par (es i) (es k) (H.ve i hi) (H.ve k hk) h2 v).1 hvi
    have claim : ∃ w, mem w (fs i) ∧ ∀ k, k < n → mem w (fs k) → ov (fs i) (fs k) = 2 := by
      by_cases hcg : ∀ k, k < n → mem (fs i).1 (fs k) → ov (fs i) (fs k) = 2
      · exact ⟨(fs i).1, Or.inl rfl, hcg⟩
      by_cases hdg : ∀ k, k < n → mem (fs i).2 (fs k) → ov (fs i) (fs k) = 2
      · exact ⟨(fs i).2, Or.inr rfl, hdg⟩
      exfalso
      have bad : ∀ x, ¬ (∀ k, k < n → mem x (fs k) → ov (fs i) (fs k) = 2) →
          ∃ k, k < n ∧ mem x (fs k) ∧ ov (fs i) (fs k) ≠ 2 := by
        intro x hx; apply Classical.byContradiction; intro hne; apply hx; intro k hk hm
        apply Classical.byContradiction; intro hne2; exact hne ⟨k, hk, hm, hne2⟩
      obtain ⟨k, hk, hck, hk2⟩ := bad _ hcg
      obtain ⟨k', hk', hdk', hk'2⟩ := bad _ hdg
      have vfi := H.vf i hi
      have fk1 : ov (fs i) (fs k) = 1 := by
        have := meet_of_common _ _ _ (Or.inl rfl) hck; have := ov_le (fs i) (fs k); omega
      have fk'1 : ov (fs i) (fs k') = 1 := by
        have := meet_of_common _ _ _ (Or.inr rfl) hdk'; have := ov_le (fs i) (fs k'); omega
      have hdk : ¬ mem (fs i).2 (fs k) := fun h => by
        have := two_common (fs i) (fs k) _ _ vfi (H.vf k hk) (Or.inl rfl) (Or.inr rfl) hck h vfi; omega
      have hck' : ¬ mem (fs i).1 (fs k') := fun h => by
        have := two_common (fs i) (fs k') _ _ vfi (H.vf k' hk') (Or.inl rfl) (Or.inr rfl) h hdk' vfi; omega
      have ek1 : ov (es i) (es k) = 1 := by rw [H.hO i k hi hk]; exact fk1
      have ek'1 : ov (es i) (es k') = 1 := by rw [H.hO i k' hi hk']; exact fk'1
      have hvk : ¬ mem v (es k) := fun h => by have := (key k hk).1 h; omega
      have hvk' : ¬ mem v (es k') := fun h => by have := (key k' hk').1 h; omega
      obtain ⟨u, hui, huv, huk⟩ := other_end (es i) (es k) v (H.ve i hi) hvi (by omega) hvk
      obtain ⟨u', hu'i, hu'v, hu'k'⟩ := other_end (es i) (es k') v (H.ve i hi) hvi (by omega) hvk'
      have huu : u = u' := by have := three_in_two (es i) u u' v hui hu'i hvi; omega
      subst huu
      have mkk : 1 ≤ ov (es k) (es k') := meet_of_common _ _ u huk hu'k'
      have nt : ¬ tri (es i) (es k) (es k') := common_not_tri _ _ _ u hui huk hu'k'
      have fkk : 1 ≤ ov (fs k) (fs k') := by rw [← H.hO k k' hk hk']; exact mkk
      obtain ⟨f1, ft⟩ := diff_ends (fs i) (fs k) (fs k') (fs i).1 (fs i).2 vfi (H.vf k hk) (H.vf k' hk') (Or.inl rfl)
        (Or.inr rfl) vfi hck hdk hdk' hck' fkk
      have e1 : ov (es k) (es k') = 1 := by rw [H.hO k k' hk hk']; exact f1
      exact nt ((H.hT i k k' hi hk hk' ek1 ek'1 e1).2 ft)
    obtain ⟨w, hwi, hwg⟩ := claim
    refine ⟨w, ⟨i, hi, hwi⟩, ?_⟩
    intro k hk
    rw [key k hk, H.hO i k hi hk]
    constructor
    · intro h2; exact (par (fs i) (fs k) (H.vf i hi) (H.vf k hk) h2 w).1 hwi
    · exact hwg k hk
/-- **(B) A star of two ports is a star of two ports again** (double_found) -/
theorem double_found (n : Nat) (es fs : Nat → Pair) (H : Same n es fs) (v v' : Nat) (hne : v ≠ v') (hv : used n es v)
    (hs : ∀ k, k < n → (mem v (es k) ↔ mem v' (es k))) :
    ∃ w w', w ≠ w' ∧ sameStar n es fs v w ∧ sameStar n es fs v w' := by
  obtain ⟨i, hi, hvi⟩ := hv
  have hv'i := (hs i hi).1 hvi
  have vei := H.ve i hi; have vfi := H.vf i hi
  have noOnce : ∀ k, k < n → ov (es i) (es k) ≠ 1 := by
    intro k hk h1
    obtain ⟨z, hzi, hzk⟩ := common_of_meet (es i) (es k) (by omega)
    have := three_in_two (es i) z v v' hzi hvi hv'i
    rcases this with h | h | h
    · subst h; have := two_common (es i) (es k) z v' vei (H.ve k hk) hzi hv'i hzk ((hs k hk).1 hzk) hne; omega
    · subst h; have := two_common (es i) (es k) z v vei (H.ve k hk) hzi hvi hzk ((hs k hk).2 hzk) (Ne.symm hne); omega
    · exact hne h
  have keyE : ∀ k, k < n → (mem v (es k) ↔ ov (es i) (es k) = 2) := by
    intro k hk; constructor
    · intro h; exact two_common (es i) (es k) v v' vei (H.ve k hk) hvi hv'i h ((hs k hk).1 h) hne
    · intro h2; exact (par (es i) (es k) vei (H.ve k hk) h2 v).1 hvi
  have keyF : ∀ x, mem x (fs i) → ∀ k, k < n → (mem x (fs k) ↔ ov (fs i) (fs k) = 2) := by
    intro x hx k hk; constructor
    · intro h
      have := meet_of_common _ _ x hx h; have := ov_le (fs i) (fs k)
      have : ov (fs i) (fs k) ≠ 1 := by rw [← H.hO i k hi hk]; exact noOnce k hk
      omega
    · intro h2; exact (par (fs i) (fs k) vfi (H.vf k hk) h2 x).1 hx
  refine ⟨(fs i).1, (fs i).2, vfi, ?_, ?_⟩ <;> intro k hk <;> rw [keyE k hk, H.hO i k hi hk]
  · exact (keyF _ (Or.inl rfl) k hk).symm
  · exact (keyF _ (Or.inr rfl) k hk).symm
/-- **(C) No star has three ports** (no_three) -/
theorem no_three (n : Nat) (es : Nat → Pair) (v1 v2 v3 : Nat) (h12 : v1 ≠ v2) (h13 : v1 ≠ v3) (h23 : v2 ≠ v3)
    (hv : used n es v1) (s2 : ∀ k, k < n → (mem v1 (es k) ↔ mem v2 (es k)))
    (s3 : ∀ k, k < n → (mem v1 (es k) ↔ mem v3 (es k))) : False := by
  obtain ⟨i, hi, h1⟩ := hv
  have := three_in_two (es i) v1 v2 v3 h1 ((s2 i hi).1 h1) ((s3 i hi).1 h1); omega
/-! The renaming. For each port, its first expression is the first i < n that holds it. -/
def first (n : Nat) (es : Nat → Pair) (v : Nat) : Option Nat := (List.range n).find? (fun i => decide (mem v (es i)))
theorem find_congr (l : List Nat) (p q : Nat → Bool) (h : ∀ x, x ∈ l → p x = q x) : l.find? p = l.find? q := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [List.find?_cons]
    rw [h a List.mem_cons_self, ih (fun x hx => h x (List.mem_cons_of_mem a hx))]
theorem first_some (n : Nat) (es : Nat → Pair) (v : Nat) (hv : used n es v) :
    ∃ i, first n es v = some i ∧ i < n ∧ mem v (es i) := by
  cases h : first n es v with
  | none =>
    obtain ⟨i, hi, hm⟩ := hv
    have := List.find?_eq_none.1 h i (List.mem_range.2 hi)
    exact absurd (decide_eq_true hm) this
  | some i =>
    have h' : (List.range n).find? (fun i => decide (mem v (es i))) = some i := h
    have hp := List.find?_some h'
    exact ⟨i, rfl, List.mem_range.1 (List.mem_of_find?_eq_some h'), of_decide_eq_true hp⟩
theorem first_congr (n : Nat) (es : Nat → Pair) (v v' : Nat) (h : ∀ k, k < n → (mem v (es k) ↔ mem v' (es k))) :
    first n es v = first n es v' := by
  unfold first; apply find_congr; intro x hx
  exact decide_eq_decide.2 (h x (List.mem_range.1 hx))
open Classical in
/-- **The renaming** φ: a port v of es goes to the end of fs i0 with the same star, i0 its first expression. When both ends
have it (a star of two ports), the first end of es i0 goes to the first end of fs i0 -/
noncomputable def phi (n : Nat) (es fs : Nat → Pair) (v : Nat) : Nat :=
  match first n es v with
  | none => v
  | some i => if sameStar n es fs v (fs i).1 ∧ (sameStar n es fs v (fs i).2 → v = (es i).1) then (fs i).1 else (fs i).2
theorem phi_star (n : Nat) (es fs : Nat → Pair) (H : Same n es fs) (v : Nat) (hv : used n es v) :
    sameStar n es fs v (phi n es fs v) := by
  obtain ⟨i, hfirst, hi, hvi⟩ := first_some n es v hv
  obtain ⟨w, _, hw⟩ := star_found n es fs H v hv
  have hwi : mem w (fs i) := (hw i hi).1 hvi
  unfold phi; rw [hfirst]; dsimp only
  split
  · rename_i h; exact h.1
  · rename_i h
    rcases hwi with hwc | hwd
    · have hSc : sameStar n es fs v (fs i).1 := hwc ▸ hw
      apply Classical.byContradiction; intro hnd
      exact h ⟨hSc, fun hd => absurd hd hnd⟩
    · exact hwd ▸ hw
theorem phi_inj (n : Nat) (es fs : Nat → Pair) (H : Same n es fs) (v v' : Nat) (hv : used n es v) (hv' : used n es v')
    (heq : phi n es fs v = phi n es fs v') : v = v' := by
  apply Classical.byContradiction; intro hne
  have s1 := phi_star n es fs H v hv; have s2 := phi_star n es fs H v' hv'
  rw [← heq] at s2
  have hvv' : ∀ k, k < n → (mem v (es k) ↔ mem v' (es k)) := fun k hk => (s1 k hk).trans (s2 k hk).symm
  obtain ⟨w, w', hww', hw, hw'⟩ := double_found n es fs H v v' hne hv hvv'
  obtain ⟨i, hfirst, hi, hvi⟩ := first_some n es v hv
  have hfirst' : first n es v' = some i := by rw [← first_congr n es v v' hvv']; exact hfirst
  have hv'i := (hvv' i hi).1 hvi
  have vfi := H.vf i hi; have vei := H.ve i hi
  have hwi := (hw i hi).1 hvi; have hw'i := (hw' i hi).1 hvi
  have Sc : sameStar n es fs v (fs i).1 ∧ sameStar n es fs v (fs i).2 := by
    rcases hwi with h1 | h1 <;> rcases hw'i with h2 | h2
    · exact absurd (h1.trans h2.symm) hww'
    · exact ⟨h1 ▸ hw, h2 ▸ hw'⟩
    · exact ⟨h2 ▸ hw', h1 ▸ hw⟩
    · exact absurd (h1.trans h2.symm) hww'
  have conv : ∀ x, sameStar n es fs v x → sameStar n es fs v' x := fun x hx k hk => (hvv' k hk).symm.trans (hx k hk)
  unfold phi at heq; rw [hfirst, hfirst'] at heq; dsimp only at heq
  have hvab : (v = (es i).1 ∧ v' = (es i).2) ∨ (v = (es i).2 ∧ v' = (es i).1) := by
    revert hvi hv'i hne vei; dsimp only [valid, mem]; omega
  split at heq <;> split at heq
  · rename_i h1 h2; exact hne ((h1.2 Sc.2).trans (h2.2 (conv _ Sc.2)).symm)
  · exact vfi heq
  · exact vfi heq.symm
  · rename_i h1 h2
    have n1 : v ≠ (es i).1 := fun h => h1 ⟨Sc.1, fun _ => h⟩
    have n2 : v' ≠ (es i).1 := fun h => h2 ⟨conv _ Sc.1, fun _ => h⟩
    omega
/-- **G and K, as overlaps and triangles, fix the wiring up to renaming of ports** (determined). If two wirings of n
expressions share every pairwise overlap, and every triple that meets pairwise once cancels in one exactly when it cancels in
the other, then a renaming of ports, one to one between their used ports, carries each expression of the one to the same
expression of the other -/
theorem determined (n : Nat) (es fs : Nat → Pair) (H : Same n es fs) :
    ∃ φ : Nat → Nat, (∀ v v', used n es v → used n es v' → φ v = φ v' → v = v') ∧
      (∀ i, i < n → fs i = (φ (es i).1, φ (es i).2) ∨ fs i = (φ (es i).2, φ (es i).1)) ∧
      (∀ w, used n fs w → ∃ v, used n es v ∧ φ v = w) := by
  have edge : ∀ i, i < n → fs i = (phi n es fs (es i).1, phi n es fs (es i).2) ∨
      fs i = (phi n es fs (es i).2, phi n es fs (es i).1) := by
    intro i hi
    have ha := (phi_star n es fs H (es i).1 ⟨i, hi, Or.inl rfl⟩ i hi).1 (Or.inl rfl)
    have hb := (phi_star n es fs H (es i).2 ⟨i, hi, Or.inr rfl⟩ i hi).1 (Or.inr rfl)
    have hab : phi n es fs (es i).1 ≠ phi n es fs (es i).2 := fun h =>
      H.ve i hi (phi_inj n es fs H _ _ ⟨i, hi, Or.inl rfl⟩ ⟨i, hi, Or.inr rfl⟩ h)
    have vfi := H.vf i hi
    revert ha hb hab vfi
    generalize phi n es fs (es i).1 = p; generalize phi n es fs (es i).2 = q
    obtain ⟨c, d⟩ := fs i; dsimp only [mem, valid]
    intro ha hb hab hcd
    rcases ha with ha | ha <;> rcases hb with hb | hb
    · omega
    · left; rw [ha, hb]
    · right; rw [ha, hb]
    · omega
  refine ⟨phi n es fs, fun v v' hv hv' h => phi_inj n es fs H v v' hv hv' h, edge, ?_⟩
  intro w ⟨i, hi, hwi⟩
  rcases edge i hi with h | h <;> rw [h] at hwi <;> rcases hwi with hw | hw
  · exact ⟨_, ⟨i, hi, Or.inl rfl⟩, hw.symm⟩
  · exact ⟨_, ⟨i, hi, Or.inr rfl⟩, hw.symm⟩
  · exact ⟨_, ⟨i, hi, Or.inr rfl⟩, hw.symm⟩
  · exact ⟨_, ⟨i, hi, Or.inl rfl⟩, hw.symm⟩
/-! The two forms of the record: G and K, and one turn with another reading. -/
/-- Two expressions cancel at every port: a pair in K -/
def cancels2 (e f : Pair) : Prop := ∀ x, (ind (x = e.1 ∨ x = e.2) + ind (x = f.1 ∨ x = f.2)) % 2 = 0
theorem pair_in_K (e f : Pair) (he : valid e) (hf : valid f) : cancels2 e f ↔ ov e f = 2 := by
  constructor
  · intro hc; have ha := hc e.1; have hb := hc e.2
    obtain ⟨a1, a2⟩ := e; obtain ⟨b1, b2⟩ := f; revert ha hb he hf; dsimp only [ind, valid, ov]; crush
  · intro h x; have hp := par e f he hf h x
    by_cases hx : mem x e
    · rw [ind_t hx, ind_t (hp.1 hx)]
    · rw [ind_f hx, ind_f (fun h => hx (hp.2 h))]
/-- **From G and K** (from_G_K): the same comparison table G (overlaps, two-valued), the same pairs in K and the same
triples in K fix the wiring up to renaming of ports. The same K, for every set, gives the same pairs and triples -/
theorem from_G_K (n : Nat) (es fs : Nat → Pair) (ve : ∀ i, i < n → valid (es i)) (vf : ∀ i, i < n → valid (fs i))
    (hG : ∀ i j, i < n → j < n → i ≠ j → ov (es i) (es j) % 2 = ov (fs i) (fs j) % 2)
    (hK2 : ∀ i j, i < n → j < n → i ≠ j → (cancels2 (es i) (es j) ↔ cancels2 (fs i) (fs j)))
    (hK3 : ∀ i j k, i < n → j < n → k < n → i ≠ j → i ≠ k → j ≠ k →
      (tri (es i) (es j) (es k) ↔ tri (fs i) (fs j) (fs k))) :
    ∃ φ : Nat → Nat, (∀ v v', used n es v → used n es v' → φ v = φ v' → v = v') ∧
      (∀ i, i < n → fs i = (φ (es i).1, φ (es i).2) ∨ fs i = (φ (es i).2, φ (es i).1)) ∧
      (∀ w, used n fs w → ∃ v, used n es v ∧ φ v = w) := by
  apply determined
  have dist : ∀ i j, i < n → ov (es i) (es j) = 1 → i ≠ j := fun i j hi h e => by
    subst e; rw [ov_self _ (ve i hi)] at h; omega
  refine ⟨ve, vf, ?_, fun i j k hi hj hk h1 h2 h3 => hK3 i j k hi hj hk (dist i j hi h1) (dist i k hi h2) (dist j k hj h3)⟩
  intro i j hi hj
  by_cases hij : i = j
  · subst hij; rw [ov_self _ (ve i hi), ov_self _ (vf i hi)]
  have e2 : ov (es i) (es j) = 2 ↔ ov (fs i) (fs j) = 2 :=
    (pair_in_K _ _ (ve i hi) (ve j hj)).symm.trans ((hK2 i j hi hj hij).trans (pair_in_K _ _ (vf i hi) (vf j hj)))
  have := hG i j hi hj hij; have := ov_le (es i) (es j); have := ov_le (fs i) (fs j)
  by_cases h : ov (es i) (es j) = 2
  · rw [h, e2.1 h]
  · have h' : ov (fs i) (fs j) ≠ 2 := fun h' => h (e2.2 h'); omega
/-- The turn T_e(f) of two expressions that share one port: the two ends they do not share -/
def turnP (e f : Pair) : Pair :=
  if e.1 = f.1 then (e.2, f.2) else if e.1 = f.2 then (e.2, f.1) else if e.2 = f.1 then (e.1, f.2) else (e.1, f.1)
theorem turn_ends (e f : Pair) (he : valid e) (hf : valid f) (h : ov e f = 1) :
    valid (turnP e f) ∧ ∀ y, (mem y (turnP e f) ↔ ((mem y e ∨ mem y f) ∧ ¬ (mem y e ∧ mem y f))) := by
  obtain ⟨a1, a2⟩ := e; obtain ⟨b1, b2⟩ := f
  revert he hf h; dsimp only [ov, ind, valid, mem, turnP]
  (repeat' split) <;> (try intros) <;> (try dsimp only at *) <;> (try constructor) <;> (try intro y) <;> omega
/-- **The triangle test by one turn** (turn_tri): for three expressions that meet pairwise once, they cancel exactly when
the turned second meets the third twice -/
theorem turn_tri (e f g : Pair) (he : valid e) (hf : valid f) (hg : valid g) (hef : ov e f = 1) (heg : ov e g = 1)
    (hfg : ov f g = 1) : tri e f g ↔ ov (turnP e f) g = 2 := by
  obtain ⟨vt, ht⟩ := turn_ends e f he hf hef
  obtain ⟨x, hxe, hxf⟩ := common_of_meet e f (by omega)
  obtain ⟨u, hux, hue⟩ := second_end e x he hxe
  obtain ⟨w, hwx, hwf⟩ := second_end f x hf hxf
  have huf : ¬ mem u f := fun h => by have := two_common e f x u he hf hxe hue hxf h (Ne.symm hux); omega
  have hwe : ¬ mem w e := fun h => by have := two_common e f x w he hf hxe h hxf hwf (Ne.symm hwx); omega
  have huw : u ≠ w := fun h => huf (h ▸ hwf)
  have hut : mem u (turnP e f) := (ht u).2 ⟨Or.inl hue, fun h => huf h.2⟩
  have hwt : mem w (turnP e f) := (ht w).2 ⟨Or.inr hwf, fun h => hwe h.1⟩
  constructor
  · intro htri
    have hug : mem u g := by
      apply Classical.byContradiction; intro hn; have h := htri u
      rw [ind_t hue, ind_f huf, ind_f hn] at h; exact absurd h (by decide)
    have hwg : mem w g := by
      apply Classical.byContradiction; intro hn; have h := htri w
      rw [ind_f hwe, ind_t hwf, ind_f hn] at h; exact absurd h (by decide)
    exact two_common (turnP e f) g u w vt hg hut hwt hug hwg huw
  · intro h2 y
    have hp := par (turnP e f) g vt hg h2 y
    have hy := ht y
    by_cases a : mem y e <;> by_cases b : mem y f
    · rw [ind_t a, ind_t b, ind_f (fun h => (hy.1 (hp.2 h)).2 ⟨a, b⟩)]
    · rw [ind_t a, ind_f b, ind_t (hp.1 (hy.2 ⟨Or.inl a, fun h => b h.2⟩))]
    · rw [ind_f a, ind_t b, ind_t (hp.1 (hy.2 ⟨Or.inr b, fun h => a h.1⟩))]
    · rw [ind_f a, ind_f b, ind_f (fun h => by rcases (hy.1 (hp.2 h)).1 with h | h <;> contradiction)]
/-- **From one turn and another reading** (from_turns): the same overlaps now, and for every three that meet pairwise once
the same overlap after the one turn T_i(j), fix the wiring up to renaming of ports -/
theorem from_turns (n : Nat) (es fs : Nat → Pair) (ve : ∀ i, i < n → valid (es i)) (vf : ∀ i, i < n → valid (fs i))
    (hO' : ∀ i j, i < n → j < n → i ≠ j → ov (es i) (es j) = ov (fs i) (fs j))
    (hTurn : ∀ i j k, i < n → j < n → k < n → ov (es i) (es j) = 1 → ov (es i) (es k) = 1 → ov (es j) (es k) = 1 →
      ov (turnP (es i) (es j)) (es k) = ov (turnP (fs i) (fs j)) (fs k)) :
    ∃ φ : Nat → Nat, (∀ v v', used n es v → used n es v' → φ v = φ v' → v = v') ∧
      (∀ i, i < n → fs i = (φ (es i).1, φ (es i).2) ∨ fs i = (φ (es i).2, φ (es i).1)) ∧
      (∀ w, used n fs w → ∃ v, used n es v ∧ φ v = w) := by
  have hO : ∀ i j, i < n → j < n → ov (es i) (es j) = ov (fs i) (fs j) := by
    intro i j hi hj; by_cases hij : i = j
    · subst hij; rw [ov_self _ (ve i hi), ov_self _ (vf i hi)]
    · exact hO' i j hi hj hij
  apply determined
  refine ⟨ve, vf, hO, ?_⟩
  intro i j k hi hj hk h1 h2 h3
  rw [turn_tri _ _ _ (ve i hi) (ve j hj) (ve k hk) h1 h2 h3,
    turn_tri _ _ _ (vf i hi) (vf j hj) (vf k hk) (by rw [← hO i j hi hj]; exact h1) (by rw [← hO i k hi hk]; exact h2)
      (by rw [← hO j k hj hk]; exact h3), hTurn i j k hi hj hk h1 h2 h3]
end WiringAll
#print axioms WiringAll.star_found
#print axioms WiringAll.double_found
#print axioms WiringAll.no_three
#print axioms WiringAll.determined
#print axioms WiringAll.from_G_K
#print axioms WiringAll.from_turns
