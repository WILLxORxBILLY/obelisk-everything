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
/-- **4b. Four times is nothing, always.** In every frame, a made thing turned four times by the same item is the thing again (CHAIN step 122). -/
theorem four_times (h : R.Carries) {s c : R.S} (b : R.Back s) (o : R.ot s c = true) : R.turn c (R.turn c (R.turn c (R.turn c s))) = s := by
  have o' : R.ot c s = true := by rw [ot_symm]; exact o
  have o1 : R.ot (R.op s c) c = true := by rw [ot_op o, o, ot_self]; rfl
  have o2 : R.ot (R.op (R.op s c) c) c = true := by rw [ot_op o1, o1, ot_self]; rfl
  have o3 : R.ot (R.op (R.op (R.op s c) c) c) c = true := by rw [ot_op o2, o2, ot_self]; rfl
  have oc : R.ot c (R.op s c) = true := by rw [ot_symm]; exact o1
  -- s itself is made: s = [c, [s, c]]
  have m := makers_swapped h oc (c := c) (by rw [b c o']; exact o)
  rw [b c o'] at m
  unfold turn; rw [if_pos o, if_pos o1, if_pos o2, if_pos o3]; exact m.2
/-! ## All the way round (CHAIN step 126) -/
/-- **4c.** In every frame: any thing s, a start item too, turned four times by c, is [c, [s, c]]. That fires like s, on both sides, with everything. If s is made it is s. So going
all the way round changes nothing but this: what comes back is made. -/
theorem all_the_way_round (h : R.Carries) {s c : R.S} (o : R.ot s c = true) :
    R.turn c (R.turn c (R.turn c (R.turn c s))) = R.op c (R.op s c) ∧
    (∀ r, R.ot r s = true → R.op r (R.op c (R.op s c)) = R.op r s ∧ R.op (R.op c (R.op s c)) r = R.op s r) ∧ (R.Back s → R.op c (R.op s c) = s) := by
  have o' : R.ot c s = true := by rw [ot_symm]; exact o
  have o1 : R.ot (R.op s c) c = true := by rw [ot_op o, o, ot_self]; rfl
  have o2 : R.ot (R.op (R.op s c) c) c = true := by rw [ot_op o1, o1, ot_self]; rfl
  have oc : R.ot c (R.op s c) = true := by rw [ot_symm]; exact o1
  have cp : R.ot (R.op c (R.op s c)) c = true := by rw [ot_round o]; exact o
  refine ⟨?_, fun r n => round_alike h o r n, fun b => b c o'⟩
  -- the copy [c, [s, c]] is made, so four turns bring it back; and its first turn is that of s
  have k := (makers_swapped h oc (c := c) cp).2
  have e : R.op (R.op c (R.op s c)) c = R.op s c := (round_alike h o c o').2
  unfold turn
  rw [if_pos o, if_pos o1, if_pos o2, if_pos (show R.ot (R.op (R.op (R.op s c) c) c) c = true by rw [ot_op o2, o2, ot_self]; rfl)]
  unfold twice at k; rw [e] at k; exact k
/-! ## The demand in one line (CHAIN step 124) -/
/-- **A third that goes into both makers drops out.** For s, t and c each other to the other two: [[s, c], [t, c]] and [[c, s], [c, t]] are read as [s, t]. -/
structure DropsOut (R : Reading) : Prop where
  second : ∀ s t c, R.ot s t = true → R.ot s c = true → R.ot t c = true → R.op (R.op s c) (R.op t c) = R.op s t
  first : ∀ s t c, R.ot s t = true → R.ot s c = true → R.ot t c = true → R.op (R.op c s) (R.op c t) = R.op s t
theorem flip {s t : R.S} (o : R.ot s t = true) : R.ot t s = true := by rw [ot_symm]; exact o
/-- what is made of a and b is other to a and to b -/
theorem oL {a b : R.S} (o : R.ot a b = true) : R.ot (R.op a b) a = true := by rw [ot_op o, ot_self, flip o]; rfl
theorem oR {a b : R.S} (o : R.ot a b = true) : R.ot (R.op a b) b = true := by rw [ot_op o, ot_self, o]; rfl
namespace DropsOut
variable (h : R.DropsOut) {a b : R.S} (o : R.ot a b = true)
include h o
theorem f1 : R.op (R.op a b) (R.op (R.op a b) b) = R.op a (R.op a b) := h.second a (R.op a b) b (flip (oL o)) o (oR o)
theorem f2 : R.op (R.op a (R.op a b)) (R.op a b) = R.op (R.op a b) b := h.first (R.op a b) b a (oR o) (oL o) (flip o)
theorem f3 : R.op (R.op (R.op a b) b) (R.op a b) = R.op (R.op a b) a := h.second (R.op a b) a b (oL o) (oR o) o
theorem f4 : R.op (R.op a b) (R.op a (R.op a b)) = R.op b (R.op a b) := h.first b (R.op a b) a (flip (oR o)) (flip o) (oL o)
theorem uv : R.op (R.op a (R.op a b)) (R.op (R.op a b) b) = R.op b a := by
  have k := f2 h (a := R.op a b) (b := R.op (R.op a b) b) (flip (oL (oR o)))
  rw [f1 h o, f4 h o] at k
  rw [← k]; exact h.second b a (R.op a b) (flip o) (flip (oR o)) (flip (oL o))
theorem vu : R.op (R.op (R.op a b) b) (R.op a (R.op a b)) = R.op a b := by
  have k := f4 h (a := R.op a b) (b := R.op (R.op a b) b) (flip (oL (oR o)))
  rw [f1 h o, f4 h o] at k
  rw [← k]; exact h.second a b (R.op a b) o (flip (oL o)) (flip (oR o))
omit h in
theorem ouz : R.ot (R.op a (R.op a b)) (R.op a b) = true := oR (flip (oL o))
theorem wu : R.op (R.op b a) (R.op a (R.op a b)) = R.op (R.op a b) b := by
  have k := f3 h (a := R.op a b) (b := R.op (R.op a b) b) (flip (oL (oR o)))
  rw [f1 h o, uv h o, f2 h o] at k; exact k
theorem vw : R.op (R.op (R.op a b) b) (R.op b a) = R.op a (R.op a b) := by
  have k := f4 h (ouz o)
  rw [f2 h o, uv h o, f1 h o] at k; exact k
theorem wv : R.op (R.op b a) (R.op (R.op a b) b) = R.op (R.op (R.op a b) b) (R.op a b) := by
  have k := f2 h (ouz o)
  rw [f2 h o, uv h o] at k; exact k
/-- [a, [a, b]] = [[b, a], a] -/
theorem neg : R.op a (R.op a b) = R.op (R.op b a) a := by
  have o' := flip o
  have t : R.op (R.op (R.op b a) a) a = R.op a b := by
    have k := f2 h (oR o'); rw [f1 h o', uv h o'] at k; exact k.symm
  have va : R.ot (R.op (R.op b a) a) a = true := oR (oR o')
  have vz : R.ot (R.op (R.op b a) a) (R.op a b) = true := by rw [ot_op (oR o'), ot_op o', ot_op' o, ot_op' o, ot_self, ot_self, o, o']; rfl
  rw [← h.first a (R.op a b) (R.op (R.op b a) a) (flip (oL o)) (flip va) (flip vz), t, vw h o', wu h o']
/-- [[b, a], b] = [b, [a, b]] -/
theorem slides : R.op (R.op b a) b = R.op b (R.op a b) := by
  have o' := flip o
  rw [← f3 h o', ← neg h o, ← f4 h o]
  have k := wv h o'; rw [← neg h o] at k; exact k.symm
/-- [[a, b], [[a, b], a]] = [[a, b], b] -/
theorem wP : R.op (R.op a b) (R.op (R.op a b) a) = R.op (R.op a b) b := by
  have o2 : R.ot (R.op (R.op a b) b) (R.op a (R.op a b)) = true := by rw [ot_op (oR o), ot_op o, ot_op' (flip (oL o)), ot_op' (flip (oL o)), ot_self, oL o, oR o, o]; rfl
  have k := f4 h o2
  rw [vu h o, f3 h o, f2 h o] at k; exact k
/-- [b, [a, b]] fired with b is [a, b] -/
theorem Pb : R.op (R.op b (R.op a b)) b = R.op a b := by
  have o' := flip o
  have k := f2 h (oL o')
  rw [wP h o', ← neg h o, slides h o] at k
  rw [← k]; exact h.second a b (R.op a b) o (flip (oL o)) (flip (oR o))
/-- [b, [a, b]] fires like a -/
theorem like (r : R.S) (n : R.ot r a = true) : R.op r (R.op b (R.op a b)) = R.op r a ∧ R.op (R.op b (R.op a b)) r = R.op a r := by
  have o' := flip o
  have oP : ∀ c, R.ot (R.op b (R.op a b)) c = R.ot a c := ot_round o
  have near : ∀ r, R.ot r a = true → R.ot r b = true → R.op r (R.op b (R.op a b)) = R.op r a ∧ R.op (R.op b (R.op a b)) r = R.op a r := fun r n e => by
    have Pr : R.ot (R.op b (R.op a b)) r = true := by rw [oP]; exact flip n
    have PB : R.ot (R.op b (R.op a b)) b = true := by rw [oP]; exact o
    constructor
    · rw [← h.second r (R.op b (R.op a b)) b (flip Pr) e PB, Pb h o, h.second r a b n e o]
    · rw [← h.second (R.op b (R.op a b)) r b Pr PB e, Pb h o, h.second a r b (flip n) o e]
  cases e : R.ot r b with
  | true => exact near r n e
  | false =>
    have rz : R.ot r (R.op a b) = true := by rw [ot_op' o, ot_symm a r, ot_symm b r, n, e]; rfl
    have az := flip (oL o)
    have Pr : R.ot (R.op b (R.op a b)) r = true := by rw [oP]; exact flip n
    have PZ : R.ot (R.op b (R.op a b)) (R.op a b) = true := by rw [oP]; exact az
    have k := (near (R.op a b) (oL o) (oR o)).2
    constructor
    · rw [← h.second r (R.op b (R.op a b)) (R.op a b) (flip Pr) rz PZ, k, h.second r a (R.op a b) n rz az]
    · rw [← h.second (R.op b (R.op a b)) r (R.op a b) Pr PZ rz, k, h.second a r (R.op a b) (flip n) az rz]
end DropsOut
/-- the case "c silent to the first maker", from the one line -/
theorem DropsOut.sil1 (h : R.DropsOut) {s t c : R.S} (o : R.ot s t = true) (a : R.ot s c = false) (b : R.ot t c = true) : R.op s (R.op t c) = R.op (R.op s t) c := by
  have b' := flip b
  have k := h.second s (R.op t c) t (by rw [ot_op' b, flip o, ot_symm c s, a]; rfl) o (oL b)
  rw [← k, DropsOut.slides h b']
  exact (DropsOut.like h b' (R.op s t) (by rw [ot_op o, a, b]; rfl)).1
/-- two makers of one side, silent to each other: [[t, s], c] = [s, [c, t]] -/
theorem DropsOut.over (h : R.DropsOut) {s t c : R.S} (o : R.ot t s = true) (a : R.ot s c = false) (b : R.ot t c = true) : R.op (R.op t s) c = R.op s (R.op c t) := by
  have b' := flip b
  rw [← (DropsOut.like h b' (R.op t s) (by rw [ot_op o, a, b]; rfl)).1]
  exact h.first s (R.op c t) t (by rw [ot_op' b', ot_symm c s, a, o]; rfl) (flip o) (oR b')
/-- the case "c silent to the second maker" -/
theorem DropsOut.sil2 (h : R.DropsOut) {t s c : R.S} (o : R.ot t s = true) (a : R.ot s c = false) (b : R.ot t c = true) : R.op (R.op t s) c = R.op (R.op t c) s := by
  have o' := flip o
  have b' := flip b
  have a' : R.ot c s = false := by rw [ot_symm]; exact a
  have ts : R.ot (R.op s t) s = true := oL o'
  have cst : R.ot c (R.op s t) = true := by rw [ot_op' o', a, b]; rfl
  have m1 : R.ot (R.op c (R.op s t)) s = true := by rw [ot_op cst, a', ts]; rfl
  have w : R.ot (R.op t c) s = true := by rw [ot_op b, o, a']; rfl
  have sw : R.ot s (R.op t c) = true := flip w
  rw [DropsOut.over h o a b]
  -- [c, t] = [c, [s, [t, s]]] = [c, [[s, t], s]] = [[c, [s, t]], s]
  rw [← (DropsOut.like h o c b').1, ← DropsOut.slides h o, DropsOut.sil1 h cst a' ts, DropsOut.sil1 h (flip m1) (ot_self s) m1]
  -- [c, [s, t]] = [[t, c], [t, [s, t]]] = [[t, c], s]
  have e : R.op c (R.op s t) = R.op (R.op t c) s := by
    rw [← h.first c (R.op s t) t cst b' (oR o')]; exact (DropsOut.like h o' (R.op t c) w).1
  rw [e]; exact (DropsOut.like h w s sw).2
/-- **8. The one line is the whole demand,** in every frame. -/
theorem drops_out_is_enough (h : R.DropsOut) : R.Carries := by
  constructor
  · intro c s t o
    unfold turn; rw [ot_op o]
    cases a : R.ot s c <;> cases b : R.ot t c
    · rfl
    · exact (DropsOut.sil1 h o a b).symm
    · exact DropsOut.sil2 h o b a
    · exact (h.second s t c o a b).symm
  · intro c s t o
    unfold turnFirst; rw [ot_op o]
    cases a : R.ot s c <;> cases b : R.ot t c
    · rfl
    · show R.op c (R.op s t) = R.op s (R.op c t)
      have o' := flip o
      have a' : R.ot c s = false := by rw [ot_symm]; exact a
      rw [← DropsOut.over h (s := s) (t := t) (c := c) o' a b, DropsOut.sil2 h o' a b, DropsOut.over h (s := c) (t := t) (c := s) b a' o']
    · exact DropsOut.sil1 h (flip a) (by rw [ot_symm]; exact b) o
    · exact (h.first s t c o a b).symm
/-- and the other way round -/
theorem carries_drops_out (h : R.Carries) : R.DropsOut := ⟨fun _ _ _ o a b => both h o a b, fun _ _ _ o a b => both' h o a b⟩
end Reading
/-! ## The demand is met in every frame: by the sign -/
/-- a frame with its charge q, and a rule β that gives the sign that order leaves (step 100: every frame has one) -/
structure Signed where
  V : Type
  add : V → V → V
  B : V → V → Bool
  q : V → Bool
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  back : ∀ a b, add (add a b) b = a
  Bsymm : ∀ x y, B x y = B y x
  Badd : ∀ x y w, B (add x y) w = xor (B x w) (B y w)
  Bself : ∀ x, B x x = false
  charge : ∀ x y, q (add x y) = xor (xor (q x) (q y)) (B x y)
  β : V → V → Bool
  l : ∀ x y w, β (add x y) w = xor (β x w) (β y w)
  r : ∀ x y w, β w (add x y) = xor (β w x) (β w y)
  cmp : ∀ x y, xor (β x y) (β y x) = B x y
  sq : ∀ x, β x x = q x
variable (W : Signed)
/-- the charged meanings, each with a sign -/
def Signed.T : Type := { p : W.V × Bool // W.q p.1 = true }
def Signed.fire (s t : W.T) : W.T :=
  if o : W.B s.1.1 t.1.1 = true then ⟨(W.add s.1.1 t.1.1, xor (xor s.1.2 t.1.2) (W.β s.1.1 t.1.1)), by show W.q (W.add _ _) = true; rw [W.charge, s.2, t.2, o]; rfl⟩ else s
theorem Signed.fire_val (s t : W.T) (o : W.B s.1.1 t.1.1 = true) : (W.fire s t).1 = (W.add s.1.1 t.1.1, xor (xor s.1.2 t.1.2) (W.β s.1.1 t.1.1)) := by
  unfold Signed.fire; rw [dif_pos o]
def Signed.reading : Reading where
  V := W.V
  add := W.add
  B := W.B
  comm := W.comm
  back := W.back
  Bsymm := W.Bsymm
  Badd := W.Badd
  Bself := W.Bself
  S := W.T
  m := fun s => s.1.1
  op := W.fire
  m_op := fun s t o => congrArg Prod.fst (W.fire_val s t o)
/-- **5.** The sign meets the demand in every frame, from both sides. -/
theorem the_sign_meets_it : W.reading.Carries := by
  have add4 : ∀ p r a, W.add (W.add p a) (W.add r a) = W.add p r := fun p r a => by
    rw [W.comm r a, ← W.assoc, W.back]
  have add4' : ∀ p r a, W.add (W.add a p) (W.add a r) = W.add p r := fun p r a => by rw [W.comm a p, W.comm a r, add4]
  have swap : ∀ p r a, W.add (W.add p a) r = W.add (W.add p r) a := fun p r a => by rw [W.assoc, W.comm a r, ← W.assoc]
  constructor
  · intro c s t (o : W.B s.1.1 t.1.1 = true)
    have cc := W.sq c.1.1; rw [c.2] at cc
    have x1 := W.cmp t.1.1 c.1.1
    have st : (W.fire s t).1 = _ := W.fire_val s t o
    have mst : W.B (W.fire s t).1.1 c.1.1 = xor (W.B s.1.1 c.1.1) (W.B t.1.1 c.1.1) := by rw [st]; exact W.Badd _ _ _
    unfold Reading.turn; apply Subtype.ext
    show (if W.B (W.fire s t).1.1 c.1.1 = true then W.fire (W.fire s t) c else W.fire s t).1 =
      (W.fire (if W.B s.1.1 c.1.1 = true then W.fire s c else s) (if W.B t.1.1 c.1.1 = true then W.fire t c else t)).1
    cases a : W.B s.1.1 c.1.1 <;> cases b : W.B t.1.1 c.1.1
    · rw [if_neg (by rw [mst, a, b]; decide), if_neg (by decide), if_neg (by decide)]
    · have n : W.B (W.fire s t).1.1 c.1.1 = true := by rw [mst, a, b]; rfl
      have n' : W.B s.1.1 (W.fire t c).1.1 = true := by rw [W.fire_val t c b]; show W.B _ (W.add _ _) = _; rw [W.Bsymm, W.Badd, W.Bsymm t.1.1, o, W.Bsymm c.1.1, a]; rfl
      rw [if_pos n, if_neg (by decide), if_pos rfl, W.fire_val _ _ n, W.fire_val _ _ n', st, W.fire_val t c b]
      refine Prod.ext (W.assoc _ _ _) ?_
      show xor (xor (xor (xor s.1.2 t.1.2) (W.β s.1.1 t.1.1)) c.1.2) (W.β (W.add s.1.1 t.1.1) c.1.1) = xor (xor s.1.2 (xor (xor t.1.2 c.1.2) (W.β t.1.1 c.1.1))) (W.β s.1.1 (W.add t.1.1 c.1.1))
      rw [W.l, W.r]
      cases s.1.2 <;> cases t.1.2 <;> cases c.1.2 <;> cases W.β s.1.1 t.1.1 <;> cases W.β s.1.1 c.1.1 <;> cases W.β t.1.1 c.1.1 <;> rfl
    · have n : W.B (W.fire s t).1.1 c.1.1 = true := by rw [mst, a, b]; rfl
      have n' : W.B (W.fire s c).1.1 t.1.1 = true := by rw [W.fire_val s c a]; show W.B (W.add _ _) _ = _; rw [W.Badd, o, W.Bsymm c.1.1, b]; rfl
      rw [if_pos n, if_pos rfl, if_neg (by decide), W.fire_val _ _ n, W.fire_val _ _ n', st, W.fire_val s c a]
      refine Prod.ext (swap _ _ _).symm ?_
      show xor (xor (xor (xor s.1.2 t.1.2) (W.β s.1.1 t.1.1)) c.1.2) (W.β (W.add s.1.1 t.1.1) c.1.1) = xor (xor (xor (xor s.1.2 c.1.2) (W.β s.1.1 c.1.1)) t.1.2) (W.β (W.add s.1.1 c.1.1) t.1.1)
      rw [W.l, W.l]; rw [b] at x1; revert x1
      cases s.1.2 <;> cases t.1.2 <;> cases c.1.2 <;> cases W.β s.1.1 t.1.1 <;> cases W.β s.1.1 c.1.1 <;> cases W.β t.1.1 c.1.1 <;> cases W.β c.1.1 t.1.1 <;> decide
    · have n' : W.B (W.fire s c).1.1 (W.fire t c).1.1 = true := by
        rw [W.fire_val s c a, W.fire_val t c b]; show W.B (W.add _ _) (W.add _ _) = _
        rw [W.Badd, W.Bsymm s.1.1, W.Bsymm c.1.1, W.Badd, W.Badd, W.Bsymm t.1.1 s.1.1, o, W.Bsymm c.1.1 s.1.1, a, b, W.Bself]; rfl
      rw [if_neg (by rw [mst, a, b]; decide), if_pos rfl, if_pos rfl, W.fire_val _ _ n', st, W.fire_val s c a, W.fire_val t c b]
      refine Prod.ext (add4 _ _ _).symm ?_
      show xor (xor s.1.2 t.1.2) (W.β s.1.1 t.1.1) = xor (xor (xor (xor s.1.2 c.1.2) (W.β s.1.1 c.1.1)) (xor (xor t.1.2 c.1.2) (W.β t.1.1 c.1.1))) (W.β (W.add s.1.1 c.1.1) (W.add t.1.1 c.1.1))
      rw [W.l, W.r, W.r, cc]; rw [b] at x1; revert x1
      cases s.1.2 <;> cases t.1.2 <;> cases c.1.2 <;> cases W.β s.1.1 t.1.1 <;> cases W.β s.1.1 c.1.1 <;> cases W.β t.1.1 c.1.1 <;> cases W.β c.1.1 t.1.1 <;> decide
  · intro c s t (o : W.B s.1.1 t.1.1 = true)
    have cc := W.sq c.1.1; rw [c.2] at cc
    have x1 := W.cmp s.1.1 c.1.1
    have st : (W.fire s t).1 = _ := W.fire_val s t o
    have mst : W.B (W.fire s t).1.1 c.1.1 = xor (W.B s.1.1 c.1.1) (W.B t.1.1 c.1.1) := by rw [st]; exact W.Badd _ _ _
    unfold Reading.turnFirst; apply Subtype.ext
    show (if W.B (W.fire s t).1.1 c.1.1 = true then W.fire c (W.fire s t) else W.fire s t).1 =
      (W.fire (if W.B s.1.1 c.1.1 = true then W.fire c s else s) (if W.B t.1.1 c.1.1 = true then W.fire c t else t)).1
    cases a : W.B s.1.1 c.1.1 <;> cases b : W.B t.1.1 c.1.1
    · rw [if_neg (by rw [mst, a, b]; decide), if_neg (by decide), if_neg (by decide)]
    · have b' : W.B c.1.1 t.1.1 = true := by rw [W.Bsymm]; exact b
      have n : W.B (W.fire s t).1.1 c.1.1 = true := by rw [mst, a, b]; rfl
      have n2 : W.B c.1.1 (W.fire s t).1.1 = true := by rw [W.Bsymm]; exact n
      have n' : W.B s.1.1 (W.fire c t).1.1 = true := by rw [W.fire_val c t b']; show W.B _ (W.add _ _) = _; rw [W.Bsymm, W.Badd, W.Bsymm t.1.1, o, W.Bsymm c.1.1, a]; rfl
      rw [if_pos n, if_neg (by decide), if_pos rfl, W.fire_val _ _ n2, W.fire_val _ _ n', st, W.fire_val c t b']
      refine Prod.ext (show W.add c.1.1 (W.add s.1.1 t.1.1) = W.add s.1.1 (W.add c.1.1 t.1.1) by rw [← W.assoc, W.comm c.1.1 s.1.1, W.assoc]) ?_
      show xor (xor c.1.2 (xor (xor s.1.2 t.1.2) (W.β s.1.1 t.1.1))) (W.β c.1.1 (W.add s.1.1 t.1.1)) = xor (xor s.1.2 (xor (xor c.1.2 t.1.2) (W.β c.1.1 t.1.1))) (W.β s.1.1 (W.add c.1.1 t.1.1))
      rw [W.r, W.r]; rw [a] at x1; revert x1
      cases s.1.2 <;> cases t.1.2 <;> cases c.1.2 <;> cases W.β s.1.1 t.1.1 <;> cases W.β s.1.1 c.1.1 <;> cases W.β c.1.1 s.1.1 <;> cases W.β c.1.1 t.1.1 <;> decide
    · have a' : W.B c.1.1 s.1.1 = true := by rw [W.Bsymm]; exact a
      have n : W.B (W.fire s t).1.1 c.1.1 = true := by rw [mst, a, b]; rfl
      have n2 : W.B c.1.1 (W.fire s t).1.1 = true := by rw [W.Bsymm]; exact n
      have n' : W.B (W.fire c s).1.1 t.1.1 = true := by rw [W.fire_val c s a']; show W.B (W.add _ _) _ = _; rw [W.Badd, o, W.Bsymm c.1.1, b]; rfl
      rw [if_pos n, if_pos rfl, if_neg (by decide), W.fire_val _ _ n2, W.fire_val _ _ n', st, W.fire_val c s a']
      refine Prod.ext (W.assoc _ _ _).symm ?_
      show xor (xor c.1.2 (xor (xor s.1.2 t.1.2) (W.β s.1.1 t.1.1))) (W.β c.1.1 (W.add s.1.1 t.1.1)) = xor (xor (xor (xor c.1.2 s.1.2) (W.β c.1.1 s.1.1)) t.1.2) (W.β (W.add c.1.1 s.1.1) t.1.1)
      rw [W.r, W.l]
      cases s.1.2 <;> cases t.1.2 <;> cases c.1.2 <;> cases W.β s.1.1 t.1.1 <;> cases W.β c.1.1 s.1.1 <;> cases W.β c.1.1 t.1.1 <;> rfl
    · have a' : W.B c.1.1 s.1.1 = true := by rw [W.Bsymm]; exact a
      have b' : W.B c.1.1 t.1.1 = true := by rw [W.Bsymm]; exact b
      have n' : W.B (W.fire c s).1.1 (W.fire c t).1.1 = true := by
        rw [W.fire_val c s a', W.fire_val c t b']; show W.B (W.add _ _) (W.add _ _) = _
        rw [W.Badd, W.Bsymm c.1.1, W.Bsymm s.1.1, W.Badd, W.Badd, W.Bself, b, a', W.Bsymm t.1.1 s.1.1, o]; rfl
      rw [if_neg (by rw [mst, a, b]; decide), if_pos rfl, if_pos rfl, W.fire_val _ _ n', st, W.fire_val c s a', W.fire_val c t b']
      refine Prod.ext (add4' _ _ _).symm ?_
      show xor (xor s.1.2 t.1.2) (W.β s.1.1 t.1.1) = xor (xor (xor (xor c.1.2 s.1.2) (W.β c.1.1 s.1.1)) (xor (xor c.1.2 t.1.2) (W.β c.1.1 t.1.1))) (W.β (W.add c.1.1 s.1.1) (W.add c.1.1 t.1.1))
      rw [W.l, W.r, W.r, cc]; rw [a] at x1; revert x1
      cases s.1.2 <;> cases t.1.2 <;> cases c.1.2 <;> cases W.β s.1.1 t.1.1 <;> cases W.β s.1.1 c.1.1 <;> cases W.β c.1.1 s.1.1 <;> cases W.β c.1.1 t.1.1 <;> decide
/-- **6.** And there the opposite is no other thing with the same name: [s, t] and [t, s] are two, with one meaning. -/
theorem opposite_is_another (s t : W.T) (o : W.B s.1.1 t.1.1 = true) : (W.fire s t).1.1 = (W.fire t s).1.1 ∧ W.fire s t ≠ W.fire t s := by
  have o' : W.B t.1.1 s.1.1 = true := by rw [W.Bsymm]; exact o
  refine ⟨by rw [W.fire_val s t o, W.fire_val t s o']; exact W.comm _ _, fun e => ?_⟩
  have k : (W.fire s t).1.2 = (W.fire t s).1.2 := by rw [e]
  rw [W.fire_val s t o, W.fire_val t s o'] at k
  have x := W.cmp s.1.1 t.1.1; rw [o] at x
  have k' : xor (xor s.1.2 t.1.2) (W.β s.1.1 t.1.1) = xor (xor t.1.2 s.1.2) (W.β t.1.1 s.1.1) := k
  revert k' x; cases s.1.2 <;> cases t.1.2 <;> cases W.β s.1.1 t.1.1 <;> cases W.β t.1.1 s.1.1 <;> decide
/-! ## Which start items went in (CHAIN step 118)
Start items need not be independent. Let C hold, for each thing, which start items went into it, by twos, and let π give the meaning of that. -/
structure Count (R : Reading) where
  C : Type
  add : C → C → C
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  back : ∀ a b, add (add a b) b = a
  π : C → R.V
  π_add : ∀ a b, π (add a b) = R.add (π a) (π b)
namespace Count
variable {R : Reading} (K : Count R)
def T : Type := { p : R.S × K.C // R.m p.1 = K.π p.2 }
def fire (s t : K.T) : K.T :=
  if o : R.ot s.1.1 t.1.1 = true then ⟨(R.op s.1.1 t.1.1, K.add s.1.2 t.1.2), by show R.m (R.op _ _) = _; rw [R.m_op _ _ o, K.π_add, s.2, t.2]⟩ else s
theorem fire_val (s t : K.T) (o : R.ot s.1.1 t.1.1 = true) : (K.fire s t).1 = (R.op s.1.1 t.1.1, K.add s.1.2 t.1.2) := by unfold fire; rw [dif_pos o]
/-- what the reading says of a thing, together with which start items went into it. Now that is the meaning. -/
def together : Reading where
  V := K.C
  add := K.add
  B := fun a b => R.B (K.π a) (K.π b)
  comm := K.comm
  back := K.back
  Bsymm := fun _ _ => R.Bsymm _ _
  Badd := fun a b c => by show R.B (K.π (K.add a b)) (K.π c) = _; rw [K.π_add]; exact R.Badd _ _ _
  Bself := fun _ => R.Bself _
  S := K.T
  m := fun s => s.1.2
  op := K.fire
  m_op := fun s t o => congrArg Prod.snd (K.fire_val s t (by unfold Reading.ot; rw [s.2, t.2]; exact o))
theorem ot_eq (s t : K.T) : K.together.ot s t = R.ot s.1.1 t.1.1 := by
  show R.B (K.π s.1.2) (K.π t.1.2) = R.B (R.m s.1.1) (R.m t.1.1); rw [s.2, t.2]
/-- **7. It meets the demand too.** So whatever holds of every reading that meets it, with independent start items, holds of this one: there the meaning is which start items went in. -/
theorem together_carries (h : R.Carries) : K.together.Carries := by
  have m4 : ∀ a b c, K.add (K.add a c) (K.add b c) = K.add a b := fun a b c => by rw [K.comm b c, ← K.assoc, K.back]
  have m4' : ∀ a b c, K.add (K.add c a) (K.add c b) = K.add a b := fun a b c => by rw [K.comm c a, K.comm c b, m4]
  have sw : ∀ a b c, K.add (K.add a c) b = K.add (K.add a b) c := fun a b c => by rw [K.assoc, K.comm c b, ← K.assoc]
  have sw' : ∀ a b c, K.add a (K.add c b) = K.add c (K.add a b) := fun a b c => by rw [← K.assoc, K.comm a c, K.assoc]
  constructor
  · intro c s t o
    rw [K.ot_eq] at o
    have fv := K.fire_val s t o
    have k := h.second c.1.1 s.1.1 t.1.1 o
    have e : R.ot (K.fire s t).1.1 c.1.1 = xor (R.ot s.1.1 c.1.1) (R.ot t.1.1 c.1.1) := by rw [fv]; exact Reading.ot_op o _
    unfold Reading.turn at k ⊢; rw [K.ot_eq, K.ot_eq, K.ot_eq]; rw [Reading.ot_op o] at k
    show (if R.ot (K.fire s t).1.1 c.1.1 = true then K.fire (K.fire s t) c else K.fire s t) =
      K.fire (if R.ot s.1.1 c.1.1 = true then K.fire s c else s) (if R.ot t.1.1 c.1.1 = true then K.fire t c else t)
    rw [e]
    cases a : R.ot s.1.1 c.1.1 <;> cases b : R.ot t.1.1 c.1.1 <;> rw [a, b] at k e
    · rfl
    · have o2 : R.ot s.1.1 (K.fire t c).1.1 = true := by rw [K.fire_val t c b]; show R.ot _ (R.op _ _) = _; rw [Reading.ot_op' b, Reading.ot_symm t.1.1, o, Reading.ot_symm c.1.1, a]; rfl
      apply Subtype.ext; show (K.fire (K.fire s t) c).1 = (K.fire s (K.fire t c)).1
      rw [K.fire_val _ c e, K.fire_val s _ o2, fv, K.fire_val t c b]; exact Prod.ext k (K.assoc _ _ _)
    · have o2 : R.ot (K.fire s c).1.1 t.1.1 = true := by rw [K.fire_val s c a]; show R.ot (R.op _ _) _ = _; rw [Reading.ot_op a, o, Reading.ot_symm c.1.1, b]; rfl
      apply Subtype.ext; show (K.fire (K.fire s t) c).1 = (K.fire (K.fire s c) t).1
      rw [K.fire_val _ c e, K.fire_val _ t o2, fv, K.fire_val s c a]; exact Prod.ext k (sw _ _ _).symm
    · have o2 : R.ot (K.fire s c).1.1 (K.fire t c).1.1 = true := by
        rw [K.fire_val s c a, K.fire_val t c b]; show R.ot (R.op _ _) (R.op _ _) = _
        rw [Reading.ot_op a, Reading.ot_op' b, Reading.ot_op' b, Reading.ot_symm t.1.1 s.1.1, Reading.ot_symm c.1.1 s.1.1, Reading.ot_self, o, a, b]; rfl
      apply Subtype.ext; show (K.fire s t).1 = (K.fire (K.fire s c) (K.fire t c)).1
      rw [K.fire_val _ _ o2, fv, K.fire_val s c a, K.fire_val t c b]; exact Prod.ext k (m4 _ _ _).symm
  · intro c s t o
    rw [K.ot_eq] at o
    have fv := K.fire_val s t o
    have k := h.first c.1.1 s.1.1 t.1.1 o
    have e : R.ot (K.fire s t).1.1 c.1.1 = xor (R.ot s.1.1 c.1.1) (R.ot t.1.1 c.1.1) := by rw [fv]; exact Reading.ot_op o _
    unfold Reading.turnFirst at k ⊢; rw [K.ot_eq, K.ot_eq, K.ot_eq]; rw [Reading.ot_op o] at k
    show (if R.ot (K.fire s t).1.1 c.1.1 = true then K.fire c (K.fire s t) else K.fire s t) =
      K.fire (if R.ot s.1.1 c.1.1 = true then K.fire c s else s) (if R.ot t.1.1 c.1.1 = true then K.fire c t else t)
    rw [e]
    cases a : R.ot s.1.1 c.1.1 <;> cases b : R.ot t.1.1 c.1.1 <;> rw [a, b] at k e
    · rfl
    · have b' : R.ot c.1.1 t.1.1 = true := by rw [Reading.ot_symm]; exact b
      have e' : R.ot c.1.1 (K.fire s t).1.1 = true := by rw [Reading.ot_symm]; exact e
      have o2 : R.ot s.1.1 (K.fire c t).1.1 = true := by rw [K.fire_val c t b']; show R.ot _ (R.op _ _) = _; rw [Reading.ot_op' b', Reading.ot_symm t.1.1, o, Reading.ot_symm c.1.1, a]; rfl
      apply Subtype.ext; show (K.fire c (K.fire s t)).1 = (K.fire s (K.fire c t)).1
      rw [K.fire_val c _ e', K.fire_val s _ o2, fv, K.fire_val c t b']; exact Prod.ext k (sw' _ _ _).symm
    · have a' : R.ot c.1.1 s.1.1 = true := by rw [Reading.ot_symm]; exact a
      have e' : R.ot c.1.1 (K.fire s t).1.1 = true := by rw [Reading.ot_symm]; exact e
      have o2 : R.ot (K.fire c s).1.1 t.1.1 = true := by rw [K.fire_val c s a']; show R.ot (R.op _ _) _ = _; rw [Reading.ot_op a', o, Reading.ot_symm c.1.1, b]; rfl
      apply Subtype.ext; show (K.fire c (K.fire s t)).1 = (K.fire (K.fire c s) t).1
      rw [K.fire_val c _ e', K.fire_val _ t o2, fv, K.fire_val c s a']; exact Prod.ext k (K.assoc _ _ _).symm
    · have a' : R.ot c.1.1 s.1.1 = true := by rw [Reading.ot_symm]; exact a
      have b' : R.ot c.1.1 t.1.1 = true := by rw [Reading.ot_symm]; exact b
      have o2 : R.ot (K.fire c s).1.1 (K.fire c t).1.1 = true := by
        rw [K.fire_val c s a', K.fire_val c t b']; show R.ot (R.op _ _) (R.op _ _) = _
        rw [Reading.ot_op a', Reading.ot_op' b', Reading.ot_op' b', Reading.ot_self, Reading.ot_symm t.1.1 c.1.1, b', Reading.ot_symm t.1.1 s.1.1, o, a']; rfl
      apply Subtype.ext; show (K.fire s t).1 = (K.fire (K.fire c s) (K.fire c t)).1
      rw [K.fire_val _ _ o2, fv, K.fire_val c s a', K.fire_val c t b']; exact Prod.ext k (m4' _ _ _).symm
end Count
end OneOpposite
#print axioms OneOpposite.Reading.round_alike
#print axioms OneOpposite.Reading.made_comes_back
#print axioms OneOpposite.Reading.keeps_second
#print axioms OneOpposite.Reading.one_opposite
#print axioms OneOpposite.Reading.makers_swapped
#print axioms OneOpposite.Reading.four_times
#print axioms OneOpposite.Reading.all_the_way_round
#print axioms OneOpposite.Reading.drops_out_is_enough
#print axioms OneOpposite.Reading.carries_drops_out
#print axioms OneOpposite.the_sign_meets_it
#print axioms OneOpposite.opposite_is_another
#print axioms OneOpposite.Count.together_carries
