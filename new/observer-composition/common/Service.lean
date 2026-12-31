import Std
set_option autoImplicit false
set_option maxRecDepth 12000
set_option maxHeartbeats 4000000
namespace Common

-- A total observation includes the reply to a forbidden request.
-- H can be a dependent subtype of admissible joint histories.
variable {H O R A : Type}
theorem fibres (observe : H → O) (need : H → R) (ok : H → A → Prop) :
    (∃ f : O → R × A, ∀ h, (f (observe h)).1 = need h ∧ ok h (f (observe h)).2) ↔
    (∀ o, ∃ r a, ∀ h, observe h = o → need h = r ∧ ok h a) := by
  constructor
  · rintro ⟨f,hf⟩ o
    refine ⟨(f o).1, (f o).2, ?_⟩
    rintro h rfl
    exact ⟨(hf h).1.symm,(hf h).2⟩
  · intro h
    have h' : ∀ o, ∃ p : R × A, ∀ k, observe k = o → need k = p.1 ∧ ok k p.2 := by
      intro o
      obtain ⟨r,a,hra⟩ := h o
      exact ⟨(r,a),hra⟩
    refine ⟨fun o => (h' o).choose,fun k => ?_⟩
    exact ⟨((h' _).choose_spec k rfl).1.symm,((h' _).choose_spec k rfl).2⟩

theorem separate (observe : H → O) (want : H → Prop) :
    (∃ test : O → Prop, ∀ h, test (observe h) ↔ want h) ↔
    ∀ h k, want h → ¬ want k → observe h ≠ observe k := by
  constructor
  · rintro ⟨test,ht⟩ h k hh nk e
    apply nk
    rw [← ht, ← e, ht]
    exact hh
  · intro hyp
    refine ⟨fun o => ∃ h, want h ∧ observe h = o, fun k => ?_⟩
    constructor
    · rintro ⟨h,hh,he⟩
      exact Classical.byContradiction (fun hn => hyp h k hh hn he)
    · exact fun hk => ⟨k,hk,rfl⟩

-- Logical gates. An execution order is part of the word.
variable {S G : Type}
def run (act : G → S → S) (w : List G) (s : S) := w.foldl (fun t g => act g t) s
theorem join (act : G → S → S) (a b : List G) (s : S) :
    run act (a ++ b) s = run act b (run act a s) := List.foldl_append
theorem undo (act : G → S → S) (h : ∀ g s, act g (act g s) = s) (w : List G) (s : S) :
    run act w.reverse (run act w s) = s := by
  induction w generalizing s with
  | nil => rfl
  | cons a w ih =>
    rw [List.reverse_cons,join]
    change act a (run act w.reverse (run act w (act a s))) = s
    rw [ih,h]
theorem sealed (act : G → S → S) (h : ∀ g s, act g (act g s) = s)
    (load : S → R → R) (w : List G) (s : S) (r : R) :
    let work := run act w s
    (run act w.reverse work, load work r) = (s, load (run act w s) r) := by
  dsimp
  rw [undo act h]
theorem retract (act : G → S → S) (h : ∀ g s, act g (act g s) = s)
    (w v : List G) (s : S) :
    run act (w ++ v ++ v.reverse ++ w.reverse) s = s := by
  rw [join,join,join,undo act h,undo act h]
theorem restore_does_not_log :
    let step := fun _ : Bool => fun s : Bool => !s
    run step [true,false] false = run step [false,true] false ∧
    [true,false] ≠ [false,true] := by decide

-- A shortest clean-graph actor is an odd column other than 11111,
-- whose four complements would all be even. Columns are orthonormal.
abbrev V := BitVec 5
def dot (x y : V) : Bool :=
  let z := x &&& y
  z[0] ^^ z[1] ^^ z[2] ^^ z[3] ^^ z[4]
def test (t x z : V) := dot t x && dot t z
def possible (v : V) := dot v v && (v != 31)
theorem probe0 : ∀ t, (possible t && test t 13 11) = true ↔
    t = 1 ∨ t = 8 ∨ t = 22 := by decide
theorem probe1 : ∀ t, (possible t && test t 11 7) = true ↔
    t = 1 ∨ t = 2 ∨ t = 28 := by decide
theorem probe2 : ∀ t, (possible t && test t 13 4) = true ↔
    t = 4 ∨ t = 13 ∨ t = 22 := by decide
theorem probe3 : ∀ t, (possible t && test t 13 14) = true ↔
    t = 4 ∨ t = 8 ∨ t = 19 := by decide
def col (i : Fin 4) (j : Fin 3) : V :=
  ([[1,8,22],[1,2,28],[4,13,22],[4,8,19]] : List (List V))[i.val]![j.val]!
def silent (a b c d : V) :=
  !(dot a b || dot a c || dot a d || dot b c || dot b d || dot c d)
theorem unique4 : ∀ i j k l,
    silent (col 0 i) (col 1 j) (col 2 k) (col 3 l) = true →
    col 0 i = 1 ∧ col 1 j = 2 ∧ col 2 k = 4 ∧ col 3 l = 8 := by decide
theorem last : ∀ t, dot t t = true → silent 1 2 4 t = true → dot 8 t = false → t = 16 := by decide
#print axioms fibres
#print axioms separate
#print axioms join
#print axioms undo
#print axioms sealed
#print axioms retract
#print axioms restore_does_not_log
#print axioms probe0
#print axioms probe1
#print axioms probe2
#print axioms probe3
#print axioms unique4
#print axioms last
-- The four epoch bits name the switch relative to the calibrated bank.
-- c is the nonunit challenge, r its reuse, x the unit call, y its reuse.
def accept (u c r x y cr cx cy : Bool) : Bool :=
  (!c && (!(u && r))) && (!(cr && r)) && (!(cx && x)) && (!(cy && y))

theorem temporal : ∀ u cr cx cy : Bool,
    (∀ c r x y, accept u c r x y cr cx cy = true ↔
      (c = false ∧ r = false ∧ x = false ∧ y = false)) ↔
    ((u = true ∨ cr = true) ∧ cx = true ∧ cy = true) := by decide

-- Arbitrary observations at the earlier cut cannot reveal a future change
-- if the observer has no permission to interrogate it.
theorem permit (v : O) (o : Bool → O) (same : ∀ b, o b = v) :
    ¬ (∃ f : O → Bool, ∀ b, f (o b) = b) := by
  rintro ⟨f,h⟩
  have a := h true
  have b := h false
  rw [same] at a b
  exact Bool.false_ne_true (b.symm.trans a)

-- A local monitor restricted to a single epoch must cover every silent
-- epoch. Agreement on the observed coordinates permits arbitrary decoding.
def sampled (m x : BitVec 3) := m &&& x
theorem necessary : ∀ m, (∀ x, sampled m x = sampled m 0 → x = 0) ↔ m = 7 := by decide
#print axioms temporal
#print axioms permit
#print axioms necessary
end Common
