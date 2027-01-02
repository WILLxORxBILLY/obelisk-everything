/-
Remember.lean -- does the law "every positive pair performs" forget its start? Asked with no order. Lean 4.15.0 core only. No `sorry`. Any size.
An Item IS its derivation (F13, F14): a start item, named by its place, or [u, v]. Results are kept (decision 2).
`acts` is the list of acts performed so far, in any order, each act once (no copies).
-/
namespace Remember
inductive Item where
  | start (i : Nat) : Item
  | made (u v : Item) : Item
deriving DecidableEq
variable {V : Type} [Inhabited V] (add : V → V → V) (B : V → V → Bool) (first : List V)
def mean : Item → V
  | .start i => first.getD i default
  | .made u v => add (mean u) (mean v)
def Good : Item → Prop
  | .start i => i < first.length
  | .made u v => Good u ∧ Good v ∧ B (mean add first u) (mean add first v) = true
def size : Item → Nat
  | .start _ => 1
  | .made u v => size u + size v
structure Rules (add : V → V → V) (B : V → V → Bool) : Prop where
  silent : ∀ x, B x x = false
  sym : ∀ x y, B x y = B y x
  addR : ∀ x y z, B x (add y z) = xor (B x y) (B x z)
  back : ∀ x u, add (add x u) u = x
variable {add B first}
theorem addL (R : Rules add B) (x y z : V) : B (add x y) z = xor (B x z) (B y z) := by rw [R.sym, R.addR, R.sym z x, R.sym z y]

/-! ## 1. By meaning: endlessly many ways to mean the same (F13's own example, [[a,b],b]) -/
def again (x y : Item) : Nat → Item
  | 0 => x
  | n+1 => .made (.made (again x y n) y) y
theorem again_mean (R : Rules add B) (x y : Item) : ∀ n, mean add first (again x y n) = mean add first x
  | 0 => rfl
  | n+1 => by show add (add (mean add first (again x y n)) (mean add first y)) (mean add first y) = _; rw [R.back, again_mean R x y n]
theorem again_good (R : Rules add B) (x y : Item) (gx : Good add B first x) (gy : Good add B first y) (h : B (mean add first x) (mean add first y) = true) : ∀ n, Good add B first (again x y n)
  | 0 => gx
  | n+1 => by
      have b : B (mean add first (again x y n)) (mean add first y) = true := by rw [again_mean R]; exact h
      refine ⟨⟨again_good R x y gx gy h n, gy, b⟩, gy, ?_⟩
      show B (add (mean add first (again x y n)) (mean add first y)) (mean add first y) = true
      rw [addL R, b, R.silent]; rfl
theorem size_pos : ∀ x : Item, 0 < size x
  | .start _ => Nat.one_pos
  | .made u v => by have := size_pos u; simp only [size]; omega
theorem again_new (x y : Item) : ∀ n m, n < m → size (again x y n) < size (again x y m)
  | n, m+1, h => by
      have p := size_pos y
      have s : size (again x y (m+1)) = size (again x y m) + size y + size y := rfl
      by_cases e : n = m
      · rw [e, s]; omega
      · have := again_new x y n m (by omega); omega
/-- **Every meaning that is present and has something other to it is meant by endlessly many items the law allows.** -/
theorem no_end (R : Rules add B) (x y : Item) (gx : Good add B first x) (gy : Good add B first y) (h : B (mean add first x) (mean add first y) = true) :
    (∀ n, Good add B first (again x y n) ∧ mean add first (again x y n) = mean add first x) ∧ (∀ n m, n ≠ m → again x y n ≠ again x y m) := by
  refine ⟨fun n => ⟨again_good R x y gx gy h n, again_mean R x y n⟩, fun n m k e => ?_⟩
  have s := congrArg size e
  rcases Nat.lt_or_gt_of_ne k with l | l
  · have := again_new x y n m l; omega
  · have := again_new x y m n l; omega
