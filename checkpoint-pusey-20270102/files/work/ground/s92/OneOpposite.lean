/-! # One opposite, in every frame. Lean 4.15.0, core only. Agent-written, Dec 28, 2026.
Step 112 is about one pair. Here is what holds in every frame, of any size, with silent members or without, for a reading of any kind and in any number of answers. -/
namespace OneOpposite
/-- A frame and a reading of its things. V holds the meanings, B the comparison. S is what the reading can say of a thing, with the meaning among it. `op` says it lasts:
what is said of [s, t] follows from what is said of s and of t. It matters only for s and t that are other. -/
structure Reading where
  V : Type
  add : V → V → V
  B : V → V → Bool
  comm : ∀ a b, add a b = add b a
  back : ∀ a b, add (add a b) b = a
  Bsymm : ∀ x y, B x y = B y x
  Badd : ∀ x y w, B (add x y) w = xor (B x w) (B y w)
  Bself : ∀ x, B x x = false
  S : Type
  m : S → V
  op : S → S → S
  m_op : ∀ s t, B (m s) (m t) = true → m (op s t) = add (m s) (m t)
namespace Reading
variable {R : Reading}
/-- s and t are other -/
def ot (R : Reading) (s t : R.S) : Bool := R.B (R.m s) (R.m t)
theorem ot_symm (s t : R.S) : R.ot s t = R.ot t s := R.Bsymm _ _
theorem ot_self (s : R.S) : R.ot s s = false := R.Bself _
theorem ot_op {s t : R.S} (o : R.ot s t = true) (c : R.S) : R.ot (R.op s t) c = xor (R.ot s c) (R.ot t c) := by
  unfold ot; rw [R.m_op s t o, R.Badd]
theorem ot_op' {s t : R.S} (o : R.ot s t = true) (c : R.S) : R.ot c (R.op s t) = xor (R.ot s c) (R.ot t c) := by rw [ot_symm, ot_op o]
/-- the turn by c, with c on the second side, and with c on the first side (F18) -/
def turn (R : Reading) (c s : R.S) : R.S := if R.ot s c = true then R.op s c else s
def turnFirst (R : Reading) (c s : R.S) : R.S := if R.ot s c = true then R.op c s else s
/-- **The demand:** the turn carries firing to firing, from both sides. -/
structure Carries (R : Reading) : Prop where
  second : ∀ c s t, R.ot s t = true → R.turn c (R.op s t) = R.op (R.turn c s) (R.turn c t)
  first : ∀ c s t, R.ot s t = true → R.turnFirst c (R.op s t) = R.op (R.turnFirst c s) (R.turnFirst c t)
theorem no {b : Bool} (h : b = false) : ¬ b = true := by rw [h]; exact Bool.noConfusion
/-! The demand, case by case: c other to both, or silent to the first, or silent to the second. -/
theorem both (h : R.Carries) {s t c : R.S} (o : R.ot s t = true) (a : R.ot s c = true) (b : R.ot t c = true) : R.op (R.op s c) (R.op t c) = R.op s t := by
  have k := h.second c s t o; unfold turn at k; rw [if_neg (no (by rw [ot_op o, a, b]; rfl)), if_pos a, if_pos b] at k; exact k.symm
theorem sil1 (h : R.Carries) {s t c : R.S} (o : R.ot s t = true) (a : R.ot s c = false) (b : R.ot t c = true) : R.op s (R.op t c) = R.op (R.op s t) c := by
  have k := h.second c s t o; unfold turn at k; rw [if_pos (by rw [ot_op o, a, b]; rfl), if_neg (no a), if_pos b] at k; exact k.symm
theorem sil2 (h : R.Carries) {s t c : R.S} (o : R.ot s t = true) (a : R.ot s c = true) (b : R.ot t c = false) : R.op (R.op s c) t = R.op (R.op s t) c := by
  have k := h.second c s t o; unfold turn at k; rw [if_pos (by rw [ot_op o, a, b]; rfl), if_pos a, if_neg (no b)] at k; exact k.symm
