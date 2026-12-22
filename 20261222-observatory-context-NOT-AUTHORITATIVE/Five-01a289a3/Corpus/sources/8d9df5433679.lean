import Spacing
namespace Anonymous

abbrev History := Bool × Bool
def change (x : History) := x.1 ^^ x.2
def snapshot (odd : Bool) (b : Bool) := odd && b
def separate (odd : Bool) (x : History) :=
  (snapshot odd x.1, snapshot odd x.2)
def mirrored (x : History) : History := (!x.1, !x.2)

theorem diagonal (x y : History) :
    change x = change y ↔ y = x ∨ y = mirrored x := by
  obtain ⟨a,b⟩ := x
  obtain ⟨c,d⟩ := y
  cases a <;> cases b <;> cases c <;> cases d <;> decide

def Recovers {Y : Type} (r : History → Y) :=
  ∃ decode : {y // ∃ x, r x = y} → Bool, ∀ x, decode ⟨r x,x,rfl⟩ = change x

theorem independent (odd : Bool) :
    Recovers (separate odd) ↔ odd = true := by
  unfold Recovers
  rw [Obelisk.recovery_iff_constant_on_fibres]
  cases odd
  · exact ⟨fun h => by have := h (false,false) (false,true) rfl; contradiction,
           fun h => by contradiction⟩
  · constructor
    · intro _; rfl
    · intro _ x y h
      simpa [separate, snapshot, change] using
        congrArg change (show x = y by simpa [separate, snapshot] using h)

-- Seam coordinates 1 and 2 in units of d, relative to the left center.
def port (a : Bool) : ℤ := if a then 2 else 1
def probe (x : History) := 2 * port x.1 - port x.2
def atCenter (x : History) := decide (probe x = 0 ∨ probe x = 3)

theorem center_test (x : History) : atCenter x = change x := by
  obtain ⟨a,b⟩ := x
  cases a <;> cases b <;> decide

theorem minimum {Y : Type} (extra : History → Y) :
    Recovers (fun x => (separate false x, extra x)) ↔
    ∀ x y, extra x = extra y → change x = change y := by
  unfold Recovers
  rw [Obelisk.recovery_iff_constant_on_fibres]
  simp [separate, snapshot]

theorem sufficient : Recovers (fun x => (separate false x, atCenter x)) := by
  rw [minimum]
  simp only [center_test]
  exact fun _ _ h => h

theorem necessary {Y : Type} (extra : History → Y)
    (h : Recovers (fun x => (separate false x, extra x))) :
    extra (false,false) ≠ extra (false,true) := by
  intro e
  have bad := (minimum extra).mp h (false,false) (false,true) e
  contradiction

end Anonymous

namespace Anonymous
open Obelisk.One
theorem dualProbe {P : Type} {H : Op P} (h : Axiom H) (room : Room P)
    {u p q m n : P} (up : u ≠ p) (uq : u ≠ q) (pq : p ≠ q)
    (left : s H u p m = q) (right : s H u q n = p) :
    let test := fun (f : P → P) => (s H u p (f p), s H u q (f q))
    test id = (p,q) ∧ test (s H u (s H p q u)) = (m,n) := by
  have k := (axiom_iff H).mp h
  obtain ⟨a,b⟩ := Spacing.toggle h room up uq pq
  obtain ⟨c,d⟩ := Spacing.centers h left right
  exact ⟨Prod.ext ((k.sym u p p).trans (k.anchor room p u up.symm))
                  ((k.sym u q q).trans (k.anchor room q u uq.symm)),
         Prod.ext (by change s H u p (s H u (s H p q u) p) = m; rw [a,c])
                  (by change s H u q (s H u (s H p q u) q) = n; rw [b,d])⟩

#print axioms dualProbe
#print axioms independent
#print axioms sufficient
#print axioms necessary
end Anonymous

namespace Anonymous
def response (i : ℤ) (b : Bool) (side : Bool) : ℤ :=
  3*i + probe (side,side ^^ b)

theorem join (i : ℤ) (a b : Bool) :
    (∃ x y, response i a x = response (i+1) b y) ↔ a = true ∧ b = true := by
  cases a <;> cases b <;>
    simp [Bool.exists_bool, response, probe, port] <;> omega

def incidence (x : History) :=
  decide (response 0 (change x) true = response 1 (change x) false)

theorem uniform : Recovers incidence := by
  unfold Recovers
  rw [Obelisk.recovery_iff_constant_on_fibres]
  have eq : ∀ x, incidence x = change x := by
    intro x
    unfold incidence
    cases change x <;> decide
  simp only [eq]
  exact fun _ _ h => h
#print axioms join
#print axioms uniform
end Anonymous
