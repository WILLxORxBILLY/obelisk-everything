import R1
open Finset Filter Topology
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
namespace Rounds
variable {M : Type*} [AddCommGroup M] [Fintype M] [DecidableEq M]
variable {F : Frame M} {K : Finset M} {x : M → ℝ} {κ : ℝ}
/-- K hangs together -/
def Joined (F : Frame M) (K : Finset M) : Prop := ∀ a ∈ K, ∀ b ∈ K, Relation.ReflTransGen (fun a b => a ∈ K ∧ b ∈ K ∧ F.B a b = 1) a b
/-- somewhere silence does not carry over: a is silent to b and b to c, but a is other to c. (Else K is one pair with copies: step 148.) -/
def Breaks (F : Frame M) (K : Finset M) : Prop := ∃ a ∈ K, ∃ b ∈ K, ∃ c ∈ K, F.B a b = 0 ∧ F.B b c = 0 ∧ F.B a c = 1
/-- the same, among the others of h -/
def BreaksAt (F : Frame M) (K : Finset M) (h : M) : Prop := ∃ a ∈ K, ∃ b ∈ K, ∃ c ∈ K, F.B a h = 1 ∧ F.B b h = 1 ∧ F.B c h = 1 ∧ F.B a b = 0 ∧ F.B b c = 0 ∧ F.B a c = 1
theorem breaks_somewhere (sh : Shut F K) (jo : Joined F K) (br : Breaks F K) : ∃ h ∈ K, BreaksAt F K h := by
  obtain ⟨a, aK, b, bK, c, cK, ab, bc, ac⟩ := br
  by_contra none
  have none : ∀ h ∈ K, ¬ BreaksAt F K h := fun h hK b => none ⟨h, hK, b⟩
  have : ∀ m, Relation.ReflTransGen (fun a b => a ∈ K ∧ b ∈ K ∧ F.B a b = 1) a m → F.B m a = 1 ∨ F.B m c = 1 := by
    intro m p; induction p with
    | refl => exact Or.inr ac
    | @tail u w _ e ih =>
      obtain ⟨uK, wK, uw⟩ := e
      by_contra n; rw [not_or] at n
      have wa := (bit _).resolve_right n.1; have wc := (bit _).resolve_right n.2
      have aw : F.B a w = 0 := by rw [F.symm]; exact wa
      rcases bit (F.B u a) with ua | ua
      · have uc := ih.resolve_left fun h => no1 ua h
        exact none (u + c) (sh u uK c cK uc) ⟨a, aK, w, wK, c, cK, by rw [F.add, F.symm a u, ua, ac, zero_add], by rw [F.add, F.symm w u, uw, wc, add_zero],
          by rw [F.add, F.self, F.symm c u, uc, add_zero], aw, wc, ac⟩
      · rcases bit (F.B u c) with uc | uc
        · exact none (u + a) (sh u uK a aK ua) ⟨a, aK, w, wK, c, cK, by rw [F.add, F.self, F.symm a u, ua, add_zero], by rw [F.add, F.symm w u, uw, wa, add_zero],
            by rw [F.add, F.symm c u, uc, F.symm c a, ac, zero_add], aw, wc, ac⟩
        · exact none u uK ⟨a, aK, w, wK, c, cK, by rw [F.symm]; exact ua, by rw [F.symm]; exact uw, by rw [F.symm]; exact uc, aw, wc, ac⟩
  rcases this b (jo a aK b bK) with h | h
  · rw [F.symm, ab] at h; exact no1 rfl h
  · rw [bc] at h; exact no1 rfl h
theorem breaks_everywhere (sh : Shut F K) (jo : Joined F K) (br : Breaks F K) : ∀ h ∈ K, BreaksAt F K h := by
  obtain ⟨h0, h0K, b0⟩ := breaks_somewhere sh jo br
  intro h hK
  have p := jo h0 h0K h hK
  induction p with
  | refl => exact b0
  | @tail u w _ e ih =>
    obtain ⟨uK, wK, uw⟩ := e
    obtain ⟨a, aK, b, bK, c, cK, au, bu, cu, ab, bc, ac⟩ := ih uK
    have k := sh u uK w wK uw
    have t : ∀ m, F.B (turn F (u + w) m) w = F.B m u := fun m => by have := turn_B F (u + w) m u; rwa [move F uw] at this
    exact ⟨_, turn_in sh k aK, _, turn_in sh k bK, _, turn_in sh k cK, (t a).trans au, (t b).trans bu, (t c).trans cu, (turn_B F _ _ _).trans ab, (turn_B F _ _ _).trans bc, (turn_B F _ _ _).trans ac⟩
