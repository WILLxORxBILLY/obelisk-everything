import Mathlib
/-! # Firing on a net. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 27, 2026.
E = the edges. Each edge is a charge plane (F8). A profile gives each edge one of neither (0,0), or a charge (1,0), (0,1), (1,1).
B = the comparison (F8). q = the charge of step 23: the number of planes on which the profile is not neither, by twos.
`Made S w`: firing makes w from the start S. The rule is `.obl` word 14, `produce`: two profiles that are other leave their sum. -/
open Finset
namespace Fire
variable {E : Type*} [Fintype E] [DecidableEq E]
abbrev W := ZMod 2 × ZMod 2
def b1 (u v : W) : ZMod 2 := u.1 * v.2 + u.2 * v.1
def q1 (u : W) : ZMod 2 := u.1 + u.2 + u.1 * u.2
def B (u v : E → W) : ZMod 2 := ∑ e, b1 (u e) (v e)
def q (u : E → W) : ZMod 2 := ∑ e, q1 (u e)
inductive Made (S : Set (E → W)) : (E → W) → Prop
  | start {w} : w ∈ S → Made S w
  | fire {u v} : Made S u → Made S v → B u v = 1 → Made S (u + v)
theorem q1_add (u v : W) : q1 (u + v) = q1 u + q1 v + b1 u v := by
  simp only [q1, b1, Prod.fst_add, Prod.snd_add]; ring
omit [DecidableEq E] in
theorem q_add (u v : E → W) : q (u + v) = q u + q v + B u v := by
  simp only [q, B, Pi.add_apply, q1_add, sum_add_distrib]
theorem b1_add (u v w : W) : b1 (u + v) w = b1 u w + b1 v w := by
  simp only [b1, Prod.fst_add, Prod.snd_add]; ring
omit [DecidableEq E] in
theorem B_add (u v w : E → W) : B (u + v) w = B u w + B v w := by simp only [B, Pi.add_apply, b1_add, sum_add_distrib]
/-- **1. A silent set never fires.** What is made is only what was there. -/
theorem silent_set_never_fires (S : Set (E → W)) (h : ∀ u ∈ S, ∀ v ∈ S, B u v = 0) (w : E → W) (m : Made S w) : w ∈ S := by
  induction m with
  | start h => exact h
  | fire _ _ b iu iv => rw [h _ iu _ iv] at b; exact absurd b zero_ne_one
/-- **2. What is silent to the start is silent to everything made from it.** -/
theorem silent_to_the_start (S : Set (E → W)) (l : E → W) (h : ∀ u ∈ S, B u l = 0) (w : E → W) (m : Made S w) : B w l = 0 := by
  induction m with
  | start hw => exact h _ hw
  | fire _ _ _ iu iv => rw [B_add, iu, iv, add_zero]
/-- **3. Firing keeps charge** (step 61, for this frame) -/
theorem made_is_charged (S : Set (E → W)) (h : ∀ u ∈ S, q u = 1) (w : E → W) (m : Made S w) : q w = 1 := by
  induction m with
  | start hw => exact h _ hw
  | fire _ _ b iu iv => rw [q_add, iu, iv, b]; rfl

/-! ## 4. On a connected net, firing makes every charged profile -/
def one (p : E) (z : W) : E → W := fun e => if e = p then z else 0
def supp (w : E → W) : Finset E := univ.filter fun e => w e ≠ 0
theorem other_two (a z : W) (ha : a ≠ 0) (hz : z ≠ 0) (h : a ≠ z) : b1 a (a + z) = 1 ∧ a + z ≠ 0 ∧ a + (a + z) = z := by
  have k1 : ∀ a z : W, a = 0 ∨ z = 0 ∨ a = z ∨ b1 a (a + z) = 1 := by decide +kernel
  have k2 : ∀ a z : W, a = z ∨ a + z ≠ 0 := by decide +kernel
  have k3 : ∀ a z : W, a + (a + z) = z := by decide +kernel
  exact ⟨((k1 a z).resolve_left ha |>.resolve_left hz).resolve_left h, (k2 a z).resolve_left h, k3 a z⟩
