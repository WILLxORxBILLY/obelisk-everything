import Triangle
set_option autoImplicit false
noncomputable section
namespace Otherness.Actuality
open Otherness.Return
variable {V : Type} [AddCommGroup V] [Module F V]
  {B : LinearMap.BilinForm F V}

def irreducibleXor (B : LinearMap.BilinForm F V) :=
  ¬ ∃ f : V → F, ∀ u v, B u v = 1 → B u v = f u + f v

theorem witness (a : B.IsAlt) :
    irreducibleXor B ↔ ∃ x y, B x y = 1 := by
  constructor
  · intro ir
    by_contra! empty
    exact ir ⟨fun _ => 0,fun x y h => (empty x y h).elim⟩
  · rintro ⟨x,y,h⟩ ⟨f,g⟩
    exact noUnary a h f g

theorem profiles (nd : B.Nondegenerate) {x y : V} :
    (∀ t, B x t = B y t) ↔ x = y := by
  constructor
  · intro h
    apply sub_eq_zero.mp
    exact nd.1 _ (fun t => by rw [map_sub,LinearMap.sub_apply,h,sub_self])
  · rintro rfl t
    rfl

theorem incidence (nd : B.Nondegenerate) (x : V) :
    (∃ y, B x y = 1) ↔ x ≠ 0 := by
  constructor
  · rintro ⟨y,h⟩ rfl
    simp at h
  · intro nz
    by_contra! no
    exact nz (nd.1 _ (fun y => (binary _).resolve_right (no y)))

theorem encoding {L : Type} (nd : B.Nondegenerate) (l : V → L)
    (d : L → V → F) (ok : ∀ x y, d (l x) y = B x y) : Function.Injective l := by
  intro x y h
  exact (profiles nd).mp (fun t => by rw [← ok,← ok y,h])

theorem invariantLabels {L : Type} (a : B.IsAlt) (nd : B.Nondegenerate)
    (l : V → L) (inv : ∀ q x, l (turn B q x) = l x)
    {x y : V} (hx : x ≠ 0) (hy : y ≠ 0) : l x = l y := by
  obtain ⟨p,q,h⟩ := Separation.transitive a nd hx hy
  exact (inv p x).symm.trans ((inv q _).symm.trans (congrArg l h))

theorem noStaticInvariantDecoder {L M : Type} (a : B.IsAlt) (nd : B.Nondegenerate)
    (ir : irreducibleXor B) (l : V → L) (r : V → M)
    (inv : ∀ q x, r (turn B q x) = r x) (d : L → M → F) :
    ¬ ∀ x y, d (l x) (r y) = B x y := by
  obtain ⟨x,y,h⟩ := (witness a).mp ir
  obtain ⟨hx,hy,_⟩ := edge_nonzero a h
  intro ok
  have bad := ok x x
  rw [invariantLabels a nd r inv hx hy,ok,h,a.self_eq_zero] at bad
  contradiction

theorem frozen (a : B.IsAlt) (ir : irreducibleXor B) :
    ∃ E : V → V → Prop, allowed B E ∧ (¬ ∃ x y, E x y) ∧ ¬ passive B E := by
  refine ⟨fun _ _ => False, ⟨fun _ _ e => e.elim,fun _ _ _ => Iff.rfl⟩, ?_, ?_⟩
  · simp
  · rintro ⟨f,g⟩
    obtain ⟨x,y,h⟩ := (witness a).mp ir
    exact noUnary a h f (fun u v e => g u v e id)

theorem bridgeCost (a : B.IsAlt) (nd : B.Nondegenerate) (ir : irreducibleXor B)
    {E : V → V → Prop} (law : allowed B E) :
    passive B E ↔ ∃ x y, E x y := by
  constructor
  · intro p
    obtain ⟨x,y,h⟩ := (witness a).mp ir
    exact ⟨x,y,(conditional a nd h law p x y).mpr h⟩
  · intro ex
    exact ⟨fun _ => 0,fun x y h no => (no ((dichotomy a nd law ex x y).mpr h)).elim⟩

theorem erase {P : LinearMap.BilinForm F V → Prop} (a : B.IsAlt) (p : P B) :
    ¬ ∀ E : V → V → Prop, allowed B E → P B → ∃ x y, E x y := by
  intro force
  obtain ⟨_,_,h⟩ := force _ (rivals a false) p
  exact Bool.false_ne_true h.1
end Otherness.Actuality
