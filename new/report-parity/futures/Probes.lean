import Threshold
import Undo

/-! A fixed menu of continuations tested for actual output agreement at F19.
The words are common to all triples. Their lengths are unrestricted. -/
namespace Probes
open Turns Future Cross Signs Detection Threshold
set_option autoImplicit false
set_option maxHeartbeats 60000000
set_option maxRecDepth 50000
set_option synthInstance.maxSize 4096

def project : List X → G → G
  | [], g => g
  | a :: p,g => project p (T a.2 g)

variable {c : Table} {O : Type} (v : X → O) (menu : List X → Prop)

def exposed (g : G) := ∃ p, menu p ∧ visible v (project p g)
def Agree (c : Table) := ∀ p, menu p → Now c (v ∘ run (R c) p)

theorem sees (c : Table) (p : List X) (g : G) :
    visible (v ∘ run (R c) p) g ↔ visible v (project p g) := by
  induction p generalizing g with
  | nil => rfl
  | cons a p ih =>
    change visible ((v ∘ run (R c) p) ∘ R c a) g ↔ _
    rw [next_visible,ih,project]

theorem pass_iff : Agree v menu c ↔ Pass c (exposed v menu) := by
  constructor
  · rintro h a x y ⟨p,hp,sel⟩
    exact (immediate _).mp (h p hp) _ _ _ ((sees _ _ _ _).mpr sel)
  · intro ok p hp
    apply (immediate _).mpr
    intro a x y sel
    exact ok _ _ _ ⟨p,hp,(sees _ _ _ _).mp sel⟩

theorem criterion :
    (∀ d, Turns.Order d → Agree v menu d → Transitive d) ↔ Spans (exposed v menu) :=
  ⟨fun h => necessary (fun d o ok => h d o ((pass_iff v menu).mpr ok)),
    fun span _ o h => transitive (force o span ((pass_iff v menu).mp h))⟩

theorem preimage (p : List X) (g z : G) : project p g = z ↔ g = project p.reverse z := by
  have append (q : List X) (a : X) (u : G) :
      project (q ++ [a]) u = T a.2 (project q u) := by
    induction q generalizing u with
    | nil => rfl
    | cons b q ih => exact ih _
  induction p generalizing g with
  | nil => rfl
  | cons a p ih =>
    change project p (T a.2 g) = z ↔ g = project (a :: p).reverse z
    refine (ih (T a.2 g)).trans ?_
    rw [List.reverse_cons,append]
    exact ⟨fun h => by rw [← h,invol],fun h => by rw [h,invol]⟩

theorem three_miss : ∀ i j k, ∃ r, B i r = false ∧ B j r = false ∧ B k r = false :=
  by decide +kernel

/-- Even three arbitrarily long fixed probes can miss the defect. -/
theorem three {z : G} (onlyZ : ∀ g, visible v g → g = z) (p q t : List X)
    (few : ∀ w, menu w → w = p ∨ w = q ∨ w = t) :
    ¬ (∀ d, Turns.Order d → Agree v menu d → Transitive d) := by
  intro h
  obtain ⟨r,i,j,k⟩ := three_miss (project p.reverse z) (project q.reverse z)
    (project t.reverse z)
  obtain ⟨g,⟨w,hw,sel⟩,e⟩ := (criterion v menu).mp h r
  rw [(preimage _ _ _).mp (onlyZ _ sel)] at e
  rcases few w hw with rfl|rfl|rfl <;> simp_all

def prefixes (a b d : X) (p : List X) :=
  p = [] ∨ p = [a] ∨ p = [a,b] ∨ p = [a,b,d]

theorem star : ∀ z : G, ∃ a b d : G, ∀ r,
    B z r = true ∨ B (T a z) r = true ∨ B (T a (T b z)) r = true ∨
    B (T a (T b (T d z))) r = true := by decide +kernel

/-- The initial reading plus the next three along one fixed trajectory. -/
theorem four_readings {z : G} (seen : visible v z) :
    ∃ a b d : X, ∀ c, Turns.Order c → Agree v (prefixes a b d) c → Full c := by
  obtain ⟨a,b,d,starred⟩ := star z
  let m := prefixes (false,a) (false,b) (false,d)
  have test (p : List X) (hp : m p) : exposed v m (project p.reverse z) := by
    exact ⟨p,hp,by rw [(preimage p _ z).mpr rfl]; exact seen⟩
  refine ⟨(false,a),(false,b),(false,d),fun _ o h =>
    force o ?_ ((pass_iff v m).mp h)⟩
  intro r
  rcases starred r with i|i|i|i
  · exact ⟨_,test [] (.inl rfl),i⟩
  · exact ⟨_,test [(false,a)] (.inr (.inl rfl)),i⟩
  · exact ⟨_,test [(false,a),(false,b)] (.inr (.inr (.inl rfl))),i⟩
  · exact ⟨_,test [(false,a),(false,b),(false,d)] (.inr (.inr (.inr rfl))),i⟩

#print axioms sees
#print axioms pass_iff
#print axioms criterion
#print axioms preimage
#print axioms three_miss
#print axioms three
#print axioms star
#print axioms four_readings
end Probes
