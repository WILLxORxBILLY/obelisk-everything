import Triangle
import Records
import Obelisk.Recovery

/-! Binary graph readings, their exact fibres, and the extra resource for
recovering absolute names. No finiteness or computation bound is assumed.
The last lemma connects the machine triangle to the neutral sign record. -/
set_option autoImplicit false
namespace Otherness.Network
open scoped Classical
variable {V E C A Y : Type}

def Decodes {X R : Type} (r : X → R) (f : X → Y) :=
  ∃ d : {a // ∃ x, r x = a} → Y, ∀ x, d ⟨r x,x,rfl⟩ = f x

theorem check {X R : Type} (r : X → R) (f : X → Y) :
    Decodes r f ↔ ∀ x y, r x = r y → f x = f y :=
  Obelisk.recovery_iff_constant_on_fibres r f

structure Graph (V E : Type) where
  left : E → V
  right : E → V

namespace Graph
variable (G : Graph V E)

inductive Joined : V → V → Prop
  | refl (v : V) : Joined v v
  | edge (e : E) : Joined (G.left e) (G.right e)
  | symm {u v : V} : Joined u v → Joined v u
  | trans {u v w : V} : Joined u v → Joined v w → Joined u w

structure Parts (C : Type) where
  part : V → C
  base : C → V
  section_eq : ∀ c, part (base c) = c
  exact_parts : ∀ u v, part u = part v ↔ G.Joined u v

def read (s : V → Bool) (i : E) := xor (s (G.left i)) (s (G.right i))

theorem propagation (s t : V → Bool) :
    G.read s = G.read t ↔
      ∀ u v, G.Joined u v → xor (s u) (t u) = xor (s v) (t v) := by
  constructor
  · intro eq u v h
    induction h with
    | refl => rfl
    | edge e =>
      have a := congrFun eq e
      unfold read at a
      revert a
      cases s (G.left e) <;> cases s (G.right e) <;>
        cases t (G.left e) <;> cases t (G.right e) <;> decide
    | symm _ a => exact a.symm
    | trans _ _ a b => exact a.trans b
  · intro h
    funext e
    have a := h _ _ (.edge e)
    unfold read
    revert a
    cases s (G.left e) <;> cases s (G.right e) <;>
      cases t (G.left e) <;> cases t (G.right e) <;> decide

variable {G} (P : G.Parts C)
def twist (s : V → Bool) (b : C → Bool) (v : V) := xor (s v) (b (P.part v))

theorem fibres (s t : V → Bool) :
    G.read s = G.read t ↔ ∃ b, t = twist P s b := by
  rw [G.propagation]
  constructor
  · intro h
    refine ⟨fun c => xor (s (P.base c)) (t (P.base c)), ?_⟩
    funext v
    have e := h v (P.base (P.part v)) ((P.exact_parts _ _).mp (P.section_eq _).symm)
    change t v = xor (s v) (xor (s (P.base (P.part v))) (t (P.base (P.part v))))
    rw [← e]
    cases s v <;> cases t v <;> rfl
  · rintro ⟨b,rfl⟩ u v h
    unfold twist
    rw [(P.exact_parts _ _).mpr h]
    cases s u <;> cases s v <;> cases b (P.part v) <;> rfl

theorem universal (f : (V → Bool) → Y) :
    Decodes G.read f ↔ ∀ s b, f s = f (twist P s b) := by
  rw [check]
  exact ⟨fun h s b => h _ _ ((fibres P s _).mpr ⟨b,rfl⟩),
    fun h s t e => by obtain ⟨b,rfl⟩ := (fibres P s t).mp e; exact h s b⟩

/- An optimal arbitrary backup exists exactly when its alphabet can store
one independent orientation for each connected component. -/
include P in
theorem backup :
    (∃ label : (V → Bool) → A, Decodes (fun s => (G.read s, label s)) id) ↔
    ∃ code : (C → Bool) → A, Function.Injective code := by
  constructor
  · rintro ⟨label,h⟩
    let lift (b : C → Bool) (v : V) := b (P.part v)
    have z (b : C → Bool) : G.read (lift b) = fun _ => false := by
      funext e
      unfold read lift
      rw [(P.exact_parts _ _).mpr (.edge e)]
      cases b (P.part (G.right e)) <;> rfl
    refine ⟨fun b => label (lift b), ?_⟩
    intro b c e
    have same : lift b = lift c := (check _ _).mp h (lift b) (lift c)
      (Prod.ext ((z b).trans (z c).symm) e)
    funext i
    simpa only [lift,P.section_eq] using congrFun same (P.base i)
  · rintro ⟨code,inj⟩
    refine ⟨fun s => code (s ∘ P.base), (check _ _).mpr ?_⟩
    intro s t e
    have a : G.read s = G.read t := congrArg Prod.fst e
    have b : s ∘ P.base = t ∘ P.base := inj (congrArg Prod.snd e)
    change s = t
    funext v
    have key := (G.propagation s t).mp a v (P.base (P.part v))
      ((P.exact_parts _ _).mp (P.section_eq _).symm)
    have atBase : s (P.base (P.part v)) = t (P.base (P.part v)) :=
      congrFun b (P.part v)
    rw [atBase] at key
    revert key
    cases s v <;> cases t v <;> cases t (P.base (P.part v)) <;> decide

end Graph

/-- Every triangle-consistent history admits two signed readings, one
global reversal apart. The anchored signing is an actual neutral record. -/
theorem triangle (r : V) (c : V → V → Bool) :
    ChangeQuestion.Triangle.Binary c ↔
    (∀ i j, c i j = xor (c r i) (c r j)) ∧
    (∀ b : V → Bool, (∀ i j, c i j = xor (b i) (b j)) ↔
      b = c r ∨ b = NeutralRecords.flip (c r)) := by
  constructor
  · intro h
    obtain ⟨a,ha⟩ := (ChangeQuestion.Triangle.binary_iff c).mp h
    have canon (i j : V) : c i j = xor (c r i) (c r j) := by
      rw [ha,ha,ha]
      cases a r <;> cases a i <;> cases a j <;> rfl
    refine ⟨canon,fun b => ?_⟩
    rw [← NeutralRecords.relativeIff r (c r) b]
    constructor
    · intro k
      funext i
      exact (canon r i).symm.trans (k r i)
    · intro k i j
      have v := (NeutralRecords.relativeIff r (c r) b).mp k
      rcases v with rfl | rfl
      · exact canon i j
      · rw [canon i j]
        unfold NeutralRecords.flip
        cases c r i <;> cases c r j <;> rfl
  · exact fun h => (ChangeQuestion.Triangle.binary_iff c).mpr ⟨c r,h.1⟩
end Otherness.Network
#print axioms Otherness.Network.Graph.universal
#print axioms Otherness.Network.Graph.backup
#print axioms Otherness.Network.triangle
