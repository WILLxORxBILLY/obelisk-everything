import Pilots
namespace Resident
set_option autoImplicit false
variable {V : Type}

theorem hitA (a : Bool) : hits a true true = (true,!a,true) := by cases a <;> decide

theorem hitB (a b : Bool) (disjoint : (a && b) = false) :
    hits a b true = (b,true,b ^^ a) := by
  cases a <;> cases b <;> first | rfl | contradiction

theorem pilot_disjoint (B : V → V → Bool) (alt : ∀ u, B u u = false)
    (p f h : V) (dual : B f h = true ↔ f = p) : (B f p && B f h) = false := by
  cases e : B f h with
  | false => simp
  | true =>
    rw [dual.mp e,alt]
    rfl

theorem positiveCover (B : V → V → Bool) (alt : ∀ u, B u u = false)
    (p f h t : V) (dual : B f h = true ↔ f = p) (fc : B f t = true)
    (pc : B p t = true) (ph : B p h = true) :
    coversAll (hits (B f p) (B f t) (B p t)) (hits (B f p) (B f h) (B p h)) = true := by
  rw [fc,pc,ph,hitA,hitB _ _ (pilot_disjoint B alt p f h dual)]
  simp [coversAll]

theorem firstProbe (B : V → V → Bool) (f t : V) (h : B f t = true) :
    (fun z => turn B f (row B t) z ^^ row B t z) = row B f := by
  funext z
  simp only [turn,row,h,Bool.true_and]
  exact (by decide : ∀ a b : Bool, (a ^^ b ^^ a) = b) _ _

theorem positiveEnds (B : V → V → Bool) (alt : ∀ u, B u u = false)
    (sym : ∀ i j, B i j = B j i) (p t f d : V)
    (ht : B f t = true) (hc : B p t = true) (w : Option V)
    (dual : ∀ j, w = some j → (B d j = true ↔ f = j)) :
    lastProbe B d (turn B p (turn B f (row B t))) w = true ↔ w = some f := by
  cases w with
  | none => simp [lastProbe]
  | some j =>
    have h : (lastProbe B d (turn B p (turn B f (row B t))) (some j) = true) ↔
        (turn B p (turn B f (row B t)) j = true ∧ B d j = true) := by
      unfold lastProbe
      generalize turn B p (turn B f (row B t)) = q
      change ((q d ^^ (q j && B d j)) ^^ q d) = true ↔ _
      exact (by decide : ∀ a b c : Bool,
        ((a ^^ (b && c)) ^^ a) = true ↔ (b = true ∧ c = true)) _ _ _
    rw [h,dual j rfl]
    simp only [Option.some.injEq]
    constructor
    · exact fun h => h.2.symm
    · intro eq
      subst j
      have H := hit_formula B alt sym f p (row B t)
      unfold row at H
      rw [ht,hc,hitA] at H
      exact ⟨congrArg (fun t => t.2.2) H,rfl⟩

#print axioms hitA
#print axioms hitB
#print axioms pilot_disjoint
#print axioms positiveCover
#print axioms firstProbe
#print axioms positiveEnds
end Resident
