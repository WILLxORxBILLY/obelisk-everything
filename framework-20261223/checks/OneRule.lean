/-
OneRule.lean -- what is a made thing other to? Lean 4.15.0 core only. No `sorry`. No imports.
Agent-written, Dec 30, 2026 (Maldacena session). Step 184. The register extends comparison to made things by definition: "Extend D bilinearly through both arguments" (F8). Is that put in, or forced?
Here nothing is said of adding, of profiles as vectors, or of a frame. There are items, a comparison D of any two things, and [u, v] for u and v that are other. The demands:
- `sym`, `self`: F2. What a is to b, b is to a; nothing is other to itself.
- `table`: what [u, v] is to w is fixed by what u is to w and what v is to w. Which u, v, w they are does not matter (decisions 3 and 4). g is the table; there are 16.
- `Fresh`: one made thing is really new. By x and y it can be told from nothing, from x, and from y.
Results.
1. `one_rule`    then [u, v] is other to w just when exactly one of u and v is, for all things u, v, w there are, in every world. g is the sum.
2. `three_taken` why: x and y give four possible answers. Nothing, x and y take three. The new thing has the fourth.
3. `also_new`    and with the sum every made thing is new to its makers.
   `sum_meets`  and the sum meets all demands, whatever the items are to each other (any symmetric table with nothing other to itself).
4. Demands taken away: `without_self` (either), `without_fresh` (never, both, as the first), `without_sym` (not both).
-/
namespace OneRule
/-- a thing: an item, or made of two -/
inductive Thing (I : Type) | item (i : I) | made (u v : Thing I)
open Thing
variable {I : Type}
/-- the things there are: the items, and [u, v] for u and v that are there and are other -/
inductive There (D : Thing I → Thing I → Bool) : Thing I → Prop
  | item (i : I) : There D (item i)
  | made {u v : Thing I} : There D u → There D v → D u v = true → There D (made u v)
/-- the demands on a comparison D, with the table g -/
structure Demands (D : Thing I → Thing I → Bool) (g : Bool → Bool → Bool) : Prop where
  sym : ∀ a b, There D a → There D b → D a b = D b a
  self : ∀ a, There D a → D a a = false
  table : ∀ u v w, There D u → There D v → There D w → D u v = true → D (made u v) w = g (D u w) (D v w)
/-- c is new, as x and y see it: not nothing, not x, not y -/
def Fresh (D : Thing I → Thing I → Bool) (x y c : Thing I) : Prop :=
  ¬ (D c x = false ∧ D c y = false) ∧ ¬ (D c x = D x x ∧ D c y = D x y) ∧ ¬ (D c x = D y x ∧ D c y = D y y)
variable {D : Thing I → Thing I → Bool} {g : Bool → Bool → Bool}
/-- **Three of the four answers are taken.** So what is new is other to both. -/
theorem three_taken {x y c : Thing I} (sx : D x x = false) (sy : D y y = false) (xy : D x y = true) (yx : D y x = true) (f : Fresh D x y c) : D c x = true ∧ D c y = true := by
  obtain ⟨a, b, d⟩ := f; rw [sx, xy] at b; rw [sy, yx] at d
  cases p : D c x <;> cases q : D c y
  · exact absurd ⟨p, q⟩ a
  · exact absurd ⟨p, q⟩ b
  · exact absurd ⟨p, q⟩ d
  · exact ⟨rfl, rfl⟩
/-- **One rule.** -/
theorem one_rule (h : Demands D g) {x y : Thing I} (tx : There D x) (ty : There D y) (xy : D x y = true) (f : Fresh D x y (made x y)) :
    ∀ u v w, There D u → There D v → There D w → D u v = true → D (made u v) w = (D u w != D v w) := by
  have yx : D y x = true := by rw [h.sym y x ty tx]; exact xy
  have tz : There D (made x y) := .made tx ty xy
  obtain ⟨zx, zy⟩ := three_taken (h.self x tx) (h.self y ty) xy yx f
  have g01 : g false true = true := by have := h.table x y x tx ty tx xy; rw [zx, h.self x tx, yx] at this; exact this.symm
  have g10 : g true false = true := by have := h.table x y y tx ty ty xy; rw [zy, h.self y ty, xy] at this; exact this.symm
  have g11 : g true true = false := by
    have := h.table x y _ tx ty tz xy
    rw [h.self _ tz, h.sym x _ tx tz, h.sym y _ ty tz, zx, zy] at this; exact this.symm
  intro u v w tu tv tw uv
  have t := h.table u v w tu tv tw uv
  cases p : D u w <;> cases q : D v w <;> rw [p, q] at t
  · -- w is silent to both. If [u, v] were other to it, [w, [u, v]] would be other to [u, v] and not other to it.
    cases k : D (made u v) w with
    | false => rfl
    | true =>
      have tt : There D (made u v) := .made tu tv uv
      have wt : D w (made u v) = true := by rw [h.sym _ _ tw tt]; exact k
      have ts : There D (made w (made u v)) := .made tw tt wt
      have utu : D (made u v) u = true := by rw [h.table u v u tu tv tu uv, h.self u tu, h.sym v u tv tu, uv]; exact g01
      have vtv : D (made u v) v = true := by rw [h.table u v v tu tv tv uv, h.self v tv, uv]; exact g10
      have su : D (made w (made u v)) u = true := by rw [h.table _ _ u tw tt tu wt, h.sym w u tw tu, p, utu]; exact g01
      have sv : D (made w (made u v)) v = true := by rw [h.table _ _ v tw tt tv wt, h.sym w v tw tv, q, vtv]; exact g01
      have one : D (made u v) (made w (made u v)) = false := by rw [h.table u v _ tu tv ts uv, h.sym u _ tu ts, h.sym v _ tv ts, su, sv]; exact g11
      have two : D (made w (made u v)) (made u v) = true := by rw [h.table _ _ _ tw tt tt wt, wt, h.self _ tt]; exact g10
      rw [h.sym _ _ ts tt, one] at two; exact absurd two (by decide)
  · rw [t]; exact g01
  · rw [t]; exact g10
  · rw [t]; exact g11
