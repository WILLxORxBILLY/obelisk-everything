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
