/-! # No rule that reads only the comparison and the set picks the next profile (step 76). Lean 4.15.0 core, no Mathlib.
Words used: a *charge plane* is one started other pair with is, isn't, both and neither (F5, F8). A profile is *charged* or *uncharged* (chain step 23). A *silent
set* is a set of uncharged profiles, all silent to each other; it is *full* when no other can be added.
`B` true = other, `q` true = charged. -/
set_option autoImplicit false
set_option linter.unusedVariables false
namespace NoRulePicksIt
variable {V : Type} (add : V → V → V) (z : V) (B : V → V → Bool) (q : V → Bool)
structure Frame : Prop where
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  zadd : ∀ a, add z a = a
  self : ∀ a, add a a = z
  Bsymm : ∀ x y, B x y = B y x
  Badd : ∀ x y w, B (add x y) w = xor (B x w) (B y w)
  Bself : ∀ x, B x x = false
  charge : ∀ x y, q (add x y) = xor (xor (q x) (q y)) (B x y)
def turn (a x : V) : V := if B a x then add a x else x
variable {add z B q}
theorem Frame.BaddR (W : Frame add z B q) (x y w : V) : B w (add x y) = xor (B w x) (B w y) := by
  rw [W.Bsymm, W.Badd, W.Bsymm x, W.Bsymm y]
theorem Frame.Bz (W : Frame add z B q) (x : V) : B z x = false := by
  have h := W.Badd x x x; rw [W.self] at h; have := W.Badd x x; rw [W.self] at this; rw [this x]; cases B x x <;> rfl
theorem Frame.qz (W : Frame add z B q) : q z = false := by
  have h := W.charge z z; rw [W.self, W.Bself] at h; cases hq : q z <;> rw [hq] at h <;> simp at h ⊢

/-! ## 1. Two silent sets on planes that are silent to each other. f is in the first set, β in the second; g belongs to the first planes and
α to the second, with α other to β. The turn is by f + (g + α). -/
theorem one_turn_across_two_sets (W : Frame add z B q) (f g al be : V) (qf : q f = false) (qg : q g = false) (qa : q al = false)
    (fg : B f g = true) (ab : B al be = true) (ga : B g al = false) (fa : B f al = false) (fb : B f be = false) (gb : B g be = false) :
    q (add f (add g al)) = true ∧                                     -- it turns
    turn add B (add f (add g al)) f = add g al ∧                       -- the old member becomes "g agrees with α"
    turn add B (add f (add g al)) (add f be) = add f be ∧              -- "f agrees with β" stays: the old member is not lost
    (∀ k, B f k = false → B g k = false → B al k = false → turn add B (add f (add g al)) k = k) := by
  have af : B (add f (add g al)) f = true := by
    rw [W.Badd, W.Badd, W.Bself, W.Bsymm g f, fg, W.Bsymm al f, fa]; rfl
  have ab' : B (add f (add g al)) be = true := by rw [W.Badd, W.Badd, fb, gb, ab]; rfl
  refine ⟨?_, ?_, ?_, fun k h1 h2 h3 => ?_⟩
  · rw [W.charge, W.charge, qf, qg, qa, ga, W.BaddR, fg, fa]; rfl
  · unfold turn; rw [if_pos af, W.comm f, W.assoc, W.self, W.comm _ z, W.zadd]
  · unfold turn; rw [W.BaddR, af, ab']; rfl
  · unfold turn; rw [W.Badd, W.Badd, h1, h2, h3]; rfl

/-! ## 2. Let f and k be members, and let h be an uncharged profile that is other to k and silent to f. The relabelling below keeps every
comparison and every charge, keeps f, and sends k to k + f. -/
def swapIn (add : V → V → V) (z : V) (B : V → V → Bool) (f h x : V) : V :=
  add x (add (if B x h then f else z) (if B x f then h else z))
theorem relabelling_keeps_everything (W : Frame add z B q) (f h : V) (qf : q f = false) (qh : q h = false) (fh : B f h = false) :
    (∀ x y, B (swapIn add z B f h x) (swapIn add z B f h y) = B x y) ∧ (∀ x, q (swapIn add z B f h x) = q x) := by
  have hf : B h f = false := by rw [W.Bsymm]; exact fh
  have ff := W.Bself f
  have hh := W.Bself h
  constructor
  · intro x y
    unfold swapIn
    have s1 := W.Bsymm f y; have s2 := W.Bsymm h y
    cases a : B x h <;> cases b : B x f <;> cases c : B y h <;> cases d : B y f <;>
      simp [W.Badd, W.BaddR, W.Bz, W.Bsymm _ z, a, b, c, d, s1, s2, fh, hf, ff, hh]
  · intro x
    unfold swapIn
    have s1 := W.Bsymm f h
    cases a : B x h <;> cases b : B x f <;>
      simp [W.charge, W.BaddR, W.Bz, W.Bsymm _ z, W.qz, a, b, qf, qh, fh]
theorem relabelling_moves_a_member (W : Frame add z B q) (f h k : V) (fh : B f h = false) (kh : B k h = true) (kf : B k f = false) :
    swapIn add z B f h f = f ∧ swapIn add z B f h k = add k f := by
  constructor
  · unfold swapIn; simp [fh, W.Bself, W.comm f, W.zadd]
  · unfold swapIn; simp [kh, kf, W.comm f z, W.zadd]

/-- **3.** With s independent members there are 2^s − 1 patterns. A given member stays in 2^(s−1) − 1 of them, always fewer than half. -/
theorem a_member_stays_in_less_than_half (s : Nat) : 2 * (2 ^ s - 1) < 2 ^ (s + 1) - 1 := by
  have p : 0 < 2 ^ s := Nat.pos_pow_of_pos s (by decide)
  rw [Nat.pow_succ]; omega
end NoRulePicksIt
#print axioms NoRulePicksIt.Frame.BaddR
#print axioms NoRulePicksIt.Frame.Bz
#print axioms NoRulePicksIt.Frame.qz
#print axioms NoRulePicksIt.one_turn_across_two_sets
#print axioms NoRulePicksIt.relabelling_keeps_everything
#print axioms NoRulePicksIt.relabelling_moves_a_member
#print axioms NoRulePicksIt.a_member_stays_in_less_than_half