/-- Then the others of each kind hang together by silence, in five steps. -/
theorem five_steps (sh : Shut F K) (jo : Joined F K) (br : Breaks F K) : ∀ h ∈ K, ∀ l ∈ K, F.B l h = 1 → ∀ r ∈ K, F.B r h = 1 → Steps F K h l 5 r := by
  intro h hK l lK lh r rK rh
  obtain ⟨a, aK, b, bK, c, cK, ah, bh, ch, ab, bc, ac⟩ := breaks_everywhere sh jo br h hK
  have ha : F.B h a = 1 := by rw [F.symm]; exact ah
  have pK := sh h hK a aK ha
  have ph : F.B (h + a) h = 1 := by rw [B_add' F, F.self, zero_add]; exact ah
  have ba : F.B b a = 0 := by rw [F.symm]; exact ab
  have cb : F.B c b = 0 := by rw [F.symm]; exact bc
  -- what is other to h is silent to a or to h + a
  have two : ∀ m, F.B m h = 1 → F.B m a = 0 ∨ F.B m (h + a) = 0 := fun m mh => by
    rcases bit (F.B m a) with z | z
    · exact Or.inl z
    · exact Or.inr (by rw [F.add, mh, z, o11])
  have cp : F.B c (h + a) = 0 := (two c ch).resolve_left fun z => no1 z (by rw [F.symm]; exact ac)
  have pc : F.B (h + a) c = 0 := by rw [F.symm]; exact cp
  have sy : ∀ {u v}, F.B u v = 0 → F.B v u = 0 := fun h => by rw [F.symm]; exact h
  rcases two l lh with z | z <;> rcases two r rh with w | w
  · exact ⟨a, ⟨a, ⟨a, ⟨a, ⟨l, rfl, aK, ah, sy z⟩, aK, ah, F.self a⟩, aK, ah, F.self a⟩, aK, ah, F.self a⟩, rK, rh, w⟩
  · exact ⟨h + a, ⟨c, ⟨b, ⟨a, ⟨l, rfl, aK, ah, sy z⟩, bK, bh, ba⟩, cK, ch, cb⟩, pK, ph, pc⟩, rK, rh, w⟩
  · exact ⟨a, ⟨b, ⟨c, ⟨h + a, ⟨l, rfl, pK, ph, sy z⟩, cK, ch, cp⟩, bK, bh, bc⟩, aK, ah, ab⟩, rK, rh, w⟩
  · exact ⟨h + a, ⟨h + a, ⟨h + a, ⟨h + a, ⟨l, rfl, pK, ph, sy z⟩, pK, ph, F.self _⟩, pK, ph, F.self _⟩, pK, ph, F.self _⟩, rK, rh, w⟩
theorem linked (jo : Joined F K) (br : Breaks F K) : ∀ m ∈ K, ∃ n ∈ K, F.B m n = 1 := by
  obtain ⟨a, aK, b, bK, c, cK, ab, bc, ac⟩ := br
  intro m mK
  rcases Relation.ReflTransGen.cases_head (jo m mK a aK) with h | ⟨n, h, _⟩
  · rw [h]; exact ⟨c, cK, ac⟩
  · exact ⟨n, h.2.1, h.2.2⟩
/-- **No standstill**, for every frame that is not one pair with copies: after 12 rounds the worst pair is strictly better. -/
theorem twelve_rounds (sh : Shut F K) (jo : Joined F K) (br : Breaks F K) (o : On F K x) (k1 : 1 < κ) (w : Within F K κ x) : ∀ h ∈ K, ∀ l ∈ K, F.B h l = 1 → (Q F)^[12] x h < κ * (Q F)^[12] x l :=
  fun h hK l lK hl => lt_of_le_of_ne (run_within sh (linked jo br) o (by linarith) w 12 h hK l lK hl) fun e => no_standstill (J := 5) sh (linked jo br) (five_steps sh jo br) o k1 w h l ⟨hK, lK, hl, e⟩
end Rounds
