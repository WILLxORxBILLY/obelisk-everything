import First
namespace FirstVisit
open BoundaryFoundation Relational Receiver Catalog OriginInterval
open CommonOnly (aa bb abab I idx)
open EncounterOrigin (Reads)
set_option autoImplicit false
set_option maxHeartbeats 2500000
set_option maxRecDepth 20000
def rowM (m : M) (i : I) := m (CommonOnly.rep i)
theorem normal {m : M} (h : Doubles m) (w : W) : m w=rowM m (idx w) :=
  BoundaryFoundation.now (CommonOnly.normal h w)
theorem closeStep {m : M} (k : Real m) (i j : I) (b : Bool)
    (q : C (CommonOnly.rep i)=C (CommonOnly.rep j)) (eq : rowM m i=rowM m j) :
    rowM m (CommonOnly.step i b)=rowM m (CommonOnly.step j b) := by
  have e := k.2.2 _ _ (Prod.ext q eq) b
  rw [normal k.2.1,normal k.2.1 (CommonOnly.rep j++[b]),CommonOnly.splits,CommonOnly.splits,
    CommonOnly.reps,CommonOnly.reps] at e
  exact e
theorem notOff {b : Bool} (h : b=false → False) : b=true := by
  cases b
  · exact (h rfl).elim
  · rfl
theorem clash {b : Bool} (o : b=true) (z : b=false) : False :=
  Bool.noConfusion (o.symm.trans z)
theorem allRows {m : M} (k : Real m) : ∀ i : I, rowM m i=(Receiver.unit i).2 := by
  obtain ⟨f,b,ba,bab,ba4,sq,_⟩ := sign k.1 (patch k.2.1)
  have h (i j : I) (c : Bool) (q : C (CommonOnly.rep i)=C (CommonOnly.rep j)) :=
    closeStep k i j c q
  have r0 : rowM m 0=false := k.1.1
  have r1 : rowM m 1=true := f [] ⟨r0,sites.1⟩ false
  have r2 : rowM m 2=false := b
  have r4 : rowM m 4=false := ba
  have r6 : rowM m 6=false := bab
  have r7 : rowM m 7=false := ba4
  have r8 : rowM m 8=true := sq
  have r15 : rowM m 15=true :=
    (BoundaryFoundation.now (CommonOnly.same k.2.1 (u:=CommonOnly.rep 15) (v:=BAA)
       (by decide +kernel))).trans (f BA ⟨ba,sites.2.2.2.2.2.1⟩ false)
  have r16 : rowM m 16=true :=
    (BoundaryFoundation.now (CommonOnly.same k.2.1 (u:=CommonOnly.rep 16) (v:=BAB++B)
       (by decide +kernel))).trans (f BAB ⟨bab,sites.2.2.2.2.2.2.1⟩ true)
  have r12to10 (e : rowM m 12=false) : rowM m 10=false :=
    (h 12 4 true (by decide +kernel) (e.trans r4.symm)).trans r6
  have r11to12 (e : rowM m 11=false) : rowM m 12=false :=
    (h 11 2 false (by decide +kernel) (e.trans r2.symm)).trans r4
  have r9 : rowM m 9=true := by
    apply notOff
    intro a
    have e := a.trans r0.symm
    have p : rowM m 10=true := (h 9 0 false (by decide +kernel) e).trans r1
    have t : rowM m 11=false := (h 9 0 true (by decide +kernel) e).trans r2
    exact clash p (r12to10 (r11to12 t))
  have r14 : rowM m 14=true := by
    apply notOff
    intro a
    have e (w : W) (i : I) (q : idx w=i) : m w=rowM m i := (normal k.2.1 w).trans (congrArg _ q)
    have o : openAt m BBA := ⟨(e BBA 14 (by decide +kernel)).trans a,sites.2.2.2.2.2.2.2.1⟩
    exact clash r9 ((e (BBA++A) 9 (by decide +kernel)).symm.trans (f BBA o false))
  have r3 : rowM m 3=true := by
    apply notOff
    intro a
    have t : m (AB++B)=false := f AB ⟨a,sites.2.2.1⟩ true
    exact clash r14 ((BoundaryFoundation.now (CommonOnly.same k.2.1
      (u:=CommonOnly.rep 14) (v:=AB++B) (by decide +kernel))).trans t)
  have join : rowM m 11=rowM m 5 := h 16 3 false (by decide +kernel) (r16.trans r3.symm)
  have r13 : rowM m 13=true := (h 11 5 true (by decide +kernel) join).trans r8
  have r10 : rowM m 10=true := notOff fun a =>
    clash r13 ((h 10 6 false (by decide +kernel) (a.trans r6.symm)).trans r7)
  have r12 := notOff fun a => clash r10 (r12to10 a)
  have r11 := notOff fun a => clash r12 (r11to12 a)
  have r5 := join.symm.trans r11
  have cases17 : ∀ i : I, i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 ∨ i=7 ∨ i=8 ∨
      i=9 ∨ i=10 ∨ i=11 ∨ i=12 ∨ i=13 ∨ i=14 ∨ i=15 ∨ i=16 := by decide
  intro i
  rcases cases17 i with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact r0
  · exact r1
  · exact r2
  · exact r3
  · exact r4
  · exact r5
  · exact r6
  · exact r7
  · exact r8
  · exact r9
  · exact r10
  · exact r11
  · exact r12
  · exact r13
  · exact r14
  · exact r15
  · exact r16

