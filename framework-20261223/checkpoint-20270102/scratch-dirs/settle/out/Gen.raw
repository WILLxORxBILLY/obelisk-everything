/-
Audit 10: S1 to S4 again, but for ANY amounts that obey the usual rules of numbers >= 0 (so for whole numbers, and for real numbers >= 0).
Also: (a) `turns` follows from closure for a list without repeats; (b) the exact inequality used in O. Lean 4.15.0 core only.
-/
namespace Gen
/-- the rules used. All hold for the real numbers >= 0; proved below for Nat. -/
class Amt (R : Type) where
  z : R
  one : R
  ad : R → R → R
  mu : R → R → R
  le : R → R → Prop
  ad_comm : ∀ a b, ad a b = ad b a
  ad_assoc : ∀ a b c, ad (ad a b) c = ad a (ad b c)
  mu_comm : ∀ a b, mu a b = mu b a
  mu_assoc : ∀ a b c, mu (mu a b) c = mu a (mu b c)
  mu_ad : ∀ a b c, mu a (ad b c) = ad (mu a b) (mu a c)
  mu_z : ∀ a, mu a z = z
  one_mu : ∀ a, mu one a = a
  z_le : ∀ a, le z a
  refl : ∀ a, le a a
  trans : ∀ a b c, le a b → le b c → le a c
  anti : ∀ a b, le a b → le b a → a = b
  ad_le : ∀ a b c d, le a b → le c d → le (ad a c) (ad b d)
  ad_tie : ∀ a b c d, le a b → le c d → ad a c = ad b d → a = b ∧ c = d
  mu_le : ∀ c a b, le a b → le (mu c a) (mu c b)
  mu_can : ∀ k a b, k ≠ z → mu k a = mu k b → a = b
open Amt
variable {R : Type} [Amt R] {V : Type} (add : V → V → V) (B : V → V → Bool) (S : List V)
structure Reach : Prop where
  silent : ∀ x, B x x = false
  sym : ∀ x y, B x y = B y x
  addR : ∀ x y z, B x (add y z) = xor (B x y) (B x z)
  assoc : ∀ x y z, add (add x y) z = add x (add y z)
  comm : ∀ x y, add x y = add y x
  back : ∀ x u, add (add x u) u = x
  closed : ∀ u w, u ∈ S → w ∈ S → B u w = true → add w u ∈ S
  nodup : S.Nodup
def turn (s u : V) : V := if B u s then add u s else u
def total : List R → R | [] => z | a :: l => ad a (total l)
def part (x : V → R) (w u : V) : R := if B u w then mu (x u) (x (add w u)) else z
def made (x : V → R) (w : V) : R := total (S.map (part add B x w))
variable {add B S}
theorem total_perm {l m : List R} (h : l.Perm m) : total l = total m := by
  induction h with
  | nil => rfl
  | cons a _ ih => simp only [total, ih]
  | swap a b l => simp only [total]; rw [← ad_assoc, ad_comm b a, ad_assoc]
  | trans _ _ h1 h2 => exact h1.trans h2
theorem total_le (r : R) (f g : V → R) : ∀ l : List V, (∀ u, u ∈ l → le (f u) (mu r (g u))) → le (total (l.map f)) (mu r (total (l.map g)))
  | [], _ => by simp only [List.map_nil, total]; exact z_le _
  | a :: l, h => by
      simp only [List.map_cons, total, mu_ad]
      exact ad_le _ _ _ _ (h a (List.mem_cons_self _ _)) (total_le r f g l (fun u m => h u (List.mem_cons_of_mem _ m)))
theorem total_tie (r : R) (f g : V → R) : ∀ l : List V, (∀ u, u ∈ l → le (f u) (mu r (g u))) → total (l.map f) = mu r (total (l.map g)) → ∀ u, u ∈ l → f u = mu r (g u)
  | [], _, _, _, m => by cases m
  | a :: l, h, e, u, m => by
      have h1 := h a (List.mem_cons_self _ _); have h2 := total_le r f g l (fun u m => h u (List.mem_cons_of_mem _ m))
      simp only [List.map_cons, total, mu_ad] at e
      have t := ad_tie _ _ _ _ h1 h2 e
      rcases List.mem_cons.mp m with q | q
      · rw [q]; exact t.1
      · exact total_tie r f g l (fun u m => h u (List.mem_cons_of_mem _ m)) t.2 u q
