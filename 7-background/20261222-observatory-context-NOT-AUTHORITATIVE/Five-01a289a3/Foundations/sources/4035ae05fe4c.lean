import Obelisk.Recovery
namespace Third
set_option autoImplicit false
variable {X : Type} {B : X → X → Bool}
structure Table (B : X → X → Bool) : Prop where
  sym : ∀ x y, B x y = B y x
  diag : ∀ x, B x x = false
  sep : ∀ x y, (∀ p, B x p = B y p) → x = y
abbrev Rec {Y Z : Type} (r : X → Y) (t : X → Z) :=
  ∃ d : {y // ∃ x, r x = y} → Z, ∀ x, d ⟨r x,x,rfl⟩ = t x
def quiet (B : X → X → Bool) (a x : X) := fun p : X => (!B a p && B x p)
def repaired (B : X → X → Bool) (a p x : X) := (quiet B a x, B x p)
def critical (B : X → X → Bool) (a : X) :=
  ∀ p, B a p = true → Rec (repaired B a p) id
def live (B : X → X → Bool) (a : X) (f : X → X) :=
  (∀ x y, B (f x) (f y) = B x y) ∧
  (∀ x, B a x = false → f x = x) ∧ (∃ x, f x ≠ x)
def sum (B : X → X → Bool) (a b c : X) := ∀ p, B c p = (B a p ^^ B b p)
def turn (B : X → X → Bool) (a : X) (f : X → X) :=
  ∀ x p, B (f x) p = (B x p ^^ (B a x && B a p))

theorem agree {a x y : X} : quiet B a x = quiet B a y ↔
    ∀ p, B a p = false → B x p = B y p := by
  constructor
  · intro h p hp
    simpa [quiet,hp] using congrFun h p
  · intro h
    funext p
    cases e : B a p with
    | true => simp [quiet,e]
    | false => simp [quiet,e,h p e]

theorem sharp {a x y : X} (crit : critical B a) (h : quiet B a x = quiet B a y)
    (ne : x ≠ y) : sum B a x y := by
  intro p
  cases e : B a p with
  | false => simpa using ((agree.mp h) p e).symm
  | true =>
    have diff : B x p ≠ B y p := fun eq => ne
      ((Obelisk.recovery_iff_constant_on_fibres _ _).mp (crit p e) x y (Prod.ext h eq))
    cases hx : B x p <;> cases hy : B y p <;> simp_all

theorem forced {a : X} {f : X → X} (crit : critical B a)
    (L : live B a f) : turn B a f := by
  obtain ⟨pres,fixed,u,move⟩ := L
  have on : ∀ x, f x ≠ x → sum B a x (f x) := by
    intro x ne
    apply sharp crit _ (Ne.symm ne)
    apply agree.mpr
    intro p hp
    simpa only [fixed p hp] using (pres x p).symm
  intro x p
  cases e : B a x with
  | false => simp [fixed x e]
  | true =>
    have ne : f x ≠ x := by
      intro h
      have q := pres u x
      rw [h,on u move x,e] at q
      cases B u x <;> simp_all
    rw [on x ne p,Bool.xor_comm]
    simp

theorem noQuiet {a : X} {f : X → X} (L : live B a f) : ¬ Rec (quiet B a) id := by
  intro ok
  obtain ⟨pres,fixed,u,move⟩ := L
  apply move
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok (f u) u
  apply agree.mpr
  intro p hp
  simpa only [fixed p hp] using pres u p

theorem invol (T : Table B) {a : X} {f : X → X} (h : turn B a f) (x : X) :
    f (f x) = x := by
  apply T.sep
  intro p
  rw [h,T.sym a (f x),h x a,T.diag,T.sym x a,h x p]
  cases B a x <;> cases B a p <;> cases B x p <;> rfl

theorem preserve (T : Table B) {a : X} {f : X → X} (h : turn B a f) (x y : X) :
    B (f x) (f y) = B x y := by
  rw [h x (f y),T.sym x (f y),h y x,T.sym a (f y),h y a,T.diag,T.sym y a,T.sym y x]
  cases B a x <;> cases B a y <;> cases B x y <;> rfl

theorem conjugate  {a : X} {g f : X → X}
    (e : ∀ x, f (f x) = x) (pres : ∀ x y, B (f x) (f y) = B x y)
    (gAct : turn B a g) : turn B (f a) (fun x => f (g (f x))) := by
  have r (x p : X) : B (f x) p = B x (f p) := by
    simpa only [e] using pres x (f p)
  intro x p
  rw [r,gAct,pres,r a x,r a p]

theorem unique (T : Table B) {a : X} {f g : X → X}
    (h : turn B a f) (k : turn B a g) (x : X) : f x = g x :=
  T.sep _ _ (fun p => (h x p).trans (k x p).symm)

theorem shared (T : Table B) {a b : X} {f g : X → X} (edge : B a b = true)
    (fa : turn B a f) (gb : turn B b g) :
    sum B a b (f b) ∧ f b = g a ∧ f b ≠ a ∧ f b ≠ b ∧
    B a (f b) = true ∧ B b (f b) = true := by
  have s : sum B a b (f b) := by
    intro p
    rw [fa,edge,Bool.true_and,Bool.xor_comm]
  have ac : B a (f b) = true := by rw [T.sym,s,T.diag,T.sym b a,edge]; rfl
  have bc : B b (f b) = true := by rw [T.sym,s,T.diag,edge]; rfl
  exact ⟨s,T.sep _ _ (fun p => by rw [s,gb,T.sym b a,edge,Bool.true_and]),
    fun h => by rw [h,T.diag] at ac; contradiction,
    fun h => by rw [h,T.diag] at bc; contradiction,ac,bc⟩

theorem reusable (T : Table B) {a b : X} {f g : X → X} (edge : B a b = true)
    (aMin : critical B a) (bMin : critical B b) (A : live B a f) (D : live B b g) :
    ∃ c, c = f b ∧ c = g a ∧ c ≠ a ∧ c ≠ b ∧ sum B a b c ∧
      turn B c (fun x => f (g (f x))) ∧ turn B c (fun x => g (f (g x))) ∧
      (∀ x, f (g (f x)) = g (f (g x))) ∧ f (g (f a)) = b ∧ f (g (f b)) = a := by
  have fa := forced aMin A
  have gb := forced bMin D
  obtain ⟨s,h,na,nb,_,_⟩ := shared T edge fa gb
  have ac := conjugate (invol T fa) A.1 gb
  have bc := conjugate (invol T gb) D.1 fa
  rw [← h] at bc
  have fixA : f a = a := A.2.1 a (T.diag a)
  have fixB : g b = b := D.2.1 b (T.diag b)
  refine ⟨f b,rfl,h,na,nb,s,ac,bc,unique T ac bc,?_,?_⟩
  · rw [fixA,← h,invol T fa]
  · rw [h,invol T gb,fixA]

end Third

namespace Third
set_option autoImplicit false
variable {X : Type} {B : X → X → Bool}
def closed (B : X → X → Bool) :=
  ∀ a b, B a b = true → ∃ c, sum B a b c
def exposed (B : X → X → Bool) (a : X) : Prop :=
  ∀ x, B a x = true → ¬ Rec (quiet B a) (fun u => u = x)

theorem hidden {a x : X} :
    ¬ Rec (quiet B a) (fun u => u = x) ↔ ∃ y, quiet B a x = quiet B a y ∧ x ≠ y := by
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    apply Classical.byContradiction
    intro n
    have only : ∀ z, quiet B a x = quiet B a z → x = z := fun z eq =>
      Classical.byContradiction (fun ne => n ⟨z,eq,ne⟩)
    apply h
    intro u v eq
    exact propext ⟨fun e => (only v (e ▸ eq)).symm,fun e => (only u (e ▸ eq.symm)).symm⟩
  · rintro ⟨y,h,n⟩ ok
    exact n ((ok _ _ h).mp rfl).symm

theorem alt {a x y : X} (T : Table B) (s : sum B a x y) (ax : B a x = true) :
    quiet B a x = quiet B a y ∧ x ≠ y := by
  constructor
  · apply agree.mpr
    intro p hp
    rw [s,hp,Bool.false_xor]
  · intro e
    have q := s x
    rw [← e,ax,T.diag] at q
    contradiction


-- On every positive edge between two active probes, their sum is silent.
-- Any two active probes have distance at most two in this graph.
theorem linked (T : Table B) (C : closed B) {a x y : X}
    (hx : quiet B a x = quiet B a y) {p q : X}
    (ap : B a p = true) (aq : B a q = true) (pq : B p q = true)
    (k : B x p = B y p) : B x q = B y q := by
  obtain ⟨w,h⟩ := C p q pq
  have aw : B a w = false := by rw [T.sym,h,T.sym p a,T.sym q a,ap,aq]; rfl
  have same := agree.mp hx w aw
  rw [T.sym x w,T.sym y w,h,h,T.sym p x,T.sym p y,T.sym q x,T.sym q y,k] at same
  cases e : B y p <;> cases r : B x q <;> cases t : B y q <;> simp_all

theorem characterization (T : Table B) : closed B ↔
    ∀ a, exposed B a ∧ critical B a := by
  constructor
  · intro C a
    constructor
    · intro x ax
      obtain ⟨y,s⟩ := C a x ax
      exact hidden.mpr ⟨y,alt T s ax⟩
    · intro p ap
      apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
      intro x y h
      obtain ⟨e,k⟩ := Prod.mk.inj h
      change x = y
      apply T.sep
      intro q
      cases aq : B a q with
      | false => exact agree.mp e q aq
      | true =>
        cases pq : B p q with
        | true => exact linked T C e ap aq pq k
        | false =>
          obtain ⟨z,hz⟩ := C a p ap
          have az : B a z = true := by rw [T.sym,hz,T.diag,T.sym p a,ap]; rfl
          have pz : B p z = true := by rw [T.sym,hz,T.diag,ap]; rfl
          have zq : B z q = true := by rw [hz,aq,pq]; rfl
          exact linked T C e az aq zq (linked T C e ap az pz k)
  · intro h a x ax
    obtain ⟨y,e,n⟩ := hidden.mp ((h a).1 x ax)
    exact ⟨y,sharp (h a).2 e n⟩
end Third

namespace Third
set_option autoImplicit false
variable {X : Type} {B : X → X → Bool}
def active (B : X → X → Bool) (a : X) := ∃ x, B a x = true
theorem quietFixed (T : Table B) {a : X} {f : X → X} (h : turn B a f)
    (x : X) (ax : B a x = false) : f x = x :=
  T.sep _ _ fun p => by rw [h,ax]; simp
theorem canAct (T : Table B) {a : X} {f : X → X} (h : turn B a f)
    (ac : active B a) : live B a f := by
  obtain ⟨x,hx⟩ := ac
  refine ⟨preserve T h,quietFixed T h,x,?_⟩
  intro he
  have neq := h x x
  rw [he,T.diag,hx] at neq
  contradiction

theorem realization (C : closed B) (a : X) :
    ∃ f, turn B a f := by
  have each : ∀ x, ∃ y, ∀ p, B y p = (B x p ^^ (B a x && B a p)) := by
    intro x
    cases e : B a x with
    | false => exact ⟨x,fun p => by simp⟩
    | true =>
      obtain ⟨y,h⟩ := C a x e
      exact ⟨y,fun p => by rw [h,Bool.true_and,Bool.xor_comm]⟩
  exact ⟨fun x => Classical.choose (each x),fun x => Classical.choose_spec (each x)⟩

theorem actionCriterion (T : Table B) : closed B ↔
    ∀ a, active B a → critical B a ∧ ∃ f, live B a f := by
  constructor
  · intro C a ac
    obtain ⟨f,h⟩ := realization C a
    exact ⟨((characterization T).mp C a).2,f,canAct T h ac⟩
  · intro all a b edge
    obtain ⟨crit,f,action⟩ := all a ⟨b,edge⟩
    exact ⟨f b, fun p => by rw [forced crit action,edge,Bool.true_and,Bool.xor_comm]⟩

-- The emergent actor meets exactly the same local test as its parents.
theorem transported {f : X → X} (ff : ∀ x, f (f x) = x)
    (pres : ∀ x y, B (f x) (f y) = B x y) {b : X} (h : critical B b) :
    critical B (f b) := by
  intro p hp
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y eq
  obtain ⟨silent,bit⟩ := Prod.mk.inj eq
  have flip (i j : X) : B (f i) j = B i (f j) := by simpa only [ff] using pres i (f j)
  rw [flip] at hp
  have same : repaired B b (f p) (f x) = repaired B b (f p) (f y) := by
    apply Prod.ext
    · apply agree.mpr
      intro t ht
      rw [flip,flip]
      exact agree.mp silent (f t) (by rw [pres,ht])
    · simpa only [repaired,pres] using bit
  have result : f x = f y := (Obelisk.recovery_iff_constant_on_fibres _ _).mp (h _ hp) _ _ same
  simpa only [ff,id] using congrArg f result
end Third

namespace Third
set_option autoImplicit false
variable {X : Type} {B : X → X → Bool}
-- No nontrivial competing action passes at the new point. No action at c is an input.
theorem inheritance (T : Table B) {a b : X} {f g : X → X} (edge : B a b = true)
    (amin : critical B a) (bmin : critical B b) (A : live B a f) (D : live B b g) :
    critical B (f b) ∧ live B (f b) (fun x => f (g (f x))) ∧
    ∀ h, live B (f b) h → ∀ x, h x = f (g (f x)) := by
  have t := forced amin A
  have m := transported (invol T t) A.1 bmin
  have q := conjugate (invol T t) A.1 (forced bmin D)
  have partner : B (f b) a = true := by
    rw [t,T.sym b a,edge,T.diag]; rfl
  exact ⟨m,canAct T q ⟨a,partner⟩,fun h L => unique T (forced m L) q⟩

-- The condition is an exact minimum for the permitted probe set, not a claim
-- that any arbitrary one-bit function must succeed.
theorem minimum {a : X} {f : X → X}
    (L : live B a f) (h : critical B a) :
    (¬ Rec (quiet B a) id) ∧ (∀ p, B a p = true → Rec (repaired B a p) id) ∧
    (∀ p, B a p = false → ¬ Rec (repaired B a p) id) := by
  refine ⟨noQuiet L,h,?_⟩
  intro p hp ok
  apply noQuiet L
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y eq
  exact (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok x y (Prod.ext eq (agree.mp eq p hp))

def other (i j : Fin 5) : Bool := i != j
def first (i : Fin 5) : Fin 5 := if i = 0 then 0 else if i = 1 then 2 else if i = 2 then 1 else if i = 3 then 4 else 3
def second (i : Fin 5) : Fin 5 := if i = 1 then 1 else if i = 0 then 3 else if i = 3 then 0 else if i = 2 then 4 else 2
theorem counterTable : Table other := by
  refine ⟨by decide +kernel,by decide +kernel,?_⟩
  intro i j h
  have eq := h j
  simpa [other] using eq
theorem split : live other 0 first ∧ live other 1 second ∧ other 0 1 = true ∧
    first 1 ≠ second 0 ∧ (∀ x, first (first x) = x ∧ second (second x) = x) ∧
    (∀ x, (first x ≠ x ↔ other 0 x = true) ∧ (second x ≠ x ↔ other 1 x = true)) := by
  unfold live
  decide +kernel
theorem badRepair : ¬ Rec (repaired other 0 1) id := by
  intro h
  exact (by decide : (2 : Fin 5) ≠ 3)
    ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h 2 3 (by
      apply Prod.ext
      · apply agree.mpr
        decide +kernel
      · rfl))

#print axioms characterization
#print axioms actionCriterion
#print axioms forced
#print axioms minimum
#print axioms reusable
#print axioms inheritance
#print axioms split
#print axioms badRepair
end Third

namespace Third.Six
set_option autoImplicit false
set_option maxHeartbeats 10000000
abbrev X := Fin 6
def row (a : X) : Nat := match a.val with
  | 0 => 46 | 1 => 45 | 2 => 27 | 3 => 23 | 4 => 12 | _ => 3
def b (a x : X) := (row a).testBit x.val
def tag (a x : X) :=
  (match a.val with | 0 | 1 => 56 | 2 | 3 => 50 | 4 => 8 | _ => (2 : Nat)).testBit x.val
theorem table : Table b := by
  refine ⟨by decide +kernel,by decide +kernel,?_⟩
  have cert : ∀ i j : X, (∀ p, b i p = b j p) → i = j := by decide +kernel
  intro i j h
  exact cert i j h
theorem loss (a : X) : exposed b a := by
  have cert : ∀ i j : X, b i j = true → ∃ k : X, (∀ p, b i p = false → b j p = b k p) ∧ j ≠ k :=
    by decide +kernel
  intro x h
  obtain ⟨k,e,n⟩ := cert a x h
  exact hidden.mpr ⟨k,agree.mpr e,n⟩
theorem exactBit (a : X) :
    (¬ Rec (quiet b a) id) ∧ Rec (fun x => (quiet b a x,tag a x)) id := by
  constructor
  · intro h
    have has : ∀ i : X, ∃ x, b i x = true := by decide +kernel
    obtain ⟨x,hx⟩ := has a
    obtain ⟨y,eq,ne⟩ := hidden.mp (loss a x hx)
    exact ne ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h x y eq)
  · have cert : ∀ i j k : X, (∀ p, b i p = false → b j p = b k p) → tag i j = tag i k → j = k :=
      by decide +kernel
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro x y eq
    exact cert a x y (agree.mp (Prod.mk.inj eq).1) (Prod.mk.inj eq).2

