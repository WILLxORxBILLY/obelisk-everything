import Std
set_option autoImplicit false
namespace Ends
-- Every anchor occurs as an expression, in the probe slot as well.
theorem asProbe {X V : Type} (row : X → V) (cmp : V → V → Bool)
    (eval : V → X → Bool) (law : ∀ f x, cmp f (row x) = eval f x)
    (sep : ∀ a b, (∀ f, cmp f a = cmp f b) → a = b) (x : X) :
    ∃ u, (∀ f, cmp f u = eval f x) ∧
      ∀ v, (∀ f, cmp f v = eval f x) → v = u := by
  exact ⟨row x, fun f => law f x, fun v h => sep _ _ (fun f => (h f).trans (law f x).symm)⟩

-- No state set, no points, no constant one. Boolean ring in characteristic two.
class Ring (A : Type) extends Zero A, Add A, Mul A where
  assoc : ∀ a b c : A, (a*b)*c = a*(b*c)
  comm : ∀ a b : A, a*b = b*a
  idem : ∀ a : A, a*a = a
  dist : ∀ a b c : A, (a+b)*c = a*c+b*c
  zn : ∀ a : A, 0*a = 0
  az : ∀ a : A, a+0 = a
  ac : ∀ a b : A, a+b = b+a
  aa : ∀ a b c : A, a+b+c = a+(b+c)
  xx : ∀ a : A, a+a = 0
variable {A : Type} [Ring A]
open Ring
def Atom (u : A) := u ≠ 0 ∧ ∀ b : A, b*u=b → b=0 ∨ b=u
def Two (e u v : A) := Atom u ∧ Atom v ∧ u*v=0 ∧ u+v=e
theorem iz (a : A) : a*0=0 := by rw [comm,zn]
theorem za (a : A) : 0+a=a := by rw [ac,az]
theorem part (a b : A) : (a*b)*b=a*b := by rw [assoc,idem]
theorem pieces (u v : A) (h : u*v=0) : u*(u+v)=u := by
  rw [comm,dist,idem,comm v,h,az]

-- Restricting any expression to an atom gives a Boolean answer.
theorem value (u : A) (hu : Atom u) (x : A) : x*u=0 ∨ x*u=u :=
  hu.2 _ (part x u)
theorem four {e u v : A} (t : Two e u v) (x : A) :
    x*e=0 ∨ x*e=u ∨ x*e=v ∨ x*e=e := by
  rw [← t.2.2.2,comm,dist,comm u,comm v]
  rcases value _ t.1 x with a|a <;> rcases value _ t.2.1 x with b|b <;>
    simp only [a,b,za,az] <;> simp
theorem distinct {e u v : A} (t : Two e u v) : u ≠ v := by
  intro he
  have eq := t.2.2.1
  rw [← he,idem] at eq
  exact t.1.1 eq
theorem extract {e u v : A} (t : Two e u v) (x : A)
    (a : x*e ≠ 0) (b : x*e ≠ e) :
    (x*e=u ∧ e+x*e=v) ∨ (x*e=v ∧ e+x*e=u) := by
  rcases four t x with h|h|h|h
  · exact (a h).elim
  · left
    exact ⟨h, by rw [h,← t.2.2.2,ac,← aa,xx,za]⟩
  · right
    exact ⟨h, by rw [h,← t.2.2.2,aa,xx,az]⟩
  · exact (b h).elim

structure Flip (A : Type) [Ring A] where
  s : A → A
  sq : ∀ x, s (s x) = x
  plus : ∀ x y, s (x+y) = s x + s y
  times : ∀ x y, s (x*y) = s x * s y
  nil : s 0 = 0
variable (T : Flip A)
def diff (x : A) := x+T.s x
def Minimal (e : A) :=
  e ≠ 0 ∧ (∃ x, diff T x = e) ∧
  ∀ b, diff T b * e = diff T b → diff T b = 0 ∨ diff T b = e

theorem fixed (x : A) : T.s (diff T x) = diff T x := by
  unfold diff
  rw [T.plus,T.sq,ac]
