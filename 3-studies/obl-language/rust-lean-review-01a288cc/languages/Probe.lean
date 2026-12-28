import Obelisk
open Obelisk.Readings.Dynamics.Interface
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Component.represents_equiv
#print axioms Component.equiv_coarsest
#print axioms network_views
#print axioms instant_loop_unsound
namespace LanguageReview
variable {S A O Q I : Type}
-- Public probes may be shared. No per-pair replays need be stored.
def signature (C : Component S A O) (tests : I → List A) (x : S) :=
  fun i => C.view (C.run x (tests i))
theorem certificate (C : Component S A O) (D : Component Q A O)
    (q : S → Q) (sim : C.Represents D q) (tests : I → List A)
    (sep : ∀ x y, signature D tests x = signature D tests y → x = y)
    (s t : S) : q s = q t ↔ C.Equiv s t := by
  constructor
  · exact Component.represents_equiv sim s t
  · intro h
    apply sep
    funext i
    change D.view (D.run (q s) (tests i)) = D.view (D.run (q t) (tests i))
    rw [← sim.run, ← sim.run, sim.view, sim.view]
    exact h _
-- Every attained rival code determines the candidate class.
theorem necessary (C : Component S A O) (D : Component Q A O)
    (q : S → Q) (sim : C.Represents D q) (tests : I → List A)
    (sep : ∀ x y, signature D tests x = signature D tests y → x = y)
    {R : Type} (read : S → R) (ok : ∀ s t, read s = read t → C.Equiv s t) :
    ∃ decode : {r // ∃ s, read s = r} → Q, ∀ s, decode ⟨read s, s, rfl⟩ = q s := by
  apply (Obelisk.recovery_iff_constant_on_fibres read q).2
  intro s t h
  exact (certificate C D q sim tests sep s t).2 (ok s t h)

-- Permission-only counterexample, with a genuinely forgettable second bit.
def src : Component (Bool × Bool) Unit Bool :=
  ⟨fun s _ => s.1, fun s _ => (s.1, !s.2), fun _ => false⟩
def dst : Component Bool Unit Bool :=
  ⟨fun s _ => s, fun s _ => s, fun _ => false⟩
def probe : Unit → List Unit := fun _ => []
theorem matchStep : src.Represents dst Prod.fst := by
  refine ⟨fun _ => rfl, fun _ => rfl, ?_⟩
  rintro ⟨b,c⟩ a
  cases b <;> rfl
theorem distinguish (x y : Bool) (e : signature dst probe x = signature dst probe y) : x = y :=
  congrArg (fun z => (z ()).2 ()) e
theorem twoClasses (x y : Bool × Bool) : x.1 = y.1 ↔ src.Equiv x y :=
  certificate src dst Prod.fst matchStep probe distinguish x y
theorem conflict : src.out (false,false) = src.out (true,false) ∧
    ¬ src.Equiv (false,false) (true,false) := by
  refine ⟨rfl, fun h => ?_⟩
  exact Bool.false_ne_true ((twoClasses _ _).2 h)
#print axioms certificate
#print axioms necessary
#print axioms matchStep
#print axioms distinguish
#print axioms twoClasses
#print axioms conflict
end LanguageReview
