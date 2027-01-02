/-
Audit16.lean -- independent audit of HAND.md and Back.lean. Lean 4.15.0 core only. No `sorry`. Build after Back.
-/
import Back
namespace Audit16
open Bit Start State
variable {V : Type} {add : V → V → V} {B : V → V → Bool}

/-! ## A. Result 1 and the first half of result 6: turns by things that ARE present are enough, and there is a shorter reason -/
/-- a question about a world and an ordered pair that does not change under a turn by something present in that world -/
def Steady {A : Type} (add : V → V → V) (B : V → V → Bool) (F : (V → Prop) → V → V → A) : Prop :=
  ∀ a s x y, s a → F (fun w => s (turn add B a w)) (turn add B a x) (turn add B a y) = F s x y
/-- nameless (all turns) is stronger -/
theorem nameless_steady {L : Law V Prop} (n : Nameless add B L) : Steady add B L := fun a s u v _ => n a s u v
theorem turn_self (R : Rules add B) (p : V) : turn add B p p = p := turn_off (R.silent p)
/-- **An act in a hand of two is a turn of the whole hand by the one who acts.** So a steady question gets the answer it had before. (Case of `FiringAdds.table_kept`.) -/
theorem act_first (R : Rules add B) {A : Type} {F : (V → Prop) → V → V → A} (n : Steady add B F) {p q : V} (pq : B p q = true) : F (two p (add p q)) p (add p q) = F (two p q) p q := by
  have k := n p (two p q) p q (.inl rfl)
  rw [Missing.two_turn R, turn_self R, turn_on pq, R.comm q p] at k; exact k
theorem act_second (R : Rules add B) {A : Type} {F : (V → Prop) → V → V → A} (n : Steady add B F) {p q : V} (pq : B p q = true) : F (two (add p q) q) (add p q) q = F (two p q) p q := by
  have k := n q (two p q) p q (.inr rfl)
  rw [Missing.two_turn R, turn_self R, turn_on (by rw [R.sym]; exact pq)] at k; exact k
/-- **Every moment is answered as the start is.** Yes or no, whichever it was: a nameless law cannot tell that anything has happened. No premise that the law acts. -/
theorem moments_alike (R : Rules add B) {A : Type} {F : (V → Prop) → V → V → A} (n : Steady add B F) : ∀ (t : List Bool) (u v : V), B u v = true →
    F (two (Two.means add u v t).1 (Two.means add u v t).2) (Two.means add u v t).1 (Two.means add u v t).2 = F (two u v) u v
  | [], _, _, _ => rfl
  | true :: t, u, v, uv => (moments_alike R n t u (add u v) (reads R uv).2.1).trans (act_first R n uv)
  | false :: t, u, v, uv => (moments_alike R n t (add u v) v (reads R uv).2.2.2.2).trans (act_second R n uv)
/-- **The two change places by three turns, each by a thing present in the world it turns:** by p, by p + q, by q. So `Tie.no_who` does not need the absent thing. -/
theorem no_who_present (R : Rules add B) {A : Type} {F : (V → Prop) → V → V → A} (n : Steady add B F) {p q : V} (pq : B p q = true) : F (two p q) q p = F (two p q) p q := by
  obtain ⟨_, pz, _, zp, zq⟩ := reads R pq
  obtain ⟨s1, s2, s3, s4⟩ := sums R p q
  have k := n (add p q) (two p (add p q)) p (add p q) (.inr rfl)
  rw [Missing.two_turn R, turn_self R, turn_on zp, s1] at k          -- (p, p+q) to (q, p+q)
  have j := n q (two q (add p q)) q (add p q) (.inl rfl)
  rw [Missing.two_turn R, turn_self R, turn_on (reads R pq).2.2.1, s4] at j  -- (q, p+q) to (q, p)
  have e : two q p = two p q := by funext x; exact propext or_comm
  rw [e] at j; exact j.trans (k.trans (act_first R n pq))

/-! ## B. Result 1: the yes-or-no is not answered, it is never asked -/
theorem noCopy_starts (R : Rules add B) {u v : V} (uv : B u v = true) : noCopy add B (two u v) u v = true := by
  obtain ⟨_, uz, vz, _, _⟩ := reads R uv
  have a : ¬ two u v (add u v) := by
    rintro (h | h)
    · rw [h, R.silent] at uz; cases uz
    · rw [h, R.silent] at vz; cases vz
  unfold noCopy; simp [uv, a]
/-- the two laws that differ in Missing.lean say the same, "act", at every moment of a hand of two ... -/
theorem never_asked (R : Rules add B) {u v : V} (uv : B u v = true) (t : List Bool) :
    every B (two (Two.means add u v t).1 (Two.means add u v t).2) (Two.means add u v t).1 (Two.means add u v t).2 = true ∧
    noCopy add B (two (Two.means add u v t).1 (Two.means add u v t).2) (Two.means add u v t).1 (Two.means add u v t).2 = true :=
  ⟨(Two.means_other R uv t).2.2, (moments_alike R (nameless_steady (noCopy_nameless R)) t u v uv).trans (noCopy_starts R uv)⟩
/-- ... and they differ again as soon as a hand holds x, y and x + y: with three held the yes-or-no is back. -/
theorem three_asks_again (R : Rules add B) {u v : V} (uv : B u v = true) : every B (three add u v) u v = true ∧ noCopy add B (three add u v) u v = false :=
  go_or_stop (three_closed R u v) (.inl rfl) (.inr (.inl rfl)) uv
