import Std
/-! Specify only which two answers differ at an outside probe.
No polarity for either answer, or for an individual edge, is supplied.
When x=y the contrast is zero. The probe never equals x or y. -/
set_option autoImplicit false
namespace Third
variable {A : Type}
abbrev Record (A : Type) := A → A → A → Bool
abbrev Table (A : Type) := A → A → Bool

def Fits (T : Record A) (D : Table A) :=
  (∀ a, D a a = false) ∧ (∀ a b, D a b = D b a) ∧
  (∀ t a b, t ≠ a → t ≠ b → T t a b = xor (D t a) (D t b))

/-- Local consistency around one probe, and consistency around a triangle. -/
def Coherent (T : Record A) :=
  (∀ t a b c, t ≠ a → t ≠ b → t ≠ c →
    xor (T t a b) (T t b c) = T t a c) ∧
  (∀ a b c, a ≠ b → b ≠ c → a ≠ c →
    T a b c = xor (T b a c) (T c a b))

variable {T : Record A} {D E : Table A} {r s : A}

theorem necessary (fit : Fits T D) : Coherent T := by
  obtain ⟨_,sym,cmp⟩ := fit
  constructor
  · intro t a b c ta tb tc
    rw [cmp t a b ta tb,cmp t b c tb tc,cmp t a c ta tc]
    cases D t a <;> cases D t b <;> cases D t c <;> rfl
  · intro a b c ab bc ac
    rw [cmp a b c ab ac,cmp b a c (Ne.symm ab) bc,cmp c a b ac.symm bc.symm,
      sym b a,sym c a,sym c b]
    cases D a b <;> cases D a c <;> cases D b c <;> rfl

section
variable [DecidableEq A]

def rebuild (T : Record A) (r s : A) (bit : Bool) (a b : A) : Bool :=
  if a = b then false
  else if a = r then xor bit (T r s b)
  else xor (xor bit (T r s a)) (T a r b)

omit [DecidableEq A] in
private theorem diag (h : Coherent T) (t a : A) (ne : t ≠ a) : T t a a = false := by
  have e := h.1 t a a a ne ne ne
  simpa using e.symm

theorem sufficient (h : Coherent T) (rs : r ≠ s) (bit : Bool) :
    Fits T (rebuild T r s bit) ∧ rebuild T r s bit r s = bit := by
  have first (a : A) (ne : r ≠ a) :
      rebuild T r s bit r a = xor bit (T r s a) := by simp [rebuild,ne]
  have other (a b : A) (ar : a ≠ r) (ab : a ≠ b) :
      rebuild T r s bit a b = xor (xor bit (T r s a)) (T a r b) := by
    simp [rebuild,ar,ab]
  refine ⟨⟨fun a => by simp [rebuild],?_,?_⟩, by rw [first s rs,diag h r s rs,Bool.xor_false]⟩
  · intro a b
    by_cases ab : a = b
    · rw [ab]
    by_cases ar : a = r
    · subst a
      rw [first b ab,other b r (Ne.symm ab) (Ne.symm ab),diag h b r (Ne.symm ab),Bool.xor_false]
    by_cases br : b = r
    · subst b
      rw [first a (Ne.symm ar),other a r ar ar,diag h a r ar,Bool.xor_false]
    rw [other a b ar ab,other b a br (Ne.symm ab)]
    have e := h.1 r s a b rs (Ne.symm ar) (Ne.symm br)
    rw [h.2 r a b (Ne.symm ar) ab (Ne.symm br)] at e
    rw [← e]
    cases bit <;> cases T r s a <;> cases T a r b <;> cases T b r a <;> rfl
  · intro t a b ta tb
    by_cases tr : t = r
    · subst t
      rw [first a ta,first b tb,← h.1 r s a b rs ta tb]
      cases bit <;> cases T r s a <;> cases T r a b <;> rfl
    · rw [other t a tr ta,other t b tr tb,← h.1 t r a b tr ta tb]
      cases xor bit (T r s t) <;> cases T t r a <;> cases T t a b <;> rfl

theorem pinned (fit : Fits T D) (rs : r ≠ s) :
    D = rebuild T r s (D r s) := by
  obtain ⟨self,sym,cmp⟩ := fit
  funext a b
  unfold rebuild
  by_cases ab : a = b
  · subst b; simp [self]
  rw [ite_eq_right ab]
  by_cases ar : a = r
  · subst a
    rw [ite_eq_left rfl,cmp r s b rs ab]
    cases D r s <;> cases D r b <;> rfl
  · rw [ite_eq_right ar,cmp r s a rs (Ne.symm ar),cmp a r b ar ab,sym a r]
    cases D r s <;> cases D r a <;> cases D a b <;> rfl

theorem all_solutions (h : Coherent T) (rs : r ≠ s) :
    Fits T D ↔ D = rebuild T r s false ∨ D = rebuild T r s true := by
  constructor
  · intro fit
    have eq := pinned fit rs
    cases e : D r s <;> rw [e] at eq
    · exact .inl eq
    · exact .inr eq
  · rintro (rfl|rfl) <;> exact (sufficient h rs _).1

theorem complementary (T : Record A) (r s a b : A) (ab : a ≠ b) :
    rebuild T r s true a b = !rebuild T r s false a b := by
  unfold rebuild
  rw [ite_eq_right ab, ite_eq_right ab]
  by_cases ar : a = r <;> simp only [ar,ite_false,ite_true] <;>
    cases T r s a <;> cases T r s b <;> cases T a r b <;> rfl
end

/-- No orientation bit is needed when a silent element is known to exist.
The reference is recovered, not named in advance. -/
def Blank (T : Record A) (o : A) :=
  ∀ a b, o ≠ a → o ≠ b → T o a b = false

theorem blank_iff (fit : Fits T D) (silent : ∃ z, ∀ a, D z a = false) (o : A) :
    Blank T o ↔ ∀ a, D o a = false := by
  obtain ⟨z,hz⟩ := silent
  constructor
  · intro blank a
    by_cases oz : o = z
    · rw [oz,hz]
    by_cases oa : o = a
    · rw [oa,fit.1]
    have off := blank z a oz oa
    simpa [fit.2.2 o z a oz oa,fit.2.1 o z,hz] using off
  · intro off a b oa ob
    rw [fit.2.2 o a b oa ob,off,off]; rfl

theorem decode (fit : Fits T D) (silent : ∃ z, ∀ a, D z a = false) (a b : A) :
    D a b = true ↔ ∃ z, Blank T z ∧ a ≠ z ∧ a ≠ b ∧ z ≠ b ∧ T a z b = true := by
  have blank := blank_iff fit silent
  constructor
  · intro ab
    obtain ⟨z,off⟩ := silent
    have az : a ≠ z := by rintro rfl; rw [off] at ab; contradiction
    have ne : a ≠ b := by rintro rfl; rw [fit.1] at ab; contradiction
    have zb : z ≠ b := by rintro rfl; rw [fit.2.1,off] at ab; contradiction
    refine ⟨z,(blank z).mpr off,az,ne,zb,?_⟩
    rw [fit.2.2 a z b az ne,fit.2.1 a z,off,ab]; rfl
  · rintro ⟨z,h,az,ne,_,cmp⟩
    simpa [fit.2.2 a z b az ne,fit.2.1 a z,(blank z).mp h] using cmp

end Third
#print axioms Third.necessary
#print axioms Third.sufficient
#print axioms Third.pinned
#print axioms Third.all_solutions
#print axioms Third.complementary
#print axioms Third.blank_iff
#print axioms Third.decode
