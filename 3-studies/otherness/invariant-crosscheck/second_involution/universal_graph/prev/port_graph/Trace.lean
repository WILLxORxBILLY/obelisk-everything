import Rational
import Rigidity
import Descent

namespace Anonymous
open Obelisk.One PortPairs PortPairs.Line PortChoice
noncomputable section
def axisVertex := pair table (show (none : Pt) ≠ some 0 by decide)
def finitePair {a b : ℚ} (ab : a ≠ b) := pair table (show (some a : Pt) ≠ some b from
  fun e => ab (Option.some.inj e))
def J (a b : ℚ) := 4*(a+b)^2/(a-b)^2

theorem reflected (a : ℚ) : axisVertex.val (some a) = some (-a) := by
  change s table none (some 0) (some a) = _
  rw [reflect_zero]
  rfl

theorem endpoints {u v : Pt} (uv : u ≠ v) {x : Act table} {a b : Pt} (ab : a ≠ b)
    (eq : turn rational_model x (pair table uv) = pair table ab) :
    (x.val u = a ∧ x.val v = b) ∨ (x.val u = b ∧ x.val v = a) := by
  rw [turn_pair] at eq
  obtain ⟨p,q⟩ := (fixes_both rational_model space _ _).mpr eq.symm
  rw [fixed rational_model space] at p q
  have ne := (motion rational_model x).injective.ne uv
  change x.val u ≠ x.val v at ne
  change x.val u = a ∨ x.val u = b at p
  change x.val v = a ∨ x.val v = b at q
  grind

theorem trace_step {a b : ℚ} (ab : a ≠ b) (an : a ≠ 0) (bn : b ≠ 0)
    (z : Act table) (eq : turn rational_model z axisVertex = finitePair ab) :
    ∃ u v : ℚ, ∃ uv : u ≠ v, u ≠ 0 ∧ v ≠ 0 ∧ z = finitePair uv ∧ J a b = (J u v-2)^2 := by
  have ends := endpoints (show (none : Pt) ≠ some 0 by decide) (x := z)
    (show (some a : Pt) ≠ some b by simpa using ab) eq
  have ni : z.val none ≠ none := by grind
  have no : z.val (some 0) ≠ some 0 := by grind
  obtain ⟨u,v,uv,e⟩ := z.property
  rw [e] at ni no
  rw [Ne,((axiom_iff table).mp rational_model).fixed space _ _ uv] at ni no
  obtain ⟨u,rfl⟩ : ∃ t, u = some t := by cases u <;> simp_all
  obtain ⟨v,rfl⟩ : ∃ t, v = some t := by cases v <;> simp_all
  have ne : u ≠ v := by simpa using uv
  simp only [Option.some.injEq,not_or] at no
  refine ⟨u,v,ne,Ne.symm no.1,Ne.symm no.2,Subtype.ext e,?_⟩
  have calcJ (p q : ℚ) (i : z.val none = some p) (o : z.val (some 0) = some q) :
      J p q = (J u v - 2)^2 := by
    rw [e,spec uv] at i o
    simp only [Harm,d] at i o
    have sum : (p+q)*(u+v) = ((u+v)^2+4*u*v)/2 := by
      linear_combination (u+v)/2*i - o
    have diff : (p-q)*(u+v) = (u-v)^2/2 := by
      linear_combination (u+v)/2*i + o
    have nz : u+v ≠ 0 := by
      intro zero
      rw [zero,mul_zero] at diff
      exact (pow_ne_zero 2 (sub_ne_zero.mpr ne)) (by linarith)
    have sp := (eq_div_iff nz).mpr sum
    have dp := (eq_div_iff nz).mpr diff
    unfold J
    rw [sp,dp]
    have vn := sub_ne_zero.mpr ne
    field_simp
    ring
  rcases ends with ⟨i,o⟩|⟨i,o⟩
  · exact calcJ a b i o
  · rw [← calcJ b a i o]
    unfold J
    rw [add_comm a b,← neg_sub a b,neg_sq]

theorem trace_one {a b : ℚ} (ab : a ≠ b) (eq : J a b = 1) :
    turn rational_model axisVertex (finitePair ab) =
      turn rational_model (finitePair ab) axisVertex := by
  have he := (div_eq_iff (pow_ne_zero 2 (sub_ne_zero.mpr ab))).mp eq
  have cases : (a+3*b)*(3*a+b) = 0 := by linarith
  unfold finitePair axisVertex
  rw [turn_pair,turn_pair]
  apply Subtype.ext
  change s table (axisVertex.val (some a)) (axisVertex.val (some b)) =
    s table ((finitePair ab).val none) ((finitePair ab).val (some 0))
  rw [reflected,reflected]
  have eval (c d : ℚ) (p : 2*c = a+b) (q : d*(a+b)=2*a*b) :
      (finitePair ab).val none = some c ∧ (finitePair ab).val (some 0) = some d := by
    have nab : (some a : Pt) ≠ some b := by simpa using ab
    change s table (some a) (some b) none = some c ∧ s table (some a) (some b) (some 0) = some d
    rw [spec nab,spec nab]
    simp only [Harm,PortPairs.Line.d]
    constructor <;> linarith
  rcases mul_eq_zero.mp cases with l|r
  · obtain ⟨x,y⟩ := eval (-b) (-a) (by linarith) (by linear_combination -a*l)
    rw [x,y,swap]
  · obtain ⟨x,y⟩ := eval (-a) (-b) (by linarith) (by linear_combination -b*r)
    rw [x,y]
end
end Anonymous
-- AUDIT
#print axioms Anonymous.reflected
#print axioms Anonymous.endpoints
#print axioms Anonymous.trace_step
#print axioms Anonymous.trace_one