/-- **If both permitted acts happen at the same moment, the two come to mean the same, and nothing is other any more.** (As `KeepOrReplace.at_once_they_merge`.) So "never runs dry" needs: one at a time. -/
theorem both_at_once_ends (R : Rules add B) {p q : V} (pq : B p q = true) : turn add B p q = turn add B q p ∧ B (turn add B p q) (turn add B q p) = false := by
  have e : turn add B p q = turn add B q p := by rw [turn_on pq, turn_on (reads R pq).1, R.comm]
  exact ⟨e, by rw [e]; exact R.silent _⟩
/-- by meaning, the same act twice gives the hand before (`FiringAdds.undoes`) -/
theorem same_act_twice (R : Rules add B) (u v : V) (d : Bool) : Two.means add u v [d, d] = (u, v) := by
  obtain ⟨s1, _, _, s4⟩ := sums R u v
  cases d
  · show (add (add u v) v, v) = (u, v); rw [s4]
  · show (u, add u (add u v)) = (u, v); rw [s1]

/-! ## C. Results 2 to 5 -/
open Two
/-- **The converse of `always_one`: any two mixes with that number 1 are held after some history** (one only, by `held_tells`). -/
theorem one_is_enough : ∀ n a b c d, a + b + c + d ≤ n → a * d = c * b + 1 → ∃ t, held t = ((a, b), (c, d)) := by
  intro n; induction n with
  | zero => intro a b c d h e; have : a = 0 := by omega
            subst this; omega
  | succ n ih =>
    intro a b c d h e
    have pa : 0 < a := by rcases Nat.eq_zero_or_pos a with z | z; (subst z; omega); exact z
    have pd : 0 < d := by rcases Nat.eq_zero_or_pos d with z | z; (subst z; omega); exact z
    by_cases h1 : a ≤ c
    · by_cases h2 : b ≤ d
      · obtain ⟨c', rfl⟩ := Nat.exists_eq_add_of_le h1; obtain ⟨d', rfl⟩ := Nat.exists_eq_add_of_le h2
        obtain ⟨t, k⟩ := ih a b c' d' (by omega) (by rw [Nat.mul_add, Nat.add_mul] at e; omega)
        exact ⟨t ++ [true], by rw [held_snoc, k]; simp [step, plus]⟩
      · exfalso
        have x1 := Nat.mul_le_mul_right d h1
        have x2 := Nat.mul_le_mul_left c (by omega : d ≤ b); omega
    · by_cases h2 : d ≤ b
      · obtain ⟨a', rfl⟩ := Nat.exists_eq_add_of_le (by omega : c ≤ a); obtain ⟨b', rfl⟩ := Nat.exists_eq_add_of_le h2
        obtain ⟨t, k⟩ := ih a' b' c d (by omega) (by rw [Nat.mul_add, Nat.add_mul] at e; omega)
        exact ⟨t ++ [false], by rw [held_snoc, k]; simp [step, plus, Nat.add_comm]⟩
      · have x := Nat.mul_le_mul (by omega : c + 1 ≤ a) (by omega : b + 1 ≤ d)
        have y : (c + 1) * (b + 1) = c * b + c + b + 1 := by rw [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]; omega
        have c0 : c = 0 := by omega
        have b0 : b = 0 := by omega
        subst c0; subst b0
        have a1 : a = 1 := Nat.dvd_one.mp ⟨d, by omega⟩
        subst a1; have : d = 1 := by omega
        subst this; exact ⟨[], rfl⟩
/-- the two mixes tell the history even if one does not know which is the first -/
theorem unordered (s t : List Bool) : held s ≠ ((held t).2, (held t).1) := by
  intro h; have a := always_one s; have b := always_one t; rw [h] at a; simp only at a
  rw [Nat.mul_comm (held t).2.1, Nat.mul_comm (held t).1.1] at a; rw [Nat.mul_comm (held t).1.1, Nat.mul_comm (held t).2.1] at b; omega
/-- result 5 as worded fails at x and at y: (1, 0) has no common factor and is never made next -/
theorem start_mixes_not_made : Prime2 (1, 0) ∧ Prime2 (0, 1) ∧ ∀ t, makes t ≠ (1, 0) ∧ makes t ≠ (0, 1) := by
  refine ⟨fun k h _ => Nat.dvd_one.mp h, fun k _ h => Nat.dvd_one.mp h, fun t => ⟨fun e => ?_, fun e => ?_⟩⟩ <;> have p := makes_pos t <;> rw [e] at p <;> simp at p
open Finite (Item)
/-- the mix of a thing -/
def mix : Item → Mix | .start 0 => (1, 0) | .start _ => (0, 1) | .made u v => plus (mix u) (mix v)
/-- the meaning is the mix by twos, and "other" is the determinant by twos (missing link: Two.lean defines both separately) -/
theorem mean_is_mix : ∀ x, Tie.mean2 x = ((mix x).1 % 2 == 1, (mix x).2 % 2 == 1)
  | .start 0 => rfl
  | .start (_+1) => rfl
  | .made u v => by
      show Tie.add2 (Tie.mean2 u) (Tie.mean2 v) = _
      rw [mean_is_mix u, mean_is_mix v]; simp only [mix, plus, Tie.add2, Prod.mk.injEq]
      have k : ∀ a b : Nat, xor (a % 2 == 1) (b % 2 == 1) = ((a + b) % 2 == 1) := by
        intro a b; rcases Nat.mod_two_eq_zero_or_one a with e | e <;> rcases Nat.mod_two_eq_zero_or_one b with f | f <;> simp [Nat.add_mod, e, f]
      exact ⟨k _ _, k _ _⟩
