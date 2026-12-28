/-
Bit.lean -- how much freedom does a law have, once names cannot matter? Lean 4.15.0 core only. No `sorry`. Any size, any number of pairs.
A law looks at the present world and at an ordered pair (u, v) of meanings, and says "act" or "not".
The world is a function s: at each meaning, what is present there. It can say WHICH meanings are present (s : V → Bool) or HOW MANY items mean it (s : V → Nat).
Nameless: a turn (F18) is a relabelling that keeps every comparison. Turn the world and the pair together, and the law must answer the same.
-/
namespace Bit
variable {V : Type}
/-- F2, F7, F8: the comparison and fusion -/
structure Rules (add : V → V → V) (B : V → V → Bool) : Prop where
  silent : ∀ x, B x x = false
  sym : ∀ x y, B x y = B y x
  addR : ∀ x y z, B x (add y z) = xor (B x y) (B x z)
  back : ∀ x u, add (add x u) u = x
  comm : ∀ x y, add x y = add y x
  assoc : ∀ x y z, add (add x y) z = add x (add y z)
/-- F18 -/
def turn (add : V → V → V) (B : V → V → Bool) (a x : V) : V := if B a x then add x a else x
variable {add : V → V → V} {B : V → V → Bool}
theorem turn_on {a x : V} (h : B a x = true) : turn add B a x = add x a := by simp [turn, h]
theorem turn_off {a x : V} (h : B a x = false) : turn add B a x = x := by simp [turn, h]
theorem turn_keeps (R : Rules add B) (a x y : V) : B (turn add B a x) (turn add B a y) = B x y := by
  have l : ∀ p q r, B (add p q) r = xor (B p r) (B q r) := fun p q r => by rw [R.sym, R.addR, R.sym r p, R.sym r q]
  cases hx : B a x <;> cases hy : B a y <;> simp [turn, hx, hy, l, R.addR, R.silent, R.sym x a, R.sym y a]
theorem turn_twice (R : Rules add B) (a x : V) : turn add B a (turn add B a x) = x := by
  cases h : B a x
  · rw [turn_off h, turn_off h]
  · rw [turn_on h, turn_on (by rw [R.addR, h, R.silent]; rfl), R.back]
/-- T is closed: what an other pair of members makes is a member. This is where every start ends, by meaning. -/
def Closed (add : V → V → V) (B : V → V → Bool) (T : V → Prop) : Prop := ∀ u v, T u → T v → B u v = true → T (add u v)
/-- T hangs together: what passes from each member to every member other to it holds for all or for none -/
def Hangs (B : V → V → Bool) (T : V → Prop) : Prop := ∀ P : V → Prop, (∀ u v, T u → T v → B u v = true → P u → P v) → ∀ u v, T u → T v → P u → P v
theorem turn_stays {T : V → Prop} (c : Closed add B T) (R : Rules add B) {a x : V} (ha : T a) (hx : T x) : T (turn add B a x) := by
  cases h : B a x
  · rw [turn_off h]; exact hx
  · rw [turn_on h]; exact c x a hx ha (by rw [R.sym]; exact h)
/-- **1. Fix u; its partners are all alike.** A question about pairs that no turn by a member changes has one answer for all members other to u. -/
theorem partners_alike (R : Rules add B) {T : V → Prop} (c : Closed add B T) (Q : V → V → Prop) (q : ∀ a u v, T a → T u → T v → (Q (turn add B a u) (turn add B a v) ↔ Q u v))
    {u v w : V} (hu : T u) (hv : T v) (hw : T w) (uv : B u v = true) (uw : B u w = true) : Q u v → Q u w := by
  -- if v and w are other, the turn by v + w carries v to w and leaves u
  have near : ∀ v w, T v → T w → B u v = true → B u w = true → B v w = true → Q u v → Q u w := by
    intro v w hv hw uv uw vw k
    have ha : T (add v w) := c v w hv hw vw
    have fu : turn add B (add v w) u = u := turn_off (by rw [R.sym, R.addR, uv, uw]; rfl)
    have fv : turn add B (add v w) v = w := by
      rw [turn_on (by rw [R.sym, R.addR, R.silent, vw]; rfl), ← R.assoc, R.comm v v]
      rw [R.comm (add v v) w, ← R.assoc, R.back]
    have := (q _ u v ha hu hv).mpr k
    rw [fu, fv] at this; exact this
  intro k
  cases vw : B v w
  · -- v and w silent: go by way of u + v
    have hm : T (add v u) := c v u hv hu (by rw [R.sym]; exact uv)
    have um : B u (add v u) = true := by rw [R.addR, uv, R.silent]; rfl
    have mw : B (add v u) w = true := by rw [R.sym, R.addR, R.sym w v, vw, R.sym w u, uw]; rfl
    have k2 : Q u (add v u) := by
      have := (q u u v hu hu hv).mpr k
      rw [turn_off (R.silent u), turn_on uv] at this; exact this
    exact near _ _ hm hw um uw mw k2
  · exact near v w hv hw uv uw vw k