/-- a meaning silent to everything present is never made, so its items are the start's own -/
theorem silent_stays (R : Rules add B) (w : V) (q : ∀ x, Good add B first x → B (mean add first x) w = false) :
    ∀ x, Good add B first x → mean add first x = w → ∃ i, x = .start i
  | .start i, _, _ => ⟨i, rfl⟩
  | .made u v, g, e => by
      have a := q u g.1
      rw [← e] at a
      have : B (mean add first u) (add (mean add first u) (mean add first v)) = true := by rw [R.addR, R.silent, g.2.2]; rfl
      rw [show mean add first (.made u v) = add (mean add first u) (mean add first v) from rfl, this] at a; cases a

/-! ## 2. At every moment, in every order: what is present, plus what is waiting, less all the pairs, is the start -/
variable [DecidableEq V]
def starts (first : List V) : List Item := (List.range first.length).map .start
/-- what is present after the acts -/
def world (first : List V) (acts : List (Item × Item)) : List Item := starts first ++ acts.map (fun p => .made p.1 p.2)
/-- every ordered positive pair of present items -/
def pairs (add : V → V → V) (B : V → V → Bool) (first : List V) (acts : List (Item × Item)) : List (Item × Item) :=
  (world first acts).flatMap (fun u => ((world first acts).filter (fun v => B (mean add first u) (mean add first v))).map (fun v => (u, v)))
def makes (add : V → V → V) (first : List V) (w : V) (p : Item × Item) : Bool := add (mean add first p.1) (mean add first p.2) == w
/-- present items that mean w; pairs that would make w; those of them still waiting -/
def presentOf (add : V → V → V) (first : List V) (acts : List (Item × Item)) (w : V) : Nat := (world first acts).countP (fun x => mean add first x == w)
def pairsOf (add : V → V → V) (B : V → V → Bool) (first : List V) (acts : List (Item × Item)) (w : V) : Nat := (pairs add B first acts).countP (makes add first w)
def waitingOf (add : V → V → V) (B : V → V → Bool) (first : List V) (acts : List (Item × Item)) (w : V) : Nat :=
  (pairs add B first acts).countP (fun p => makes add first w p && !decide (p ∈ acts))
def startOf (add : V → V → V) (first : List V) (w : V) : Nat := (starts first).countP (fun x => mean add first x == w)
/-- the acts are allowed: each is a positive pair of items that are present -/
def Allowed (add : V → V → V) (B : V → V → Bool) (first : List V) (acts : List (Item × Item)) : Prop := ∀ p, p ∈ acts → p ∈ pairs add B first acts
theorem count_le_one {α : Type} [DecidableEq α] : ∀ l : List α, l.Nodup → ∀ a, List.count a l ≤ 1
  | [], _, _ => by simp
  | b :: l, h, a => by
      have h1 := List.nodup_cons.mp h
      by_cases e : b = a
      · subst e; rw [List.count_cons_self, List.count_eq_zero_of_not_mem h1.1]; exact Nat.le_refl _
      · rw [List.count_cons_of_ne (fun k => e k.symm)]; exact count_le_one l h1.2 a
theorem same_members {α : Type} [DecidableEq α] (l m : List α) (hl : l.Nodup) (hm : m.Nodup) (h : ∀ a, a ∈ l ↔ a ∈ m) : l.Perm m := by
  rw [List.perm_iff_count]; intro a
  have p := count_le_one l hl a; have q := count_le_one m hm a
  by_cases k : a ∈ l
  · have r := List.count_pos_iff.mpr k; have s := List.count_pos_iff.mpr ((h a).mp k); omega
  · rw [List.count_eq_zero_of_not_mem k, List.count_eq_zero_of_not_mem (fun z => k ((h a).mpr z))]
theorem world_nodup (acts : List (Item × Item)) (nd : acts.Nodup) : (world first acts).Nodup := by
  unfold world starts List.Nodup; rw [List.pairwise_append]
  refine ⟨?_, ?_, ?_⟩
  · rw [List.pairwise_map]; exact (List.nodup_range _).imp (fun {a b} h e => h (by cases e; rfl))
  · rw [List.pairwise_map]; exact List.Pairwise.imp (fun {a b} h e => h (by cases a; cases b; cases e; rfl)) nd
  · intro x hx y hy e
    obtain ⟨i, _, a⟩ := List.mem_map.mp hx; obtain ⟨p, _, b⟩ := List.mem_map.mp hy
    rw [← a, ← b] at e; cases e
