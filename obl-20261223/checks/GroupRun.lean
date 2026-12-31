/- Agent-written, 2026-12-30. Step 28's short record, along any run (DERIVATION step 28; obl/README.md, "Steps 19 to 28,
audited"). Step 28 says the whole state of many sides is one number p + qE for each group and one hand for each side, and that
the full table of 2^n amounts is not needed. GroupsAll.lean proves each line of the law for groups of any size; that the
short record and the full table agree along a whole run was walked by group_checks.py (840 random steps, 2 to 6 sides). Here
it is proved for any number of sides and any run:
- a member's quarter turn is its group's turn (turn_group);
- two groups meet, with either reply: the full table is exactly the table of the record with the two merged, number z w, or
  z times w turned over with the hands of the second turned over (meet_step);
- a member asks itself along any w and leaves: exactly the table of the record where it stands alone with w, and the rest
  keep z w turned over (hand +) or z w (hand -) (leave_step);
- two of one group meet: the reply is forced (inside_forced);
- so along any run of such steps, from any start of groups that share no side, the full table is exactly the one the short
  record gives, with no rescaling (run_table).
- from any table, once every side has asked itself one time, every side is a group of one: the table is the record of
  groups of one, times a number no asked side's answer changes (all_asked).
The amounts, the steps and the record are those of group_checks.py: the amount of a group is the first part of its number
turned back by the hands of its yes members, (p, q, -p, -q); E of step 19 is minus the quarter turn J here, so E E = J J. GroupsAll.lean uses the mirror convention (amount
Re(Z E^k)): a group's number there is the conjugate of its number here. Two remarks: a group that a leaving leaves with no
member stays in the record, with no side; its amount is the first part of its number, a common factor of the table (group_checks.py
drops it and compares up to a common factor). And the run has meetings between groups only: a meeting inside a group is
forced (inside_forced), so it is no step. -/
set_option autoImplicit false
namespace GroupRun
/-! Numbers p + qE with E² = -1 (step 7), as in GroupsAll.lean -/
structure C where (re im : Int)
  deriving DecidableEq
def mul (z w : C) : C := ⟨z.re * w.re - z.im * w.im, z.re * w.im + z.im * w.re⟩
def conj (w : C) : C := ⟨w.re, -w.im⟩
def epow (k : Int) : C := if k % 4 = 0 then ⟨1, 0⟩ else if k % 4 = 1 then ⟨0, 1⟩ else if k % 4 = 2 then ⟨-1, 0⟩ else ⟨0, -1⟩
theorem cext {z w : C} (h1 : z.re = w.re) (h2 : z.im = w.im) : z = w := by cases z; cases w; simp_all
theorem epow_add (a b : Int) : epow (a + b) = mul (epow a) (epow b) := by
  have h : (a + b) % 4 = ((a % 4) + (b % 4)) % 4 := Int.add_emod a b 4
  have ha : a % 4 = 0 ∨ a % 4 = 1 ∨ a % 4 = 2 ∨ a % 4 = 3 := by omega
  have hb : b % 4 = 0 ∨ b % 4 = 1 ∨ b % 4 = 2 ∨ b % 4 = 3 := by omega
  simp only [epow, mul, h]
  rcases ha with ha | ha | ha | ha <;> rcases hb with hb | hb | hb | hb <;> simp [ha, hb]
theorem mul_assoc' (a b c : C) : mul (mul a b) c = mul a (mul b c) := by apply cext <;> simp only [mul] <;> grind
theorem mul_comm' (a b : C) : mul a b = mul b a := by apply cext <;> simp only [mul] <;> grind
theorem conj_epow (l : Int) : conj (epow l) = epow (-l) := by
  have h : (-l) % 4 = (4 - l % 4) % 4 := by omega
  have hl : l % 4 = 0 ∨ l % 4 = 1 ∨ l % 4 = 2 ∨ l % 4 = 3 := by omega
  simp only [epow, conj, h]; rcases hl with hl | hl | hl | hl <;> simp [hl]
