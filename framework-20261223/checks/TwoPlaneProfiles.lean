/-! # Profiles on exactly two charge planes (step 68). Lean 4.15.0 core, no Mathlib.
Meanings of a plane are pairs of bits, neither = 00 (F5). A profile on two planes is "meaning x at plane i, meaning y at plane j". Planes are
silent to each other, so the comparison of two such profiles is the sum of the comparisons at the planes they share (F8). -/
set_option autoImplicit false
set_option linter.unusedVariables false
namespace TwoPlaneProfiles
abbrev M := Bool × Bool
def B1 (x y : M) : Bool := xor (x.1 && y.2) (x.2 && y.1)
def zero : M := (false, false)

/-- On one plane, silent means same (F5: is, isn't and both are all other to each other). -/
theorem silent_is_same : ∀ x y : M, x ≠ zero → y ≠ zero → B1 x y = false → x = y := by
  rintro ⟨a, b⟩ ⟨c, d⟩; revert a b c d; unfold B1 zero; decide

def add1 (x y : M) : M := (xor x.1 y.1, xor x.2 y.2)

section Mem
variable {I : Type} (Mem : I → M → I → M → Prop)
/-- A silent set of two-plane profiles: each names two meanings that are not neither, it can be written from either end, and any two are silent to
each other. Two of them that meet at one plane compare there only; two between the same two planes compare at both. -/
structure Silent : Prop where
  real : ∀ i x j y, Mem i x j y → x ≠ zero ∧ y ≠ zero ∧ i ≠ j
  symm : ∀ i x j y, Mem i x j y → Mem j y i x
  meet : ∀ i x j y x' k z, Mem i x j y → Mem i x' k z → j ≠ k → B1 x x' = false
  both : ∀ i x j y x' y', Mem i x j y → Mem i x' j y' → B1 x x' = B1 y y'
variable {Mem}

/-- **1. One meaning where two meet.** If plane h is joined to two different planes a and b, then every member at h uses the same meaning m.
Any number of planes. -/
theorem one_meaning_where_two_meet [DecidableEq I] (T : Silent Mem) (h a b : I) (m x m' y : M) (ab : a ≠ b)
    (ha : Mem h m a x) (hb : Mem h m' b y) : ∀ c m'' z, Mem h m'' c z → m'' = m := by
  have r1 := (T.real _ _ _ _ ha).1
  have r2 := (T.real _ _ _ _ hb).1
  have e : m = m' := silent_is_same m m' r1 r2 (T.meet h m a x m' b y ha hb ab)
  intro c m'' z hc
  have r3 := (T.real _ _ _ _ hc).1
  by_cases hca : c = a
  · have cb : c ≠ b := by rw [hca]; exact ab
    rw [e]; exact silent_is_same m'' m' r3 r2 (T.meet h m'' c z m' b y hc hb cb)
  · exact silent_is_same m'' m r3 r1 (T.meet h m'' c z m a x hc ha hca)

/-- **2.** With h joined to a and b, every member at a uses one meaning too. -/
theorem one_meaning_at_every_plane_joined [DecidableEq I] (T : Silent Mem) (h a b : I) (m x m' y : M) (ab : a ≠ b)
    (ha : Mem h m a x) (hb : Mem h m' b y) : ∀ c x' z, Mem a x' c z → x' = x := by
  intro c x' z hc
  have rx := (T.real _ _ _ _ ha).2.1
  have rx' := (T.real _ _ _ _ hc).1
  by_cases hch : c = h
  · subst hch
    have e := one_meaning_where_two_meet T c a b m x m' y ab ha hb a z x' (T.symm _ _ _ _ hc)
    have k := T.both a x' c z x m hc (T.symm _ _ _ _ ha)
    rw [e] at k
    have z0 : B1 m m = false := by obtain ⟨p, q⟩ := m; cases p <;> cases q <;> rfl
    rw [z0] at k
    exact silent_is_same x' x rx' rx k
  · exact silent_is_same x' x rx' rx (T.meet a x' c z x h m hc (T.symm _ _ _ _ ha) hch)

/-- **3.** If a is joined to h by two different meanings, a is joined to no other plane. -/
theorem two_meanings_join_one_plane_only [DecidableEq I] (T : Silent Mem) (a h : I) (x x' m m' : M) (hx : x ≠ x')
    (h1 : Mem a x h m) (h2 : Mem a x' h m') : ∀ c w z, Mem a w c z → c = h := by
  intro c w z hc
  by_cases hch : c = h
  · exact hch
  · have r := (T.real _ _ _ _ hc).1
    have e1 := silent_is_same w x r (T.real _ _ _ _ h1).1 (T.meet a w c z x h m hc h1 hch)
    have e2 := silent_is_same w x' r (T.real _ _ _ _ h2).1 (T.meet a w c z x' h m' hc h2 hch)
    exact absurd (e1.symm.trans e2) hx

/-! ### Full silent sets, any number of planes. -/
open Classical in
/-- The comparison of two such profiles: the sum of the comparisons at the planes they share (F8). -/
noncomputable def cmp (i : I) (x : M) (j : I) (y : M) (a : I) (u : M) (b : I) (v : M) : Bool :=
  xor (xor (if a = i then B1 x u else false) (if a = j then B1 y u else false)) (xor (if b = i then B1 x v else false) (if b = j then B1 y v else false))
/-- None can be added: a two-plane profile that is silent to every member is a member. -/
def Full (Mem : I → M → I → M → Prop) : Prop := ∀ i x j y, x ≠ zero → y ≠ zero → i ≠ j →
  (∀ a u b v, Mem a u b v → cmp i x j y a u b v = false) → Mem i x j y

theorem B1_self (x : M) : B1 x x = false := by obtain ⟨p, q⟩ := x; cases p <;> cases q <;> rfl
theorem members_are_silent (T : Silent Mem) {i x j y a u b v} (h : Mem i x j y) (k : Mem a u b v) : cmp i x j y a u b v = false := by
  have ij := (T.real _ _ _ _ h).2.2
  have ab := (T.real _ _ _ _ k).2.2
  have h' := T.symm _ _ _ _ h
  have k' := T.symm _ _ _ _ k
  unfold cmp
  by_cases ai : a = i
  · subst ai
    have bi : ¬ b = a := fun e => ab e.symm
    by_cases bj : b = j
    · subst bj
      rw [if_pos rfl, if_neg ij, if_neg bi, if_pos rfl, T.both _ _ _ _ _ _ h k]; cases B1 y v <;> rfl
    · rw [if_pos rfl, if_neg ij, if_neg bi, if_neg bj, T.meet _ _ _ _ _ _ _ h k (fun e => bj e.symm)]; rfl
  · by_cases aj : a = j
    · subst aj
      have ba : ¬ b = a := fun e => ab e.symm
      by_cases bi : b = i
      · subst bi
        rw [if_neg ai, if_pos rfl, if_pos rfl, if_neg ba, T.both _ _ _ _ _ _ h' k]; cases B1 x v <;> rfl
      · rw [if_neg ai, if_pos rfl, if_neg bi, if_neg ba, T.meet _ _ _ _ _ _ _ h' k (fun e => bi e.symm)]; rfl
    · by_cases bi : b = i
      · subst bi
        rw [if_neg ai, if_neg aj, if_pos rfl, if_neg ij, T.meet _ _ _ _ _ _ _ h k' (fun e => aj e.symm)]; rfl
      · by_cases bj : b = j
        · subst bj
          rw [if_neg ai, if_neg aj, if_neg bi, if_pos rfl, T.meet _ _ _ _ _ _ _ h' k' (fun e => ai e.symm)]; rfl
        · rw [if_neg ai, if_neg aj, if_neg bi, if_neg bj]; rfl

/-- In a full set, joining passes on: if i is joined to j and j to k, then i is joined to k, with the same meanings. -/
theorem joining_passes_on (T : Silent Mem) (F : Full Mem) {i x j y y' k z} (h : Mem i x j y) (h2 : Mem j y' k z) (ik : i ≠ k) : Mem i x k z := by
  have r := T.real _ _ _ _ h; have r2 := T.real _ _ _ _ h2
  have e : y' = y := silent_is_same y' y r2.1 r.2.1 (T.meet _ _ _ _ _ _ _ h2 (T.symm _ _ _ _ h) (fun e => ik e.symm))
  subst e
  apply F i x k z r.1 r2.2.1 ik
  intro a u b v hab
  have c1 := members_are_silent T h hab
  have c2 := members_are_silent T h2 hab
  have sum : ∀ p q r s t w : Bool, xor (xor p q) (xor r s) = false → xor (xor q t) (xor s w) = false → xor (xor p t) (xor r w) = false := by decide
  exact sum _ _ _ _ _ _ c1 c2

def Unjoined (Mem : I → M → I → M → Prop) (i : I) : Prop := ∀ x j y, ¬ Mem i x j y
/-- Two planes joined by all three meanings, and joined to no other. -/
def Double (Mem : I → M → I → M → Prop) (j : I) : Prop := ∃ h, j ≠ h ∧ (∀ x c z, Mem j x c z → c = h) ∧ (∀ x c z, Mem h x c z → c = j) ∧
  ∀ x, x ≠ zero → ∃ m, Mem j x h m
/-- One of three or more planes that are joined by one meaning each. -/
def OneMeaning (Mem : I → M → I → M → Prop) (j : I) : Prop := ∃ m a b x y, a ≠ b ∧ Mem j m a x ∧ Mem j m b y ∧ ∀ u c z, Mem j u c z → u = m

theorem no_member_touches (T : Silent Mem) {i} (al : Unjoined Mem i) {a u b v} (h : Mem a u b v) : a ≠ i ∧ b ≠ i :=
  ⟨fun e => al u b v (e ▸ h), fun e => al v a u (e ▸ T.symm _ _ _ _ h)⟩

/-- At most one plane is not joined. -/
theorem at_most_one_plane_unjoined (T : Silent Mem) (F : Full Mem) (i j : I) (ij : i ≠ j) (ai : Unjoined Mem i) (aj : Unjoined Mem j) : False := by
  apply ai (true, false) j (true, false)
  apply F _ _ _ _ (by decide) (by decide) ij
  intro a u b v h
  have n1 := no_member_touches T ai h; have n2 := no_member_touches T aj h
  unfold cmp; rw [if_neg n1.1, if_neg n2.1, if_neg n1.2, if_neg n2.2]; rfl

/-- Two different meanings at j join j to one other plane by all three. -/
theorem two_meanings_make_a_double (T : Silent Mem) (F : Full Mem) (j h c : I) (x x' m m' : M) (hx : x ≠ x') (h1 : Mem j x h m)
    (h2 : Mem j x' c m') : Double Mem j := by
  classical
  have r1 := T.real _ _ _ _ h1; have r2 := T.real _ _ _ _ h2
  have ch : c = h := by
    apply Classical.byContradiction; intro ne
    exact hx (silent_is_same x x' r1.1 r2.1 (T.meet _ _ _ _ _ _ _ h1 h2 (fun e => ne e.symm)))
  subst ch
  have mm : m ≠ m' := by
    intro e; subst e
    have b := T.both _ _ _ _ _ _ h1 h2
    rw [B1_self] at b; exact hx (silent_is_same x x' r1.1 r2.1 b)
  refine ⟨c, r1.2.2, fun w d z hw => two_meanings_join_one_plane_only T j c x x' m m' hx h1 h2 d w z hw,
    fun w d z hw => two_meanings_join_one_plane_only T c j m m' x x' mm (T.symm _ _ _ _ h1) (T.symm _ _ _ _ h2) d w z hw, fun w hw => ?_⟩
  have sumTie : Mem j (add1 x x') c (add1 m m') := by
    have nz : ∀ p q : M, p ≠ q → add1 p q ≠ zero := by
      rintro ⟨a, b⟩ ⟨c, d⟩; revert a b c d; unfold add1 zero; decide
    apply F _ _ _ _ (nz _ _ hx) (nz _ _ mm) r1.2.2
    intro a u b v hab
    have c1 := members_are_silent T h1 hab; have c2 := members_are_silent T h2 hab
    have bil : ∀ p q u : M, B1 (add1 p q) u = xor (B1 p u) (B1 q u) := by
      rintro ⟨a, b⟩ ⟨c, d⟩ ⟨e, f⟩; revert a b c d e f; unfold add1 B1; decide
    unfold cmp at c1 c2 ⊢
    rw [bil, bil, bil, bil]
    have spread : ∀ (P : Prop) [Decidable P] (p q : Bool), (if P then xor p q else false) = xor (if P then p else false) (if P then q else false) := by
      intro P _ p q; by_cases h : P
      · rw [if_pos h, if_pos h, if_pos h]
      · rw [if_neg h, if_neg h, if_neg h]; rfl
    rw [spread, spread, spread, spread]
    have regroup : ∀ p q r s p' q' r' s' : Bool, xor (xor p q) (xor r s) = false → xor (xor p' q') (xor r' s') = false →
        xor (xor (xor p p') (xor q q')) (xor (xor r r') (xor s s')) = false := by decide
    exact regroup _ _ _ _ _ _ _ _ c1 c2
  have three : ∀ p q w : M, p ≠ zero → q ≠ zero → w ≠ zero → p ≠ q → w = p ∨ w = q ∨ w = add1 p q := by
    rintro ⟨a, b⟩ ⟨c, d⟩ ⟨e, f⟩; revert a b c d e f; unfold add1 zero; decide
  rcases three x x' w r1.1 r2.1 hw hx with e | e | e
  · exact ⟨m, e ▸ h1⟩
  · exact ⟨m', e ▸ h2⟩
  · exact ⟨_, e ▸ sumTie⟩

/-- **The shape of every full silent set of two-plane profiles, for any number of planes.** Each plane is not joined, or joined to one other by
all three meanings, or one of three or more joined by one meaning each. -/
theorem shape_of_a_full_set (T : Silent Mem) (F : Full Mem) (j : I) : Unjoined Mem j ∨ Double Mem j ∨ OneMeaning Mem j := by
  by_cases al : Unjoined Mem j
  · exact Or.inl al
  · right
    have : ∃ x h m, Mem j x h m := by
      apply Classical.byContradiction; intro no; exact al fun x h m k => no ⟨x, h, m, k⟩
    obtain ⟨m, h, y, hh⟩ := this
    have r := T.real _ _ _ _ hh
    by_cases two : ∃ x' c m', Mem j x' c m' ∧ x' ≠ m
    · obtain ⟨x', c, m', k, ne⟩ := two
      exact Or.inl (two_meanings_make_a_double T F j h c m x' y m' (fun e => ne e.symm) hh k)
    · have one : ∀ u c z, Mem j u c z → u = m := fun u c z k => Classical.byContradiction fun ne => two ⟨u, c, z, k, ne⟩
      have third : ∃ b z, Mem j m b z ∧ b ≠ h := by
        apply Classical.byContradiction; intro no
        have only : ∀ u c z, Mem j u c z → c = h := fun u c z k => Classical.byContradiction fun ne => no ⟨c, z, one u c z k ▸ k, ne⟩
        have oh : ∀ u c z, Mem h u c z → c = j := fun u c z k => by
          apply Classical.byContradiction; intro ne
          exact (T.real _ _ _ _ k).2.2 (only _ _ _ (joining_passes_on T F hh k (fun e => ne e.symm))).symm
        have oy : ∀ u z, Mem h u j z → u = y := fun u z k => by
          have k' := T.symm _ _ _ _ k
          have e := one _ _ _ k'; subst e
          have b := T.both _ _ _ _ _ _ hh k'; rw [B1_self] at b
          exact (silent_is_same y u r.2.1 (T.real _ _ _ _ k).1 b.symm).symm
        have other : ∀ p : M, p ≠ zero → ∃ p', p' ≠ zero ∧ p' ≠ p ∧ B1 p' p = true := by
          rintro ⟨a, b⟩ hp; cases a <;> cases b
          · exact absurd rfl hp
          · exact ⟨(true, false), by decide, by decide, by decide⟩
          · exact ⟨(false, true), by decide, by decide, by decide⟩
          · exact ⟨(true, false), by decide, by decide, by decide⟩
        obtain ⟨m2, z1, ne1, o1⟩ := other m r.1
        obtain ⟨y2, z2, _, o2⟩ := other y r.2.1
        apply ne1; apply one m2 h y2
        apply F _ _ _ _ z1 z2 r.2.2
        intro a u b v hab
        have ab := (T.real _ _ _ _ hab).2.2
        have hba := T.symm _ _ _ _ hab
        unfold cmp
        by_cases aj : a = j
        · subst aj
          have bh := only _ _ _ hab; subst bh
          rw [one _ _ _ hab, oy _ _ hba, if_pos rfl, if_neg r.2.2, if_neg (fun e => r.2.2 e.symm), if_pos rfl, o1, o2]; rfl
        · by_cases ah : a = h
          · subst ah
            have bj := oh _ _ _ hab; subst bj
            rw [one _ _ _ hba, oy _ _ hab, if_neg aj, if_pos rfl, if_pos rfl, if_neg (fun e => aj e.symm), o1, o2]; rfl
          · have bj : ¬ b = j := fun e => ah (only _ _ _ (e ▸ hba))
            have bh : ¬ b = h := fun e => aj (oh _ _ _ (e ▸ hba))
            rw [if_neg aj, if_neg ah, if_neg bj, if_neg bh]; rfl
      obtain ⟨b, z, hb, bh⟩ := third
      exact Or.inr ⟨m, h, b, y, z, fun e => bh e.symm, hh, hb, one⟩

/-- If one plane is not joined, every other plane is joined to one other by all three meanings. -/
theorem unjoined_only_beside_doubles (T : Silent Mem) (F : Full Mem) (i j : I) (ij : i ≠ j) (ai : Unjoined Mem i) : Double Mem j := by
  rcases shape_of_a_full_set T F j with h | h | ⟨m, a, b, x, y, ab, ha, hb, one⟩
  · exact (at_most_one_plane_unjoined T F i j ij ai h).elim
  · exact h
  · exfalso
    apply ai (true, false) j m
    apply F _ _ _ _ (by decide) (T.real _ _ _ _ ha).1 ij
    intro c u d v h
    have n := no_member_touches T ai h
    unfold cmp; rw [if_neg n.1, if_neg n.2]
    by_cases cj : c = j
    · subst cj
      have dc : ¬ d = c := fun e => (T.real _ _ _ _ h).2.2 e.symm
      rw [if_pos rfl, if_neg dc, one _ _ _ h, B1_self]; rfl
    · by_cases dj : d = j
      · subst dj; rw [if_neg cj, if_pos rfl, one _ _ _ (T.symm _ _ _ _ h), B1_self]; rfl
      · rw [if_neg cj, if_neg dj]; rfl
end Mem

/-! ## 4. Two planes give uncharged profiles, three give charged ones. -/
def some1 (x : M) : Bool := x.1 || x.2
/-- A profile on exactly two planes is uncharged. -/
theorem two_planes_are_uncharged : ∀ x y : M, some1 x = true → some1 y = true → xor (some1 x) (some1 y) = false := by
  rintro ⟨a, b⟩ ⟨c, d⟩; revert a b c d; decide
/-- A profile on exactly three planes is charged. -/
theorem three_planes_are_charged : ∀ x y z : M, some1 x = true → some1 y = true → some1 z = true →
    xor (xor (some1 x) (some1 y)) (some1 z) = true := by
  rintro ⟨a, b⟩ ⟨c, d⟩ ⟨e, f⟩; revert a b c d e f; decide

/-! ## 5. Two planes with one member between them are a disclosed trace with its reader (step 59). -/
def q3 (x y z : M) : Bool := xor (xor (some1 x) (some1 y)) (some1 z)
/-- Plane 1, and planes 2 and 3 with the member "u with u". Among profiles silent to that member, adding it never changes the charge. So it can
be divided out. -/
theorem member_can_be_divided_out : ∀ a b c d e f : Bool, xor (B1 (c, d) (true, false)) (B1 (e, f) (true, false)) = false →
    q3 (a, b) (add1 (c, d) (true, false)) (add1 (e, f) (true, false)) = q3 (a, b) (c, d) (e, f) := by decide
/-- W = u at plane 2 is charged; r = "v with v" is uncharged, and W is other to it; t = (u+v at plane 1) with r is charged, has the comparisons of
u+v at plane 1, and is other to W. That is step 59: a trace, its meaning and its reader. -/
theorem two_planes_and_a_member_are_a_ledger :
    q3 zero (true, false) zero = true ∧ q3 zero (false, true) (false, true) = false ∧
    xor (B1 (true, false) (false, true)) (B1 zero (false, true)) = true ∧
    q3 (true, true) (false, true) (false, true) = true ∧
    (∀ a b : Bool, xor (xor (B1 (true, true) (a, b)) (B1 (false, true) zero)) (B1 (false, true) zero) = B1 (true, true) (a, b)) ∧
    xor (xor (B1 (true, true) zero) (B1 (false, true) (true, false))) (B1 (false, true) zero) = true := by decide
end TwoPlaneProfiles
#print axioms TwoPlaneProfiles.silent_is_same
#print axioms TwoPlaneProfiles.one_meaning_where_two_meet
#print axioms TwoPlaneProfiles.one_meaning_at_every_plane_joined
#print axioms TwoPlaneProfiles.two_meanings_join_one_plane_only
#print axioms TwoPlaneProfiles.two_planes_are_uncharged
#print axioms TwoPlaneProfiles.three_planes_are_charged
#print axioms TwoPlaneProfiles.member_can_be_divided_out
#print axioms TwoPlaneProfiles.two_planes_and_a_member_are_a_ledger
#print axioms TwoPlaneProfiles.joining_passes_on
#print axioms TwoPlaneProfiles.at_most_one_plane_unjoined
#print axioms TwoPlaneProfiles.shape_of_a_full_set
#print axioms TwoPlaneProfiles.unjoined_only_beside_doubles