theorem B_one (w : E → W) (p : E) (z : W) : B w (one p z) = b1 (w p) z := by
  have h0 : ∀ a : W, b1 a 0 = 0 := fun a => by simp [b1]
  rw [B, sum_eq_single p]
  · simp [one]
  · intro e _ h; simp [one, h, h0]
  · simp
variable (S : Set (E → W)) (ones : ∀ p z, z ≠ 0 → one p z ∈ S)
include ones
/-- on an edge where the profile has a charge, firing with the edge's own items gives any other charge -/
theorem change_one (w : E → W) (m : Made S w) (p : E) (z : W) (hw : w p ≠ 0) (hz : z ≠ 0) : Made S (Function.update w p z) := by
  by_cases h : w p = z
  · rw [← h, Function.update_eq_self]; exact m
  · obtain ⟨h1, h2, h3⟩ := other_two _ _ hw hz h
    have := Made.fire m (Made.start (ones p _ h2)) (by rw [B_one]; exact h1)
    convert this using 1
    funext e
    by_cases he : e = p
    · subst he; simp [one, h3]
    · simp [one, he]
theorem same_support (w w' : E → W) (m : Made S w) (h : supp w = supp w') : Made S w' := by
  have hs : ∀ e, w e ≠ 0 ↔ w' e ≠ 0 := fun e => by have := Finset.ext_iff.1 h e; simpa [supp] using this
  have key : ∀ s : Finset E, Made S (fun e => if e ∈ s then w' e else w e) := by
    intro s
    induction s using Finset.induction_on with
    | empty => simpa using m
    | @insert p s hp ih =>
      by_cases h0 : w' p = 0
      · have hw : w p = 0 := by by_contra k; exact (hs p).1 k h0
        convert ih using 1
        funext e
        by_cases he : e = p
        · subst he; simp [hp, h0, hw]
        · simp [he]
      · have := change_one S ones _ ih p (w' p) (by simpa [hp] using (hs p).2 h0) h0
        convert this using 1
        funext e
        by_cases he : e = p
        · subst he; simp
        · simp [he]
  simpa using key univ
/-- F U: firing makes every profile that has a charge exactly on the edges of U -/
def F (S : Set (E → W)) (U : Finset E) : Prop := ∀ w, supp w = U → Made S w
theorem F_of (U : Finset E) (w : E → W) (m : Made S w) (h : supp w = U) : F S U := fun w' h' => same_support S ones w w' m (h.trans h'.symm)
theorem F_single (p : E) : F S {p} := by
  refine F_of S ones _ (one p (1, 0)) (Made.start (ones p _ (by decide))) ?_
  ext e; by_cases h : e = p <;> simp [supp, one, h]
/-- fuse two of them that share the edges of T ∩ U and are other on an odd number D of these -/
theorem combine (A T D U : Finset E) (fa : F S A) (ft : F S T) (hd : ∀ e ∈ D, e ∈ A ∧ e ∈ T) (od : (D.card : ZMod 2) = 1)
    (hu : ∀ e, e ∈ U ↔ ((e ∈ A ∧ e ∉ T) ∨ (e ∈ T ∧ e ∉ A) ∨ e ∈ D)) : F S U := by
  let x : E → W := fun e => if e ∈ A then (0, 1) else 0
  let y : E → W := fun e => if e ∈ D then (1, 0) else if e ∈ T then (0, 1) else 0
  have mx : Made S x := fa x (by ext e; by_cases h : e ∈ A <;> simp [supp, x, h])
  have my : Made S y := ft y (by
    ext e
    by_cases h : e ∈ D
    · simp [supp, y, h, (hd e h).2]
    · by_cases h' : e ∈ T <;> simp [supp, y, h, h'])
  have b : B x y = 1 := by
    have c : (D.card : ZMod 2) = ∑ e, if e ∈ D then (1 : ZMod 2) else 0 := by simp
    rw [← od, c, B]
    refine sum_congr rfl fun e _ => ?_
    by_cases h : e ∈ D
    · simp [x, y, h, (hd e h).1, b1]
    · by_cases h' : e ∈ T <;> by_cases h'' : e ∈ A <;> simp [x, y, h, h', h'', b1]
  refine F_of S ones _ _ (Made.fire mx my b) ?_
  ext e
  rw [hu]
  by_cases h : e ∈ D
  · simp [supp, x, y, h, (hd e h).1, (hd e h).2]
  · by_cases h' : e ∈ T <;> by_cases h'' : e ∈ A <;> simp [supp, x, y, h, h', h''] <;> decide
