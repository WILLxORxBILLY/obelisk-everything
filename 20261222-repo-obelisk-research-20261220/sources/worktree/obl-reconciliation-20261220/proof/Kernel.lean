import Init
set_option autoImplicit false
namespace OblStudy
def low (m r : Nat) : Nat := m ^^^ (m &&& r)
def same (m q : Nat) : Bool := (m &&& q == 0) || (m &&& q == m)
def covers (m : Nat) (rs qs : List Nat) : Bool :=
  match rs with
  | [] => qs.all (same m)
  | r :: tail =>
    if m == 0 then true
    else covers (low m r) tail qs && covers (m &&& r) tail qs

def agree (xs : List Nat) (i j : Nat) : Prop :=
  ∀ x ∈ xs, x.testBit i = x.testBit j
def factors (m : Nat) (rs qs : List Nat) : Prop :=
  ∀ i j, m.testBit i = true → m.testBit j = true → agree rs i j → agree qs i j

theorem low_bit (m r i : Nat) :
    (low m r).testBit i = true ↔ m.testBit i = true ∧ r.testBit i = false := by
  unfold low
  rw [Nat.testBit_xor, Nat.testBit_and]
  cases m.testBit i <;> cases r.testBit i <;> decide

theorem same_spec (m q : Nat) :
    same m q = true ↔ ∀ i j, m.testBit i = true → m.testBit j = true →
      q.testBit i = q.testBit j := by
  simp only [same, Bool.or_eq_true, beq_iff_eq]
  constructor
  · intro h i j hi hj
    rcases h with h|h
    · have ai := congrArg (fun v : Nat => v.testBit i) h
      have bj := congrArg (fun v : Nat => v.testBit j) h
      simp [Nat.testBit_and, hi, hj] at ai bj
      exact ai.trans bj.symm
    · have ai := congrArg (fun v : Nat => v.testBit i) h
      have bj := congrArg (fun v : Nat => v.testBit j) h
      simp [Nat.testBit_and, hi, hj] at ai bj
      exact ai.trans bj.symm
  · intro h
    by_cases e : ∃ i, m.testBit i = true ∧ q.testBit i = true
    · right
      obtain ⟨i, hi, qi⟩ := e
      apply Nat.eq_of_testBit_eq
      intro j
      rw [Nat.testBit_and]
      cases hj : m.testBit j with
      | false => simp
      | true => simp [← h i j hi hj, qi]
    · left
      apply Nat.eq_of_testBit_eq
      intro j
      rw [Nat.testBit_and]
      cases hj : m.testBit j with
      | false => simp
      | true =>
        have ne : q.testBit j ≠ true := fun v => e ⟨j,hj,v⟩
        simp [ne]

theorem covers_spec (m : Nat) (rs qs : List Nat) :
    covers m rs qs = true ↔ factors m rs qs := by
  induction rs generalizing m with
  | nil =>
    rw [covers, List.all_eq_true]
    constructor
    · intro h i j hi hj _ q hq
      exact (same_spec m q).mp (h q hq) i j hi hj
    · intro h q hq
      apply (same_spec m q).mpr
      exact fun i j hi hj => h i j hi hj (by simp [agree]) q hq
  | cons r rs ih =>
    by_cases mz : m = 0
    · simp [mz, covers, factors]
    simp only [covers, beq_iff_eq, mz, ite_false, Bool.and_eq_true, ih]
    constructor
    · intro h i j hi hj he
      have e := he r (by simp)
      have t : agree rs i j := fun a ha => he a (by simp [ha])
      cases hr : r.testBit j with
      | false => exact h.1 i j ((low_bit ..).mpr ⟨hi,e.trans hr⟩) ((low_bit ..).mpr ⟨hj,hr⟩) t
      | true => exact h.2 i j (by simp [Nat.testBit_and, hi,e,hr]) (by simp [Nat.testBit_and,hj,hr]) t
    · intro h
      constructor
      · intro i j hi hj he
        rw [low_bit] at hi hj
        apply h i j hi.1 hj.1
        intro a ha
        rcases List.mem_cons.mp ha with e|e
        · subst a; exact hi.2.trans hj.2.symm
        · exact he a e
      · intro i j hi hj he
        simp only [Nat.testBit_and, Bool.and_eq_true] at hi hj
        apply h i j hi.1 hj.1
        intro a ha
        rcases List.mem_cons.mp ha with e|e
        · subst a; exact hi.2.trans hj.2.symm
        · exact he a e

