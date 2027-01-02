import Orbit
open Orbit Orbit.P Orbit.W
namespace Internal
variable {X : Type} (D : Device X)
-- x and the output of one encounter are the only allowed operands.
def closedDelta (op : X → X → X) : Prop :=
  ∀ (u : P) (i : W), ∃ j : W, op (rep D i) (D.U u (rep D i)) = rep D j

-- No coordinates or designated history value. Cold state found by self-cancellation.
theorem forced (op : X → X → X) (z : X)
    (self : ∀ x, op x x = z) (neutral : ∀ x, op x z = x)
    (cancel : ∀ x y, op x (op x y) = y) (sym : ∀ x y, op x y = op y x)
    (cl : closedDelta D op) : Merge D := by
  rw [dichotomy]
  intro eq
  let f : P → X := fun p => match p with
    | a => D.s
    | b => D.U c D.s
    | c => D.U b D.s
  have seen (p : P) : D.o (f p) = p := by
    cases p <;> simp [f,D.view,D.init,T]
  have repf (i : W) : rep D i = f (endp i) := by
    cases i
    · rfl
    · exact eq.symm
    · rfl
    · rfl
  have tot (i : W) (p : P) : ∃ j, op (rep D i) (f p) = f j := by
    have choose : ∃ u, T u (endp i) = p := by
      cases i <;> cases p <;> first | exact ⟨a,rfl⟩ | exact ⟨b,rfl⟩ | exact ⟨c,rfl⟩
    obtain ⟨u,hu⟩ := choose
    have v : endp (step u i) = p := by
      rw [← observable D,← transport,D.view,observable,hu]
    obtain ⟨j,h⟩ := cl u i
    rw [transport,repf (step u i),v,repf j] at h
    exact ⟨_,h⟩
  have pair (p q : P) : ∃ j, op (f p) (f q) = f j := by
    cases p
    · exact tot start q
    · exact tot atB q
    · exact tot atC q
  obtain ⟨k,hk⟩ := pair a a
  rw [self] at hk
  have inj : Function.Injective f := fun p q e => (seen p).symm.trans ((congrArg D.o e).trans (seen q))
  have two : ∃ p q : P, p ≠ q ∧ p ≠ k ∧ q ≠ k ∧ (∀ j : P, j=k ∨ j=p ∨ j=q) := by
    cases k
    · exact ⟨b,c,by decide,by decide,by decide,by intro j; cases j <;> simp⟩
    · exact ⟨a,c,by decide,by decide,by decide,by intro j; cases j <;> simp⟩
    · exact ⟨a,b,by decide,by decide,by decide,by intro j; cases j <;> simp⟩
  obtain ⟨p,q,n,np,nq,all⟩ := two
  obtain ⟨j,hj⟩ := pair p q
  rcases all j with e|e|e
  · rw [e,← hk] at hj
    have v := cancel (f p) (f q)
    rw [hj,neutral] at v
    exact n (inj v)
  · rw [e] at hj
    have v := cancel (f p) (f q)
    rw [hj,self,hk] at v
    exact nq (inj v.symm)
  · rw [e,sym] at hj
    have v := cancel (f q) (f p)
    rw [hj,self,hk] at v
    exact np (inj v.symm)

-- Entire realization in other and turn, no productive operator.
def fold (x : Reg) := other (turn x A) (other (turn A x) x)
def U : P → Reg → Reg
| a,x => turn A x
| b,x => turn B (fold x)
| c,x => turn A (turn B (fold (turn A x)))
theorem matchTable (u : P) (i : W) : U u (code i) = code (step u i) := by
  cases u <;> cases i <;> rfl
def machine : Device Reg where
  o := decode
  U := U
  s := other A A
  init := rfl
  view := by
    intro u x
    obtain ⟨j,rfl⟩ := register x
    cases u <;> cases j <;> rfl
  silent := by
    intro x
    obtain ⟨j,rfl⟩ := register x
    cases j <;> rfl
  cross := by
    intro u v x
    obtain ⟨j,rfl⟩ := register x
    cases u <;> cases v <;> cases j <;> rfl
theorem repCode (i : W) : rep machine i = code i := by cases i <;> rfl
theorem exact : closedDelta machine other := by
  intro u i
  obtain ⟨j,h⟩ := register (other (rep machine i) (machine.U u (rep machine i)))
  exact ⟨j,h.symm.trans (repCode j).symm⟩
theorem compelled : Merge machine :=
  forced machine other zero (by decide) (by decide) (by decide) (by decide) exact
theorem first : machine.U b (rep machine start) = machine.U b (rep machine back) ∧
    rep machine start ≠ rep machine back := ⟨rfl,(dichotomy machine).mp compelled⟩
#print axioms forced
#print axioms matchTable
#print axioms machine
#print axioms exact
#print axioms compelled
#print axioms first
end Internal
namespace Internal
def warm : Device Reg := { machine with s := A, init := rfl }
theorem avoid : ¬ Merge warm := by rw [dichotomy]; exact fun h => h rfl
def feed (x : Reg) := turn (other x (U b x)) (U b x)
def result (x : Reg) := (decode x,decode (feed x))
theorem split : decode zero = decode A ∧ U b zero = U b A ∧
    feed zero = C ∧ feed A = A ∧ decode (feed zero) ≠ decode (feed A) := by decide
theorem minimum {Y : Type} (label : Reg → Y) :
    (∃ d : {y // ∃ i, label i = y} → P × P, ∀ i, d ⟨label i,i,rfl⟩ = result i)
      ↔ Function.Injective label := by
  have hi : ∀ i j : Reg, result i = result j → i = j := by decide
  rw [Obelisk.recovery_iff_constant_on_fibres label result]
  exact ⟨fun h _ _ e => hi _ _ (h _ _ e),fun h _ _ e => congrArg result (h e)⟩
theorem repair : Function.Injective (fun x => (U b x, cmp B x)) := by
  have hi : ∀ x y : Reg, (U b x, cmp B x) = (U b y, cmp B y) → x = y := by decide
  exact fun _ _ e => hi _ _ e
#print axioms avoid
#print axioms split
#print axioms minimum
#print axioms repair
end Internal