def expected (w : W) := (atWord first w).2
theorem unique {m : M} (k : Real m) : m=expected := by
  funext w
  rw [normal k.2.1,allRows k,expected,Receiver.trace]
theorem point (w : W) : State expected w=atWord first w :=
  Prod.ext (Receiver.product _ _).symm rfl
theorem lawful : Real expected := by
  have h : FreshLaw expected := by
    intro u o b
    have neg : C u ≠ 4 := by
      intro bad
      cases u with
      | nil => exact (by decide +kernel : C [] ≠ 4) bad
      | cons a t =>
        apply o.2 ⟨0,Nat.zero_lt_succ _⟩
        unfold place
        rw [bad]
        change place []=(4 : ObeliskV6.Bridges.QuaternionClass.Q).val%4
        decide +kernel
    have law : ∀ q : ObeliskV6.Bridges.QuaternionClass.Q, q≠4 → ∀ c,
        response first (q,false) c = (c == (q.val%4 == 1 || q.val%4 == 2)) := by decide +kernel
    rw [expected,snoc,← point,State,o.1]
    exact law _ neg b
  refine ⟨⟨rfl,?_,?L⟩,?D,?R⟩
  · intro u v p q a b t
    rw [h u p,h v q,t]
  case L => exact ⟨[],[],⟨rfl,sites.1⟩,⟨rfl,sites.1⟩,false,true,by decide +kernel⟩
  case D =>
    have k := (regime (Or.inl rfl : Class first)).1
    intro p
    constructor
    · exact congrArg (fun f : W → Point => fun w => (f w).2) (k p).1
    · exact congrArg (fun f : W → Point => fun w => (f w).2) (k p).2
  case R =>
    intro u v eq c
    rw [point,point] at eq
    rw [expected,expected,snoc,snoc,eq]
theorem completion (m : M) : Real m ↔ m=expected :=
  ⟨unique,fun e => e.symm ▸ lawful⟩
theorem dynamics {m : M} (h : Real m) (n : Nat) :
    State m (path m n)=Internal.live first n := by
  rw [unique h,point]
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [path,snoc,point,ih]
    rfl
theorem observer {m : M} (h : Real m) (s : Native.Seed) :
    (∀ w, Native.device s w=Native.embed s (State m w)) ∧
    (∀ n, contact m n=Native.routed s n) ∧
    (∀ n, Turn4 m n ↔ n=2) ∧ Fits (State m) 10 ∧ Regime (State m) ∧
    (∀ w, Native.mark s w=m w) := by
  have eq : State m=atWord first := by rw [unique h];exact funext point
  have route (n : Nat) : contact m n=Native.routed s n := by
    rw [contact,dynamics h,Native.selection]
  refine ⟨fun w => by rw [eq,Native.interaction],route,?_,?_,?_,?_⟩
  · intro n
    simp only [Turn4,route]
    exact (Native.event s n).1
  · rw [eq]; exact fits (Or.inl rfl)
  · rw [eq]; exact regime (Or.inl rfl)
  · rw [unique h]; exact Native.marks s
end FirstVisit
