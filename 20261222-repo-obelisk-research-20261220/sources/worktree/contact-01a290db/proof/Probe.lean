import Obelisk
namespace Contact
open Lean.Grind Obelisk Obelisk.ExteriorField Obelisk.SharedPorts Obelisk.Distinctions

def ray {R : Type} (p : Port R) : Excitation R := ⟨p,p⟩
theorem atInterface {R T : Type} [CommRing R] [LE R] [LT R]
    [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]
    (p : Port R) (P : Pt R T) (hd : 2 * (1 - P.h) = depth (ray p))
    (hr : 4 * (P.r * P.r) = radiusSq (ray p))
    (h0 : 0 ≤ P.h) (h1 : P.h < 1) (r0 : 0 ≤ P.r) :
    OnLateralInterface P :=
  (onInterface_iff_coincide (ray p) P hd hr h0 h1 r0).mpr (bracket_self p)

theorem boundaryCross {R : Type} [CommRing R] (p q w : Port R) :
    cross (ray p) (ray q) w = 4 * bracket p q * form ⟨p,q⟩ w := by
  simp only [cross, ray, form]
  grind

theorem swap {R : Type} [CommRing R] (p q w : Port R) :
    cross (ray q) (ray p) w = -(4 * bracket p q * form ⟨p,q⟩ w) := by
  rw [cross_swap, boundaryCross]

theorem noMenu {A : Type} (record : A) :
    ¬ (∃ d : {r // ∃ b : Bool, (fun _ : Bool => record) b = r} → Bool,
          ∀ b : Bool, d ⟨record,b,rfl⟩ = b) := by
  intro h
  have eq := (recovery_iff_constant_on_fibres (fun _ : Bool => record)
      (fun b => b)).mp h false true rfl
  contradiction

abbrev S := Bool × Bool
def update (g : S → Bool) (p : S) : S := (!p.1, p.2 ^^ g p)
def law (g : S → Bool) := ∀ p : S, update g (update g p) = OneLaw.flip Bool.not p
theorem classified (g : S → Bool) : law g ↔ ∃ a : Bool, ∀ p : S, g p = !(p.1 == a) := by
  constructor
  · intro h
    have inject (p q : S) (e : update g p = update g q) : p = q := by
      have hh := congrArg (update g) e
      rw [h p,h q] at hh
      rcases p with ⟨x,y⟩
      rcases q with ⟨i,j⟩
      simp [OneLaw.flip] at hh
      exact Prod.ext hh.1 hh.2
    have constant (x : Bool) : g (x,false) = g (x,true) := by
      cases e : g (x,false) <;> cases f : g (x,true) <;> try rfl
      all_goals
        have bad := inject (x,false) (x,true) (by simp [update,e,f])
        cases bad
    have step := h (false,false)
    have c0 := constant false
    have c1 := constant true
    refine ⟨g (false,false), ?_⟩
    rintro ⟨_|_,_|_⟩ <;> cases e : g (false,false) <;>
      simp [update,OneLaw.flip,e] at step ⊢ <;> grind
  · rintro ⟨a,ha⟩ p
    have gEq : update g = fun z => OneLaw.change Bool.not (OneLaw.mark Bool.not a z) := by
      funext z
      rw [update,ha]
      rcases z with ⟨_|_,_|_⟩ <;> cases a <;> simp [OneLaw.mark,OneLaw.change]
    rw [gEq]
    exact (OneLaw.loop Bool.not ((OneLaw.sentence_iff _).mp OneLaw.model).2 a p).1

def applySign (u v a b : Bool) :=
    (u ^^ (a ^^ b), v ^^ (!a) ^^ BinarySign.crossing u (a ^^ b))
theorem signControl (u v a b : Bool) :
    applySign u v a b = (u ^^ (a ^^ b), v ^^ !(if u then b else a)) := by
  rw [applySign,BinarySign.crossing_eq_and]
  cases u <;> cases a <;> cases b <;> cases v <;> rfl

theorem noAffine (v a : Bool) :
    ¬ ∃ f k : Bool → Bool, ∀ u e : Bool,
       (applySign u v a (a ^^ e)).2 = (f u ^^ k e) := by
  rintro ⟨f,k,h⟩
  have h0 := h false false
  have h1 := h false true
  have h2 := h true false
  have h3 := h true true
  have diff : ∀ x y z : Bool, ((x ^^ y) ^^ (x ^^ z)) = (y ^^ z) := by
    intro x y z
    cases x <;> cases y <;> cases z <;> rfl
  have rect : ((applySign false v a (a ^^ false)).2 ^^ (applySign false v a (a ^^ true)).2) =
      ((applySign true v a (a ^^ false)).2 ^^ (applySign true v a (a ^^ true)).2) := by
    rw [h0,h1,h2,h3,diff,diff]
  cases v <;> cases a <;> simp [applySign,BinarySign.crossing_eq_and] at rect

#print axioms atInterface
#print axioms boundaryCross
#print axioms swap
#print axioms noMenu
#print axioms classified
#print axioms signControl
#print axioms noAffine
#print axioms Obelisk.recovery_iff_constant_on_fibres
end Contact