theorem half {e u : A} (m : Minimal T e)
    (h : u*T.s u = 0) (k : u+T.s u=e) : Atom u := by
  constructor
  · intro z
    rw [z,T.nil,az] at k
    exact m.1 k.symm
  intro b hb
  have dis : b*T.s u=0 := by rw [← hb,assoc,h,iz]
  have dis' : T.s b*u=0 := by
    have r := congrArg T.s dis
    rwa [T.times,T.sq,T.nil] at r
  have be : b*e=b := by rw [← k,comm,dist,comm u,hb,comm,dis,az]
  have fe : T.s e=e := by rw [← k,T.plus,T.sq,ac]
  have tbe := congrArg T.s be
  rw [T.times,fe] at tbe
  have le : diff T b * e = diff T b := by unfold diff; rw [dist,be,tbe]
  have back : diff T b*u=b := by unfold diff; rw [dist,hb,dis',az]
  rcases m.2.2 b le with hz|he
  · left; rw [← back,hz,zn]
  · right; rw [← back,he,comm,← k,pieces _ _ h]

theorem internal {e : A} (m : Minimal T e) :
    ∃ u, Two e u (T.s u) := by
  obtain ⟨p,hp⟩ := m.2.1
  have fe : T.s e=e := by rw [← hp,fixed]
  let u := p*e
  have su : T.s u = T.s p * e := by unfold u; rw [T.times,fe]
  have join : u+T.s u=e := by
    rw [su,← show p*e=u from rfl,← dist,← hp]
    exact idem _
  have per : u*T.s u=0 := by
    have ue : u*e=u := part _ _
    rw [← join,comm,dist,idem,comm] at ue
    have q := congrArg (fun w => u+w) ue
    change u+(u+u*T.s u)=u+u at q
    rwa [← aa,xx,za] at q
  exact ⟨u, half T m per join, half T m (by rw [T.sq,comm,per])
    (by rw [T.sq,ac,join]), per, join⟩

theorem converse (u : A) (t : Two (u+T.s u) u (T.s u)) :
    Minimal T (u+T.s u) := by
  refine ⟨?_, ⟨u,rfl⟩, ?_⟩
  · intro z
    have k := pieces _ _ t.2.2.1
    rw [z,iz] at k
    exact t.1.1 k.symm
  intro b hb
  have f := fixed T b
  have k := four t (diff T b)
  rw [hb] at k
  rcases k with h|h|h|h
  · exact .inl h
  · rw [h] at f
    exact (distinct t f.symm).elim
  · rw [h,T.sq] at f
    exact (distinct t f).elim
  · exact .inr h
-- No action is needed to characterize an unordered two-ended expression.
def FourOnly (e u v : A) :=
  u ≠ 0 ∧ v ≠ 0 ∧ u*v=0 ∧ u+v=e ∧
  ∀ x : A, x*e=0 ∨ x*e=u ∨ x*e=v ∨ x*e=e
theorem intrinsic {e u v : A} : Two e u v ↔ FourOnly e u v := by
  constructor
  · intro t
    exact ⟨t.1.1,t.2.1.1,t.2.2.1,t.2.2.2,four t⟩
  rintro ⟨a,b,c,d,h⟩
  have ue : u*e=u := by rw [← d,pieces _ _ c]
  have vu : v*u=0 := by rw [comm,c]
  have ve : v*e=v := by rw [← d,ac,pieces _ _ vu]
  refine ⟨⟨a,?_⟩,⟨b,?_⟩,c,d⟩
  · intro w hw
    have we : w*e=w := by rw [← hw,assoc,ue]
    have k := h w
    rw [we] at k
    rcases k with l|l|l|l
    · exact .inl l
    · exact .inr l
    · left; rw [← hw,l,vu]
    · right; rw [← hw,l,comm,ue]
  · intro w hw
    have we : w*e=w := by rw [← hw,assoc,ve]
    have k := h w
    rw [we] at k
    rcases k with l|l|l|l
    · exact .inl l
    · left; rw [← hw,l,c]
    · exact .inr l
    · right; rw [← hw,l,comm,ve]

theorem unique {e u v x y : A} (a : Two e u v) (b : Two e x y) :
    (x=u ∧ y=v) ∨ (x=v ∧ y=u) := by
  have xe : x*e=x := by rw [← b.2.2.2,pieces _ _ b.2.2.1]
  have ex : e+x=y := by rw [← b.2.2.2,ac,← aa,xx,za]
  have ne : x ≠ e := by
    intro he
    rw [he,xx] at ex
    exact b.2.1.1 ex.symm
  have k := extract a x (by rw [xe]; exact b.1.1) (by rw [xe]; exact ne)
  rwa [xe,ex] at k
#print axioms asProbe
#print axioms value
#print axioms four
#print axioms extract
#print axioms internal
#print axioms converse
#print axioms intrinsic
#print axioms unique
end Ends
