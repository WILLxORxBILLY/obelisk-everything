import Pivot
import Collision
open ObeliskDictionary Preservation Geometry Cert_Collision
namespace LinksCollision

abbrev V := P 4
abbrev a : V := atomProfile 0
abbrev b : V := atomProfile 1
abbrev c : V := atomProfile 2
abbrev d : V := atomProfile 3
def obs (x : V) := run modelD x [a,b,alg_ac]
def old (m : V) := Ledger.update modelD obs m
local notation "B" => pairD modelD

theorem undo (m x : V) : turnProfile modelD m (old m x) = obs x :=
  Consequences.cancellation modelD modelD_valid.1 modelD_valid.2 m (obs x)

theorem matchCases :
    case_priora = case_actors.map (fun m => old m a) ∧
    case_priorb = case_actors.map (fun m => old m b) ∧
    case_priorc = case_actors.map (fun m => old m c) ∧
    case_priord = case_actors.map (fun m => old m d) ∧
    case_delta = List.zipWith (fun m x => delta (old m) x) case_actors case_sources ∧
    (∀ i, case_delta.map (fun v => v i) = List.replicate 8 (d i)) ∧
    B c d = true ∧ B alg_ac d = true ∧ B alg_bc d = true ∧
    (List.zip read_sc (List.zip read_sac read_sbc)).Nodup := by
  exact ⟨rfl,rfl,rfl,rfl,rfl,by decide⟩

theorem fixed : obs c = c ∧ B a c = false ∧ B b c = false ∧ B alg_ac c = false ∧ B d c = true :=
  ⟨by funext i; revert i; decide,by decide⟩

theorem hidden : ¬ Ledger.Space modelD obs d := by
  have k : Keeps modelD obs := Consequences.every_word modelD modelD_valid.1 modelD_valid.2 _
  exact (Ledger.dual modelD modelD_valid.1 k).mpr
    ⟨c,fun r => congrArg (B r) fixed.1,fixed.2.2.2.2⟩

theorem must (l : List V) (pool : ∀ t ∈ l, t ∈ [a,b,alg_ac,d])
    (e : Ledger.Full modelD (Ledger.finish modelD obs l)) : d ∈ l := by
  have k : Keeps modelD obs := Consequences.every_word modelD modelD_valid.1 modelD_valid.2 _
  apply Classical.byContradiction
  intro no
  have z : ∀ t ∈ l, B t c = false := by
    intro t h
    have w := pool t h
    simp only [List.mem_cons,List.not_mem_nil,or_false] at w
    rcases w with rfl|rfl|rfl|rfl
    · exact fixed.2.1
    · exact fixed.2.2.1
    · exact fixed.2.2.2.1
    · contradiction
  have j := Ledger.necessary modelD modelD_valid.1 k e c (fun r => congrArg (B r) fixed.1) z d
  exact Bool.noConfusion (j.symm.trans fixed.2.2.2.2)
end LinksCollision
#print axioms LinksCollision.undo
#print axioms LinksCollision.matchCases
#print axioms LinksCollision.fixed
#print axioms LinksCollision.hidden
#print axioms LinksCollision.must
