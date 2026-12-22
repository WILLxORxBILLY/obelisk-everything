import Obelisk
set_option autoImplicit false
namespace Repair
variable {I G T : Type} (block : I → G) (requires : T → I → Prop)
-- An arbitrary family of threshold questions, answered after any union of grants.
def ready (x : I → Prop) (grant : G → Prop) (t : T) :=
  ∀ i, requires t i → x i ∨ grant (block i)
def panel (x : I → Prop) (g : G) (t : T) :=
  ∀ i, block i = g → requires t i → x i

theorem respond (x : I → Prop) (grant : G → Prop) (t : T) :
    ready block requires x grant t ↔ ∀ g, ¬grant g → panel block requires x g t := by
  constructor
  · intro h g off i e a
    exact (h i a).resolve_right (by rw [e]; exact off)
  · intro h i r
    by_cases a : grant (block i)
    · exact .inr a
    exact .inl (h _ a i rfl r)

theorem hole (x : I → Prop) (g : G) :
    ready block requires x (fun k => k ≠ g) = panel block requires x g := by
  funext t
  apply propext
  constructor
  · intro h i e a
    exact (h i a).resolve_right (fun ne => ne e)
  · intro h i a
    by_cases b : block i = g
    · exact .inl (h i b a)
    exact .inr b

theorem canonical (x y : I → Prop) :
    ready block requires x = ready block requires y ↔
    panel block requires x = panel block requires y := by
  constructor
  · intro h
    funext g
    rw [← hole, ← hole, h]
  · intro h
    funext a t
    exact propext (by rw [respond, respond, h])