def fibre (m k : Nat) (rs : List Nat) : Nat :=
  match rs with
  | [] => if k == 0 then m else 0
  | r :: tail => fibre (if k % 2 == 1 then m &&& r else low m r) (k/2) tail

def readCode (i : Nat) : List Nat → Nat
  | [] => 0
  | r::rs => (if r.testBit i then 1 else 0) + 2 * readCode i rs

theorem fibre_spec (m k : Nat) (rs : List Nat) (i : Nat) :
    (fibre m k rs).testBit i = true ↔ m.testBit i = true ∧ readCode i rs = k := by
  induction rs generalizing m k with
  | nil =>
    by_cases e : k = 0 <;> simp [e, fibre, readCode, Ne.symm]
  | cons r rs ih =>
    rw [fibre, ih, readCode]
    split <;> simp only [low_bit,Nat.testBit_and,Bool.and_eq_true] <;>
      cases r.testBit i <;> cases m.testBit i <;> simp_all only [beq_iff_eq,ite_true] <;>
      simp <;> omega

-- 0 empty, 1 forced zero, 2 forced one, 3 free
def support (u q : Nat) : Nat :=
  (if low u q == 0 then 0 else 1) + (if u &&& q == 0 then 0 else 2)
def force (m : Nat) (rs : List Nat) (k q : Nat) := support (fibre m k rs) q

theorem nonempty_mask (u : Nat) : u ≠ 0 ↔ ∃ i, u.testBit i = true := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro hn
    apply h
    apply Nat.eq_of_testBit_eq
    intro i
    have e : u.testBit i ≠ true := fun t => hn ⟨i,t⟩
    simp [e]
  · rintro ⟨i, hi⟩ rfl
    simp at hi

theorem force_spec (m : Nat) (rs : List Nat) (k q : Nat) :
    (low (fibre m k rs) q ≠ 0 ↔ ∃ i, (m.testBit i = true ∧ readCode i rs = k) ∧ q.testBit i = false) ∧
    (fibre m k rs &&& q ≠ 0 ↔ ∃ i, (m.testBit i = true ∧ readCode i rs = k) ∧ q.testBit i = true) := by
  simp only [nonempty_mask,low_bit,Nat.testBit_and,Bool.and_eq_true,fibre_spec, and_self]
end OblStudy


namespace OblStudy
-- Four ordered inputs 00,01,10,11. The free bank includes the constant one.
def affine (x y : Nat) : List Nat :=
  [0,15,x,15 ^^^ x,y,15 ^^^ y,x ^^^ y,15 ^^^ x ^^^ y]
def build2 (x y : Nat) (targets : List Nat) (budget : Nat) : Bool :=
  let a := affine x y
  targets.all fun t => a.contains t || (budget == 1 && a.contains (t ^^^ (x &&& y)))
-- For a finite total unital bank, derivability follows by summing minterms.
def derives (m : Nat) (rs qs : List Nat) := covers m rs qs
-- A label-preserving test. Replies include permission and the projected successor on success.
def reusable (m : Nat) (rs outputs : List Nat) := covers m rs outputs

theorem xor_read (x y i : Nat) :
    (x ^^^ y).testBit i = (x.testBit i ^^ y.testBit i) := Nat.testBit_xor .. 
theorem and_read (x y i : Nat) :
    (x &&& y).testBit i = (x.testBit i && y.testBit i) := Nat.testBit_and ..
end OblStudy

