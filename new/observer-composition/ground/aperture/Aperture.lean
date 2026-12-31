import Std
set_option autoImplicit false
namespace Aperture

-- The two observed bits of e_i form a 2-bit column. By linearity the
-- complementary site has the xor of the other three columns.
abbrev C := BitVec 2
def agrees (a b c d : C) : Bool :=
  [a,b,c,d].any fun i => [b^^^c^^^d,a^^^c^^^d,a^^^b^^^d,a^^^b^^^c].contains i

set_option maxRecDepth 10000 in
set_option maxHeartbeats 1200000 in
theorem noFixedTwo : ∀ a b c d : C, agrees a b c d = true := by decide

-- A freshly re-chosen anonymous site on every read defeats an arbitrary tree.
variable {Q : Type}
inductive Plan (Q : Type) where
 | done : Bool → Plan Q
 | ask : Q → (Bool → Plan Q) → Plan Q

def possible (ans : Q → Bool → Prop) : Plan Q → Bool → Prop
 | .done z, b => z = b
 | .ask q t, b => ∃ r, ans q r ∧ possible ans (t r) b

theorem moving {L R : Q → Bool → Prop}
    (meet : ∀ q, ∃ b, L q b ∧ R q b) (p : Plan Q) :
    ∃ z, possible L p z ∧ possible R p z := by
  induction p with
  | done z => exact ⟨z,rfl,rfl⟩
  | ask q t ih =>
    obtain ⟨b,l,r⟩ := meet q
    obtain ⟨z,h,k⟩ := ih b
    exact ⟨z, ⟨b,l,h⟩, ⟨b,r,k⟩⟩

abbrev V := BitVec 8
def N (x : V) : V :=
  (((x &&& 0x55) <<< 1) ||| ((x &&& 0xaa) >>> 1)) ^^^
  (((x &&& 0x33) <<< 2) ||| ((x &&& 0xcc) >>> 2)) ^^^
  ((x <<< 4) ||| (x >>> 4))

def parity (x : V) : Bool :=
  (List.range 8).foldl (fun b i => b ^^ (x.getLsbD i)) false
def hit (a x : V) : Bool := parity (N a &&& x)
def turn (a x : V) : V := if hit a x then a ^^^ x else x
def delta (a x : V) := turn a x ^^^ x
def raw (i : Fin 4) (t : Bool) : V := (1 <<< i.val) ^^^ (if t then 15 else 0)
def route (v : V) : V := 16 ^^^ turn 112 (turn 16 (delta 48 v))
def routeOne (v : V) : V := turn (80 ^^^ delta 48 v) 64
def result (v : V) : Bool := hit 48 (delta (route v) v)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1200000 in
theorem adaptive : ∀ i : Fin 4, ∀ t : Bool, result (raw i t) = t := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1200000 in
theorem sameRoute : ∀ i : Fin 4, ∀ t : Bool, route (raw i t) = routeOne (raw i t) := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1200000 in
theorem movingControl : result 1 = false ∧ result 4 = false ∧
    hit 48 (delta (route 1) 4) = true ∧ hit 48 (delta (route 4) 1) = true := by decide

-- Branch feasibility depends on a pair of current supports. A trap
-- sufficiently rich to reply to every question defeats every common plan.
variable {X : Type}
def runs (next : X → Q → Bool → X) (valid : X → Prop) :
    Plan Q → X → Bool → Prop
 | .done z, x, b => valid x ∧ z = b
 | .ask q t, x, b => ∃ r, runs next valid (t r) (next x q r) b

theorem trap (next : X → Q → Bool → X) (live : X → Prop)
    (S : X → Prop) (nonempty : ∀ x, S x → live x)
    (closed : ∀ x, S x → ∀ q, ∃ b, S (next x q b))
    (p : Plan Q) (x : X) (hx : S x) :
    ∃ z, runs next live p x z := by
  induction p generalizing x with
  | done z => exact ⟨z,nonempty x hx,rfl⟩
  | ask q t ih =>
    obtain ⟨b,h⟩ := closed x hx q
    obtain ⟨z,g⟩ := ih b _ h
    exact ⟨z,b,g⟩

-- Exact dual. Outside the largest trap one finite tree suffices.
def bad (next : X → Q → Bool → X) (live : X → Prop) (x : X) : Prop :=
  ∀ p, ∃ z, runs next live p x z
theorem largest (next : X → Q → Bool → X) (live : X → Prop) :
    (∀ x, bad next live x → live x) ∧
    (∀ x, bad next live x → ∀ q, ∃ b, bad next live (next x q b)) := by
  classical
  constructor
  · intro x h
    obtain ⟨z,hz⟩ := h (.done false)
    exact hz.1
  · intro x h q
    apply Classical.byContradiction
    intro blocked
    have v : ∀ b, ∃ p, ¬ ∃ z, runs next live p (next x q b) z := by
      intro b
      exact Classical.not_forall.mp (fun r => blocked ⟨b,r⟩)
    let p : Bool → Plan Q := fun b => (v b).choose
    obtain ⟨z,b,t⟩ := h (.ask q p)
    exact (v b).choose_spec ⟨z,t⟩

#print axioms trap
#print axioms largest
#print axioms noFixedTwo
#print axioms moving
#print axioms adaptive
#print axioms sameRoute
#print axioms movingControl
end Aperture
