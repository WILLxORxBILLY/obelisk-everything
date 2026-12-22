import ObeliskV6.Bridges.ComparisonTheorem
import ObeliskV6.Bridges.QuaternionBoundaries
import ObeliskV6.Bridges.QuaternionDomainWall
import Restriction

/-! Standalone core study. The marked lifts and available gates are choices.
No gate reads the bulk cochain. A later test adds phase-sensitive gluing. -/
open ObeliskV6.Bridges ObeliskV6.Cited.PointedMorita
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000

abbrev Bulk := G → G → G → G → Rat
def zero : Bulk := fun _ _ _ _ => 0
def twist : Bulk := half4 om
def Blind (f : Bulk) := CocycleQZ gmul f ∧ TrivialOn gmul Mi f ∧ TrivialOn gmul Mj f

theorem flat (A : G → Bool) : TrivialOn gmul A zero := by
  refine ⟨fun _ _ _ => 0, fun _ _ _ _ _ _ _ _ => ⟨0, ?_⟩⟩
  simp [zero, cob3]; grind

theorem controls : Blind zero ∧ Blind twist ∧ ¬ TrivialOn gmul univ twist := by
  refine ⟨⟨?_, flat _, flat _⟩, ⟨QuaternionResolution.cocycleQZ_half om om_cocycle,
    trivial_of_halfTriv gmul om Mi Mi _ (fun _ h => h) restrict_i,
    trivial_of_halfTriv gmul om Mj Mj _ (fun _ h => h) restrict_j⟩, not_coboundary⟩
  intro a b c d e
  exact ⟨0, by simp [zero, cob4]; grind⟩

abbrev z : G := 4
abbrev a : G := 9
abbrev b : G := 10
abbrev c : G := 11
def U (g : G) : G :=
  ([0,5,7,6,4,1,3,2,12,9,11,10,8,13,15,14] : List G)[g.val]!

theorem exchange :
    (∀ g h, U (gmul g h) = gmul (U g) (U h)) ∧ (∀ g, U (U g) = g) ∧
    U a = a ∧ U b = c ∧ U c = b ∧ U z = z ∧ U tt = gmul z tt ∧
    gmul a a = z ∧ gmul b b = z ∧ gmul c c = z ∧ gmul a b = gmul z (gmul b a) ∧
    gmul c 7 = tt ∧ gmul (gmul a b) 7 = 0 ∧
    (gmul a b).val % 4 = c.val % 4 ∧ gmul a b ≠ c := by decide +kernel

-- The exchange action on t also follows without fixing its table.
theorem forced_exchange (V : G → G) (hom : ∀ g h, V (gmul g h) = gmul (V g) (V h))
    (ha : V a = a) (hb : V b = c) (hc : V c = b) : V tt = gmul z tt := by
  have e : tt = gmul c (gmul b a) := by decide
  rw [e, hom, hom, ha, hb, hc]
  decide

abbrev Registers := G × G
inductive Gate where
  | left (g : G) | right (g : G) | writeLR | writeRL | swap | exchangeR

def applyGate (d : Gate) (s : Registers) : Registers :=
  match d with
  | .left g => (gmul s.1 g, s.2)
  | .right g => (s.1, gmul s.2 g)
  | .writeLR => (s.1, gmul s.2 s.1)
  | .writeRL => (gmul s.1 s.2, s.2)
  | .swap => (s.2, s.1)
  | .exchangeR => (s.1, U s.2)

theorem reversible (d : Gate) : (∀ s, applyGate d (applyGate d s) = s) ∨
    (∀ s, applyGate d (applyGate d (applyGate d (applyGate d s))) = s) := by
  have four : ∀ x y : G, gmul (gmul (gmul (gmul x y) y) y) y = x := by decide +kernel
  cases d with
  | swap => exact .inl (fun _ => rfl)
  | exchangeR => exact .inl (fun s => by simp [applyGate, exchange.2.1])
  | _ => right; intro s; simp [applyGate, four]

-- Each step can inspect the complete registers and choose any next gate.
-- The full trace includes the input. An unused bulk is deliberate.
structure Device where
  bulk : Bulk
  valid : Blind bulk

def run (_d : Device) (s : Registers) (policy : List Registers → Gate) : Nat → List Registers
  | 0 => [s]
  | n+1 => let xs := run _d s policy n
           applyGate (policy xs) (xs.headD s) :: xs

def untwisted : Device := ⟨zero, controls.1⟩
def twisted : Device := ⟨twist, controls.2.1⟩

theorem simulation (d e : Device) (s : Registers) (p : List Registers → Gate) (n : Nat) :
    run d s p n = run e s p n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [run, ih]

theorem countermodel :
    TrivialOn gmul univ untwisted.bulk ∧ ¬ TrivialOn gmul univ twisted.bulk ∧
    ∀ s p n, run untwisted s p n = run twisted s p n :=
  ⟨flat _, controls.2.2, simulation _ _⟩

#print axioms controls
#print axioms exchange
#print axioms forced_exchange
#print axioms reversible
#print axioms countermodel
end TwistStudy
