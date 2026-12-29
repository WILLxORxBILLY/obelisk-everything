import Std
set_option autoImplicit false
namespace Continuation

variable {X : Type} [Mul X]

-- One actual word per edge. Every edge must change the future row.
def Edge (x y : X) := x ≠ y ∧ ∃ a : X, x*a=y
def Live (x : X) := ∃ f : Nat → X, f 0=x ∧ ∀ n, Edge (f n) (f (n+1))
def Terminal (x : X) := ∀ a : X, x*a=x
def Absorbs (z : X) := Terminal z ∧ ∀ x : X, x*z=z

structure Model (v : X → Bool) where
  assoc : ∀ x y z : X, x*y*z=x*(y*z)
  reciprocal : ∀ x y, v (x*y)=v (y*x)
  quiet : ∀ x, v (x*x)=false
  separate : ∀ x y, (∀ t, v (x*t)=v (y*t)) → x=y

variable {v : X → Bool} {x y : X}
theorem terminal_dead (h : Terminal x) : ¬Live x := by
  rintro ⟨f,rfl,k⟩
  obtain ⟨ne,a,e⟩ := k 0
  exact ne ((h a).symm.trans e)

-- Infinite sets allowed. Choice witnesses a possible path.
theorem noTerminal (h : ¬∃ z : X, Terminal z) (x : X) : Live x := by
  have step (a : X) : ∃ b, Edge a b := by
    apply Classical.byContradiction
    intro bad
    apply h
    refine ⟨a,fun c => ?_⟩
    exact Classical.byContradiction fun n => bad ⟨a*c,Ne.symm n,c,rfl⟩
  let f : Nat → X := fun n => Nat.rec x (fun _ a => Classical.choose (step a)) n
  exact ⟨f,rfl,fun n => Classical.choose_spec (step (f n))⟩

theorem universal (m : Model v) (t : Terminal x) :
    Absorbs x ∧ v x=false := by
  have s := m.quiet x
  rw [t] at s
  refine ⟨⟨t,fun y => m.separate _ _ (fun z => ?_)⟩,s⟩
  rw [m.assoc, m.reciprocal y, t, t]

theorem dichotomy (m : Model v) :
    (∃ d : X, ¬ Live d) ↔ ∃ z : X, Absorbs z ∧ v z=false := by
  constructor
  · rintro ⟨d,hd⟩
    have s : ∃ z : X, Terminal z :=
      Classical.byContradiction fun h => hd (noTerminal h d)
    obtain ⟨z,hz⟩ := s
    exact ⟨z,universal m hz⟩
  · rintro ⟨z,hz,_⟩
    exact ⟨z,terminal_dead hz.1⟩

theorem tail {f : Nat → X} (g : ∀ n, Edge (f n) (f (n+1))) (n : Nat) : Live (f n) :=
  ⟨fun k => f (n+k),rfl,fun k => g (n+k)⟩

theorem split (m : Model v) (d : ∃ z : X, ¬Live z) (l : Live x) :
    ∃ z : X, Absorbs z ∧ ∃ f : Nat → X, f 0=x ∧
      (∀ n, Edge (f n) (f (n+1))) ∧ ∀ n, Edge (f n) z := by
  obtain ⟨z,h,_⟩ := (dichotomy m).mp d
  obtain ⟨f,k,g⟩ := l
  refine ⟨z,h,f,k,g,fun n => ⟨?_,z,h.2 _⟩⟩
  intro e
  exact terminal_dead h.1 (e ▸ tail g n)

theorem first (l : Live (x*y)) : Live x := by
  by_cases e : x=x*y
  · exact e.symm ▸ l
  obtain ⟨f,k,g⟩ := l
  refine ⟨fun n => match n with | 0 => x | i+1 => f i,rfl,?_⟩
  intro n
  cases n with
  | zero => exact ⟨fun z => e (z.trans k),y,k.symm⟩
  | succ i => exact g i

theorem second (m : Model v) (l : Live (x*y)) : Live y := by
  obtain ⟨f,k,g⟩ := l
  have step (n : Nat) : ∃ a, f n*a=f (n+1) := (g n).2
  let a := fun n => Classical.choose (step n)
  let r : Nat → X := fun n => Nat.rec y (fun i z => z*a i) n
  have eq (n : Nat) : x*r n=f n := by
    induction n with
    | zero => exact k.symm
    | succ n ih =>
      change x*(r n*a n)=f (n+1)
      rw [← m.assoc,ih]
      exact Classical.choose_spec (step n)
  refine ⟨r,rfl,fun n => ⟨?_,a n,rfl⟩⟩
  intro ne
  exact (g n).1 ((eq n).symm.trans ((congrArg (x*·) ne).trans (eq (n+1))))

def Reports (v : X → Bool) (c : X) := ∀ x, v (x*c)=true ↔ Live x

theorem reporter (m : Model v) {c : X} (h : Reports v c) :
    (∀ x, ¬Live (x*c)) ∧ Absorbs (c*c) := by
  have dead : ¬Live c := fun l => Bool.false_ne_true ((m.quiet c).symm.trans ((h c).mpr l))
  have silent (t : X) : v (c*c*t) = false := by
    rw [m.assoc,m.reciprocal]
    exact Bool.eq_false_iff.mpr fun a => dead (first ((h _).mp a))
  refine ⟨fun _ l => dead (second m l),?_⟩
  apply (universal m (x:=c*c) ?_).1
  intro t
  apply m.separate
  intro a
  rw [m.assoc (c*c),silent,silent]

theorem twoSteps (m : Model v) {c : X} (h : Reports v c) (l : Live x) :
    Edge x (x*c) ∧ ¬Live (x*c) ∧ Edge (x*c) (c*c) ∧ Terminal (c*c) := by
  obtain ⟨d,z⟩ := reporter m h
  refine ⟨⟨fun e => d x (e ▸ l),c,rfl⟩,d x,⟨?_,c,?_⟩,z.1⟩
  · intro k
    have a := (h x).mpr l
    rw [k,m.quiet] at a
    contradiction
  · rw [m.assoc,z.2]

#print axioms twoSteps
#print axioms dichotomy
#print axioms split
#print axioms reporter
end Continuation