theorem both' (h : R.Carries) {s t c : R.S} (o : R.ot s t = true) (a : R.ot s c = true) (b : R.ot t c = true) : R.op (R.op c s) (R.op c t) = R.op s t := by
  have k := h.first c s t o; unfold turnFirst at k; rw [if_neg (no (by rw [ot_op o, a, b]; rfl)), if_pos a, if_pos b] at k; exact k.symm
theorem sil1' (h : R.Carries) {s t c : R.S} (o : R.ot s t = true) (a : R.ot s c = false) (b : R.ot t c = true) : R.op s (R.op c t) = R.op c (R.op s t) := by
  have k := h.first c s t o; unfold turnFirst at k; rw [if_pos (by rw [ot_op o, a, b]; rfl), if_neg (no a), if_pos b] at k; exact k.symm
theorem sil2' (h : R.Carries) {s t c : R.S} (o : R.ot s t = true) (a : R.ot s c = true) (b : R.ot t c = false) : R.op (R.op c s) t = R.op c (R.op s t) := by
  have k := h.first c s t o; unfold turnFirst at k; rw [if_pos (by rw [ot_op o, a, b]; rfl), if_pos a, if_neg (no b)] at k; exact k.symm
/-- [[s, t], s] = [s, [t, s]] -/
theorem slide (h : R.Carries) {s t : R.S} (o : R.ot s t = true) : R.op s (R.op t s) = R.op (R.op s t) s := sil1 h o (ot_self s) (by rw [ot_symm]; exact o)
/-- what [t, [s, t]] is compared with: the same as s -/
theorem ot_round {s t : R.S} (o : R.ot s t = true) (c : R.S) : R.ot (R.op t (R.op s t)) c = R.ot s c := by
  have a : R.ot t (R.op s t) = true := by rw [ot_op' o, o, ot_self]; rfl
  rw [ot_op a, ot_op o]; cases R.ot s c <;> cases R.ot t c <;> rfl
/-- **1. [t, [s, t]] fires like s,** with every r, on both sides, in every frame. -/
theorem round_alike (h : R.Carries) {s t : R.S} (o : R.ot s t = true) (r : R.S) (n : R.ot r s = true) :
    R.op r (R.op t (R.op s t)) = R.op r s ∧ R.op (R.op t (R.op s t)) r = R.op s r := by
  have o' : R.ot t s = true := by rw [ot_symm]; exact o
  have tz : R.ot t (R.op s t) = true := by rw [ot_op' o, o, ot_self]; rfl
  have near : ∀ r, R.ot r s = true → R.ot r t = true → R.op r (R.op t (R.op s t)) = R.op r s ∧ R.op (R.op t (R.op s t)) r = R.op s r := fun r n e => by
    have rz : R.ot r (R.op s t) = false := by rw [ot_op' o, ot_symm s r, ot_symm t r, n, e]; rfl
    have ts : R.ot t (R.op t s) = true := by rw [ot_op' o', ot_self, o]; rfl
    have rs : R.ot r (R.op t s) = false := by rw [ot_op' o', ot_symm s r, ot_symm t r, n, e]; rfl
    constructor
    · rw [sil1 h e rz tz]; exact both h n e o
    · rw [slide h o', sil2' h (s := t) (t := r) (c := R.op t s) (by rw [ot_symm]; exact e) ts rs]
      exact both' h (by rw [ot_symm]; exact n) o (e)
  cases e : R.ot r t with
  | true => exact near r n e
  | false =>
    have rz : R.ot r (R.op s t) = true := by rw [ot_op' o, ot_symm s r, ot_symm t r, n, e]; rfl
    have sz : R.ot s (R.op s t) = true := by rw [ot_op' o, ot_self, o']; rfl
    have wz : R.ot (R.op t (R.op s t)) (R.op s t) = true := by rw [ot_round o]; exact sz
    have wr : R.ot (R.op t (R.op s t)) r = true := by rw [ot_round o, ot_symm]; exact n
    have k := (near (R.op s t) (by rw [ot_symm]; exact sz) (by rw [ot_symm]; exact tz)).2
    constructor
    · rw [← both h (s := r) (t := R.op t (R.op s t)) (c := R.op s t) (by rw [ot_symm]; exact wr) rz wz, k, both h n rz sz]
    · rw [← both h (s := R.op t (R.op s t)) (t := r) (c := R.op s t) wr wz rz, k, both h (by rw [ot_symm]; exact n) sz rz]
/-- a thing comes back when [c, [s, c]] = s for every c that it fires with -/
def Back (R : Reading) (s : R.S) : Prop := ∀ c, R.ot c s = true → R.op c (R.op s c) = s
/-- **2. Nothing is lost on what is made,** in every frame. -/
theorem made_comes_back (h : R.Carries) {s t : R.S} (o : R.ot s t = true) : R.Back (R.op s t) := fun c n => by
  rw [ot_op' o] at n
  have o' : R.ot t s = true := by rw [ot_symm]; exact o
  cases a : R.ot s c with
  | true =>
    have b : R.ot t c = false := by rw [a] at n; revert n; cases R.ot t c <;> simp
    have cs : R.ot c s = true := by rw [ot_symm]; exact a
    have cu : R.ot c (R.op s c) = true := by rw [ot_op' a, a, ot_self]; rfl
    have ut : R.ot (R.op s c) t = true := by rw [ot_op a, o, ot_symm c t, b]; rfl
    rw [← sil2 h o a b, sil1 h cu (by rw [ot_symm]; exact b) ut]
    exact (round_alike h a t o').2
  | false =>
    have b : R.ot t c = true := by rw [a] at n; revert n; cases R.ot t c <;> simp
    have su : R.ot s (R.op t c) = true := by rw [ot_op' b, o', ot_symm c s, a]; rfl
    have uc : R.ot (R.op t c) c = true := by rw [ot_op b, b, ot_self]; rfl
    rw [← sil1 h o a b, ← sil1' h su a uc]
    exact (round_alike h b s o).1
/-- the second maker is given back -/
theorem keeps_second (h : R.Carries) {s t t' : R.S} (b : R.Back t) (b' : R.Back t') (o : R.ot s t = true) (o' : R.ot s t' = true) (e : R.op s t = R.op s t') : t = t' := by
  rw [← b s o, ← b' s o', slide h o, slide h o', e]
/-- s turned twice by t -/
def twice (R : Reading) (s t : R.S) : R.S := R.op (R.op s t) t
/-- [s, t] turned twice, by t, by s, or by any c that is silent to t and other to s, is [t, s] -/
theorem twice_swaps (h : R.Carries) {s t : R.S} (o : R.ot s t = true) :
    R.twice (R.op s t) t = R.op t s ∧ R.twice (R.op s t) s = R.op t s ∧ ∀ c, R.ot s c = true → R.ot t c = false → R.twice (R.op s t) c = R.op t s := by
  have o' : R.ot t s = true := by rw [ot_symm]; exact o
  have cb := made_comes_back h o'
  -- one fact for c = t and for c silent to t: [[s, t], c] = [c, [t, s]]
  have key : ∀ c, R.ot s c = true → R.ot (R.op s t) c = true → R.op (R.op s t) c = R.op c (R.op t s) → R.twice (R.op s t) c = R.op t s := fun c a e k => by
    have pc : R.ot c (R.op t s) = true := by rw [ot_op' o', ← Bool.xor_comm]; rw [ot_op o] at e; exact e
    unfold twice; rw [k, ← slide h pc]; exact cb c pc
  refine ⟨key t o (by rw [ot_op o, o, ot_self]; rfl) ?_, ?_, fun c a b => key c a (by rw [ot_op o, a, b]; rfl) ?_⟩
  · -- turn both of [s, t] and t by s
    have p1 : R.ot (R.op s t) s = true := by rw [ot_op o, ot_self, o']; rfl
    have p2 : R.ot (R.op s t) t = true := by rw [ot_op o, o, ot_self]; rfl
    rw [← both h p2 p1 o', ← slide h o]
    exact (round_alike h o' (R.op t s) (by rw [ot_op o', ot_self, o]; rfl)).2
  · have p : R.ot s (R.op t s) = true := by rw [ot_op' o', o', ot_self]; rfl
    unfold twice; rw [← slide h o, ← slide h p]; exact cb s p
  · -- turn both of [s, c] and t by s
    have q1 : R.ot (R.op s c) t = true := by rw [ot_op a, o, ot_symm c t, b]; rfl
    have q2 : R.ot (R.op s c) s = true := by rw [ot_op a, ot_self, ot_symm c s, a]; rfl
    have a' : R.ot c s = true := by rw [ot_symm]; exact a
    rw [← sil2 h o a b, ← both h q1 q2 o', ← slide h a]
    exact (round_alike h a' (R.op t s) (by rw [ot_op o', ot_symm t c, ot_symm s c]; rw [ot_symm t c] at b; rw [a', b]; rfl)).2
/-- **3. One opposite.** In every frame, a made thing turned twice gives the same, whichever item it is turned by. -/
theorem one_opposite (h : R.Carries) {s : R.S} (b : R.Back s) {t c : R.S} (ot1 : R.ot s t = true) (oc : R.ot s c = true) : R.twice s t = R.twice s c := by
  -- for t and c silent
  have sil : ∀ t c, R.ot s t = true → R.ot s c = true → R.ot t c = false → R.twice s t = R.twice s c := fun t c a d e => by
    have ta : R.ot t s = true := by rw [ot_symm]; exact a
    have r : R.op (R.op t s) t = s := by rw [← slide h ta]; exact b t ta
    have o1 : R.ot (R.op t s) t = true := by rw [ot_op ta, ot_self, a]; rfl
    have o2 : R.ot (R.op t s) c = true := by rw [ot_op ta, e, d]; rfl
    have k := twice_swaps h o1
    have k3 := k.2.2 c o2 e
    rw [r] at k k3; rw [k.1, k3]
  cases e : R.ot t c with
  | false => exact sil t c ot1 oc e
  | true =>
    -- [t, s] is silent to c
    have ta : R.ot t s = true := by rw [ot_symm]; exact ot1
    have r : R.op (R.op t s) t = s := by rw [← slide h ta]; exact b t ta
    have o1 : R.ot (R.op t s) t = true := by rw [ot_op ta, ot_self, ot1]; rfl
    have k := twice_swaps h o1
    rw [r] at k
    rw [k.1, ← k.2.1]
    exact sil _ c (by rw [ot_op' ta, ta, ot_self]; rfl) oc (by rw [ot_op ta, e, oc]; rfl)
/-- **4.** [s, t] and [t, s] are each other's opposite, in every frame, and the opposite of the opposite is the thing. -/
theorem makers_swapped (h : R.Carries) {s t c : R.S} (o : R.ot s t = true) (n : R.ot (R.op s t) c = true) :
    R.twice (R.op s t) c = R.op t s ∧ R.twice (R.twice (R.op s t) c) c = R.op s t := by
  have o' : R.ot t s = true := by rw [ot_symm]; exact o
  have a : R.twice (R.op s t) c = R.op t s := by
    rw [one_opposite h (made_comes_back h o) n (c := t) (by rw [ot_op o, o, ot_self]; rfl)]; exact (twice_swaps h o).1
  refine ⟨a, ?_⟩
  rw [a, one_opposite h (made_comes_back h o') (c := s) (by rw [ot_op o', ← Bool.xor_comm]; rw [ot_op o] at n; exact n) (by rw [ot_op o', o', ot_self]; rfl)]
  exact (twice_swaps h o').1
end Reading
end OneOpposite
#print axioms OneOpposite.Reading.round_alike
#print axioms OneOpposite.Reading.made_comes_back
#print axioms OneOpposite.Reading.keeps_second
#print axioms OneOpposite.Reading.one_opposite
#print axioms OneOpposite.Reading.makers_swapped
