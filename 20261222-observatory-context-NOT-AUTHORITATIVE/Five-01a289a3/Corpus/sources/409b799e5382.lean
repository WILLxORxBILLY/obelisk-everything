import SourceChart

/-! Controls for the autonomous run. Even all information common to the two raw transports misses two points. A single arm or coincidence can cover all sixteen if different next labels are allowed at repeated endpoints. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Source
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 18000000
set_option maxRecDepth 8000
set_option synthInstance.maxSize 4096

variable {r : Rule} {s : Key} {k : Bool} {c e : Kit}

def row (a b c d : Bool) (g : G) :=
  let v := Context.visible g
  if v = 0 then a else if v = 1 then b else if v = 2 then c else d

theorem visible_only (q : Quotients c e k)
    (h : Common c e (fun w => r (home w))) :
    ∃ a b c d, r = row a b c d := by
  have y := criterion.mp ((common_data q).mp h)
  have x (g t : G) (p : Context.visible g = Context.visible t) : r g = r t := by
    have d := y (spell g) (spell t) (by unfold visibleAt; rw [reach,reach,p])
    rwa [reach,reach] at d
  refine ⟨r 0,r 1,r 2,r 3,?_⟩
  funext g
  unfold row
  dsimp only
  split
  · exact x _ _ (by assumption)
  split
  · exact x _ _ (by assumption)
  split
  · exact x _ _ (by assumption)
  exact x _ _ (by exact (by decide : ∀ v : Fin 4, v ≠ 0 → v ≠ 1 → v ≠ 2 → v = 3) (Context.visible g) (by assumption) (by assumption) (by assumption))

def seen (r : Rule) (s : Key) (p : Nat) :=
  (List.range p).map (point r s)

theorem row_table : ∀ a b c d s, let f := row a b c d
    orbit f (seed s) 24 = seed s ∧
    ∃ u v : G, u ≠ v ∧ u ∉ seen f s 24 ∧ v ∉ seen f s 24 := by decide +kernel

theorem common_limit (q : Quotients c e k)
    (h : Common c e (fun w => r (home w))) (s : Key) :
    ∃ u v : G, u ≠ v ∧ ∀ n, point r s n ≠ u ∧ point r s n ≠ v := by
  obtain ⟨a,b,d,f,rfl⟩ := visible_only q h
  obtain ⟨z,u,v,n,l,m⟩ := row_table a b d f s
  refine ⟨u,v,n,fun j => ?_⟩
  obtain ⟨i,hi,w⟩ := reduce _ _ (by decide) z j
  have mem : point (row a b d f) s j ∈ seen (row a b d f) s 24 :=
    List.mem_map.mpr ⟨i,List.mem_range.mpr hi,(congrArg Prod.fst w).symm⟩
  exact ⟨fun eq => l (eq ▸ mem),fun eq => m (eq ▸ mem)⟩

theorem sharp (q : Quotients c e k) :
    let f := row true false false false
    Common c e (fun w => f (home w)) ∧
    ((seen f 0 24).eraseDups.length = 14) := by
  refine ⟨(common_data q).mpr (criterion.mpr ?_),by decide +kernel⟩
  intro u v e
  unfold visibleAt at e
  simp only [row,e]

def bandRule (g : G) := decide (Context.visible g = 0 ∧ aa g = 0 ∨
  Context.visible g = Context.visible (mark 0) ∧ aa g = 0)

def single (g : G) := decide ((project false g).val < 3)

theorem band_collision :
    FromComparison (exampleBand false 0 false) bandRule ∧
    Covers bandRule 0 ∧ ¬Local bandRule 0 ∧
    point bandRule 0 0 = point bandRule 0 26 ∧ emits bandRule 0 0 ≠ emits bandRule 0 26 := by
  have z : point bandRule 0 0 = point bandRule 0 26 ∧
      emits bandRule 0 0 ≠ emits bandRule 0 26 := by decide +kernel
  refine ⟨criterion.mpr ?_,?_,fun l => z.2 (criterion.mp l _ _ z.1),z⟩
  · intro u v p
    have eq := Iff.of_eq p
    rw [together,together,band_model,band_model] at eq
    unfold band at eq
    apply Bool.eq_iff_iff.mpr
    simp only [bandRule,decide_eq_true_eq]
    exact eq
  · intro g
    obtain ⟨n,t⟩ := (by decide +kernel : ∀ g, ∃ n : Fin 40, point bandRule 0 n.val = g) g
    exact ⟨_,t⟩

theorem single_arm : Recovers (project false) single ∧ Covers single 0 ∧ ¬ Local single 0 := by
  have c : Covers single 0 := by
    intro g
    obtain ⟨n,t⟩ := (by decide +kernel : ∀ g, ∃ n : Fin 30, point single 0 n.val = g) g
    exact ⟨_,t⟩
  exact ⟨criterion.mpr (fun i j e => by unfold single; rw [e]),c,fun h =>
    (by decide +kernel : orbit single (seed 0) 16 ≠ seed 0) (closes c h)⟩

#print axioms visible_only
#print axioms row_table
#print axioms common_limit
#print axioms sharp
#print axioms band_collision
#print axioms single_arm
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Source
