import Std
set_option autoImplicit false

namespace Signal49

/- Conditional value semantics. A turn is applied at the indicated ordered arguments.
   No occurrence, identity of bodies, independent randomness or selector is postulated. -/
structure Law (G : Type) where
  add : G → G → G
  ask : G → G → Bool
  undo : ∀ a r, add a (add a r) = r
  sym : ∀ a r, ask a r = ask r a
  alt : ∀ a, ask a a = false
  dist : ∀ a r p, ask (add a r) p = (ask a p ^^ ask r p)

variable {G : Type} (L : Law G)

def turn (x y : G) := if L.ask x y then L.add x y else y

theorem incidence (x y z : G) :
    L.ask (turn L x y) z = (L.ask y z ^^ (L.ask x y && L.ask x z)) := by
  cases h : L.ask x y <;> simp [turn, h, L.dist, Bool.xor_comm]

theorem same_answer (x y : G) : L.ask x (turn L x y) = L.ask x y := by
  rw [L.sym, incidence, L.alt, Bool.and_false, Bool.xor_false, L.sym]

theorem old_new (x y : G) : L.ask y (turn L x y) = L.ask x y := by
  rw [L.sym, incidence, L.alt, Bool.false_xor, Bool.and_self]

theorem hit_iff_change (x y : G) : L.ask x y = true ↔ turn L x y ≠ y := by
  constructor
  · intro h eq
    have t := old_new L x y
    rw [eq, L.alt, h] at t
    contradiction
  · intro h
    cases e : L.ask x y
    · exact (h (by simp [turn, e])).elim
    · rfl

theorem reverse_turn (x y : G) : turn L x (turn L x y) = y := by
  change (if L.ask x (turn L x y) then L.add x (turn L x y) else turn L x y) = y
  rw [same_answer]
  cases h : L.ask x y <;> simp [turn, h, L.undo]

/- In both histories, the second offer uses the current y as actor on z.
   A pristine positive response requires both inactivity on omission and
   actual change on service. -/
theorem clean_iff (x y z : G) :
    (turn L y z = z ∧ turn L (turn L x y) z ≠ z) ↔
    (L.ask x y = true ∧ L.ask x z = true ∧ L.ask y z = false) := by
  have silent : turn L y z = z ↔ L.ask y z = false := by
    constructor
    · intro e
      exact Bool.eq_false_iff.mpr (fun h => (hit_iff_change L y z).mp h e)
    · intro h
      simp [turn,h]
  rw [silent, ← hit_iff_change, incidence]
  cases L.ask x y <;> cases L.ask x z <;> cases L.ask y z <;> decide

theorem edge_toggles (x y z : G) :
    L.ask (turn L x y) z ≠ L.ask y z ↔
    (L.ask x y = true ∧ L.ask x z = true) := by
  rw [incidence]
  cases L.ask x y <;> cases L.ask x z <;> cases L.ask y z <;> decide

/- Three live turns xy, yz, xy. No stored old copy of y. -/
def echo (x y z : G) : G × G × G :=
  let u := turn L x y
  let v := turn L u z
  (x, turn L x u, v)

theorem echo_form (x y z : G) :
    echo L x y z = (x, y, turn L (turn L x y) z) := by
  simp [echo, reverse_turn]

theorem echo_reverse (x y z : G) :
    let w := echo L x y z
    echo L w.1 w.2.1 w.2.2 = (x,y,z) := by
  simp [echo_form, reverse_turn]

theorem recorded (x y z : G) :
    L.ask y (echo L x y z).2.2 = (L.ask y z ^^
        (L.ask x y && (L.ask y z ^^ L.ask x z))) := by
  rw [echo_form]
  change L.ask y (turn L (turn L x y) z) = _
  rw [L.sym, incidence, incidence, ← L.sym y (turn L x y), old_new, L.sym z y]
  cases L.ask x y <;> cases L.ask x z <;> cases L.ask y z <;> decide

theorem multiplexer (x y z : G) :
    L.ask y (echo L x y z).2.2 =
      (if L.ask x y then L.ask x z else L.ask y z) := by
  rw [recorded]
  cases L.ask x y <;> cases L.ask x z <;> cases L.ask y z <;> decide

