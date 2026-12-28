import Closure
namespace Symmetric
open Closure
variable {X Y : Type}

def Rec {A D E : Type} (r : A → D) (t : A → E) :=
  ∃ d : {y // ∃ x, r x = y} → E, ∀ x, d ⟨r x,x,rfl⟩ = t x
theorem fibre {A D E : Type} (r : A → D) (t : A → E) :
    Rec r t ↔ ∀ x y, r x = r y → t x = t y :=
  Obelisk.recovery_iff_constant_on_fibres r t

abbrev Bit := Bool → Bool → Bool
def meet (x y : Bool) := x && y
def join (x y : Bool) := x || y
def Unbiased (f : Bit) := (∀ x y, f x y = f y x) ∧ ∀ x, f x x = x
def bag (x y : Bool) := (x && y,x || y)
theorem alternatives (f : Bit) : Unbiased f ↔ f = meet ∨ f = join := by
  constructor
  · rintro ⟨s,d⟩
    cases e : f false true
    · left
      funext x y
      cases x <;> cases y
      · exact d false
      · exact e
      · exact (s true false).trans e
      · exact d true
    · right
      funext x y
      cases x <;> cases y
      · exact d false
      · exact e
      · exact (s true false).trans e
      · exact d true
  · rintro (rfl|rfl) <;> unfold Unbiased <;> decide +kernel

def read (f : Bool → Bool → Y) (B : Rel X) (S : X → Prop) (u v : X)
    (x : {z // S z}) := f (B u x.val) (B v x.val)
def row (B : Rel X) (S : X → Prop) (u : X) (x : {z // S z}) := B u x.val

theorem nest (B : Rel X) (g : Law B) (S : X → Prop) {u v : X}
    (hu : S u) (hv : S v) (h : Proper B S u v) :
    Rec (read meet B S u v) (row B S u) ∧ ¬ Rec (read meet B S u v) (row B S v) ∧
    Rec (read join B S u v) (row B S v) ∧ ¬ Rec (read join B S u v) (row B S u) ∧
    Rec (read bag B S u v) (read Prod.mk B S u v) := by
  obtain ⟨⟨s,hs,a,b⟩,⟨t,ht,c,d⟩,none⟩ := h
  have uv : B u v = false := by
    cases e : B u v
    · rfl
    · exact (none ⟨v,hv,e,g.ir v⟩).elim
  have z : B v u = false := (g.sym _ _).trans uv
  have obs (p : {x // S x}) :
      meet (B u p.val) (B v p.val) = B u p.val ∧
      join (B u p.val) (B v p.val) = B v p.val := by
    cases e : B u p.val <;> cases k : B v p.val
    · exact ⟨rfl,rfl⟩
    · exact ⟨rfl,rfl⟩
    · exact (none ⟨p.val,p.property,e,k⟩).elim
    · exact ⟨rfl,rfl⟩
  simp only [fibre]
  refine ⟨fun x y e => (obs x).1.symm.trans (e.trans (obs y).1),?_,
    fun x y e => (obs x).2.symm.trans (e.trans (obs y).2),?_,?_⟩
  · intro k
    have eq := k ⟨u,hu⟩ ⟨t,ht⟩ (by simp [read,meet,g.ir,c])
    simp [row,z,d] at eq
  · intro k
    have eq := k ⟨s,hs⟩ ⟨t,ht⟩ (by simp [read,join,a,d])
    simp [row,a,c] at eq
  · intro x y eq
    exact Prod.ext ((obs x).1.symm.trans ((congrArg Prod.fst eq).trans (obs y).1))
      ((obs x).2.symm.trans ((congrArg Prod.snd eq).trans (obs y).2))

theorem mixed_blind (B : Rel X) (S : X → Prop) {u v : X}
    (p : Has B S u v false true) (q : Has B S u v true false)
    (f : Bool → Bool → Y) (s : ∀ i j, f i j = f j i) :
    ¬ Rec (read f B S u v) (row B S u) ∧ ¬ Rec (read f B S u v) (row B S v) := by
  obtain ⟨x,hx,a,b⟩ := p
  obtain ⟨y,hy,c,d⟩ := q
  have e : read f B S u v ⟨x,hx⟩ = read f B S u v ⟨y,hy⟩ := by
    simpa only [read,a,b,c,d] using s false true
  simp only [fibre]
  constructor
  · intro k
    have h := k _ _ e
    simp [row,a,c] at h
  · intro k
    have h := k _ _ e
    simp [row,b,d] at h

theorem orientation_bit (B : Rel X) (S : X → Prop) (u v : X) :
    Rec (fun x => (read bag B S u v x,row B S u x)) (read Prod.mk B S u v) := by
  rw [fibre]
  have h : ∀ a b c d, (bag a b,a) = (bag c d,c) → (a,b) = (c,d) := by decide +kernel
  exact fun _ _ => h _ _ _ _

theorem closure_cost (B : Rel X) (g : Law B) (S : X → Prop) {u v : X}
    (hv : S v) (h : Proper B S u v) :
    let D := hull B (hull B S)
    (∀ f : Bool → Bool → Y, (∀ i j, f i j = f j i) →
      ¬ Rec (read f B D u v) (row B D u) ∧ ¬ Rec (read f B D u v) (row B D v)) ∧
    Rec (fun x => (read bag B D u v x,row B D u x)) (read Prod.mk B D u v) := by
  have q := two B g S hv h
  obtain ⟨t,m,a,b⟩ := h.2.1
  exact ⟨fun f s => mixed_blind B _ ⟨t,Or.inl (Or.inl m),a,b⟩ q f s,
    orientation_bit B _ _ _⟩

theorem switch_cost :
    ¬ Rec (fun _ : Bool => path) id ∧
    Rec (fun w : Bool => (path,(if w then join else meet) false true)) id := by
  simp only [fibre]
  refine ⟨fun k => Bool.false_ne_true (k false true trivial),?_⟩
  intro i j e
  cases i <;> cases j <;> simp [meet,join] at e ⊢
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms fibre
#print axioms alternatives
#print axioms nest
#print axioms mixed_blind
#print axioms orientation_bit
#print axioms closure_cost
#print axioms switch_cost
end Symmetric