/-- With it every made thing is new to its own makers. -/
theorem also_new (sym : ∀ a b, There D a → There D b → D a b = D b a) (self : ∀ a, There D a → D a a = false) (sum : ∀ u v w, There D u → There D v → There D w → D u v = true → D (made u v) w = (D u w != D v w)) {u v : Thing I}
    (tu : There D u) (tv : There D v) (uv : D u v = true) : Fresh D u v (made u v) := by
  have vu : D v u = true := by rw [sym v u tv tu]; exact uv
  have a : D (made u v) u = true := by rw [sum u v u tu tv tu uv, self u tu, vu]; rfl
  have b : D (made u v) v = true := by rw [sum u v v tu tv tv uv, self v tv, uv]; rfl
  refine ⟨fun h => ?_, fun h => ?_, fun h => ?_⟩
  · rw [a] at h; exact absurd h.1 (by decide)
  · rw [a, self u tu] at h; exact absurd h.1 (by decide)
  · rw [b, self v tv] at h; exact absurd h.2 (by decide)
/-! ## Each demand is needed. Two items x and y, and a third, w -/
/-- D worked out from a table: open the left thing first, then the right -/
def onItem (b : I → I → Bool) (g : Bool → Bool → Bool) : Thing I → I → Bool | item i, j => b i j | made u v, j => g (onItem b g u j) (onItem b g v j)
def by' (b : I → I → Bool) (g : Bool → Bool → Bool) (c : Thing I) : Thing I → Bool | item j => onItem b g c j | made u v => g (by' b g c u) (by' b g c v)
/-- **The sum meets all demands,** for any items. -/
theorem sum_meets {b : I → I → Bool} (sb : ∀ i j, b i j = b j i) (ib : ∀ i, b i i = false) : Demands (by' b (fun p q => p != q)) (fun p q => p != q) := by
  have left : ∀ u v w, by' b (fun p q => p != q) (made u v) w = (by' b (fun p q => p != q) u w != by' b (fun p q => p != q) v w) := by
    intro u v w; induction w with
    | item j => rfl
    | made p q ip iq =>
      show (by' b _ (made u v) p != by' b _ (made u v) q) = ((by' b _ u p != by' b _ u q) != (by' b _ v p != by' b _ v q))
      rw [ip, iq]
      cases by' b (fun p q => p != q) u p <;> cases by' b (fun p q => p != q) u q <;> cases by' b (fun p q => p != q) v p <;> cases by' b (fun p q => p != q) v q <;> rfl
  have sym : ∀ c d, by' b (fun p q => p != q) c d = by' b (fun p q => p != q) d c := by
    intro c d; induction d generalizing c with
    | item j => induction c with
      | item i => exact sb i j
      | made u v iu iv => rw [left, iu, iv]; rfl
    | made p q ip iq => rw [left p q c, ← ip c, ← iq c]; rfl
  have self : ∀ c, by' b (fun p q => p != q) c c = false := by
    intro c; induction c with
    | item i => exact ib i
    | made u v iu iv =>
      show (by' b _ (made u v) u != by' b _ (made u v) v) = false
      rw [left, left, iu, iv, sym v u]
      cases by' b (fun p q => p != q) u v <;> rfl
  exact ⟨fun c d _ _ => sym c d, fun c _ => self c, fun u v w _ _ _ _ => left u v w⟩
def ab : Bool → Bool → Bool := fun i j => i != j
abbrev x : Thing Bool := item false
abbrev y : Thing Bool := item true
/-- without "nothing is other to itself": "either" is new, and [x, y] is other to itself -/
theorem without_self : let D := by' ab (fun p q => p || q); Fresh D x y (made x y) ∧ D (made x y) (made x y) = true := by unfold Fresh; decide
/-- without "really new": "never" and "both" give nothing, "as the first" gives x again. In all three nothing is other to itself. -/
theorem without_fresh : (∀ g ∈ [fun _ _ => false, fun p q => p && q, fun p _ => p], ¬ Fresh (by' ab g) x y (made x y) ∧ by' ab g (made x y) (made x y) = false) ∧
    (by' ab (fun p _ => p) (made x y) x = by' ab (fun p _ => p) x x ∧ by' ab (fun p _ => p) (made x y) y = by' ab (fun p _ => p) x y) := by unfold Fresh; decide
/-- three items: 0 and 1 are other, 2 is silent to both -/
def three : Fin 3 → Fin 3 → Bool := fun i j => (i.val, j.val) == (0, 1) || (i.val, j.val) == (1, 0)
/-- without "what a is to b, b is to a": "not both" is new, and then [u, v] is not to [w, [u, v]] what that is to [u, v] -/
theorem without_sym : let D := by' three (fun p q => !(p && q)); let t : Thing (Fin 3) := made (item 0) (item 1); let s := made (item 2) t
    Fresh D (item 0) (item 1) t ∧ D (item 2) t = true ∧ D t t = false ∧ D s t ≠ D t s := by unfold Fresh; decide
#print axioms three_taken
#print axioms one_rule
#print axioms also_new
#print axioms sum_meets
#print axioms without_self
#print axioms without_fresh
#print axioms without_sym
end OneRule