theorem other_component (x y z : G) :
    L.ask x (echo L x y z).2.2 =
      (if L.ask x y then L.ask y z else L.ask x z) := by
  rw [echo_form]
  change L.ask x (turn L (turn L x y) z) = _
  rw [L.sym, incidence, incidence, ← L.sym x (turn L x y), same_answer, L.sym z x]
  cases L.ask x y <;> cases L.ask x z <;> cases L.ask y z <;> decide

theorem conditional_swap (x y z : G) :
    let out := echo L x y z
    (L.ask out.1 out.2.1, L.ask out.1 out.2.2, L.ask out.2.1 out.2.2) =
      (L.ask x y, if L.ask x y then (L.ask y z, L.ask x z)
                  else (L.ask x z, L.ask y z)) := by
  have keepX : (echo L x y z).1 = x := by rw [echo_form]
  have keepY : (echo L x y z).2.1 = y := by rw [echo_form]
  dsimp only
  rw [keepX, keepY, other_component, multiplexer]
  cases L.ask x y <;> rfl

theorem clean_chain (x y z : G)
    (hit : L.ask x y = true) (ready : L.ask x z = true) (blank : L.ask y z = false) :
    let u := turn L x y
    let v := turn L u z
    L.ask u z = true ∧ v ≠ z ∧
      (let z₀ := turn L u v
       let y₀ := turn L x u
       (x, y₀, z₀) = (x,y,z)) := by
  have second : L.ask (turn L x y) z = true := by
    rw [incidence, hit, ready, blank]
    rfl
  exact ⟨second, (hit_iff_change L _ _).mp second, by simp [reverse_turn]⟩

theorem clean_record (x y z : G)
    (ready : L.ask x z = true) (blank : L.ask y z = false) :
    L.ask y (echo L x y z).2.2 = L.ask x y := by
  rw [recorded, ready, blank]
  cases L.ask x y <;> decide

/- A decision here means an extensional predicate on the two terminal grades.
   P restricts which starting pairs are possible. The target distinguishes
   a performed positive turn from idle or a miss. -/
def CanRecover (P : G → G → Prop) : Prop :=
  ∃ D : G → G → Prop, ∀ x y, P x y →
    (¬ D x y) ∧ (D x (turn L x y) ↔ L.ask x y = true)

theorem recovery_iff (P : G → G → Prop) :
    CanRecover L P ↔ ∀ x y, P x y → L.ask x y = true → ¬ P x (turn L x y) := by
  constructor
  · rintro ⟨D,h⟩ x y p hit q
    exact (h x (turn L x y) q).1 ((h x y p).2.mpr hit)
  · intro sep
    refine ⟨fun x z => ¬ P x z, ?_⟩
    intro x y p
    refine ⟨fun hn => hn p, ?_, sep x y p⟩
    intro hn
    exact (hit_iff_change L x y).mpr (fun eq => hn (eq.symm ▸ p))

theorem unrestricted_impossible {x y : G} (hit : L.ask x y = true) :
    ¬ CanRecover L (fun _ _ => True) := by
  intro h
  exact (recovery_iff L _).mp h x y trivial hit trivial

theorem positive_impossible {x y : G} (hit : L.ask x y = true) :
    ¬ CanRecover L (fun a b => L.ask a b = true) := by
  intro h
  exact (recovery_iff L _).mp h x y hit hit ((same_answer L x y).trans hit)

end Signal49
#print axioms Signal49.incidence
#print axioms Signal49.same_answer
#print axioms Signal49.old_new
#print axioms Signal49.hit_iff_change
#print axioms Signal49.reverse_turn
#print axioms Signal49.clean_iff
#print axioms Signal49.edge_toggles
#print axioms Signal49.echo_form
#print axioms Signal49.echo_reverse
#print axioms Signal49.recorded
#print axioms Signal49.multiplexer
#print axioms Signal49.other_component
#print axioms Signal49.conditional_swap
#print axioms Signal49.clean_chain
#print axioms Signal49.clean_record
#print axioms Signal49.recovery_iff
#print axioms Signal49.unrestricted_impossible
#print axioms Signal49.positive_impossible