theorem pairs_nodup (acts : List (Item × Item)) (nd : acts.Nodup) : (pairs add B first acts).Nodup := by
  have wn := world_nodup (first := first) acts nd
  unfold pairs List.Nodup; rw [List.pairwise_flatMap]
  refine ⟨fun u _ => ?_, List.Pairwise.imp (fun {a b} h x hx y hy e => ?_) wn⟩
  · rw [List.pairwise_map]; exact List.Pairwise.imp (fun {a b} h e => h (by cases e; rfl)) (wn.filter _)
  · obtain ⟨_, _, e1⟩ := List.mem_map.mp hx; obtain ⟨_, _, e2⟩ := List.mem_map.mp hy
    rw [← e1, ← e2] at e; cases e; exact h rfl
theorem split_count {α : Type} (p q : α → Bool) : ∀ l : List α, l.countP p = l.countP (fun a => p a && q a) + l.countP (fun a => p a && !q a)
  | [] => rfl
  | a :: l => by simp only [List.countP_cons, split_count p q l]; cases p a <;> cases q a <;> simp <;> omega
/-- **The exact balance.** After any acts, in any order, each act once: present(w) + waiting(w) = start(w) + pairs(w). -/
theorem balance (acts : List (Item × Item)) (nd : acts.Nodup) (ok : Allowed add B first acts) (w : V) :
    presentOf add first acts w + waitingOf add B first acts w = startOf add first w + pairsOf add B first acts w := by
  have pn := pairs_nodup (add := add) (B := B) (first := first) acts nd
  have done : (pairs add B first acts).countP (fun p => makes add first w p && decide (p ∈ acts)) = acts.countP (makes add first w) := by
    rw [← List.countP_filter]
    refine (same_members _ _ (pn.filter _) nd (fun p => ?_)).countP_eq _
    rw [List.mem_filter]; exact ⟨fun h => by simpa using h.2, fun h => ⟨ok p h, by simpa using h⟩⟩
  have here : presentOf add first acts w = startOf add first w + acts.countP (makes add first w) := by
    unfold presentOf world startOf; rw [List.countP_append, List.countP_map]; rfl
  have s := split_count (makes add first w) (fun p => decide (p ∈ acts)) (pairs add B first acts)
  unfold pairsOf waitingOf; rw [here, s, done]; omega

/-! ## 3. Two different starts, the same present amounts -/
def B1 (x y : Fin 4) : Bool := x != 0 && y != 0 && x != y
def a1 (x y : Fin 4) : Fin 4 := ⟨(x.val ^^^ y.val) % 4, Nat.mod_lt _ (by decide)⟩
instance : Inhabited (Fin 4) := ⟨0⟩
def startA : List (Fin 4) := [1, 2]
def startB : List (Fin 4) := [1, 1, 2]
def actsA : List (Item × Item) := [(.start 0, .start 1), (.start 1, .start 0), (.start 1, .made (.start 0) (.start 1))]
def actsB : List (Item × Item) := [(.start 0, .start 2), (.start 2, .start 0)]
/-- x, y after three acts and x, x, y after two acts: both hold 2 x, 1 y and 2 (x + y). Only what is waiting differs: 3 against 4 pairs that would make x. -/
theorem they_meet : (∀ w, presentOf a1 startA actsA w = presentOf a1 startB actsB w) ∧ presentOf a1 startA actsA 1 = 2 ∧ presentOf a1 startA actsA 2 = 1 ∧ presentOf a1 startA actsA 3 = 2 ∧
    waitingOf a1 B1 startA actsA 1 = 3 ∧ waitingOf a1 B1 startB actsB 1 = 4 ∧ startOf a1 startA 1 = 1 ∧ startOf a1 startB 1 = 2 := by decide
theorem both_allowed : actsA.Nodup ∧ Allowed a1 B1 startA actsA ∧ actsB.Nodup ∧ Allowed a1 B1 startB actsB := by unfold Allowed; decide
#print axioms no_end
#print axioms silent_stays
#print axioms balance
#print axioms they_meet
#print axioms both_allowed
end Remember