theorem share_two (a b c d : E) (h1 : a ≠ b) (h2 : a ≠ c) (h3 : a ≠ d) (h4 : b ≠ c) (h5 : b ≠ d) (h6 : c ≠ d)
    (f1 : F S {a, b, c}) (f2 : F S {b, c, d}) : F S {a, d, b} := by
  refine combine S ones _ _ {b} _ f1 f2 (by simp) (by simp) fun e => ?_
  simp only [mem_insert, mem_singleton]
  rcases eq_or_ne e a with rfl | n1 <;> rcases eq_or_ne e b with rfl | n2 <;> rcases eq_or_ne e c with rfl | n3 <;>
    rcases eq_or_ne e d with rfl | n4 <;> simp_all
/-- Full A: firing makes every profile with an odd number of charged edges, all inside A -/
def Full (S : Set (E → W)) (A : Finset E) : Prop := ∀ U ⊆ A, (U.card : ZMod 2) = 1 → F S U
omit ones in
theorem triple_odd (a b c : E) (h1 : a ≠ b) (h2 : a ≠ c) (h3 : b ≠ c) : ((({a, b, c} : Finset E).card : ℕ) : ZMod 2) = 1 := by
  rw [card_eq_three.2 ⟨a, b, c, h1, h2, h3, rfl⟩]; rfl
