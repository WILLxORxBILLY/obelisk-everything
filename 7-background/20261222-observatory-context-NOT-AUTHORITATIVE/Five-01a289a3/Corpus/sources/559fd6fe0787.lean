import ContactResponse

/-! A distinction between actual endpoints survives every common
two-sided composition. A different description of the same endpoint
has no such guarantee. A contact-free replacement exists for every
individual contact in either asymmetric control. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation
open Return Joint Privilege Circuit React
variable {m : Machine} {x y z : X} {i j k : Key} {u v d : Path}
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096

theorem contexts (r : Reuse m x) (u v l t : Path) (y : X) :
    act m (l ++ u ++ t) y = act m (l ++ v ++ t) y ↔ act m u x = act m v x := by
  unfold act
  rw [Auxiliary.at_append,Auxiliary.at_append,Auxiliary.at_append,Auxiliary.at_append]
  exact ⟨fun e => unif r u v _ (Auxiliary.Back.injective_word m l _ _ e) x,
    fun e => congrArg (act m l) (unif r u v x e (act m t y))⟩

theorem participates (r : Reuse m x) (n : act m u x ≠ act m v x)
    (l t : Path) (y : X) :
    act m (l ++ u ++ t) y ≠ act m (l ++ v ++ t) y :=
  mt (contexts r u v l t y).mp n

theorem effect (m : Machine) (a : Key) (y : X) (l : Path) :
    act m l (step m a y) ≠ act m l y := by
  intro e
  have same := Auxiliary.Back.injective_word m l _ _ e
  exact square m a y ((congrArg (step m a) same).trans same)

theorem bypass_hit (r : Reuse m x) (bad : ¬m.Regular) (y : X)
    (a : Key) (e : hit m a y = true) :
    ∃ w, w.length ≤ 6 ∧ Quiet m y w ∧ trace m y w ≠ trace m y [a] ∧
      (∀ z, act m w z = step m a z) ∧
      (∀ l t z, act m (l ++ w ++ t) z = act m (l ++ [a] ++ t) z) := by
  obtain ⟨w,h,p,f⟩ := bypass r bad y (step m a y)
  have eq : ∀ z, act m w z = act m [a] z := unif r w [a] y f
  refine ⟨w,h,p,?_,eq,fun l t z => (contexts r w [a] l t z).mpr (eq _)⟩
  rw [quiet_zero p]
  change false ≠ (false ^^ hit m a y)
  rw [e]; decide

theorem indispensable (r : Reuse m x) (y : X) (a : Key) (hitY : hit m a y = true) :
    (¬∃ w, w.length ≤ 6 ∧ Quiet m y w ∧ act m w y = step m a y) ↔ m.Regular := by
  constructor
  · intro no
    exact Classical.byContradiction fun bad => no (bypass r bad _ _)
  · intro reg
    rintro ⟨w,_,p,e⟩
    have t := (endpoints (reusable (unif r) y) reg [a]).mp ⟨w,p,e⟩
    change (false ^^ hit m a y) = false at t
    rw [hitY] at t; contradiction

theorem once_enough (r : Reuse m x) (y z : X) (n : ¬∃ w, Quiet m y w ∧ act m w y = z) :
    ∃ p a u, Quiet m y p ∧ hit m a (act m p y) = true ∧
      Quiet m (step m a (act m p y)) u ∧ act m u (step m a (act m p y)) = z ∧
      p.length + 1 + u.length ≤ 6 := by
  have reg := (necessary r).mp ⟨_,_,n⟩
  obtain ⟨q,b⟩ := has_bit r reg
  have ne := mt (exactly b y z).mpr n
  have start : ∃ p, List.length p ≤ 1 ∧ Quiet m y p ∧ (act m p y).1 ≠ 0 := by
    by_cases zero : y.1 = 0
    · refine ⟨[0],by decide,⟨trivial,(local_rule _ _ _).2.2.2.1.mpr (.inl zero)⟩,?_⟩
      change (step m 0 y).1 ≠ 0
      rw [projection,zero]; decide
    · exact ⟨[],by decide,trivial,zero⟩
  obtain ⟨p,l,quiet,yes⟩ := start
  obtain ⟨a,h⟩ := (by decide : ∀ t : V, t ≠ 0 → ∃ a, Two.chi t (key a) = true) _ yes
  have e := (local_rule m a (act m p y)).1.trans h
  have same : q (step m a (act m p y)) = q z := by
    rw [b,integrate b,quiet_zero quiet,e]
    exact (by decide : ∀ a b : Bool, a ≠ b → (a ^^ false ^^ true) = b) _ _ ne
  obtain ⟨u,k,t,f⟩ := (same_class b _ _).mp same
  exact ⟨p,a,u,quiet,e,t,f,by omega⟩

#print axioms contexts
#print axioms participates
#print axioms effect
#print axioms bypass_hit
#print axioms indispensable
#print axioms once_enough
end TwistStudy.Memory.React.Formation