theorem other_is_other (u v : Item) : Tie.B2 (Tie.mean2 u) (Tie.mean2 v) = other (mix u) (mix v) := by
  rw [mean_is_mix, mean_is_mix]; unfold Tie.B2 other
  generalize (mix u).1 = a; generalize (mix u).2 = b; generalize (mix v).1 = c; generalize (mix v).2 = d
  rcases Nat.mod_two_eq_zero_or_one a with e | e <;> rcases Nat.mod_two_eq_zero_or_one b with f | f <;> rcases Nat.mod_two_eq_zero_or_one c with g | g <;> rcases Nat.mod_two_eq_zero_or_one d with h | h <;> simp [Nat.add_mod, Nat.mul_mod, e, f, g, h]
/-- the things themselves, when which one stays (first bit) and the order in the made thing (second bit) are two separate questions -/
def things (t : List (Bool × Bool)) : Item × Item := t.foldl (fun h d => let w := if d.2 then Item.made h.1 h.2 else .made h.2 h.1; if d.1 then (h.1, w) else (w, h.2)) (.start 0, .start 1)
/-- **What is lost.** The mixes tell which one stayed, at every act. They never tell the order inside a made thing ... -/
theorem mixes_blind_to_order (t : List (Bool × Bool)) : (mix (things t).1, mix (things t).2) = held (t.map Prod.fst) := by
  have go : ∀ (t : List (Bool × Bool)) (h : Item × Item) (m : Mix × Mix), (mix h.1, mix h.2) = m →
      (let r := t.foldl (fun h d => let w := if d.2 then Item.made h.1 h.2 else .made h.2 h.1; if d.1 then (h.1, w) else (w, h.2)) h; (mix r.1, mix r.2)) = (t.map Prod.fst).foldl Two.step m := by
    intro t; induction t with
    | nil => exact fun _ _ e => e
    | cons d t ih =>
      intro h m e; subst e; refine ih _ _ ?_
      obtain ⟨p, q⟩ := d
      cases p <;> cases q <;> simp [Two.step, plus, mix, Nat.add_comm]
  exact go t _ _ rfl
/-- ... and there are such things: [x, y] and [y, x], x kept both times. One yes-or-no per act is lost. -/
theorem order_is_lost : things [(true, true)] ≠ things [(true, false)] ∧ (mix (things [(true, true)]).1, mix (things [(true, true)]).2) = (mix (things [(true, false)]).1, mix (things [(true, false)]).2) := by
  constructor
  · intro h; have := congrArg Prod.snd h; cases this
  · rfl

/-! ## D. Result 6: F19's crossing already says who acts -/
/-- F19 as written, on mixes: (a, x) goes to (T_a(x), a). The first place acts; what it makes comes first. -/
def cross (h : Mix × Mix) : Mix × Mix := (plus h.1 h.2, h.1)
def crossed : Nat → Mix × Mix | 0 => start | n+1 => cross (crossed n)
theorem cross_sizes : ∀ n, total (crossed n).1 = Tie.fib (n+1) ∧ total (crossed n).2 = Tie.fib n
  | 0 => by decide
  | n+1 => by
      have k := cross_sizes n
      show total (plus _ _) = Tie.fib (n+1) + Tie.fib n ∧ total (crossed n).1 = _
      exact ⟨by rw [← k.1, ← k.2]; simp only [total, plus]; omega, k.1⟩