theorem grow_one (A : Finset E) (full : Full S A) (r : E) (hr : r ∉ A) (h : ∀ z ∈ A, ∀ y ∈ A, z ≠ y → F S {z, y, r}) :
    Full S (insert r A) := by
  intro U hU odd
  by_cases ru : r ∈ U
  · have sub : U.erase r ⊆ A := fun e he => by
      have := hU (mem_of_mem_erase he); rcases mem_insert.1 this with h | h
      · exact absurd h (ne_of_mem_erase he)
      · exact h
    have ce : (U.erase r).card + 1 = U.card := card_erase_add_one ru
    rcases (U.erase r).eq_empty_or_nonempty with e0 | ⟨z, hz⟩
    · have : U = {r} := by rw [← insert_erase ru, e0]; rfl
      rw [this]; exact F_single S ones r
    · have even : ((U.erase r).card : ZMod 2) = 0 := by
        have k : ((U.erase r).card : ZMod 2) + 1 = 1 := by
          have k0 : ((U.card : ℕ) : ZMod 2) = ((U.erase r).card : ZMod 2) + 1 := by rw [← ce]; push_cast; rfl
          rw [← k0]; exact odd
        simpa using k
      have cz := card_erase_add_one hz
      have : ((U.erase r).erase z).Nonempty := by
        rw [nonempty_iff_ne_empty]; intro h0
        rw [h0] at cz; rw [← cz] at even; exact absurd even (by simp)
      obtain ⟨y, hy⟩ := this
      have yz : y ≠ z := ne_of_mem_erase hy
      have hy' := mem_of_mem_erase hy
      have cy := card_erase_add_one hy'
      have fw : F S ((U.erase r).erase y) := full _ ((erase_subset _ _).trans sub) (by
        have k : (((U.erase r).erase y).card : ZMod 2) + 1 = 0 := by
          have k0 : (((U.erase r).card : ℕ) : ZMod 2) = (((U.erase r).erase y).card : ZMod 2) + 1 := by rw [← cy]; push_cast; rfl
          rw [← k0]; exact even
        have k2 : ∀ a : ZMod 2, a + 1 = 0 → a = 1 := by decide
        exact k2 _ k)
      have zr : z ≠ r := ne_of_mem_erase hz
      have yr : y ≠ r := ne_of_mem_erase hy'
      have zu := mem_of_mem_erase hz
      have yu := mem_of_mem_erase hy'
      refine combine S ones _ _ {z} _ (h z (sub hz) y (sub hy') yz.symm) fw (by simp [yz.symm, zr, zu]) (by simp) fun e => ?_
      simp only [mem_insert, mem_singleton, mem_erase]
      rcases eq_or_ne e z with rfl | n1
      · simp [zu]
      · rcases eq_or_ne e y with rfl | n2
        · simp [yu]
        · rcases eq_or_ne e r with rfl | n3
          · simp [ru]
          · simp [n1, n2, n3]
  · exact full U (fun e he => (mem_insert.1 (hU he)).resolve_left fun h => ru (h ▸ he)) odd
theorem two_in (A : Finset E) (full : Full S A) (p t s : E) (hp : p ∈ A) (ht : t ∈ A) (pt : p ≠ t) (hs : s ∉ A) (f : F S {p, t, s}) :
    ∀ z ∈ A, ∀ y ∈ A, z ≠ y → F S {z, y, s} := by
  have ns : ∀ z ∈ A, s ≠ z := fun z hz h => hs (h ▸ hz)
  have tri : ∀ a b c, a ∈ A → b ∈ A → c ∈ A → a ≠ b → a ≠ c → b ≠ c → F S {a, b, c} := fun a b c ha hb hc h1 h2 h3 =>
    full _ (by intro e he; simp only [mem_insert, mem_singleton] at he; rcases he with rfl | rfl | rfl <;> assumption) (triple_odd a b c h1 h2 h3)
  have perm : ∀ a b c d e' g : E, ({a, b, c} : Finset E) = {d, e', g} → F S {a, b, c} → F S {d, e', g} := fun _ _ _ _ _ _ h k => h ▸ k
  have one' : ∀ y ∈ A, y ≠ p → F S {s, y, p} := by
    intro y hy yp
    rcases eq_or_ne y t with rfl | yt
    · exact perm _ _ _ _ _ _ (by ext e; simp only [mem_insert, mem_singleton]; tauto) f
    · exact share_two S ones s p t y (ns p hp) (ns t ht) (ns y hy) pt yp.symm yt.symm
        (perm _ _ _ _ _ _ (by ext e; simp only [mem_insert, mem_singleton]; tauto) f) (tri p t y hp ht hy pt yp.symm yt.symm)
  intro z hz y hy zy
  rcases eq_or_ne z p with rfl | zp
  · exact perm _ _ _ _ _ _ (by ext e; simp only [mem_insert, mem_singleton]; tauto) (one' y hy zy.symm)
  · rcases eq_or_ne y p with rfl | yp
    · exact perm _ _ _ _ _ _ (by ext e; simp only [mem_insert, mem_singleton]; tauto) (one' z hz zp)
    · have := share_two S ones s y p z (ns y hy) (ns p hp) (ns z hz) yp zy.symm zp.symm (one' y hy yp) (tri y p z hy hp hz yp zy.symm zp.symm)
      exact perm _ _ _ _ _ _ (by ext e; simp only [mem_insert, mem_singleton]; tauto) this
/-- **a place with three edges, one of them already in, brings in the other two** -/
theorem absorb (A : Finset E) (full : Full S A) (c3 : 3 ≤ A.card) (p r s : E) (pr : p ≠ r) (ps : p ≠ s) (rs : r ≠ s) (hp : p ∈ A)
    (f : F S {p, r, s}) : Full S (insert s (insert r A)) := by
  have perm : ∀ a b c d e' g : E, ({a, b, c} : Finset E) = {d, e', g} → F S {a, b, c} → F S {d, e', g} := fun _ _ _ _ _ _ h k => h ▸ k
  by_cases hr : r ∈ A
  · rw [insert_eq_of_mem hr]
    by_cases hs : s ∈ A
    · rw [insert_eq_of_mem hs]; exact full
    · exact grow_one S ones A full s hs (two_in S ones A full p r s hp hr pr hs f)
  · by_cases hs : s ∈ A
    · have : insert s (insert r A) = insert r A := insert_eq_of_mem (mem_insert_of_mem hs)
      rw [this]
      exact grow_one S ones A full r hr (two_in S ones A full p s r hp hs ps hr
        (perm _ _ _ _ _ _ (by ext e; simp only [mem_insert, mem_singleton]; tauto) f))
    · have ne : ∀ z ∈ A, z ≠ r ∧ z ≠ s := fun z hz => ⟨fun h => hr (h ▸ hz), fun h => hs (h ▸ hz)⟩
      have V : ∀ z ∈ A, F S {z, r, s} := by
        intro z hz
        rcases eq_or_ne z p with rfl | zp
        · exact f
        · have : ((A.erase p).erase z).Nonempty := by
            rw [← card_pos, card_erase_of_mem (mem_erase.2 ⟨zp, hz⟩), card_erase_of_mem hp]; omega
          obtain ⟨y, hy⟩ := this
          have yz : y ≠ z := ne_of_mem_erase hy
          have yp : y ≠ p := ne_of_mem_erase (mem_of_mem_erase hy)
          have ya : y ∈ A := mem_of_mem_erase (mem_of_mem_erase hy)
          have f3 : F S {p, z, y} := full _ (by intro e he; simp only [mem_insert, mem_singleton] at he; rcases he with rfl | rfl | rfl <;> assumption)
            (triple_odd p z y zp.symm yp.symm yz.symm)
          have f5 : F S {p, z, y, r, s} := combine S ones _ _ {p} _ f3 f (by simp) (by simp) fun e => by
            simp only [mem_insert, mem_singleton]
            rcases eq_or_ne e p with rfl | n1
            · simp
            · rcases eq_or_ne e r with rfl | n2
              · simp [n1, (ne z hz).1.symm, (ne y ya).1.symm]
              · rcases eq_or_ne e s with rfl | n3
                · simp [n1, (ne z hz).2.symm, (ne y ya).2.symm]
                · simp [n1, n2, n3]
          refine combine S ones _ _ {z} _ f5 f3 (by simp) (by simp) fun e => ?_
          simp only [mem_insert, mem_singleton]
          rcases eq_or_ne e z with rfl | n1
          · simp
          · rcases eq_or_ne e p with rfl | n2
            · simp [n1, pr, ps]
            · rcases eq_or_ne e y with rfl | n3
              · simp [n1, (ne e ya).1, (ne e ya).2]
              · simp [n1, n2, n3]
      have G : ∀ z ∈ A, ∀ y ∈ A, z ≠ y → F S {z, y, r} := by
        intro z hz y hy zy
        refine combine S ones _ _ {r} _ (V z hz) (V y hy) (by simp) (by simp) fun e => ?_
        simp only [mem_insert, mem_singleton]
        rcases eq_or_ne e r with rfl | n1
        · simp
        · rcases eq_or_ne e s with rfl | n2
          · simp [n1, (ne z hz).2.symm, (ne y hy).2.symm]
          · rcases eq_or_ne e z with rfl | n3
            · simp [n1, n2, zy]
            · simp [n1, n2, n3]
      have full' := grow_one S ones A full r hr G
      have hs' : s ∉ insert r A := by simp [hs, rs.symm]
      exact grow_one S ones _ full' s hs' (two_in S ones _ full' p r s (mem_insert_of_mem hp) (mem_insert_self _ _) pr hs' f)
omit ones in
/-- a net grown place by place, each new place meeting what is there: a connected net -/
inductive Grown (T : Set (Finset E)) : Finset E → Prop
  | first {t} : t ∈ T → Grown T t
  | next {A t} : Grown T A → t ∈ T → (t ∩ A).Nonempty → Grown T (A ∪ t)
theorem grown_is_full (T : Set (Finset E)) (three : ∀ t ∈ T, t.card = 3) (places : ∀ t ∈ T, F S t) (A : Finset E) (g : Grown T A) :
    Full S A ∧ 3 ≤ A.card := by
  induction g with
  | @first t ht =>
    refine ⟨fun U hU odd => ?_, (three t ht).ge⟩
    have hc := card_le_card hU
    rw [three t ht] at hc
    have : U.card = 1 ∨ U.card = 3 := by
      interval_cases h : U.card
      · simp at odd
      · exact Or.inl rfl
      · exact absurd odd (by decide)
      · exact Or.inr rfl
    rcases this with h | h
    · obtain ⟨p, rfl⟩ := card_eq_one.1 h
      exact F_single S ones p
    · rw [eq_of_subset_of_card_le hU (by rw [h, three t ht])]; exact places t ht
  | @next A t _ ht ne ih =>
    obtain ⟨full, c3⟩ := ih
    refine ⟨?_, c3.trans (card_le_card subset_union_left)⟩
    obtain ⟨x, y, z, xy, xz, yz, rfl⟩ := card_eq_three.1 (three t ht)
    have f := places _ ht
    obtain ⟨p, hp⟩ := ne
    obtain ⟨h1, h2⟩ := mem_inter.1 hp
    have perm : ∀ a b c d e' g : E, ({a, b, c} : Finset E) = {d, e', g} → F S {a, b, c} → F S {d, e', g} := fun _ _ _ _ _ _ h k => h ▸ k
    simp only [mem_insert, mem_singleton] at h1
    rcases h1 with rfl | rfl | rfl
    · have := absorb S ones A full c3 p y z xy xz yz h2 f
      convert this using 1; ext e; simp only [mem_union, mem_insert, mem_singleton]
      constructor
      · rintro (h | rfl | rfl | rfl) <;> tauto
      · tauto
    · have := absorb S ones A full c3 p x z xy.symm yz xz h2 (perm _ _ _ _ _ _ (by ext e; simp only [mem_insert, mem_singleton]; tauto) f)
      convert this using 1; ext e; simp only [mem_union, mem_insert, mem_singleton]
      constructor
      · rintro (h | rfl | rfl | rfl) <;> tauto
      · tauto
    · have := absorb S ones A full c3 p x y xz.symm yz.symm xy h2 (perm _ _ _ _ _ _ (by ext e; simp only [mem_insert, mem_singleton]; tauto) f)
      convert this using 1; ext e; simp only [mem_union, mem_insert, mem_singleton]
      constructor
      · rintro (h | rfl | rfl | rfl) <;> tauto
      · tauto
omit ones [DecidableEq E] in
theorem q_is_support (w : E → W) [DecidableEq E] : q w = ((supp w).card : ZMod 2) := by
  have k : ∀ a : W, q1 a = if a ≠ 0 then 1 else 0 := by decide +kernel
  simp only [q, k, supp, card_filter]; push_cast; rfl
/-- **4. On a connected net with three edges at each place, firing makes every charged profile, and nothing else.** -/
theorem makes_exactly_the_charged (T : Set (Finset E)) (three : ∀ t ∈ T, t.card = 3) (places : ∀ t ∈ T, F S t) (g : Grown T univ)
    (charged : ∀ u ∈ S, q u = 1) (w : E → W) : Made S w ↔ q w = 1 :=
  ⟨made_is_charged S charged w, fun h => (grown_is_full S ones T three places univ g).1 (supp w) (subset_univ _) (by rw [← q_is_support]; exact h) w rfl⟩
end Fire
#print axioms Fire.silent_set_never_fires
#print axioms Fire.silent_to_the_start
#print axioms Fire.made_is_charged
#print axioms Fire.combine
#print axioms Fire.absorb
#print axioms Fire.makes_exactly_the_charged
