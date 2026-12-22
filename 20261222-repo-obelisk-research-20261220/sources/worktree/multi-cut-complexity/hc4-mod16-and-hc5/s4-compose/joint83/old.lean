import Obelisk

open Obelisk
namespace S4Border
#print axioms Obelisk.recovery_iff_constant_on_fibres

-- Replacing the unselected operand in the parity product.
theorem update (a b r : Bool) :
    (a && (BinarySign.crossing a b ^^ r)) = (a && (b ^^ r)) := by
  rw [BinarySign.crossing_eq_and]
  cases a <;> cases b <;> cases r <;> decide
#print axioms update

-- The block [[1,0],[0,0]] forces the two entries used by both cycles to vanish.
theorem twoCycles (a b c d u v w x : Bool)
    (hac : (a && c) = true) (had : (a && d) = false) (hbc : (b && c) = false) :
    ((b && u && v) ^^ (d && w && x)) = false := by
  cases a <;> cases c <;> simp_all
#print axioms twoCycles

-- Transfer from the operand basis to every tested affine reading.
theorem spanTransfer {V : Type} (zero : V) (plus : V → V → V)
    (test : V → Bool) (basis : V → Prop)
    (hz : test zero = false)
    (hadd : ∀ x y, test (plus x y) = (test x ^^ test y))
    (hb : ∀ x, basis x → test x = false)
    (v : V)
    (span : ∀ P : V → Prop, P zero → (∀ x, basis x → P x) →
      (∀ x y, P x → P y → P (plus x y)) → P v) :
    test v = false := by
  apply span (fun x => test x = false) hz hb
  intro x y hx hy
  rw [hadd, hx, hy]
  rfl
#print axioms spanTransfer

-- The next test detects whether a given past has acquired a separating reading.
def edge (_ : Unit) (p : Bool) : Prop := p = true
theorem future (s t : Bool → Prop) :
    ObeliskSearch.SameFuture edge s t ↔ (s true ↔ t true) := by
  have irr : ObeliskSearch.Irredundant edge := by
    intro i j ne
    exact (ne (Subsingleton.elim i j)).elim
  rw [ObeliskSearch.memory_iff irr]
  simp [ObeliskSearch.Hit, edge]
#print axioms future

def record (_ : Bool) : Nat := 205
theorem collision : ¬ ∃ d : {r // ∃ x, record x = r} → Bool,
    ∀ x, d ⟨record x,x,rfl⟩ = x := by
  intro hd
  exact Bool.false_ne_true ((recovery_iff_constant_on_fibres record id).mp hd false true rfl)
#print axioms collision
theorem repair (x : Bool) : (record x, x).2 = x := rfl
#print axioms repair
end S4Border

namespace S4Border
set_option maxHeartbeats 4000000
set_option maxRecDepth 8000
def insertRow (bs : List Nat) (x : Nat) : List Nat :=
  let r := bs.foldl (fun a b => min a (a ^^^ b)) x
  if r = 0 then bs else bs ++ [r]
def pivots (xs : List Nat) := (xs.foldl insertRow []).length
theorem count23 : pivots [2281701439, 1184256, 3590324406, 221087573, 536875528, 1198140, 285212924, 1426081807, 4040616248, 2736677699, 1607394151, 2454263438, 233744757, 3255979692, 1016794599, 3678686490, 2743295395, 1624697274, 2885452098, 1602661223, 2454263438, 233744757, 3255979692, 2896455781, 3550877467, 1387149320] = 23 := by decide
#print axioms count23
theorem count26 : pivots [2281701439, 1184256, 1828716755, 3060350103, 1649426948, 4250557037, 3201402026, 1648513080, 1728053052, 1717197372, 4737024, 1726039868, 1725090876, 2163894420, 4779580, 3027004, 3763848576, 189834191, 2330257410, 2600726735, 579329791, 10902223, 583081788, 3605565123, 2326885069, 3757907139] = 26 := by decide
#print axioms count26
end S4Border