/-- u and v can change places -/
theorem flip (R : Rules add B) {T : V → Prop} (c : Closed add B T) (Q : V → V → Prop) (q : ∀ a u v, T a → T u → T v → (Q (turn add B a u) (turn add B a v) ↔ Q u v))
    {u v : V} (hu : T u) (hv : T v) (uv : B u v = true) : Q u v → Q v u := by
  intro k
  have ha : T (add u v) := c u v hu hv uv
  have vu : B v u = true := by rw [R.sym]; exact uv
  have e1 : turn add B (add u v) u = v := by
    rw [turn_on (by rw [R.sym, R.addR, R.silent, uv]; rfl), ← R.assoc, R.comm u u, R.comm (add u u) v, ← R.assoc, R.back]
  have e2 : turn add B (add u v) v = u := by
    rw [turn_on (by rw [R.sym, R.addR, R.silent, vu]; rfl), R.comm u v, ← R.assoc, R.comm v v, R.comm (add v v) u, ← R.assoc, R.back]
  have := (q _ u v ha hu hv).mpr k
  rw [e1, e2] at this; exact this
/-- **2. All or nothing.** In a closed world that hangs together, such a question has one answer for every other pair, in both directions. -/
theorem all_alike (R : Rules add B) {T : V → Prop} (c : Closed add B T) (h : Hangs B T) (Q : V → V → Prop) (q : ∀ a u v, T a → T u → T v → (Q (turn add B a u) (turn add B a v) ↔ Q u v))
    {u v x y : V} (hu : T u) (hv : T v) (uv : B u v = true) (hx : T x) (hy : T y) (xy : B x y = true) : Q u v → Q x y := by
  intro k
  have step := h (fun z => ∀ w, T w → B z w = true → Q z w) (fun a b ha hb ab pa w hw bw =>
    partners_alike R c Q q hb ha hw (by rw [R.sym]; exact ab) bw (flip R c Q q ha hb ab (pa b hb ab))) u x hu hx
    (fun w hw uw => partners_alike R c Q q hu hv hw uv uw k)
  exact step y hy xy
/-! ## Laws -/
/-- a law: the world, the pair, the answer -/
def Law (V σ : Type) : Type := (V → σ) → V → V → Bool
/-- names do not matter: relabel the world and the pair by one turn, and the answer is the same -/
def Nameless {σ : Type} (add : V → V → V) (B : V → V → Bool) (L : Law V σ) : Prop := ∀ a s u v, L (fun x => s (turn add B a x)) (turn add B a u) (turn add B a v) = L s u v
/-- **3. One bit.** If the world looks the same after every turn by a member, a nameless law acts on all other pairs of members or on none. -/
theorem one_bit {σ : Type} (R : Rules add B) {T : V → Prop} (c : Closed add B T) (h : Hangs B T) (L : Law V σ) (n : Nameless add B L) (s : V → σ)
    (even : ∀ a x, T a → s (turn add B a x) = s x) {u v x y : V} (hu : T u) (hv : T v) (uv : B u v = true) (hx : T x) (hy : T y) (xy : B x y = true) : L s u v = L s x y := by
  have q : ∀ b, ∀ a u v, T a → T u → T v → (L s (turn add B a u) (turn add B a v) = b ↔ L s u v = b) := by
    intro b a u v ha _ _
    have k := n a s u v
    rw [show (fun x => s (turn add B a x)) = s from funext (fun x => even a x ha)] at k; rw [k]
  exact (all_alike R c h (fun p r => L s p r = L s u v) (q _) hu hv uv hx hy xy rfl).symm
