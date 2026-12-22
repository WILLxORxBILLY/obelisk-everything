import Arrow
namespace Bridge
open Arrow Obelisk
variable {X L Q : Type}
theorem enough {R : Type} (line : X → L) (answer : X → Q → Bool) (r : X → R)
    (sep : ∀ x y, line x = line y → answer x = answer y → x = y) :
    Rec (fun x => (line x,r x)) answer ↔ Rec (fun x => (line x,r x)) id := by
  unfold Rec
  rw [recovery_iff_constant_on_fibres,recovery_iff_constant_on_fibres]
  constructor
  · intro h x y e
    exact sep x y (congrArg Prod.fst e) (h x y e)
  · intro h x y e
    have a : x = y := h x y e
    exact congrArg answer a

-- Reduced response rows. None is the unchanged triple.
-- Some (block,slot) marks the one omitted element of a block of four.
abbrev Query := Fin 3 × Fin 4
abbrev State := Fin 13
def hit (s : State) (q : Query) : Bool :=
  (s.val / 4 == q.1.val) && (s.val % 4 != q.2.val)
def slots : List Query :=
  [(0,0),(0,1),(0,2),(0,3),(1,0),(1,1),(1,2),(1,3),(2,0),(2,1),(2,2),(2,3)]
def row (s : State) := slots.map (hit s)
set_option maxHeartbeats 2000000 in
theorem separate : ∀ x y : State, row x = row y → x = y := by decide +kernel
theorem recover : Rec row id :=
  (recovery_iff_constant_on_fibres _ _).mpr separate

theorem price (m : Nat) :
    (∃ s : State → Fin m, Rec (fun x => ((),s x)) row) ↔ 13 ≤ m := by
  refine exactRepair _ _ id (fun _ _ => rfl) separate id ?_
  intro x y _ e
  change x = y at e
  exact congrArg row e
#print axioms enough
#print axioms recover
#print axioms price
end Bridge

namespace Reciprocal
open Obelisk Arrow Bridge

-- Ordered roles are retained. Full menus on both sides give a pair of response rows.
def joint (i : Fin 169) :=
  (row ⟨i.val / 13, by omega⟩, row ⟨i.val % 13, by omega⟩)
theorem distinct : Inj joint := by
  intro x y eq
  have h := congrArg Fin.val (separate _ _ (congrArg Prod.fst eq))
  have k := congrArg Fin.val (separate _ _ (congrArg Prod.snd eq))
  change x.val / 13 = y.val / 13 at h
  change x.val % 13 = y.val % 13 at k
  exact Fin.ext (by omega)

theorem jointPrice (m : Nat) :
    (∃ s : Fin 169 → Fin m, Rec (fun i => ((),s i)) joint) ↔ 169 ≤ m := by
  refine exactRepair _ _ id (fun _ _ => rfl) distinct id ?_
  intro x y _ h
  change x = y at h
  exact congrArg joint h

-- At fixed L a restricted menu exposes the first r outside cosets.
def limited (r : Nat) (s : State) :=
  if s.val < 4*r then s else (12 : State)
def restricted (r : Nat) (s : State) :=
  (slots.filter (fun p => p.1.val < r)).map (hit s)
set_option maxHeartbeats 4000000 in
theorem partialRows : ∀ (r : Fin 4) (x y : State),
    restricted r.val x = restricted r.val y ↔ limited r.val x = limited r.val y := by
  decide +kernel

-- If 13 distinguishable messages have total dimension ≤14, every non-singleton
-- orbit of equal rank has rank one. Three exceptions are already too many.
theorem ranks (a b c d : Nat) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (h : a + 3*b + 9*c ≤ d) (u : d ≤ 14) :
    13 ≤ d ∧ b = 1 ∧ c = 1 ∧ a ≤ 2 := by omega

-- A phase fixed by inversion and of order dividing three must be one.
theorem phase {G : Type} (mul : G → G → G) (one x : G)
    (cube : mul (mul x x) x = one) (inverse : x = mul x x) : x = one := by
  rw [← inverse,← inverse] at cube
  exact cube

theorem traceMismatch (extra : Nat) : 1 + extra ≠ 4 + extra := by omega

-- Risky simultaneous updates demand a choice which cannot be swap invariant.
theorem deadlock (a b : Bool) (safe : ¬(a = true ∧ b = true)) (sym : a = b) :
    a = false ∧ b = false := by
  cases a <;> cases b <;> simp_all

-- Selecting one role is sufficient to specify one of two actions.
theorem schedulePrice (m : Nat) :
    (∃ s : Fin 2 → Fin m, Rec (fun i => ((),s i)) id) ↔ 2 ≤ m :=
  exactRepair _ _ id (fun _ _ => rfl) (fun _ _ h => h) id (fun _ _ _ h => h)

-- A fixed state gives a stationary history of arbitrary length.
theorem constantModel {A : Type} (valid : A → Prop) (x : A) (h : valid x) :
    ∃ f : Nat → A, (∀ n, valid (f n)) ∧ ∀ n, f n = f (n+1) :=
  ⟨fun _ => x, fun _ => h, fun _ => rfl⟩
#print axioms jointPrice
#print axioms partialRows
#print axioms ranks
#print axioms phase
#print axioms traceMismatch
#print axioms deadlock
#print axioms schedulePrice
#print axioms constantModel
end Reciprocal
