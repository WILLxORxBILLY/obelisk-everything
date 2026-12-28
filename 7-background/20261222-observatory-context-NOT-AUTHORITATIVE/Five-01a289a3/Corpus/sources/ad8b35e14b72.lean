import RefRecognition

/-! What can repair one calibrated reference? The auxiliary reading can have any type. It must be available separately from either transport, with unrestricted decoders on attained readings. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {m : Return.Machine} {x : Point} {c e : Kit} {k : Bool} {A : Dec}
variable {P : Chart} {i : Fin 4} {j l : Key} {b : Bool} {u v w r : Path} {f : Depth}
variable {L R : Path → Path}
variable {F : Bulk} {z₀ : G} {a₀ : Fin 4} {l₀ : I}
variable {Y : Type} {z : Path → Y}

def Common (c e : Kit) (z : Path → Y) :=
  (∀ u v, Equivalent c u v → z u = z v) ∧ (∀ u v, Equivalent e u v → z u = z v)

def Patch (P : Chart) (c e : Kit) (r : Path) (z : Path → Y) :=
  Recovers (fun w => (SharedEven c e r w,z w)) (EqualFeet P)

theorem common_data (q : Quotients c e k) :
    Common c e z ↔ Recovers visibleAt z := by
  rw [criterion]
  constructor
  · rintro ⟨g,h⟩ u v y
    obtain ⟨t,l,m⟩ := (same_block k (home u) (home v)).mpr y
    exact (g (spell t) u ((q.1 _ _).mpr (by rwa [reach]))).symm.trans
      (h (spell t) v ((q.2 _ _).mpr (by rwa [reach])))
  · intro d
    exact ⟨fun u v f => d _ _ (vis_of_output (k := k) ((q.1 _ _).mp f)),
      fun u v f => d _ _ (vis_of_output (k := !k) ((q.2 _ _).mp f))⟩

theorem passes_each (q : Quotients c e k) (p : parity r = false) (u : Path) :
    ∃ v, SharedEven c e r v ∧ visibleAt v = visibleAt u := by
  obtain ⟨i,h⟩ := ref_index q p
  obtain ⟨g,b,y⟩ := (by unfold Graph; decide +kernel : ∀ i x, ∃ g,
    Graph i g ∧ Context.visible g = x) i (visibleAt u)
  exact ⟨spell g,(h _).mpr (by rwa [reach]),by rwa [visibleAt,reach]⟩

theorem minimum (q : Quotients c e k) (p : parity r = false)
    (hit : ∀ w, EqualFeet P w ↔ SharedEven c e r w ∧ sideBit j w = false)
    (s : Common c e z) : Patch P c e r z ↔ Recovers z (sideBit j) := by
  have y := criterion.mp ((common_data q).mp s)
  unfold Patch
  rw [criterion,criterion]
  constructor
  · intro repair u v eq
    obtain ⟨a,f,t⟩ := passes_each q p u
    obtain ⟨b,g,m⟩ := passes_each q p v
    have sa := y a u t
    have sb := y b v m
    have i := repair a b (Prod.ext (propext (iff_of_true f g)) (sa.trans (eq.trans sb.symm)))
    have x : (sideBit j a = false ↔ sideBit j b = false) := by
      have e : EqualFeet P a ↔ EqualFeet P b := Iff.of_eq i
      rwa [hit,hit,and_iff_right f,and_iff_right g] at e
    unfold sideBit at *
    rw [t,m] at x
    exact (by decide : ∀ a b : Bool, (a = false ↔ b = false) → a = b) _ _ x
  · intro recover u v eq
    have a : SharedEven c e r u = SharedEven c e r v := congrArg Prod.fst eq
    have b := recover u v (congrArg Prod.snd eq)
    exact propext (by rw [hit,hit,a,b])

theorem compulsory (q : Quotients c e k) (p : parity r = false)
    (hit : ∀ w, EqualFeet P w ↔ SharedEven c e r w ∧ sideBit j w = false) :
    Common c e (sideBit j) ∧ Patch P c e r (sideBit j) ∧
      ¬Recovers (SharedEven c e r) (EqualFeet P) := by
  have t : Common c e (sideBit j) := (common_data q).mpr
    (criterion.mpr (fun u v e => by unfold sideBit; rw [e]))
  refine ⟨t,(minimum q p hit t).mpr (criterion.mpr fun _ _ h => h),fun d => ?_⟩
  have u : Common c e (fun _ => ()) := ⟨fun _ _ _ => rfl,fun _ _ _ => rfl⟩
  have m := (minimum q p hit u).mp
    (criterion.mpr fun a b e => criterion.mp d a b (congrArg Prod.fst e))
  exact (by decide : ∀ j : Key, sideBit j [] ≠ sideBit j [j+1]) _ (criterion.mp m _ _ rfl)

#print axioms common_data
#print axioms passes_each
#print axioms minimum
#print axioms compulsory
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference
