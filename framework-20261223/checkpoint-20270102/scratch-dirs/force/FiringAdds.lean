/-! # A firing adds an item; it does not change its target. Lean 4.15.0, core only.
Agent-written (framework session), Dec 28, 2026. Two readings of "a fires on x" give the same new meaning, T_a(x) = x + a
(F18, `produce`). They differ only in whether x stays. `rep` removes x; `addI` keeps it. These are the consequences checked. -/
namespace FiringAdds
variable {V : Type} (add : V → V → V) (B : V → V → Bool)
structure Rules : Prop where
  silent : ∀ x, B x x = false
  sym : ∀ x y, B x y = B y x
  addR : ∀ x y z, B x (add y z) = xor (B x y) (B x z)
  back : ∀ x u, add (add x u) u = x
def turn (a x : V) : V := if B a x then add x a else x
variable {add B}
/-- **1. Under replacement a positive act stays positive and undoes itself** (F18: T_a² = I, B kept). So the same pair, fired again
by "every positive pair fires", gives back the state before. -/
theorem stays_positive (R : Rules add B) (a x : V) : B a (turn add B a x) = B a x := by
  unfold turn; cases h : B a x
  · show B a x = false; exact h
  · show B a (add x a) = true; rw [R.addR, h, R.silent]; rfl
theorem undoes (R : Rules add B) (a x : V) : turn add B a (turn add B a x) = x := by
  unfold turn; cases h : B a x
  · simp [h]
  · have : B a (add x a) = true := by rw [R.addR, h, R.silent]; rfl
    simp [this, R.back]
theorem addL (R : Rules add B) (x y z : V) : B (add x y) z = xor (B x z) (B y z) := by
  rw [R.sym, R.addR, R.sym z x, R.sym z y]
/-- **2. Firing every positive pair of a by replacement turns the whole world by T_a, so no comparison between present items changes.** -/
theorem table_kept (R : Rules add B) (a x y : V) : B (turn add B a x) (turn add B a y) = B x y := by
  have xa : B x a = B a x := R.sym x a
  unfold turn
  cases hx : B a x <;> cases hy : B a y
  · rfl
  · show B x (add y a) = B x y
    rw [R.addR, xa, hx]; cases B x y <;> rfl
  · show B (add x a) y = B x y
    rw [addL R, hy]; cases B x y <;> rfl
  · show B (add x a) (add y a) = B x y
    rw [addL R, R.addR, R.addR, xa, hx, hy, R.silent]; cases B x y <;> rfl
/-- the constant is derivable from a world when some profile is other to every item (step 57) -/
def ConstantDerivable (B : V → V → Bool) (W : List V) : Prop := ∃ q, ∀ w, w ∈ W → B q w = true
/-- **3. So under replacement whether the constant is derivable never changes** (the witness for the new world is T_a q). Step 57 needs the item kept. -/
theorem constant_unchanged (R : Rules add B) (a : V) (W : List V) :
    ConstantDerivable B (W.map (turn add B a)) ↔ ConstantDerivable B W := by
  constructor
  · rintro ⟨q, h⟩
    refine ⟨turn add B a q, fun w hw => ?_⟩
    have k := h (turn add B a w) (List.mem_map.mpr ⟨w, hw, rfl⟩)
    rw [← table_kept R a (turn add B a q) w, undoes R]; exact k
  · rintro ⟨q, h⟩
    refine ⟨turn add B a q, fun w hw => ?_⟩
    obtain ⟨u, hu, e⟩ := List.mem_map.mp hw
    rw [← e, table_kept R a]; exact h u hu
/-! ## 4. One pair, as in step 57: x = (1,0), y = (0,1) -/
def add2 (x y : Bool × Bool) : Bool × Bool := (xor x.1 y.1, xor x.2 y.2)
def B2 (x y : Bool × Bool) : Bool := xor (x.1 && y.2) (x.2 && y.1)
theorem rules2 : Rules add2 B2 where
  silent := by rintro ⟨a, b⟩; cases a <;> cases b <;> rfl
  sym := by rintro ⟨a, b⟩ ⟨c, d⟩; cases a <;> cases b <;> cases c <;> cases d <;> rfl
  addR := by rintro ⟨a, b⟩ ⟨c, d⟩ ⟨e, f⟩; cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> rfl
  back := by rintro ⟨a, b⟩ ⟨c, d⟩; cases a <;> cases b <;> cases c <;> cases d <;> rfl
def all4 : List (Bool × Bool) := [(false,false),(true,false),(false,true),(true,true)]
def cd (W : List (Bool × Bool)) : Bool := all4.any fun q => W.all fun w => B2 q w
theorem cd_iff (W : List (Bool × Bool)) : cd W = true ↔ ConstantDerivable B2 W := by
  unfold cd ConstantDerivable; simp only [List.any_eq_true, List.all_eq_true]
  constructor
  · rintro ⟨q, _, h⟩; exact ⟨q, h⟩
  · rintro ⟨q, h⟩; refine ⟨q, ?_, h⟩; rcases q with ⟨a, b⟩; cases a <;> cases b <;> decide
/-- y fires on x. Kept (decision 2): the world is x, y, x + y and the constant is gone (step 57).
Replaced: the world is x + y, y and the constant is still derivable (q = x). -/
theorem one_pair : cd [(true,false), (false,true), (true,true)] = false ∧ cd [(true,true), (false,true)] = true ∧
    turn add2 B2 (false,true) (true,false) = (true,true) := by decide
/-- under replacement the pair is still positive, and firing it again gives back the start -/
theorem back_to_start : B2 (false,true) (true,true) = true ∧ turn add2 B2 (false,true) (true,true) = (true,false) := by decide
end FiringAdds
#print axioms FiringAdds.undoes
#print axioms FiringAdds.table_kept
#print axioms FiringAdds.constant_unchanged
#print axioms FiringAdds.one_pair
#print axioms FiringAdds.back_to_start
#print axioms FiringAdds.cd_iff
