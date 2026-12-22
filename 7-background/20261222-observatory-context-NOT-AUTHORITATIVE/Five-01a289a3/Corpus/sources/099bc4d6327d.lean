import Budget
namespace Access
-- A reader may choose its next query after seeing the preceding answers.
inductive Reader (d : ℕ) : ℕ → Type
  | leaf (b : Bool) : Reader d 0
  | ask {n : ℕ} (q : Query) (hl : depth q.1 ≤ d) (hr : depth q.2 ≤ d)
      (yes no : Reader d n) : Reader d (n+1)

noncomputable def answer {d n : ℕ} (r : Reader d n) (x : ℚ) : Bool := by
  classical
  exact match r with
  | .leaf b => b
  | .ask q _ _ l k => if holds x q then answer l x else answer k x

theorem adaptive {d n : ℕ} (r : Reader d n) :
    ∃ (b : Bool) (bad : Finset ℚ), bad.card ≤ n*((2*d+2)*3^d) ∧
      ∀ x ∉ bad, answer r x = b := by
  classical
  induction r with
  | leaf b => exact ⟨b,∅,by simp,fun _ _ => rfl⟩
  | @ask n q hl hr l k il ik =>
    obtain ⟨A,ha,g⟩ := budget d q hl hr
    obtain ⟨z,hz⟩ := A.finite_toSet.exists_notMem
    by_cases h : holds z q
    · obtain ⟨b,B,hb,f⟩ := il
      refine ⟨b,B ∪ A,?_,?_⟩
      · rw [add_mul,one_mul]
        exact (Finset.card_union_le _ _).trans (Nat.add_le_add hb ha)
      · intro x hx
        simp only [Finset.mem_union,not_or] at hx
        rw [answer,g x z hx.2 hz]
        simpa [h] using f x hx.1
    · obtain ⟨b,B,hb,f⟩ := ik
      refine ⟨b,B ∪ A,?_,?_⟩
      · rw [add_mul,one_mul]
        exact (Finset.card_union_le _ _).trans (Nat.add_le_add hb ha)
      · intro x hx
        simp only [Finset.mem_union,not_or] at hx
        rw [answer,g x z hx.2 hz]
        simpa [h] using f x hx.1

theorem cost {d n : ℕ} (r : Reader d n) (codes : Bool → Finset ℚ)
    (ok : ∀ b, ∀ x ∈ codes b, answer r x = b) :
    min (codes false).card (codes true).card ≤ n*((2*d+2)*3^d) := by
  obtain ⟨b,A,hA,e⟩ := adaptive r
  have sub : codes (!b) ⊆ A := by
    intro x hx
    by_contra no
    have c := (ok _ x hx).symm.trans (e x no)
    cases b <;> contradiction
  have t := (Finset.card_le_card sub).trans hA
  cases b
  · exact (min_le_right _ _).trans t
  · exact (min_le_left _ _).trans t

def flag (x a r : ℤ) := Capacity.refl 0 (Capacity.turn x a r)
theorem reversibleFlag (x a r : ℤ) :
    flag x a r = (if x = a then -r else r) ∧ flag x a (flag x a r) = r := by
  simp only [flag,Capacity.refl,Capacity.turn_eq]
  split <;> simp
#print axioms adaptive
#print axioms cost
#print axioms reversibleFlag
end Access

namespace Access
def sign (b : Bool) : ℤ := if b then 1 else -1
def orGate (a b : ℤ) :=
  Capacity.turn (Capacity.refl a (Capacity.refl 0 b)) (-3) (-1)
theorem combine (a b : Bool) :
    orGate (sign a) (sign b) = sign (a || b) := by
  cases a <;> cases b <;> decide
theorem matchFlag (x c : ℤ) :
    Capacity.turn x c 1 = sign (decide (x=c)) := by
  simp [Capacity.turn_eq,sign]

-- All terms whose leaves come from a supplied finite alphabet.
def pool (L : Finset Word) : ℕ → Finset Word
 | 0 => L
 | n+1 =>
    let w := pool L n
    L ∪ ((w ×ˢ (w ×ˢ w)).image fun t => Word.gate t.1 t.2.1 t.2.2)

theorem atDepth (L : Finset Word) (d : ℕ) :
    ¬ Visibility.Rec (answers (pool L d ×ˢ pool L d)) Prod.fst := hidden _

#print axioms combine
#print axioms atDepth
end Access