theorem ad_z (a : R) (b : R) (h : ad a b = z) : a = z := by
  have hz : ad (z : R) z = z := by
    have := ad_tie (z : R) (ad z z) (z : R) z (z_le _) (refl _)
    -- z+z = z : use mu_ad with z
    have k : mu (z : R) (ad z z) = ad (mu z z) (mu z z) := mu_ad _ _ _
    rw [mu_comm z (ad z z), mu_z, mu_z] at k; exact k.symm
  have t := ad_tie z a z b (z_le _) (z_le _) (by rw [hz, h]); exact t.1.symm
theorem mu_nz (a b : R) (ha : a ≠ z) (hb : b ≠ z) : mu a b ≠ z := fun h => hb (mu_can a b z ha (by rw [h, mu_z]))
theorem total_pos (f : V → R) : ∀ l : List V, ∀ u, u ∈ l → f u ≠ z → total (l.map f) ≠ z
  | [], _, m, _ => by cases m
  | a :: l, u, m, h => by
      simp only [List.map_cons, total]; intro e
      rcases List.mem_cons.mp m with r | r
      · rw [r] at h; exact h (ad_z _ _ e)
      · rw [ad_comm] at e; exact total_pos f l u r h (ad_z _ _ e)
def Within (add : V → V → V) (B : V → V → Bool) (S : List V) (x : V → R) (s : V) (r : R) : Prop := ∀ w, w ∈ S → B w s = true → le (x w) (mu r (x (add w s)))
theorem addL (R' : Reach add B S) (x y z : V) : B (add x y) z = xor (B x z) (B y z) := by rw [R'.sym, R'.addR, R'.sym z x, R'.sym z y]
theorem cancel (R' : Reach add B S) {a b c : V} (h : add a c = add b c) : a = b := by rw [← R'.back a c, h, R'.back]
/-- (a) `turns` is not an extra premise: it follows from closure when the list has no repeats -/
theorem turn_back (R' : Reach add B S) (s u : V) : turn add B s (turn add B s u) = u := by
  unfold turn; cases b : B u s
  · simp [b]
  · have c : B (add u s) s = true := by rw [addL R', b, R'.silent]; rfl
    simp [c, R'.back]
theorem turn_mem (R' : Reach add B S) (s u : V) (hs : s ∈ S) (hu : u ∈ S) : turn add B s u ∈ S := by
  unfold turn; cases b : B u s
  · simpa using hu
  · simpa using R'.closed s u hs hu (by rw [R'.sym]; exact b)
theorem cnt [DecidableEq V] : ∀ l : List V, l.Nodup → ∀ a, List.count a l ≤ 1
  | [], _, _ => by simp
  | b :: l, h, a => by
      have h1 := (List.nodup_cons.mp h)
      by_cases e : b = a
      · subst e; rw [List.count_cons_self, List.count_eq_zero_of_not_mem h1.1]; exact Nat.le_refl _
      · rw [List.count_cons_of_ne (fun k => e k.symm)]; exact cnt l h1.2 a
theorem turns (R' : Reach add B S) (s : V) (hs : s ∈ S) : (S.map (turn add B s)).Perm S := by
  classical
  rw [List.perm_iff_count]; intro a
  have nd : (S.map (turn add B s)).Nodup := by
    unfold List.Nodup; rw [List.pairwise_map]
    exact R'.nodup.imp (fun {p q} h e => h (by have k := congrArg (turn add B s) e; rwa [turn_back R', turn_back R'] at k))
  have m : a ∈ S.map (turn add B s) ↔ a ∈ S := by
    rw [List.mem_map]; constructor
    · rintro ⟨u, hu, e⟩; rw [← e]; exact turn_mem R' s u hs hu
    · intro ha; exact ⟨turn add B s a, turn_mem R' s a hs ha, turn_back R' s a⟩
  by_cases h : a ∈ S
  · have p1 := List.count_pos_iff.mpr h; have p2 := List.count_pos_iff.mpr (m.mpr h)
    have q1 := cnt S R'.nodup a; have q2 := cnt _ nd a
    omega
  · rw [List.count_eq_zero_of_not_mem h, List.count_eq_zero_of_not_mem (fun k => h (m.mp k))]
theorem made_turned (R' : Reach add B S) (x : V → R) (s w : V) (hs : s ∈ S) : made add B S x (add w s) = total (S.map (fun u => part add B x (add w s) (turn add B s u))) := by
  have p := (turns R' s hs).map (part add B x (add w s))
  rw [List.map_map] at p; exact (total_perm p).symm
theorem swap2 (R' : Reach add B S) (a b c : V) : add (add a b) c = add (add a c) b := by rw [R'.assoc, R'.comm b c, ← R'.assoc]
theorem mu_left (a b c : R) : mu a (mu b c) = mu b (mu a c) := by rw [← mu_assoc, mu_comm a b, mu_assoc]
theorem partner (R' : Reach add B S) (x : V → R) (s w : V) (hw : w ∈ S) (hB : B w s = true) (r : R) (h : Within add B S x s r) (u : V) (hu : u ∈ S) :
    le (part add B x w u) (mu r (part add B x (add w s) (turn add B s u))) := by
  have hB' : B s w = true := by rw [R'.sym]; exact hB
  unfold part turn
  cases a : B u w
  · simp only [if_false, Bool.false_eq_true]; exact z_le _
  · cases b : B u s
    · have c : B u (add w s) = true := by rw [R'.addR, a, b]; rfl
      have d : B (add w u) s = true := by rw [addL R', hB, b]; rfl
      have e := h (add w u) (R'.closed u w hu hw a) d
      simp only [if_true, if_false, Bool.false_eq_true, c, swap2 R' w s u]
      rw [mu_left]; exact mu_le _ _ _ e
    · have c : B (add u s) (add w s) = true := by rw [R'.addR, addL R', addL R', a, b, hB', R'.silent]; rfl
      have e := h u hu b
      have g : add (add w s) (add u s) = add w u := by rw [← R'.assoc, swap2 R' w s u, R'.back]
      simp only [if_true, c, g]
      rw [← mu_assoc, mu_comm (x u), mu_comm (mu r (x (add u s)))]; exact mu_le _ _ _ e
/-- S1 -/
theorem never_grows (R' : Reach add B S) (x : V → R) (s : V) (hs : s ∈ S) (r : R) (h : Within add B S x s r) : Within add B S (made add B S x) s r := by
  intro w hw hB
  rw [made_turned R' x s w hs]
  exact total_le r _ _ S (fun u hu => partner R' x s w hw hB r h u hu)
theorem tie_back (R' : Reach add B S) (x : V → R) (pos : ∀ u, u ∈ S → x u ≠ z) (s w : V) (hs : s ∈ S) (hw : w ∈ S) (hB : B w s = true) (r : R)
    (h : Within add B S x s r) (e : made add B S x w = mu r (made add B S x (add w s))) (v : V) (hv : v ∈ S) (h1 : B v s = true) (h2 : B v w = true) :
    x v = mu r (x (add v s)) := by
  rw [made_turned R' x s w hs] at e
  have t := total_tie r _ _ S (fun u hu => partner R' x s w hw hB r h u hu) e v hv
  have hB' : B s w = true := by rw [R'.sym]; exact hB
  have c : B (add v s) (add w s) = true := by rw [R'.addR, addL R', addL R', h2, h1, hB', R'.silent]; rfl
  have g : add (add w s) (add v s) = add w v := by rw [← R'.assoc, swap2 R' w s v, R'.back]
  unfold part turn at t
  simp only [h1, h2, if_true, c, g] at t
  have k := pos (add w v) (R'.closed v w hv hw h2)
  rw [← mu_assoc, mu_comm (x v), mu_comm (mu r (x (add v s)))] at t
  exact mu_can _ _ _ k t
def Together (B : V → V → Bool) (S : List V) : Prop := ∀ P : V → Prop, (∃ a, a ∈ S ∧ P a) → (∀ a b, a ∈ S → b ∈ S → P a → B a b = true → P b) → ∀ a, a ∈ S → P a
/-- (b) the inequality of O: M(w) + 2 r x(s) x(w) <= r M(w+s) + 2 x(s) x(w+s), whenever r bounds every ratio across s -/
theorem O_ineq [DecidableEq V] (R' : Reach add B S) (x : V → R) (s w : V) (hs : s ∈ S) (hw : w ∈ S) (hB : B w s = true) (r : R) (h : Within add B S x s r) :
    ∃ a b : R, le a (mu r b) ∧ made add B S x w = ad (ad (mu (x s) (x (add w s))) (mu (x s) (x (add w s)))) a ∧
      made add B S x (add w s) = ad (ad (mu (x s) (x w)) (mu (x s) (x w))) b := by
  have hB' : B s w = true := by rw [R'.sym]; exact hB
  have mz : add w s ∈ S := R'.closed s w hs hw hB'
  have z1 : B (add w s) s = true := by rw [addL R', hB, R'.silent]; rfl
  have z2 : B (add w s) w = true := by rw [addL R', R'.silent, hB']; rfl
  have z3 : B s (add w s) = true := by rw [R'.sym]; exact z1
  have z4 : B w (add w s) = true := by rw [R'.sym]; exact z2
  have ne : add w s ≠ s := fun e => by rw [e, R'.silent] at z1; cases z1
  have p1 := List.perm_cons_erase hs
  have m2 : add w s ∈ S.erase s := (List.mem_erase_of_ne ne).mpr mz
  have p2 := List.perm_cons_erase m2
  have p : S.Perm (s :: add w s :: (S.erase s).erase (add w s)) := p1.trans (p2.cons s)
  refine ⟨total (((S.erase s).erase (add w s)).map (part add B x w)), total (((S.erase s).erase (add w s)).map (fun u => part add B x (add w s) (turn add B s u))), ?_, ?_, ?_⟩
  · exact total_le r _ _ _ (fun u hu => partner R' x s w hw hB r h u (List.mem_of_mem_erase (List.mem_of_mem_erase hu)))
  · unfold made; rw [total_perm (p.map _)]
    have q1 : part add B x w s = mu (x s) (x (add w s)) := by unfold part; rw [if_pos hB']
    have q2 : part add B x w (add w s) = mu (x s) (x (add w s)) := by
      unfold part; rw [if_pos z2, show add w (add w s) = s by rw [R'.comm w (add w s), R'.comm w s, R'.back], mu_comm]
    simp only [List.map_cons, total, q1, q2]; rw [← ad_assoc]
  · rw [made_turned R' x s w hs, total_perm (p.map _)]
    have t1 : turn add B s s = s := by unfold turn; rw [R'.silent]; rfl
    have t2 : turn add B s (add w s) = w := by unfold turn; rw [if_pos z1, R'.back]
    have q1 : part add B x (add w s) s = mu (x s) (x w) := by unfold part; rw [if_pos z3, R'.back]
    have q2 : part add B x (add w s) w = mu (x s) (x w) := by
      unfold part; rw [if_pos z4, show add (add w s) w = s by rw [R'.comm w s, R'.back], mu_comm]
    simp only [List.map_cons, total, t1, t2, q1, q2]; rw [← ad_assoc]
theorem no_two_cycle (a b r : R) (hr : le (one) r) (hr1 : r ≠ one) (ha : a ≠ z) (e1 : a = mu r b) (e2 : b = mu r a) : False := by
  have k : mu a one = mu a (mu r r) := by
    rw [mu_comm a one, one_mu, mu_comm a, mu_assoc, ← e2, ← e1]
  have t := mu_can a _ _ ha k
  have h1 : le r (mu r r) := by have := mu_le r one r hr; rwa [mu_comm r one, one_mu] at this
  rw [← t] at h1; exact hr1 (anti _ _ h1 hr)
/-- S4, strict part, for real amounts -/
theorem gap_strict (R' : Reach add B S) (x : V → R) (pos : ∀ u, u ∈ S → x u ≠ z) (s : V) (hs : s ∈ S) (r : R) (hr : le one r) (hr1 : r ≠ one) (h : Within add B S x s r)
    (w : V) (hw : w ∈ S) (hB : B w s = true) : le (made add B S x w) (mu r (made add B S x (add w s))) ∧ (x w = mu r (x (add w s)) → made add B S x w ≠ mu r (made add B S x (add w s))) := by
  refine ⟨never_grows R' x s hs r h w hw hB, fun wst e => ?_⟩
  have hB' : B s w = true := by rw [R'.sym]; exact hB
  have mz : add w s ∈ S := R'.closed s w hs hw hB'
  have z1 : B (add w s) s = true := by rw [addL R', hB, R'.silent]; rfl
  have z2 : B (add w s) w = true := by rw [addL R', R'.silent, hB']; rfl
  have b := tie_back R' x pos s w hs hw hB r h e _ mz z1 z2
  rw [R'.back] at b
  exact no_two_cycle _ _ r hr hr1 (pos w hw) wst b
theorem made_pos (R' : Reach add B S) (x : V → R) (pos : ∀ u, u ∈ S → x u ≠ z) (each : ∀ w, w ∈ S → ∃ u, u ∈ S ∧ B u w = true) : ∀ w, w ∈ S → made add B S x w ≠ z := by
  intro w hw; obtain ⟨u, hu, h⟩ := each w hw
  refine total_pos _ S u hu ?_
  unfold part; rw [if_pos h]; exact mu_nz _ _ (pos u hu) (pos _ (R'.closed u w hu hw h))
/-- S3 for real amounts. The company w, v, t (S2) does not mention amounts, so it is taken as a premise here; Settle.lean proves it. -/
theorem three_rounds_real (R' : Reach add B S) (x : V → R) (pos : ∀ u, u ∈ S → x u ≠ z) (each : ∀ w, w ∈ S → ∃ u, u ∈ S ∧ B u w = true)
    (s : V) (hs : s ∈ S) (r : R) (hr : le one r) (hr1 : r ≠ one) (h : Within add B S x s r) (w : V) (hw : w ∈ S) (hB : B w s = true)
    (v t : V) (hv : v ∈ S) (v1 : B v s = true) (v2 : B v w = true) (ht : t ∈ S) (t1 : B t s = true) (t2 : B t w = true) (t3 : B t v = true) :
    le (made add B S (made add B S (made add B S x)) w) (mu r (made add B S (made add B S (made add B S x)) (add w s))) ∧
    made add B S (made add B S (made add B S x)) w ≠ mu r (made add B S (made add B S (made add B S x)) (add w s)) := by
  have pos1 := made_pos R' x pos each; have pos2 := made_pos R' _ pos1 each
  have in1 := never_grows R' x s hs r h; have in2 := never_grows R' _ s hs r in1; have in3 := never_grows R' _ s hs r in2
  refine ⟨in3 w hw hB, fun e => ?_⟩
  have hB' : B s w = true := by rw [R'.sym]; exact hB
  have mz : add w s ∈ S := R'.closed s w hs hw hB'
  have z1 : B (add w s) s = true := by rw [addL R', hB, R'.silent]; rfl
  have z2 : B (add w s) w = true := by rw [addL R', R'.silent, hB']; rfl
  have z3 : B w (add w s) = true := by rw [R'.sym]; exact z2
  have a1 := tie_back R' _ pos2 s w hs hw hB r in2 e v hv v1 v2
  have a2 := tie_back R' _ pos1 s v hs hv v1 r in1 a1 t ht t1 t3
  have a3 := tie_back R' x pos s t hs ht t1 r h a2 w hw hB (by rw [R'.sym]; exact t2)
  have b1 := tie_back R' _ pos2 s w hs hw hB r in2 e _ mz z1 z2
  have b2 := tie_back R' _ pos1 s _ hs mz z1 r in1 b1 w hw hB z3
  have b3 := tie_back R' x pos s w hs hw hB r h b2 _ mz z1 z2
  rw [R'.back] at b3
  exact no_two_cycle _ _ r hr hr1 (pos w hw) a3 b3
instance : Amt Nat where
  z := 0
  one := 1
  ad := (· + ·)
  mu := (· * ·)
  le := (· ≤ ·)
  ad_comm := Nat.add_comm
  ad_assoc := Nat.add_assoc
  mu_comm := Nat.mul_comm
  mu_assoc := Nat.mul_assoc
  mu_ad := Nat.mul_add
  mu_z := Nat.mul_zero
  one_mu := Nat.one_mul
  z_le := Nat.zero_le
  refl := Nat.le_refl
  trans := fun _ _ _ => Nat.le_trans
  anti := fun _ _ => Nat.le_antisymm
  ad_le := fun _ _ _ _ => Nat.add_le_add
  ad_tie := fun a b c d h1 h2 e => by simp only at *; omega
  mu_le := fun c _ _ h => Nat.mul_le_mul_left c h
  mu_can := fun k a b h e => Nat.eq_of_mul_eq_mul_left (Nat.pos_of_ne_zero h) e
#print axioms turns
#print axioms never_grows
#print axioms three_rounds_real
#print axioms gap_strict
#print axioms O_ineq
end Gen