/-- the world that says only WHICH meanings are present, when exactly the members of T are: it looks the same after every turn by a member -/
theorem which_is_even [DecidableEq V] (R : Rules add B) {T : V → Prop} [DecidablePred T] (c : Closed add B T) : ∀ a x, T a → decide (T (turn add B a x)) = decide (T x) := by
  intro a x ha; apply decide_eq_decide.mpr; constructor
  · intro k; have := turn_stays c R ha k; rw [turn_twice R] at this; exact this
  · exact turn_stays c R ha
/-! ## For ever -/
/-- one round, by meaning: what was present stays (decision 2), and every other pair the law acts on adds its sum -/
def next (add : V → V → V) (B : V → V → Bool) (L : Law V Prop) (s : V → Prop) : V → Prop := fun w => s w ∨ ∃ u v, s u ∧ s v ∧ B u v = true ∧ L s u v = true ∧ w = add u v
def run (add : V → V → V) (B : V → V → Bool) (L : Law V Prop) (s : V → Prop) : Nat → V → Prop | 0 => s | n+1 => next add B L (run add B L s n)
theorem closed_stays (L : Law V Prop) {T : V → Prop} (c : Closed add B T) : ∀ n, run add B L T n = T
  | 0 => rfl
  | n+1 => by
      show next add B L (run add B L T n) = T
      rw [closed_stays L c n]; funext w; apply propext; constructor
      · rintro (k | ⟨u, v, hu, hv, uv, _, e⟩)
        · exact k
        · rw [e]; exact c u v hu hv uv
      · exact .inl
/-- **4. A start that already holds all its meanings.** One act (decision 1), by a nameless law that reads which meanings are present (decision 4), makes every other pair act, both ways round, in every round, for ever. -/
theorem forced_for_ever (R : Rules add B) {T : V → Prop} (c : Closed add B T) (h : Hangs B T) (L : Law V Prop) (n : Nameless add B L)
    {u v : V} (hu : T u) (hv : T v) (uv : B u v = true) (did : L T u v = true) : ∀ k x y, T x → T y → B x y = true → L (run add B L T k) x y = true := by
  intro k x y hx hy xy; rw [closed_stays L c k, ← did]
  refine one_bit R c h L n T (fun a z ha => propext ⟨fun p => ?_, turn_stays c R ha⟩) hx hy xy hu hv uv
  have := turn_stays c R ha p; rw [turn_twice R] at this; exact this
/-! ## The bit is real: both sides exist -/
theorem turn_add (R : Rules add B) (a u v : V) : turn add B a (add u v) = add (turn add B a u) (turn add B a v) := by
  have e := R.addR a u v
  cases hu : B a u <;> cases hv : B a v <;> rw [hu, hv] at e
  · rw [turn_off e, turn_off hu, turn_off hv]
  · rw [turn_on e, turn_off hu, turn_on hv, R.assoc]
  · rw [turn_on e, turn_on hu, turn_off hv, R.assoc, R.comm v a, ← R.assoc]
  · rw [turn_off e, turn_on hu, turn_on hv, R.assoc, ← R.assoc a v a, R.comm a v, R.back]
/-- the chain's law: every other pair acts -/
def every (B : V → V → Bool) : Law V Prop := fun _ u v => B u v
open Classical in
/-- step 79's other law: an other pair acts only if nothing present means its sum -/
noncomputable def noCopy (add : V → V → V) (B : V → V → Bool) : Law V Prop := fun s u v => B u v && !decide (s (add u v))
theorem every_nameless (R : Rules add B) : Nameless add B (every B) := fun a _ u v => turn_keeps R a u v
theorem noCopy_nameless (R : Rules add B) : Nameless add B (noCopy add B) := by
  intro a s u v
  have k : turn add B a (add (turn add B a u) (turn add B a v)) = add u v := by rw [turn_add R, turn_twice R, turn_twice R]
  apply Bool.eq_iff_iff.mpr
  simp only [noCopy, Bool.and_eq_true, Bool.not_eq_true', decide_eq_false_iff_not, turn_keeps R, k]
/-- **5. Go or stop.** In a closed world `every` acts on every other pair and `noCopy` on none. By 3 there is no third answer. -/
theorem go_or_stop {T : V → Prop} (c : Closed add B T) {u v : V} (hu : T u) (hv : T v) (uv : B u v = true) : every B T u v = true ∧ noCopy add B T u v = false :=
  ⟨uv, by unfold noCopy; simp [c u v hu hv uv]⟩
#print axioms noCopy_nameless
#print axioms go_or_stop
#print axioms all_alike
#print axioms one_bit
#print axioms forced_for_ever
end Bit