-- This equivalence prices any rival encoding, including lossy ones.
theorem minimum {R : Type} (read : (I → Prop) → R) :
    (∃ decode : {r // ∃ x, read x = r} → ((G → Prop) → T → Prop),
      ∀ x, decode ⟨read x, x, rfl⟩ = ready block requires x) ↔
    ∀ x y, read x = read y → panel block requires x = panel block requires y := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h x y e => (canonical block requires x y).mp (h x y e),
    fun h x y e => (canonical block requires x y).mpr (h x y e)⟩

-- Independent bit assignments realize the entire product of local image sets.
theorem product (f : G → T → Prop)
    (h : ∀ g, ∃ x, panel block requires x g = f g) :
    ∃ x, panel block requires x = f := by
  let x := fun i => (Classical.choose (h (block i))) i
  refine ⟨x, ?_⟩
  funext g
  rw [← Classical.choose_spec (h g)]
  funext t
  apply propext
  constructor
  · intro m i e r
    have v := m i e r
    unfold x at v
    rw [e] at v
    exact v
  · intro m i e r
    unfold x
    rw [e]
    exact m i e r

-- Granting a set is idempotent. Histories compose by union.
theorem update (x : I → Prop) (a b : G → Prop) :
    ready block requires (fun i => x i ∨ a (block i)) b =
    ready block requires x (fun g => a g ∨ b g) := by
  funext t
  simp only [ready, or_assoc]

-- The three ordered layers for the actual detector. Index 6 is the first calibration.
def mask (t : Fin 3) (i : Fin 7) :=
  i.val = 0 ∨ (1 ≤ t.val ∧ i.val ≤ 4) ∨ (2 ≤ t.val ∧ i.val = 5)
def essential (x y : Fin 7 → Prop) := ∀ i : Fin 7, i.val < 6 → (x i ↔ y i)

theorem six (x y : Fin 7 → Prop) :
    ready id mask x = ready id mask y ↔ essential x y := by
  constructor
  · intro e i hi
    have a := congrFun (congrFun ((canonical id mask x y).mp e) i) (2 : Fin 3)
    have r : mask 2 i := by unfold mask; change _ ∨ (1 ≤ 2 ∧ _) ∨ (2 ≤ 2 ∧ _); omega
    have eq (z : Fin 7 → Prop) : panel id mask z i 2 ↔ z i := by
      constructor
      · exact fun h => h i rfl r
      · intro h j e _
        exact (show j = i from e).symm ▸ h
    exact (eq x).symm.trans ((Iff.of_eq a).trans (eq y))
  · intro h
    funext g t
    apply propext
    have k (i : Fin 7) (m : mask t i) : x i ↔ y i := by
      apply h
      unfold mask at m
      omega
    exact ⟨fun u i m => (u i m).imp_left (k i m).mp, fun u i m => (u i m).imp_left (k i m).mpr⟩

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms respond
#print axioms hole
#print axioms canonical
#print axioms minimum
#print axioms product
#print axioms update
#print axioms six
end Repair

namespace Adaptive
open Repair
variable {I G T : Type} (block : I → G) (req : T → I → Prop)
def emptyState (_ : I) := False
def neighbor (k : G) := fun i => block i = k

def changes (a : G → Prop) (k : G) :=
  ready block req emptyState a ≠ ready block req (neighbor block k) a

theorem witness {a : G → Prop} {k : G} (h : changes block req a k) :
    ∃ t, (¬ ready block req emptyState a t) ∧ ready block req (neighbor block k) a t := by
  apply Classical.byContradiction
  intro ne
  apply h
  funext t
  apply propext
  constructor
  · intro r i p
    exact .inr ((r i p).resolve_left id)
  exact fun r => Classical.byContradiction (fun d => ne ⟨t,d,r⟩)

def Nested := ∀ t u, (∀ i, req t i → req u i) ∨ (∀ i, req u i → req t i)
theorem uniqueChange (ord : Nested req) {a : G → Prop} {k l : G}
    (p : changes block req a k) (q : changes block req a l) : k = l := by
  obtain ⟨t,ht,r⟩ := witness _ _ p
  obtain ⟨u,hu,s⟩ := witness _ _ q
  apply Classical.byContradiction
  intro ne
  have solve (i : I) (x : req t i) (y : req u i) : emptyState i ∨ a (block i) := by
    rcases r i x with v|v
    · rcases s i y with w|w
      · exact False.elim (ne (Eq.trans (Eq.symm v) w))
      · exact .inr w
    · exact .inr v
  rcases ord t u with h|h
  · exact ht (fun i x => solve i x (h i x))
  exact hu (fun i y => solve i (h i y) y)

inductive Tree (G T : Type) : Nat → Type
  | endAt : Tree G T 0
  | ask {n} (a : G → Prop) (next : (T → Prop) → Tree G T n) : Tree G T (n+1)

def run {n : Nat} (x : I → Prop) : Tree G T n → List (T → Prop)
  | .endAt => []
  | .ask a next =>
    let r := ready block req x a
    r :: run x (next r)

-- Positions of probes along the all-disabled branch.
def query {n : Nat} : Tree G T n → Fin n → G → Prop
  | .endAt, j => Fin.elim0 j
  | .ask a next, j =>
    Fin.cases a (query (next (ready block req emptyState a))) j

theorem find {n : Nat} (tree : Tree G T n) (k : G)
    (h : run block req emptyState tree ≠ run block req (neighbor block k) tree) :
    ∃ i, changes block req (query block req tree i) k := by
  induction tree with
  | endAt => exact False.elim (h rfl)
  | ask a next ih =>
    by_cases d : changes block req a k
    · exact ⟨0,by simpa [query] using d⟩
    have eq : ready block req emptyState a = ready block req (neighbor block k) a := Classical.byContradiction (fun ne => d ne)
    simp only [run, ← eq] at h
    obtain ⟨i,w⟩ := ih (ready block req emptyState a)
      (fun e => h (congrArg (List.cons _) e))
    exact ⟨i.succ,by simpa [query] using w⟩

theorem lower {n : Nat} (tree : Tree G T n) (ord : Nested req)
    (active : ∀ k, ∃ i t, block i = k ∧ req t i)
    (correct : ∀ x y, run block req x tree = run block req y tree →
      ready block req x = ready block req y) :
    ∃ f : G → Fin n, Function.Injective f := by
  have seen (k : G) : ∃ i, changes block req (query block req tree i) k := by
    apply find
    intro same
    obtain ⟨i,t,e,r⟩ := active k
    have m := congrFun (congrFun ((canonical block req _ _).mp (correct _ _ same)) k) t
    have h : panel block req (neighbor block k) k t := fun _ b _ => b
    exact ((Iff.of_eq m).mpr h) i e r
  refine ⟨fun k => Classical.choose (seen k), ?_⟩
  intro k l e
  have h := Classical.choose_spec (seen k)
  change Classical.choose (seen k) = Classical.choose (seen l) at e
  rw [e] at h
  exact uniqueChange _ _ ord h (Classical.choose_spec (seen l))

theorem actualNested : Nested mask := by
  intro a b
  rcases Nat.le_total a.val b.val with h|h
  · left; intro i r; unfold mask at *; omega
  · right; intro i r; unfold mask at *; omega
#print axioms witness
#print axioms uniqueChange
#print axioms find
#print axioms lower
#print axioms actualNested
end Adaptive