/-- The amount of a group with number z at a case where the hands of its yes members add up to k: the first part of z
turned back k quarters, as in group_checks.py (p, q, -p, -q) -/
def amp (z : C) (k : Int) : Int := (mul z (epow (-k))).re
def bit (b : Bool) : Int := if b then 1 else 0
def sg (b : Bool) : Int := if b then -1 else 1
/-! Cases: the answer of every side. -/
abbrev Cs := Nat → Bool
def upd (x : Cs) (i : Nat) (b : Bool) : Cs := fun k => if k = i then b else x k
/-- A group: its members, each with its hand, and its number -/
structure Grp where
  ms : List (Nat × Int)
  z : C
def ph : List (Nat × Int) → Cs → Int
  | [], _ => 0
  | p :: ms, x => p.2 * bit (x p.1) + ph ms x
def fac (G : Grp) (x : Cs) : Int := amp G.z (ph G.ms x)
def prodL : List Int → Int
  | [] => 1
  | a :: l => a * prodL l
/-- **The short record's table**: the product of the amounts of its groups -/
def tab (R : List Grp) (x : Cs) : Int := prodL (R.map (fun G => fac G x))
def sidesM (ms : List (Nat × Int)) : List Nat := ms.map Prod.fst
def sides (R : List Grp) : List Nat := R.flatMap (fun G => sidesM G.ms)
def Hands (R : List Grp) : Prop := ∀ G, G ∈ R → ∀ p, p ∈ G.ms → p.2 = 1 ∨ p.2 = -1
/-! The steps, on the full table. -/
/-- A side's quarter turn J (GroupsAll.lean); E of step 19 is -J, so E E = J J -/
def J (i : Nat) (f : Cs → Int) (x : Cs) : Int := sg (x i) * f (upd x i (!x i))
/-- Two sides ask the meeting question, and keep the reply s (= ±1): f + s E_i E_j f -/
def meetT (i j : Nat) (s : Int) (f : Cs → Int) (x : Cs) : Int := f x + s * J i (J j f) x
/-- A side asks itself along w and leaves, standing alone along w (group_checks.py's own) -/
def ownT (i : Nat) (w : C) (f : Cs → Int) (x : Cs) : Int :=
  (if x i then w.im else w.re) * (w.re * f (upd x i false) + w.im * f (upd x i true))
/-! The steps, on the short record. -/
def negM (ms : List (Nat × Int)) : List (Nat × Int) := ms.map (fun p => (p.1, -p.2))
/-- Two groups meet with reply s, at members of hands hi and hj: one group, number z w; or z times w turned over, with
the hands of the second turned over -/
def merged (s hi hj : Int) (G H : Grp) : Grp :=
  if s * hi * hj = -1 then ⟨G.ms ++ H.ms, mul G.z H.z⟩ else ⟨G.ms ++ negM H.ms, mul G.z (conj H.z)⟩
/-- What the rest of a group keeps when a member of hand h leaves along w: z w turned over, or z w -/
def stays (h : Int) (z w : C) : C := if h = 1 then mul z (conj w) else mul z w

/-! Lemmas -/
theorem prodL_perm {l l' : List Int} (p : l.Perm l') : prodL l = prodL l' := by
  induction p with
  | nil => rfl
  | cons a _ ih => simp only [prodL, ih]
  | swap a b l => simp only [prodL]; grind
  | trans _ _ ih1 ih2 => rw [ih1, ih2]
theorem tab_perm {R R' : List Grp} (p : R.Perm R') (x : Cs) : tab R x = tab R' x := prodL_perm (p.map _)
theorem ph_perm {ms ms' : List (Nat × Int)} (p : ms.Perm ms') (x : Cs) : ph ms x = ph ms' x := by
  induction p with
  | nil => rfl
  | cons a _ ih => simp only [ph, ih]
  | swap a b l => simp only [ph]; omega
  | trans _ _ ih1 ih2 => rw [ih1, ih2]
theorem sides_perm {R R' : List Grp} (p : R.Perm R') : (sides R).Perm (sides R') := by
  induction p with
  | nil => exact List.Perm.refl _
  | cons a _ ih => simp only [sides, List.flatMap_cons] at ih ⊢; exact List.Perm.append_left _ ih
  | swap a b l =>
    simp only [sides, List.flatMap_cons, ← List.append_assoc]
    exact List.Perm.append_right _ List.perm_append_comm
  | trans _ _ ih1 ih2 => exact ih1.trans ih2
theorem sidesM_perm {ms ms' : List (Nat × Int)} (p : ms.Perm ms') : (sidesM ms).Perm (sidesM ms') := p.map _
theorem upd_same (x : Cs) (i : Nat) (b : Bool) : upd x i b i = b := by simp [upd]
theorem upd_other (x : Cs) (i k : Nat) (b : Bool) (h : k ≠ i) : upd x i b k = x k := by simp [upd, h]
theorem upd_upd (x : Cs) (i : Nat) (b c : Bool) : upd (upd x i b) i c = upd x i c := by
  funext k; simp only [upd]; split <;> rfl
theorem ph_upd_out (ms : List (Nat × Int)) (x : Cs) (i : Nat) (b : Bool) (h : i ∉ sidesM ms) :
    ph ms (upd x i b) = ph ms x := by
  induction ms with
  | nil => rfl
  | cons p ms ih =>
    simp only [sidesM, List.map_cons, List.mem_cons, not_or] at h
    simp only [ph, ih (by simpa [sidesM] using h.2), upd_other x i p.1 b (Ne.symm h.1)]
theorem tab_upd_out (R : List Grp) (x : Cs) (i : Nat) (b : Bool) (h : i ∉ sides R) : tab R (upd x i b) = tab R x := by
  induction R with
  | nil => rfl
  | cons G R ih =>
    simp only [sides, List.flatMap_cons, List.mem_append, not_or] at h
    simp only [tab, List.map_cons, prodL, fac, ph_upd_out G.ms x i b h.1] at ih ⊢
    rw [ih (by simpa [sides] using h.2)]
theorem ph_append (a b : List (Nat × Int)) (x : Cs) : ph (a ++ b) x = ph a x + ph b x := by
  induction a with
  | nil => simp [ph]
  | cons p a ih => simp only [List.cons_append, ph, ih]; omega
theorem ph_neg (a : List (Nat × Int)) (x : Cs) : ph (negM a) x = - ph a x := by
  induction a with
  | nil => simp [ph, negM]
  | cons p a ih => simp only [negM, List.map_cons, ph] at ih ⊢; rw [ih]; grind
theorem amp_shift (z : C) (a φ : Int) : amp z (a + φ) = (mul (mul z (epow (-a))) (epow (-φ))).re := by
  simp only [amp]; rw [show -(a + φ) = -a + -φ by omega, epow_add, mul_assoc']
theorem turned_re (h : Int) (u : C) (hh : h = 1 ∨ h = -1) : (mul (epow (-h)) u).re = h * u.im := by
  rcases hh with e | e <;> subst e <;> simp [epow, mul]
/-- From nodup sides: a member's side is in no other group, and in no other member of its own group -/
theorem apart (G : Grp) (rest : List Grp) (i : Nat) (h : Int) (hm : (i, h) ∈ G.ms) (hd : (sides (G :: rest)).Nodup) :
    i ∉ sides rest ∧ i ∉ sidesM (G.ms.erase (i, h)) ∧ G.ms.Perm ((i, h) :: G.ms.erase (i, h)) := by
  have P := List.perm_cons_erase hm
  simp only [sides, List.flatMap_cons] at hd
  have n1 := (List.nodup_append.1 hd)
  have iG : i ∈ sidesM G.ms := List.mem_map.2 ⟨(i, h), hm, rfl⟩
  refine ⟨fun hr => n1.2.2 i iG i (by simpa [sides] using hr) rfl, ?_, P⟩
  have n2 := (sidesM_perm P).nodup_iff.1 n1.1
  simp only [sidesM, List.map_cons, List.nodup_cons] at n2
  exact n2.1
theorem fac_upd (G : Grp) (rest : List Grp) (i : Nat) (h : Int) (hm : (i, h) ∈ G.ms) (hd : (sides (G :: rest)).Nodup)
    (x : Cs) (b : Bool) : fac G (upd x i b) = amp G.z (h * bit b + ph (G.ms.erase (i, h)) x) := by
  obtain ⟨-, a2, P⟩ := apart G rest i h hm hd
  simp only [fac]; rw [ph_perm P]; simp only [ph, upd_same, ph_upd_out _ x i b a2]
/-- **A member's quarter turn is its group's turn** (turn_group): J on side i, of hand h, multiplies the number of its group
by E to the -h, and leaves every other group alone -/
theorem turn_group (G : Grp) (rest : List Grp) (i : Nat) (h : Int) (hm : (i, h) ∈ G.ms)
    (hd : (sides (G :: rest)).Nodup) (hh : h = 1 ∨ h = -1) :
    J i (tab (G :: rest)) = tab (⟨G.ms, mul (epow (-h)) G.z⟩ :: rest) := by
  funext x
  obtain ⟨a1, -, -⟩ := apart G rest i h hm hd
  have f1 := fac_upd G rest i h hm hd x (!x i)
  have f2 : fac ⟨G.ms, mul (epow (-h)) G.z⟩ x = amp (mul (epow (-h)) G.z) (h * bit (x i) + ph (G.ms.erase (i, h)) x) := by
    have := fac_upd ⟨G.ms, mul (epow (-h)) G.z⟩ rest i h hm hd x (x i)
    rw [show upd x i (x i) = x by funext k; simp only [upd]; split <;> simp_all] at this; exact this
  simp only [J, tab, List.map_cons, prodL] at *
  rw [show prodL (rest.map fun G => fac G (upd x i (!x i))) = prodL (rest.map fun G => fac G x) from
    tab_upd_out rest x i (!x i) a1, f1, f2]
  rw [amp_shift, amp_shift]
  generalize epow (-ph (G.ms.erase (i, h)) x) = e
  generalize prodL (rest.map fun G => fac G x) = T
  rcases hh with hh | hh <;> subst hh <;> cases x i <;> simp [sg, bit, epow, mul] <;> grind
/-- The algebra of a meeting: Re a Re b ± Im a Im b -/
theorem meet_alg (G H : Grp) (s hi hj : Int) (x : Cs) (hs : s = 1 ∨ s = -1) (h1 : hi = 1 ∨ hi = -1)
    (h2 : hj = 1 ∨ hj = -1) :
    fac G x * fac H x + s * (fac ⟨G.ms, mul (epow (-hi)) G.z⟩ x * fac ⟨H.ms, mul (epow (-hj)) H.z⟩ x) =
      fac (merged s hi hj G H) x := by
  have e1 : fac ⟨G.ms, mul (epow (-hi)) G.z⟩ x = hi * (mul G.z (epow (-ph G.ms x))).im := by
    simp only [fac, amp]; rw [mul_assoc']; exact turned_re hi _ h1
  have e2 : fac ⟨H.ms, mul (epow (-hj)) H.z⟩ x = hj * (mul H.z (epow (-ph H.ms x))).im := by
    simp only [fac, amp]; rw [mul_assoc']; exact turned_re hj _ h2
  rw [e1, e2]
  simp only [fac, amp, merged]
  split
  · rename_i hc
    simp only [ph_append]
    rw [show -(ph G.ms x + ph H.ms x) = -ph G.ms x + -ph H.ms x by omega, epow_add]
    generalize epow (-ph G.ms x) = a; generalize epow (-ph H.ms x) = b
    have : s * hi * hj = -1 := hc
    simp only [mul]
    have k : s * (hi * hj) = -1 := by grind
    grind
  · rename_i hc
    have k : s * hi * hj = 1 := by rcases hs with e | e <;> rcases h1 with f | f <;> rcases h2 with g | g <;> subst e f g <;> simp_all
    simp only [ph_append, ph_neg]
    rw [show -(ph G.ms x + -ph H.ms x) = -ph G.ms x + ph H.ms x by omega, epow_add,
      show epow (ph H.ms x) = conj (epow (-ph H.ms x)) by rw [conj_epow]; simp]
    generalize epow (-ph G.ms x) = a; generalize epow (-ph H.ms x) = b
    simp only [mul, conj]
    grind
/-- **Two groups meet: the table is the short record's** (meet_step): from the table of a record, the meeting of side i of
group G and side j of group H, kept with reply s, gives exactly the table of the record with G and H merged -/
theorem meet_step (G H : Grp) (rest : List Grp) (i j : Nat) (hi hj s : Int) (hmi : (i, hi) ∈ G.ms) (hmj : (j, hj) ∈ H.ms)
    (hd : (sides (G :: H :: rest)).Nodup) (h1 : hi = 1 ∨ hi = -1) (h2 : hj = 1 ∨ hj = -1) (hs : s = 1 ∨ s = -1) :
    meetT i j s (tab (G :: H :: rest)) = tab (merged s hi hj G H :: rest) := by
  have sw : (G :: H :: rest).Perm (H :: G :: rest) := List.Perm.swap H G rest
  have hd' : (sides (H :: G :: rest)).Nodup := (sides_perm sw).nodup_iff.1 hd
  have t1 : J j (tab (G :: H :: rest)) = tab (G :: ⟨H.ms, mul (epow (-hj)) H.z⟩ :: rest) := by
    rw [show tab (G :: H :: rest) = tab (H :: G :: rest) from funext (tab_perm sw), turn_group H (G :: rest) j hj hmj hd' h2]
    exact funext (tab_perm (List.Perm.swap _ _ _))
  have hd2 : (sides (G :: ⟨H.ms, mul (epow (-hj)) H.z⟩ :: rest)).Nodup := hd
  have t2 := turn_group G (⟨H.ms, mul (epow (-hj)) H.z⟩ :: rest) i hi hmi hd2 h1
  funext x
  simp only [meetT, t1, t2]
  simp only [tab, List.map_cons, prodL]
  rw [← meet_alg G H s hi hj x hs h1 h2]; grind
/-- The algebra of a leaving -/
theorem leave_alg (z w : C) (h φ : Int) (hh : h = 1 ∨ h = -1) :
    w.re * amp z (h * bit false + φ) + w.im * amp z (h * bit true + φ) = amp (stays h z w) φ := by
  simp only [bit, Int.mul_zero, Int.zero_add, Int.mul_one, ite_true, Bool.false_eq_true, ite_false]
  rw [amp_shift, show amp z φ = (mul z (epow (-φ))).re from rfl]
  simp only [amp, stays]
  generalize epow (-φ) = e
  rcases hh with hh | hh <;> subst hh <;> simp [epow, mul, conj] <;> grind
/-- **A member leaves: the table is the short record's** (leave_step): side i, of hand h in group G, asks itself along w and
leaves. The table is exactly that of the record where i stands alone with w, and the rest of G keep z w turned over (hand
+) or z w (hand -) -/
theorem leave_step (G : Grp) (rest : List Grp) (i : Nat) (h : Int) (w : C) (hm : (i, h) ∈ G.ms)
    (hd : (sides (G :: rest)).Nodup) (hh : h = 1 ∨ h = -1) :
    ownT i w (tab (G :: rest)) = tab (⟨[(i, 1)], w⟩ :: ⟨G.ms.erase (i, h), stays h G.z w⟩ :: rest) := by
  funext x
  obtain ⟨a1, -, -⟩ := apart G rest i h hm hd
  simp only [ownT, tab, List.map_cons, prodL]
  have t0 : prodL (rest.map fun G => fac G (upd x i false)) = prodL (rest.map fun G => fac G x) := tab_upd_out rest x i false a1
  have t1 : prodL (rest.map fun G => fac G (upd x i true)) = prodL (rest.map fun G => fac G x) := tab_upd_out rest x i true a1
  rw [t0, t1, fac_upd G rest i h hm hd x false, fac_upd G rest i h hm hd x true]
  have lv := leave_alg G.z w h (ph (G.ms.erase (i, h)) x) hh
  have aw : fac ⟨[(i, 1)], w⟩ x = if x i then w.im else w.re := by
    simp only [fac, ph, amp]; cases x i <;> simp [bit, epow, mul]
  rw [aw, show fac ⟨G.ms.erase (i, h), stays h G.z w⟩ x = amp (stays h G.z w) (ph (G.ms.erase (i, h)) x) from rfl, ← lv]
  generalize prodL (rest.map fun G => fac G x) = T
  grind
/-- **Two of one group meet: the reply is forced** (inside_forced): E_i E_j on the table is -hi hj times it, so the meeting
keeps the whole table with one reply and nothing with the other; it is no step -/
theorem inside_forced (G : Grp) (rest : List Grp) (i j : Nat) (hi hj : Int) (hmi : (i, hi) ∈ G.ms) (hmj : (j, hj) ∈ G.ms)
    (hd : (sides (G :: rest)).Nodup) (h1 : hi = 1 ∨ hi = -1) (h2 : hj = 1 ∨ hj = -1) (x : Cs) :
    J i (J j (tab (G :: rest))) x = -(hi * hj) * tab (G :: rest) x := by
  rw [turn_group G rest j hj hmj hd h2]
  have hd' : (sides (⟨G.ms, mul (epow (-hj)) G.z⟩ :: rest)).Nodup := hd
  rw [turn_group ⟨G.ms, mul (epow (-hj)) G.z⟩ rest i hi hmi hd' h1]
  have key : mul (epow (-hi)) (mul (epow (-hj)) G.z) = ⟨-(hi * hj) * G.z.re, -(hi * hj) * G.z.im⟩ := by
    rcases h1 with e | e <;> rcases h2 with f | f <;> subst e f <;> apply cext <;> simp [epow, mul]
  rw [key]
  simp only [tab, List.map_cons, prodL, fac, amp, mul]
  generalize epow (-ph G.ms x) = e
  generalize prodL (rest.map fun G => fac G x) = T
  grind
/-- **A run**: a start of groups that share no side, with hands ±1, and its table; then any number of steps, each either a
meeting of two different groups (sides i and j, reply s) or a member asking itself along any w and leaving. R is the short
record, f the full table. The record is taken in any order (Perm): the order of groups is a name only -/
inductive Run : List Grp → (Cs → Int) → Prop
  | start (R : List Grp) (hd : (sides R).Nodup) (hh : Hands R) : Run R (tab R)
  | meet {R : List Grp} {f : Cs → Int} (G H : Grp) (rest : List Grp) (i j : Nat) (hi hj s : Int) :
      Run R f → R.Perm (G :: H :: rest) → (i, hi) ∈ G.ms → (j, hj) ∈ H.ms → (s = 1 ∨ s = -1) →
      Run (merged s hi hj G H :: rest) (meetT i j s f)
  | leave {R : List Grp} {f : Cs → Int} (G : Grp) (rest : List Grp) (i : Nat) (h : Int) (w : C) :
      Run R f → R.Perm (G :: rest) → (i, h) ∈ G.ms →
      Run (⟨[(i, 1)], w⟩ :: ⟨G.ms.erase (i, h), stays h G.z w⟩ :: rest) (ownT i w f)
theorem hands_perm {R R' : List Grp} (p : R.Perm R') (h : Hands R) : Hands R' := fun G hG => h G (p.mem_iff.2 hG)
/-- **Along any run, the full table is exactly the one the short record gives** (run_table): one number for each group and
one hand for each side are the whole state, for any number of sides and any run of steps. Before, walked on 840 random
steps with 2 to 6 sides (group_checks.py) -/
theorem run_table {R : List Grp} {f : Cs → Int} (hr : Run R f) : f = tab R ∧ (sides R).Nodup ∧ Hands R := by
  induction hr with
  | start R hd hh => exact ⟨rfl, hd, hh⟩
  | meet G H rest i j hi hj s _ hp hmi hmj hs ih =>
    obtain ⟨hf, hd, hh⟩ := ih
    have hd' : (sides (G :: H :: rest)).Nodup := (sides_perm hp).nodup_iff.1 hd
    have hh' := hands_perm hp hh
    have h1 := hh' G (by simp) _ hmi
    have h2 := hh' H (by simp) _ hmj
    have eT : tab _ = tab (G :: H :: rest) := funext (tab_perm hp)
    have sd : sides (merged s hi hj G H :: rest) = sides (G :: H :: rest) := by
      simp only [sides, List.flatMap_cons, merged]; split <;> simp [sidesM, negM, List.map_append, Function.comp_def]
    refine ⟨by rw [hf, eT]; exact meet_step G H rest i j hi hj s hmi hmj hd' h1 h2 hs, by rw [sd]; exact hd', ?_⟩
    intro K hK p hpK
    rcases List.mem_cons.1 hK with e | e
    · subst e; simp only [merged] at hpK; split at hpK
      · rcases List.mem_append.1 hpK with q | q
        · exact hh' G (by simp) p q
        · exact hh' H (by simp) p q
      · rcases List.mem_append.1 hpK with q | q
        · exact hh' G (by simp) p q
        · simp only [negM, List.mem_map] at q
          obtain ⟨q0, hq0, rfl⟩ := q
          rcases hh' H (by simp) q0 hq0 with e | e <;> simp [e]
    · exact hh' K (by simp [e]) p hpK
  | leave G rest i h w _ hp hm ih =>
    obtain ⟨hf, hd, hh⟩ := ih
    have hd' : (sides (G :: rest)).Nodup := (sides_perm hp).nodup_iff.1 hd
    have hh' := hands_perm hp hh
    have h1 := hh' G (by simp) _ hm
    have eT : tab _ = tab (G :: rest) := funext (tab_perm hp)
    obtain ⟨-, -, P⟩ := apart G rest i h hm hd'
    have sp : (sides (⟨[(i, 1)], w⟩ :: ⟨G.ms.erase (i, h), stays h G.z w⟩ :: rest)).Perm (sides (G :: rest)) := by
      simp only [sides, List.flatMap_cons, sidesM, List.map_cons, List.map_nil, List.cons_append, List.nil_append]
      have := (sidesM_perm P).symm
      simp only [sidesM, List.map_cons] at this
      exact (List.Perm.append_right _ this)
    refine ⟨by rw [hf, eT]; exact leave_step G rest i h w hm hd' h1, sp.nodup_iff.2 hd', ?_⟩
    intro K hK p hpK
    rcases List.mem_cons.1 hK with e | e
    · subst e; simp at hpK; subst hpK; simp
    · rcases List.mem_cons.1 e with e | e
      · subst e; exact hh' G (by simp) p (List.mem_of_mem_erase hpK)
      · exact hh' K (by simp [e]) p hpK
/-! Step 28: "once every side has asked itself one time, every side is a group of one". -/
/-- Sides 0 .. m - 1 ask themselves, each along its own direction ws i, in turn -/
def allAsk (ws : Nat → C) : Nat → (Cs → Int) → (Cs → Int)
  | 0, f => f
  | m + 1, f => ownT m (ws m) (allAsk ws m f)
/-- What is left besides the sides' own amounts -/
def rest (ws : Nat → C) : Nat → (Cs → Int) → Cs → Int
  | 0, f, x => f x
  | m + 1, f, x => (ws m).re * rest ws m f (upd x m false) + (ws m).im * rest ws m f (upd x m true)
/-- The record of groups of one: side i alone, hand +, number ws i -/
def singles (ws : Nat → C) : Nat → List Grp
  | 0 => []
  | m + 1 => ⟨[(m, 1)], ws m⟩ :: singles ws m
theorem fac_single (i : Nat) (w : C) (x : Cs) : fac ⟨[(i, 1)], w⟩ x = if x i then w.im else w.re := by
  simp only [fac, ph, amp]; cases x i <;> simp [bit, epow, mul]
theorem upd_comm (x : Cs) (i j : Nat) (b c : Bool) (h : i ≠ j) : upd (upd x i b) j c = upd (upd x j c) i b := by
  funext k; simp only [upd]; by_cases h1 : k = j <;> by_cases h2 : k = i <;> simp_all
theorem singles_upd (ws : Nat → C) : ∀ m (x : Cs) (i : Nat) (b : Bool), m ≤ i → tab (singles ws m) (upd x i b) = tab (singles ws m) x
  | 0, _, _, _, _ => rfl
  | m + 1, x, i, b, h => by
    simp only [singles, tab, List.map_cons, prodL, fac_single] at *
    have := singles_upd ws m x i b (by omega)
    simp only [tab] at this
    rw [this, upd_other x i m b (by omega)]
theorem rest_upd (ws : Nat → C) (f : Cs → Int) : ∀ m (x : Cs) (i : Nat) (b : Bool), i < m → rest ws m f (upd x i b) = rest ws m f x
  | 0, _, _, _, h => absurd h (by omega)
  | m + 1, x, i, b, h => by
    simp only [rest]
    by_cases e : i = m
    · subst e; rw [upd_upd, upd_upd]
    · rw [upd_comm x i m b false e, upd_comm x i m b true e, rest_upd ws f m _ i b (by omega), rest_upd ws f m _ i b (by omega)]
/-- **Once every side has asked itself, every side is a group of one** (all_asked): from any table of n sides, after each side
asks itself once along any direction, the table is the record of n groups of one, each with its direction as its number, times
a number that no asked side's answer changes -/
theorem all_asked (ws : Nat → C) (f : Cs → Int) : ∀ m (x : Cs),
    allAsk ws m f x = tab (singles ws m) x * rest ws m f x ∧ ∀ i b, i < m → rest ws m f (upd x i b) = rest ws m f x
  | 0, x => ⟨by simp [allAsk, singles, tab, prodL, rest], fun i b h => absurd h (by omega)⟩
  | m + 1, x => by
    refine ⟨?_, fun i b h => rest_upd ws f (m + 1) x i b h⟩
    simp only [allAsk, ownT]
    rw [(all_asked ws f m (upd x m false)).1, (all_asked ws f m (upd x m true)).1,
      singles_upd ws m x m false (Nat.le_refl m), singles_upd ws m x m true (Nat.le_refl m)]
    simp only [singles, tab, List.map_cons, prodL, fac_single, rest]
    generalize prodL (List.map (fun G => fac G x) (singles ws m)) = T
    grind
end GroupRun
#print axioms GroupRun.turn_group
#print axioms GroupRun.meet_step
#print axioms GroupRun.leave_step
#print axioms GroupRun.inside_forced
#print axioms GroupRun.run_table
#print axioms GroupRun.all_asked
