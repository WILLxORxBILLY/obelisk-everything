import Availability
namespace DerivedContinuation
open ObeliskV6.Bridges.ExchangeSelectors
open Return Joint Privilege LegalParity Continuation Availability
set_option maxHeartbeats 5000000
set_option synthInstance.maxSize 4096

-- The current overlap law permits both labels other than the latest one.
def fresh (k : Key) : Key := if k = 0 then 1 else 0
theorem fresh_ne : ∀ k : Key, fresh k ≠ k := by decide

def grow : Nat → Path → Path
  | 0,w => w
  | n+1,[] => grow n [0]
  | n+1,k::w => grow n (fresh k::k::w)

theorem legalStep (start k : Key) (w : Path) (h : legal start (k::w)) :
    legal start (fresh k::k::w) := by
  cases w with
  | nil => simpa [legal, Bool.and_eq_true, fresh_ne] using h
  | cons a t =>
    simp only [legal, Bool.and_eq_true, bne_iff_ne] at h ⊢
    exact ⟨fresh_ne k,h⟩

theorem forever (start k : Key) (w : Path) (h : legal start (k::w)) :
    ∀ n, legal start (grow n (k::w)) := by
  intro n
  induction n generalizing k w with
  | zero => exact h
  | succ n ih => exact ih (fresh k) (k::w) (legalStep start k w h)

-- Exact relational criterion for an arbitrary candidate continuation rule.
def Factors {H T : Type} (reading : H → T) (next : H → Key → Bool) :=
  ∃ f : T → Key → Bool, ∀ h i, f (reading h) i = next h i

theorem criterion {H T : Type} (reading : H → T) (next : H → Key → Bool) :
    Factors reading next ↔ Reads reading next := by
  constructor
  · rintro ⟨f,h⟩
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro a b e
    funext i
    rw [← h a i,← h b i,e]
  · intro h
    classical
    let decode := Classical.choose h
    let good := Classical.choose_spec h
    refine ⟨fun t i => if e : ∃ a, reading a = t then decode ⟨t,e⟩ i else false,?_⟩
    intro a i
    have ex : ∃ b, reading b = reading a := ⟨a,rfl⟩
    simp only [ex, ↓reduceDIte]
    exact congrFun (good a) i

theorem noFactor : ¬ Factors reads allowed := by
  intro h
  have v := (criterion reads allowed).mp h
  have e := (Obelisk.recovery_iff_constant_on_fibres _ _).mp v u Availability.v witness.1
  have z := congrFun e 2
  rw [witness.2.1,witness.2.2] at z
  contradiction

theorem twoLive : (∀ n, legal 0 (grow n u.val)) ∧ (∀ n, legal 0 (grow n v.val)) := by
  exact ⟨forever 0 2 [0] u.property.1,forever 0 0 [1,0] v.property.1⟩

-- One binary query has an exact minimal information repair on the witness.
theorem repair : Reads (fun w => (reads w, allowed w 2)) (fun w => allowed w 2) ∧
    ∀ (T : Type) (tag : Short 0 → T), Reads (fun w => (reads w,tag w)) (fun w => allowed w 2) → tag u ≠ tag v := Availability.repair
end DerivedContinuation
#print axioms DerivedContinuation.forever
#print axioms DerivedContinuation.criterion
#print axioms DerivedContinuation.noFactor
#print axioms DerivedContinuation.twoLive