/-- **Repeated as written, F19's crossing is "the newest acts", which is "the bigger acts".** So the order of the two places is not a detail: it is the answer to "who". -/
theorem cross_is_swing : ∀ n, crossed (n+1) = if n % 2 = 0 then ((held (Tie.swing true n)).2, (held (Tie.swing true n)).1) else held (Tie.swing true n)
  | 0 => by decide
  | n+1 => by
      show cross (crossed (n+1)) = _
      rw [cross_is_swing n, show Tie.swing true (n+1) = Tie.swing true n ++ [if n % 2 = 0 then !true else true] from rfl, held_snoc]
      rcases Nat.mod_two_eq_zero_or_one n with e | e
      · have e' : (n+1) % 2 = 1 := by omega
        simp [e, e', cross, Two.step, plus, Nat.add_comm]
      · have e' : (n+1) % 2 = 0 := by omega
        simp [e, e', cross, Two.step, plus, Nat.add_comm]
/-- "the smaller acts": the first start thing acts for ever -/
theorem smaller_acts : ∀ n, held (List.replicate n true) = ((1, 0), (n, 1)) := by
  have go : ∀ n c, (List.replicate n true).foldl Two.step ((1, 0), (c, 1)) = ((1, 0), (n + c, 1)) := by
    intro n; induction n with
    | zero => intro c; simp
    | succ n ih => intro c; rw [List.replicate_succ]; show (List.replicate n true).foldl Two.step ((1, 0), (1 + c, 0 + 1)) = _; rw [ih]; simp; omega
  exact fun n => go n 0

/-! ## E. The table's row "always something new", for a hand of any number in which the target gives way and nothing is picked up again -/
section places
variable {I : Type} [DecidableEq I]
open Finite (size size_pos)
def base : Item → Nat | .start i => i | .made _ v => base v
def actAt (h : I → Item) (p : I × I) : I → Item := fun l => if l = p.2 then .made (h p.1) (h p.2) else h l
def after (h : I → Item) (t : List (I × I)) : I → Item := t.foldl actAt h
theorem base_kept (t : List (I × I)) : ∀ (h : I → Item) (l : I), base (after h t l) = base (h l) := by
  induction t with
  | nil => exact fun _ _ => rfl
  | cons p t ih =>
    intro h l; show base (after (actAt h p) t l) = _; rw [ih]; unfold actAt; split
    · next e => subst e; rfl
    · rfl
theorem size_grows (t : List (I × I)) : ∀ (h : I → Item) (l : I), size (h l) ≤ size (after h t l) := by
  induction t with
  | nil => exact fun _ _ => Nat.le_refl _
  | cons p t ih =>
    intro h l; refine Nat.le_trans ?_ (ih (actAt h p) l); unfold actAt; split
    · next e => subst e; simp only [size]; omega
    · exact Nat.le_refl _
/-- **Hold any number of different start things. Whoever acts, one at a time, each made thing was never made before.** -/
theorem always_new (h : I → Item) (dif : ∀ i j, base (h i) = base (h j) → i = j) (s t : List (I × I)) (i j i' j' : I) :
    Item.made (after h s i) (after h s j) ≠ .made (after h (s ++ (i, j) :: t) i') (after h (s ++ (i, j) :: t) j') := by
  intro e
  have b := congrArg base e; simp only [base] at b; rw [base_kept, base_kept] at b
  have jj := dif _ _ b; subst jj
  have w : after h (s ++ (i, j) :: t) = after (actAt (after h s) (i, j)) t := by unfold after; rw [List.foldl_append]; rfl
  have g := size_grows t (actAt (after h s) (i, j)) j
  have a : actAt (after h s) (i, j) j = .made (after h s i) (after h s j) := by unfold actAt; rw [if_pos rfl]
  rw [a, ← w] at g
  have sz := congrArg size e; simp only [size] at sz g
  have := size_pos (after h (s ++ (i, j) :: t) i'); omega
end places
/-- but with x and y free to pick up again, a hand of any size can go round for ever and make nothing new: pick up, act, let go -/
theorem can_go_round (k : Nat) (hk : 2 ≤ k) (H : List Item) (r : Finite.Reach k H) : Finite.Reach k [.made (.start 0) (.start 1)] :=
  .act [] _ _ (.pick 0 (.pick 1 (.drop [] r (fun _ h => by cases h) (Nat.zero_le _)) (by decide) (by simp only [List.length_nil]; omega)) (by decide) (by simp only [List.length_cons, List.length_nil]; omega)) (by simp) (by simp) (fun _ h => by cases h) (by simp only [List.length_nil]; omega)

/-! ## F. Result 7, both ways, with allowed acts only: how much must be held -/
open Finite (size size_pos Allowed root T)
/-- like `Finite.Reach`, but every act is between two others -/
inductive ReachB (mean : Item → V) (B : V → V → Bool) (k : Nat) : List Item → Prop where
  | none : ReachB mean B k []
  | pick {H} (i : Nat) : ReachB mean B k H → i < 2 → H.length < k → ReachB mean B k (.start i :: H)
  | act {H} (H' : List Item) (u v : Item) : ReachB mean B k H → u ∈ H → v ∈ H → B (mean u) (mean v) = true → (∀ x, x ∈ H' → x ∈ H) → H'.length < k → ReachB mean B k (.made u v :: H')
  | drop {H} (H' : List Item) : ReachB mean B k H → (∀ x, x ∈ H' → x ∈ H) → H'.length ≤ k → ReachB mean B k H'
theorem reachB_reach {mean : Item → V} {k : Nat} {H : List Item} (r : ReachB mean B k H) : Finite.Reach k H := by
  induction r with
  | none => exact .none
  | pick i _ a b ih => exact .pick i ih a b
  | act H' u v _ hu hv _ s l ih => exact .act H' u v ih hu hv s l
  | drop H' _ s l ih => exact .drop H' ih s l
/-- made of x and y only -/
def XY : Item → Prop | .start i => i < 2 | .made u v => XY u ∧ XY v
/-- the Ershov number: 1 for a start thing; the bigger of the two makers' numbers, and one more if they are equal -/
def tree : Item → Nat | .start _ => 1 | .made u v => if tree u = tree v then tree u + 1 else max (tree u) (tree v)
theorem tree_pos : ∀ x, 0 < tree x
  | .start _ => Nat.one_pos
  | .made u v => by have := tree_pos u; unfold tree; split <;> omega
/-- **Enough: an allowed thing can be made while holding as many things as its Ershov number,** next to anything else that is held. Only allowed acts are used. -/
theorem tree_enough {mean : Item → V} {k : Nat} : ∀ x C, XY x → Allowed mean B x → ReachB mean B k C → C.length + tree x ≤ k → ReachB mean B k (x :: C)
  | .start i, C, xy, _, r, le => .pick i r xy (by simp only [tree] at le; omega)
  | .made u v, C, xy, a, r, le => by
      have pu := tree_pos u; have pv := tree_pos v
      have ends : ∀ G, ReachB mean B k G → u ∈ G → v ∈ G → (∀ x, x ∈ C → x ∈ G) → ReachB mean B k (.made u v :: C) := fun G g hu hv s =>
        .act C u v g hu hv a.2.2 s (by have := tree_pos (.made u v); omega)
      by_cases c : tree v < tree u
      · have le : C.length + tree u ≤ k := by simp only [tree] at le; rw [if_neg (by omega)] at le; omega
        have r1 := tree_enough u C xy.1 a.1 r le
        have r2 := tree_enough v (u :: C) xy.2 a.2.1 r1 (by simp only [List.length_cons]; omega)
        exact ends _ r2 (by simp) (by simp) (fun x h => by simp [h])
      · have le : C.length + tree v ≤ k ∧ C.length + 1 + tree u ≤ k := by
          simp only [tree] at le; by_cases e : tree u = tree v
          · rw [if_pos e] at le; omega
          · rw [if_neg e] at le; omega
        have r1 := tree_enough v C xy.2 a.2.1 r le.1
        have r2 := tree_enough u (v :: C) xy.1 a.1 r1 (by simp only [List.length_cons]; omega)
        exact ends _ r2 (by simp) (by simp) (fun x h => by simp [h])
theorem tree_log : ∀ x, 2 ^ tree x ≤ 2 * size x
  | .start _ => Nat.le_refl _
  | .made u v => by
      have a := tree_log u; have b := tree_log v; simp only [tree, size]
      split
      · next e => rw [Nat.pow_succ, Nat.mul_two]; rw [e] at a ⊢; omega
      · rcases Nat.le_total (tree u) (tree v) with l | l
        · rw [Nat.max_eq_right l]; omega
        · rw [Nat.max_eq_left l]; omega
/-- **Every allowed thing with fewer than 2^k parts can be made while holding k things.** -/
theorem log_enough {mean : Item → V} {k : Nat} (x : Item) (xy : XY x) (a : Allowed mean B x) (s : size x < 2 ^ k) : ReachB mean B k [x] := by
  refine tree_enough x [] xy a .none ?_
  have l := tree_log x
  have : 2 ^ tree x < 2 ^ (k+1) := by rw [Nat.pow_succ]; omega
  have := (Nat.pow_lt_pow_iff_right (by decide : 1 < 2)).mp this
  simp only [List.length_nil]; omega
theorem comb_tree (b s : Nat) : ∀ n, tree (Finite.comb (.start b) (.start s) (n+1)) = 2
  | 0 => rfl
  | n+1 => by show (if tree (Finite.comb (.start b) (.start s) (n+1)) = tree (.start s) then _ else _) = 2; rw [comb_tree b s n]; rfl
theorem comb_XY (b s : Nat) (hb : b < 2) (hs : s < 2) : ∀ n, XY (Finite.comb (.start b) (.start s) n)
  | 0 => hb
  | n+1 => ⟨comb_XY b s hb hs n, hs⟩
theorem comb_size (b s : Nat) : ∀ n, size (Finite.comb (.start b) (.start s) n) = n + 1
  | 0 => rfl
  | n+1 => by show size _ + 1 = _; rw [comb_size b s n]
theorem T_facts : ∀ h m i, tree (root (T h m i)) = h + 2 ∧ XY (root (T h m i)) ∧ size (root (T h m i)) ≤ 6 * (i+1) * (2^h * 2^h)
  | 0, m, i => by
      show tree (Finite.lf m i) = 2 ∧ XY (Finite.lf m i) ∧ size (Finite.lf m i) ≤ _
      unfold Finite.lf Finite.X Finite.Y; split
      · exact ⟨comb_tree _ _ _, comb_XY _ _ (by decide) (by decide) _, by rw [comb_size]; omega⟩
      · split
        · exact ⟨comb_tree _ _ _, comb_XY _ _ (by decide) (by decide) _, by rw [comb_size]; omega⟩
        · exact ⟨comb_tree _ _ _, comb_XY _ _ (by decide) (by decide) _, by rw [comb_size]; omega⟩
  | h+1, m, i => by
      have a := T_facts h (Finite.nxt m) (2*i); have b := T_facts h (Finite.nxt (Finite.nxt m)) (2*i+1)
      refine ⟨?_, ⟨a.2.1, b.2.1⟩, ?_⟩
      · show (if tree (root (T h _ _)) = tree (root (T h _ _)) then _ else _) = _; rw [a.1, b.1, if_pos rfl]
      · show size (root (T h _ _)) + size (root (T h _ _)) ≤ _
        have p : 2^(h+1) * 2^(h+1) = 4 * (2^h * 2^h) := by rw [Nat.pow_succ]; generalize 2^h = z; rw [Nat.mul_mul_mul_comm, Nat.mul_comm]
        rw [p]; have x := a.2.2; have y := b.2.2; generalize 2^h * 2^h = z at *
        refine Nat.le_trans (Nat.add_le_add x y) ?_
        rw [← Nat.add_mul, ← Nat.mul_assoc]; exact Nat.mul_le_mul_right z (by omega)
theorem tree_allowed (h : Nat) : Allowed Tie.mean2 Tie.B2 (root (T h 0 0)) :=
  (Finite.allowed Tie.add2 Tie.B2 Tie.mean2 (fun _ _ => rfl) (true, false) (false, true) rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl h 0 0 (by decide)).1
/-- **`Finite.exactly` with allowed acts only, and with its price.** For every h there is an allowed thing with at most 6 · 4^h parts that can be made while holding k things exactly when h + 2 ≤ k. -/
theorem exactly_allowed (h : Nat) : ∃ x, XY x ∧ Allowed Tie.mean2 Tie.B2 x ∧ size x ≤ 6 * (2^h * 2^h) ∧ ∀ k, (∃ H, ReachB Tie.mean2 Tie.B2 k H ∧ x ∈ H) ↔ h + 2 ≤ k := by
  have f := T_facts h 0 0
  refine ⟨_, f.2.1, tree_allowed h, by simpa using f.2.2, fun k => ⟨fun ⟨H, r, q⟩ => (Finite.exactly h 0 0 k).mp ⟨H, reachB_reach r, q⟩, fun le => ⟨_, tree_enough _ [] f.2.1 (tree_allowed h) .none (by rw [f.1]; simpa using le), by simp⟩⟩⟩

/-! ## G. Result 8 for roles -/
/-- made from things that are start things or are in one of m roles now -/
def At (m : Nat) (r : Nat → Item) (u : Item) : Prop := (∃ i, i < 2 ∧ u = .start i) ∨ ∃ j, j < m ∧ u = r j
/-- **Everything is kept, but acts use only start things and things in m roles** ("the newest of each meaning", "the oldest of each meaning", "the last but one", ...). A role may be refilled with the
new thing, with what any role held, or with a start thing, by any rule at all. Then something the law allows is never made, however far back the things in the roles were made; one thing serves for all such runs. -/
theorem roles_miss (m : Nat) : ∃ x, Allowed Tie.mean2 Tie.B2 x ∧ ∀ (r : Nat → Nat → Item) (s : Nat → Item),
    (∀ j, j < m → ∃ i, i < 2 ∧ r 0 j = .start i) →
    (∀ n, (∃ i, i < 2 ∧ s n = .start i) ∨ ∃ u v, At m (r n) u ∧ At m (r n) v ∧ s n = .made u v) →
    (∀ n j, j < m → r (n+1) j = s n ∨ At m (r n) (r (n+1) j)) → ∀ n, s n ≠ x := by
  obtain ⟨x, a, miss⟩ := Tie.every_finite_hand_misses_at_once (m+2)
  refine ⟨x, a, fun r s r0 act fill n e => ?_⟩
  let G : Nat → List Item := fun n => .start 0 :: .start 1 :: (List.range m).map (r n)
  have len : ∀ n, (G n).length ≤ m + 2 := fun n => by simp [G]
  have inG : ∀ n u, At m (r n) u → u ∈ G n := by
    rintro n u (⟨i, hi, q⟩ | ⟨j, hj, q⟩)
    · rcases (by omega : i = 0 ∨ i = 1) with z | z <;> subst z <;> subst q <;> simp [G]
    · subst q; exact List.mem_cons_of_mem _ (List.mem_cons_of_mem _ (List.mem_map.mpr ⟨j, List.mem_range.mpr hj, rfl⟩))
  have mk : ∀ n, s n ∈ G n ∨ (∃ i, i < 2 ∧ s n = .start i) ∨ ∃ u v, u ∈ G n ∧ v ∈ G n ∧ s n = .made u v := fun n =>
    (act n).elim (fun q => .inr (.inl q)) (fun ⟨u, v, hu, hv, q⟩ => .inr (.inr ⟨u, v, inG n u hu, inG n v hv, q⟩))
  have R : ∀ n, Tie.Rounds (m+2) (G n) := by
    intro n; induction n with
    | zero =>
      refine .round _ .none (len 0) (fun y hy => .inr (.inl ?_))
      rcases List.mem_cons.mp hy with q | hy
      · exact ⟨0, by decide, q⟩
      · rcases List.mem_cons.mp hy with q | hy
        · exact ⟨1, by decide, q⟩
        · obtain ⟨j, hj, q⟩ := List.mem_map.mp hy; obtain ⟨i, hi, w⟩ := r0 j (List.mem_range.mp hj); exact ⟨i, hi, by rw [← q, w]⟩
    | succ n ih =>
      refine .round _ ih (len _) (fun y hy => ?_)
      rcases List.mem_cons.mp hy with q | hy
      · exact .inr (.inl ⟨0, by decide, q⟩)
      · rcases List.mem_cons.mp hy with q | hy
        · exact .inr (.inl ⟨1, by decide, q⟩)
        · obtain ⟨j, hj, q⟩ := List.mem_map.mp hy
          rcases fill n j (List.mem_range.mp hj) with w | w
          · rw [← q, w]; exact mk n
          · rw [← q]; exact .inl (inG n _ w)
  exact miss [s n] (.round _ (R n) (by simp) (fun y hy => by rw [List.mem_singleton.mp hy]; exact mk n)) (by rw [e]; simp)

/-! ## H. The way out, with proof: go along the kept list -/
def oth (u v : Item) : Bool := Tie.B2 (Tie.mean2 u) (Tie.mean2 v)
/-- the marks stand at places a and b of the list: if the two things there are other, each acts on the other -/
def pairs (L : List Item) (a b : Nat) : List Item := if oth (L.getD a Finite.X) (L.getD b Finite.X) then [.made (L.getD a Finite.X) (L.getD b Finite.X), .made (L.getD b Finite.X) (L.getD a Finite.X)] else []
/-- mark b goes along the list; for each b, mark a goes from the front up to b. What is made is put at the end. -/
def kept : Nat → List Item | 0 => [Finite.X, Finite.Y] | b+1 => kept b ++ (List.range b).flatMap (fun a => pairs (kept b) a b)
theorem kept_grows (b c : Nat) : ∃ M, kept (b + c) = kept b ++ M := by
  induction c with
  | zero => exact ⟨[], by simp⟩
  | succ c ih => obtain ⟨M, e⟩ := ih; exact ⟨M ++ _, by show kept (b+c) ++ _ = _; rw [e, List.append_assoc]⟩
theorem mem_pairs {L : List Item} {a b : Nat} {w : Item} (h : w ∈ pairs L a b) : oth (L.getD a Finite.X) (L.getD b Finite.X) = true ∧ (w = .made (L.getD a Finite.X) (L.getD b Finite.X) ∨ w = .made (L.getD b Finite.X) (L.getD a Finite.X)) := by
  unfold pairs at h; split at h
  · next e => exact ⟨e, by simpa using h⟩
  · cases h
theorem B2_sum (p q : Bool × Bool) (h : Tie.B2 p q = true) : Tie.add2 p q ≠ (false, false) ∧ Tie.add2 q p ≠ (false, false) := by
  obtain ⟨a, b⟩ := p; obtain ⟨c, d⟩ := q; revert h; cases a <;> cases b <;> cases c <;> cases d <;> decide
/-- nothing in the list means "neither" -/
theorem kept_charged : ∀ b w, w ∈ kept b → Tie.mean2 w ≠ (false, false)
  | 0, w, h => by
      have h : w = Finite.X ∨ w = Finite.Y := by simpa [kept] using h
      rcases h with e | e <;> subst e <;> decide
  | b+1, w, h => by
      rcases List.mem_append.mp h with h | h
      · exact kept_charged b w h
      · obtain ⟨a, _, h⟩ := List.mem_flatMap.mp h
        obtain ⟨o, e | e⟩ := mem_pairs h <;> subst e
        · exact (B2_sum _ _ o).1
        · exact (B2_sum _ _ o).2
theorem front : ∀ b, (kept b).getD 0 Finite.X = Finite.X ∧ (kept b).getD 1 Finite.X = Finite.Y := by
  intro b; obtain ⟨M, e⟩ := kept_grows 0 b; rw [Nat.zero_add] at e; rw [e]; exact ⟨rfl, rfl⟩
theorem getD_get (L : List Item) (n : Nat) (h : n < L.length) : L.getD n Finite.X = L[n] := by
  simp [List.getD, List.getElem?_eq_getElem h]
theorem X_or_Y (z : Bool × Bool) (c : z ≠ (false, false)) (o : ¬ Tie.B2 (true, false) z = true) : Tie.B2 (false, true) z = true := by
  obtain ⟨p, q⟩ := z; revert c o; cases p <;> cases q <;> decide
/-- the list always goes on beyond the mark -/
theorem kept_long : ∀ b, b + 2 ≤ (kept (b+1)).length
  | 0 => by decide
  | b+1 => by
      have ih := kept_long b
      have some : ∃ a, a < b+1 ∧ (pairs (kept (b+1)) a (b+1)).length = 2 := by
        have lt : b+1 < (kept (b+1)).length := by omega
        have c := kept_charged (b+1) _ (List.getElem_mem lt); rw [← getD_get _ _ lt] at c
        cases b with
        | zero => exact ⟨0, by omega, by decide⟩
        | succ b =>
          have f := front (b+1+1)
          by_cases o : oth Finite.X ((kept (b+1+1)).getD (b+1+1) Finite.X) = true
          · exact ⟨0, by omega, by unfold pairs; rw [f.1, if_pos o]; rfl⟩
          · exact ⟨1, by omega, by unfold pairs; rw [f.2, if_pos (show oth Finite.Y _ = true from X_or_Y _ c o)]; rfl⟩
      obtain ⟨a, ha, l⟩ := some
      have big : 2 ≤ ((List.range (b+1)).flatMap (fun a => pairs (kept (b+1)) a (b+1))).length := by
        obtain ⟨l1, l2, e⟩ := List.append_of_mem (List.mem_range.mpr ha)
        rw [e, List.flatMap_append, List.flatMap_cons]; simp only [List.length_append]; omega
      show b + 1 + 2 ≤ (kept (b+1) ++ (List.range (b+1)).flatMap (fun a => pairs (kept (b+1)) a (b+1))).length; rw [List.length_append]
      omega
theorem long (b : Nat) : b < (kept b).length := by cases b with | zero => decide | succ b => have := kept_long b; omega
/-- a place keeps its thing -/
theorem place_kept {b c n : Nat} (le : b ≤ c) (h : n < (kept b).length) : (kept c).getD n Finite.X = (kept b).getD n Finite.X := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le le; obtain ⟨M, e⟩ := kept_grows b d
  rw [e]; simp [List.getD, List.getElem?_append_left h]
theorem oth_sym (u v : Item) : oth u v = oth v u := by
  unfold oth Tie.B2; generalize Tie.mean2 u = p; generalize Tie.mean2 v = q; obtain ⟨a, b⟩ := p; obtain ⟨c, d⟩ := q; cases a <;> cases b <;> cases c <;> cases d <;> rfl
theorem oth_silent (u : Item) : oth u u = false := by unfold oth Tie.B2; generalize Tie.mean2 u = p; obtain ⟨a, b⟩ := p; cases a <;> cases b <;> rfl
/-- **Nothing is left out:** every allowed thing comes into the kept list. -/
theorem kept_all : ∀ x, XY x → Allowed Tie.mean2 Tie.B2 x → ∃ b n, n < (kept b).length ∧ (kept b).getD n Finite.X = x
  | .start i, xy, _ => by
      rcases (by have : i < 2 := xy; omega : i = 0 ∨ i = 1) with e | e <;> subst e
      · exact ⟨0, 0, by decide, rfl⟩
      · exact ⟨0, 1, by decide, rfl⟩
  | .made u v, xy, a => by
      obtain ⟨b1, i, hi, eu⟩ := kept_all u xy.1 a.1
      obtain ⟨b2, j, hj, ev⟩ := kept_all v xy.2 a.2.1
      have o : oth u v = true := a.2.2
      -- a place that is filled by stage c holds the same thing at stage N, whichever stage is later
      have at_ : ∀ {c n N : Nat} {w : Item}, n < (kept c).length → (kept c).getD n Finite.X = w → n < (kept N).length → (kept N).getD n Finite.X = w := by
        intro c n N w h e h'; rcases Nat.le_total c N with l | l
        · rw [place_kept l h, e]
        · rw [← place_kept l h', e]
      have go : ∀ (p q : Nat) (s t : Item), p < q → (kept q).getD p Finite.X = s → (kept q).getD q Finite.X = t → oth s t = true → .made s t ∈ kept (q+1) ∧ .made t s ∈ kept (q+1) := by
        intro p q s t pq es et st
        have m : ∀ w, w ∈ pairs (kept q) p q → w ∈ kept (q+1) := fun w h => List.mem_append.mpr (.inr (List.mem_flatMap.mpr ⟨p, List.mem_range.mpr pq, h⟩))
        constructor <;> refine m _ ?_ <;> unfold pairs <;> rw [es, et, if_pos st] <;> simp
      have fin : ∀ {N : Nat} {w : Item}, w ∈ kept N → ∃ b n, n < (kept b).length ∧ (kept b).getD n Finite.X = w := by
        intro N w h; obtain ⟨n, hn, e⟩ := List.getElem_of_mem h; exact ⟨N, n, hn, by rw [getD_get _ _ hn, e]⟩
      rcases Nat.lt_trichotomy i j with l | l | l
      · have lj := long j
        exact fin (go i j u v l (at_ hi eu (by omega)) (at_ hj ev lj) o).1
      · exfalso; subst l
        have : u = v := by
          rcases Nat.le_total b1 b2 with l | l
          · rw [← eu, ← ev, place_kept l hi]
          · rw [← eu, ← ev, place_kept l hj]
        rw [this, oth_silent] at o; cases o
      · have li := long i
        exact fin (go j i v u l (at_ hj ev (by omega)) (at_ hi eu li) (by rw [oth_sym]; exact o)).2
/-- the list as one run: what is made at moment n -/
def one (n : Nat) : Item := (kept n).getD n Finite.X
theorem one_at {b n : Nat} (h : n < (kept b).length) : one n = (kept b).getD n Finite.X := by
  rcases Nat.le_total b n with l | l
  · exact place_kept l h
  · exact (place_kept l (long n)).symm
/-- **There is a run, one thing after another, that leaves nothing out:** each thing is x, y, or made of two others that were made before, and every allowed thing is made. (So `Back.no_bound` is not empty.) -/
theorem a_run_makes_all : (∀ n, (∃ i, i < 2 ∧ one n = .start i) ∨ ∃ i j, i < n ∧ j < n ∧ oth (one i) (one j) = true ∧ one n = .made (one i) (one j)) ∧
    (∀ x, XY x → Allowed Tie.mean2 Tie.B2 x → ∃ n, one n = x) := by
  constructor
  · have go : ∀ b n, n < (kept b).length → (∃ i, i < 2 ∧ one n = .start i) ∨ ∃ i j, i < n ∧ j < n ∧ oth (one i) (one j) = true ∧ one n = .made (one i) (one j) := by
      intro b; induction b with
      | zero =>
        intro n h; have h : n < 2 := h
        rcases (by omega : n = 0 ∨ n = 1) with e | e <;> subst e
        · exact .inl ⟨0, by decide, rfl⟩
        · exact .inl ⟨1, by decide, by decide⟩
      | succ b ih =>
        intro n h
        by_cases c : n < (kept b).length
        · exact ih n c
        · have m : (kept (b+1)).getD n Finite.X ∈ (List.range b).flatMap (fun a => pairs (kept b) a b) := by
            rw [getD_get _ _ h]
            have q : (kept (b+1))[n] = ((List.range b).flatMap (fun a => pairs (kept b) a b))[n - (kept b).length]'(by
                have : (kept (b+1)).length = (kept b).length + ((List.range b).flatMap (fun a => pairs (kept b) a b)).length := by show (kept b ++ _).length = _; rw [List.length_append]
                omega) := List.getElem_append_right (by omega)
            rw [q]; exact List.getElem_mem _
          obtain ⟨a, ha, h'⟩ := List.mem_flatMap.mp m
          have ha := List.mem_range.mp ha; have lb := long b
          obtain ⟨o, e⟩ := mem_pairs h'
          rw [← one_at h, ← one_at (b := b) (by omega : a < _), ← one_at (b := b) lb] at e; rw [← one_at (b := b) (by omega : a < _), ← one_at (b := b) lb] at o
          rcases e with e | e
          · exact .inr ⟨a, b, by omega, by omega, o, e⟩
          · exact .inr ⟨b, a, by omega, by omega, by rw [oth_sym]; exact o, e⟩
    exact fun n => go n n (long n)
  · intro x xy a; obtain ⟨b, n, h, e⟩ := kept_all x xy a; exact ⟨n, by rw [one_at h, e]⟩
#print axioms moments_alike
#print axioms no_who_present
#print axioms never_asked
#print axioms both_at_once_ends
#print axioms one_is_enough
#print axioms unordered
#print axioms start_mixes_not_made
#print axioms other_is_other
#print axioms mixes_blind_to_order
#print axioms cross_is_swing
#print axioms smaller_acts
#print axioms always_new
#print axioms can_go_round
#print axioms log_enough
#print axioms exactly_allowed
#print axioms roles_miss
#print axioms a_run_makes_all
end Audit16
