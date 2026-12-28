import PureRoutes

/-! A sum of actual local comparisons. Its endpoint formula is derived
using the four-element XOR table. Only in the regular case does the
result descend to a function of the original state for every history. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation
open Return Joint Privilege Circuit React
variable {m : Machine} {x y z : X} {i j k : Key} {u v d : Path}
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096

def trace (m : Machine) (x : X) : Path → Bool
  | [] => false
  | a::w => trace m x w ^^ hit m a (act m w x)

theorem trace_add (m : Machine) (x : X) (u v : Path) :
    trace m x (u ++ v) = (trace m x v ^^ trace m (act m v x) u) := by
  induction u with
  | nil => simp [trace]
  | cons i u ih =>
    simp only [List.cons_append,trace,ih,act,Auxiliary.at_append,Bool.xor_assoc]

theorem quiet_zero (p : Quiet m x u) : trace m x u = false := by
  induction u with
  | nil => rfl
  | cons a w ih => rw [trace,ih p.1,p.2]; rfl

def odd (g : G) := decide (aa g = 1)

theorem telescope (m : Machine) (x : X) (w : Path) :
    trace m x w = (odd (home w) ^^ active x.1 ^^ active (act m w x).1) := by
  induction w with
  | nil => change false = (false ^^ active x.1 ^^ active x.1); cases active x.1 <;> rfl
  | cons a w ih =>
    have t := (local_rule m a (act m w x)).2.2.2.2
    have k : odd (home (a::w)) = !odd (home w) :=
      (by decide +kernel : ∀ a : Key, ∀ g : G, odd (gmul (mark a) g) = !odd g) _ _
    rw [trace,ih,t,k]
    exact (by decide : ∀ e a b c : Bool, ((e ^^ a ^^ b) ^^ (true ^^ b ^^ c)) =
      (!e ^^ a ^^ c)) _ _ _ _

def Counts (m : Machine) (q : X → Bool) :=
  ∀ a y, q (step m a y) = (q y ^^ hit m a y)

theorem integrate {q : X → Bool} (p : Counts m q) (x : X) (w : Path) :
    q (act m w x) = (q x ^^ trace m x w) := by
  induction w with
  | nil => simp [trace]; rfl
  | cons a w ih =>
    change q (step m a (act m w x)) = _
    rw [p,ih,trace,Bool.xor_assoc]

theorem has_bit (r : Reuse m x) (reg : m.Regular) : ∃ q, Counts m q := by
  have read : Reads (Joint.actual m x) (trace m x) := by
    apply (fibres _ _).mpr
    intro u v e
    rw [telescope,telescope,(same m (m.regular_iff.mpr reg) x u v).mp e]
    unfold act; rw [e]
  obtain ⟨decode,h⟩ := read
  let q := fun y => decode ⟨y,onto r x y⟩
  have eq (w) : q (act m w x) = trace m x w := h w
  refine ⟨q,fun a y => ?_⟩
  obtain ⟨w,rfl⟩ := onto r x y
  rw [eq]
  exact eq (a::w)

variable {q : X → Bool}

theorem on_quiet (p : Counts m q) {n} (t : Route m y z n) : q y = q z := by
  obtain ⟨w,_,a,rfl⟩ := t
  rw [integrate p,quiet_zero a,Bool.xor_false]

theorem single_hit (m : Machine) (x : X) :
    ∃ w, w.length ≤ 2 ∧ trace m x w = true := by
  by_cases e : x.1 = 0
  · refine ⟨[0,1],by decide,?_⟩
    change (false ^^ hit m 1 x ^^ hit m 0 (step m 1 x)) = true
    rw [(local_rule _ _ _).1,(local_rule _ _ _).1,projection,e]; decide
  · obtain ⟨a,g⟩ := (by decide : ∀ y : V, y ≠ 0 → ∃ a, Two.chi y (key a) = true) _ e
    exact ⟨[a],by simp,by change (false ^^ hit m a x) = true; rw [(local_rule _ _ _).1,g]; rfl⟩

theorem trace_iff (r : Reuse m x) :
    Reads (Joint.actual m x) (trace m x) ↔ m.Regular := by
  constructor
  · intro e
    apply Classical.byContradiction
    intro bad
    obtain ⟨w,_,h⟩ := single_hit m x
    obtain ⟨u,_,a,b⟩ := bypass r bad x (act m w x)
    exact Bool.false_ne_true ((quiet_zero a).symm.trans (((fibres _ _).mp e u w b).trans h))
  · intro reg
    obtain ⟨q,p⟩ := has_bit r reg
    apply (fibres _ _).mpr
    intro u v e
    have a := congrArg q e
    change q (act m u x) = q (act m v x) at a
    rw [integrate p,integrate p] at a
    exact (by decide : ∀ a b c : Bool, (a ^^ b) = (a ^^ c) → b = c) _ _ _ a

#print axioms trace_add
#print axioms quiet_zero
#print axioms telescope
#print axioms integrate
#print axioms has_bit
#print axioms on_quiet
#print axioms single_hit
#print axioms trace_iff
end TwistStudy.Memory.React.Formation
