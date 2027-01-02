import Std

namespace Closure38
-- Coordinates d,v,z with B(d,v)=1 and two arbitrary local readings.
abbrev C := Bool × Bool × Bool
def d : C := (true,false,false)
def v : C := (false,true,false)
def z : C := (false,false,true)
def nil : C := (false,false,false)
def add (a b : C) : C := (a.1 ^^ b.1,a.2.1 ^^ b.2.1,a.2.2 ^^ b.2.2)
def hit (p q : Bool) (a b : C) : Bool :=
  (a.1 && b.2.1) ^^ (a.2.1 && b.1) ^^
  (p && ((a.1 && b.2.2) ^^ (a.2.2 && b.1))) ^^
  (q && ((a.2.1 && b.2.2) ^^ (a.2.2 && b.2.1)))
def t (p q : Bool) (a b : C) := if hit p q a b then add a b else b
def f (p q : Bool) (a b : C) := if hit p q a b then add a b else nil
def rx (h : Bool) := if h then v else nil

theorem cell : ∀ p q h : Bool,
    let T := t p q
    let F := f p q
    let r := rx h
    let A := T (T r (add r (F d z))) d
    let L := add d (F v (add d (add v z)))
    let O := T v (F z (F v (add d z)))
    let S := F v (F z (add v (T d (add z r))))
    let K := F v (T z (T d (F z r)))
    (A = z ∨ A = d ∨ A = add d v) ∧
    L = (if q then d else z) ∧
    hit p q L z = (p && q) ∧
    hit p q A z = (q && h) ∧
    T A z = (if q && h then add (if p then d else add d v) z else z) ∧
    O = (if p && !q then d else nil) ∧
    S = (if p && !q && !h then d else nil) ∧
    K = (if !p && q && h then d else nil) := by
  intro p q h
  cases p <;> cases q <;> cases h <;> decide

-- Site j is zero based. The name j leaves tag j+1. No timing hypothesis.
def send (z : Nat → Nat) : Nat → Bool
  | 0 => decide (z 0 = 1)
  | j+1 => decide (z (j+1) = j+2) && !(send z j)
def ready (z : Nat → Nat) : Nat → Prop
  | 0 => z 0 = 0
  | j+1 => send z j = true ∧ (z (j+1) = 0 ∨ z (j+1) = j+1)
theorem tag {z : Nat → Nat} {i : Nat} (s : send z i = true) : z i = i+1 := by
  cases i <;> simp [send] at * <;> omega
theorem first {z : Nat → Nat} {i : Nat} (own : z i = i+1)
    (before : ∀ j, j+1 = i → z j ≠ j+1) : send z i = true := by
  cases i with
  | zero => simp [send,own]
  | succ j =>
    have off : send z j = false := by
      cases u : send z j with
      | false => rfl
      | true => exact False.elim ((before j rfl) (tag u))
    simp [send,own,off]

theorem unique {z : Nat → Nat} {k m : Nat}
    (left : ∀ i, i < k → z i = k)
    (valid : ∀ i, i < m → z i = k ∨ z i = 0) {i : Nat} (ok : i < m) :
    ready z i ↔ i = k := by
  cases i with
  | zero =>
    have h := valid 0 ok
    have g := left 0
    simp only [ready]
    omega
  | succ j =>
    rw [ready]
    constructor
    · intro a
      have x := tag a.1
      have v0 := valid j (by omega)
      omega
    · intro e
      refine ⟨first ?_ ?_, ?_⟩
      · have x := left j (by omega)
        omega
      · intro i eq
        have x := left i (by omega)
        omega
      · have h := valid (j+1) ok
        omega

-- k+1 is the tag of the first outsider. The upstream k suppresses it.
theorem stopped {z : Nat → Nat} {k m : Nat} (pos : 0 < k) (cut : k < m)
    (left : ∀ i, i < k → z i = k) (right : z k = k+1)
    (valid : ∀ i, i < m → z i = k ∨ z i = k+1 ∨ z i = 0) {i : Nat} (ok : i < m) :
    ¬ ready z i ∧ z 0 ≠ m ∧ send z (k-1) = true ∧ send z k = false := by
  have e := left 0 pos
  have s : send z (k-1) = true := by
    apply first
    · have w := left (k-1) (by omega)
      omega
    · intro j hj
      have w := left j (by omega)
      omega
  have t : send z k = false := by
    have h : k = (k-1)+1 := by omega
    conv => lhs; arg 2; rw [h]
    simp [send,s]
  refine ⟨?_, by omega, s, t⟩
  cases i with
  | zero => simp [ready]; omega
  | succ j =>
    rw [ready]
    intro u
    have a := tag u.1
    have g := valid j (by omega)
    rcases (show j = k ∨ j+1 = k by omega) with h | h
    · exact Bool.false_ne_true (t.symm.trans (h ▸ u.1))
    · have r := u.2
      rw [h,right] at r
      omega

theorem final {z : Nat → Nat} {m : Nat} (pos : 0 < m) (left : ∀ i, i < m → z i = m)
    {i : Nat} (ok : i < m) : ¬ ready z i ∧ z 0 = m :=
  ⟨fun a => Nat.ne_of_lt ok ((unique left (fun j hj => Or.inl (left j hj)) ok).mp a),left _ pos⟩

#print axioms cell
#print axioms unique
#print axioms stopped
#print axioms final
end Closure38
