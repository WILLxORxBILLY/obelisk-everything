import Result
namespace Shared
open ObeliskV6.Bridges.ReturnRecovery
variable {X Y : Type}

def menu (i : V) : W :=
  if i = 0 then [] else if i = 1 then [0,0] else if i = 2 then [0,1,2] else [1,0,2]
theorem closedMenu : ∀ i, vis (menu i) = 0 := by decide
theorem splitMenu (m : Device X) (h : Strong m) (x : X) :
    Decode (fun i => run m.step x (menu i)) id := by
  have a := h.2.1 x 0 1 2 (by decide) (by decide) (by decide)
  have b := h.2.1 x 1 0 2 (by decide) (by decide) (by decide)
  have u := h.2.2 x 0 1 2 0 (by decide) (by decide) (by decide)
  have v := h.2.2 x 1 0 2 0 (by decide) (by decide) (by decide)
  have o : run m.step x [0,1,2] ≠ run m.step x [1,0,2] :=
    fun e => a.2.2.1 ((m.rev 2).1 _ _ e)
  have four : ∀ i : V, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by decide
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro i j
  rcases four i with rfl|rfl|rfl|rfl <;> rcases four j with rfl|rfl|rfl|rfl <;>
    intro e <;> first
    | rfl
    | exact absurd e a.1
    | exact absurd e a.2.1
    | exact absurd e b.2.1
    | exact absurd e (Ne.symm a.1)
    | exact absurd e (Ne.symm a.2.1)
    | exact absurd e (Ne.symm b.2.1)
    | exact absurd e u
    | exact absurd e v
    | exact absurd e o
    | exact absurd e (Ne.symm u)
    | exact absurd e (Ne.symm v)
    | exact absurd e (Ne.symm o)

def parity (w : W) := decide (w.length % 2 = 1)
def signBit (w : W) := decide ((read Q w).2.val % 2 = 1)
def changes (w : W) := decide (read Q w ≠ Q.start)
theorem binary (t : W → Bool) (k : V) (diff : t [] ≠ t (sample k)) :
    ¬ Decode (op alt) t ∧
    (∀ f : W → Y, Decode (fun w => (op alt w, f w)) t → f [] ≠ f (sample k)) ∧
    Decode (fun w => (op alt w,t w)) t := by
  have e : op alt [] = op alt (sample k) := funext fun x => (identical k x).symm
  refine ⟨fun h => diff ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ e),?_,?_⟩
  · intro f h eq
    exact diff ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h [] (sample k) (Prod.ext e eq))
  · exact (Obelisk.recovery_iff_constant_on_fibres _ _).mpr fun _ _ eq =>
      congrArg (fun p : (D → D) × Bool => p.2) eq

theorem hidden : ¬ Decode (op alt) parity ∧ ¬ Decode (op alt) signBit ∧
    ¬ Decode (op alt) changes :=
  ⟨(binary (Y := Bool) parity 2 (by decide)).1,
    (binary (Y := Bool) signBit 1 (by decide)).1,(binary (Y := Bool) changes 1 (by decide)).1⟩
end Shared