theorem split : b 0 2 = true ∧
    (∀ x : X, (quiet b 0 x = quiet b 0 2 ∧ x ≠ 2) ↔ x = 3) ∧
    (∀ x : X, (quiet b 2 x = quiet b 2 0 ∧ x ≠ 0) ↔ x = 1) ∧
    ¬ ∃ c, sum b 0 2 c := by
  simp only [agree, sum]
  decide +kernel
#print axioms table
#print axioms exactBit
#print axioms split
end Third.Six

namespace Third
set_option autoImplicit false
variable {X : Type} {B : X → X → Bool}
theorem shortest (T : Table B) {a b : X} {f g : X → X} (edge : B a b = true)
    (amin : critical B a) (bmin : critical B b) (A : live B a f) (D : live B b g) :
    let c := f b
    (f (g a) = b ∧ f (g b) = c ∧ f (g c) = a) ∧
    (f (g (f a)) = b ∧ f (g (f b)) = a) ∧
    ∀ h : X → X, (h = id ∨ h = f ∨ h = g ∨ h = f ∘ f ∨ h = g ∘ g ∨ h = f ∘ g ∨ h = g ∘ f) →
      ¬ (h a = b ∧ h b = a) := by
  have fa := forced amin A
  have gb := forced bmin D
  obtain ⟨_,h,na,nb,_,_⟩ := shared T edge fa gb
  have neq : a ≠ b := by intro e; rw [e,T.diag] at edge; contradiction
  have fixA := A.2.1 a (T.diag a)
  have fixB := D.2.1 b (T.diag b)
  have ab : f (g a) = b := by rw [← h,invol T fa]
  have ba : g (f b) = a := by rw [h,invol T gb]
  refine ⟨⟨ab,by rw [fixB],by rw [ba,fixA]⟩,⟨by rw [fixA,ab],by rw [ba,fixA]⟩,?_⟩
  intro q p
  rcases p with rfl|rfl|rfl|rfl|rfl|rfl|rfl <;>
    simp only [Function.comp_apply,id,fixA,fixB,invol T fa,invol T gb] <;>
    first | exact fun e => neq e.1 | exact fun e => neq e.2.symm |
      exact fun e => na e.2 | exact fun e => nb (h.trans e.1)
#print axioms shortest
end Third
