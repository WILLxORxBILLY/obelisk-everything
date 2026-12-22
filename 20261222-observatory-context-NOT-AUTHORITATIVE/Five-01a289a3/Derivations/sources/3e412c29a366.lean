import Mask
import Mathlib.Data.Fintype.Card
set_option autoImplicit false
namespace Otherness.Recur
open Third Otherness.Mask
variable {X : Type} {B : X → X → Bool} {a x : X}
def ZeroRow (B : X → X → Bool) := ∃ o, ∀ p, B o p = false
abbrev Rem (B : X → X → Bool) (a : X) := {x // Gap B a x}
def sub (B : X → X → Bool) (a : X) (u v : Rem B a) := B u.val v.val

theorem off (C : closed B) (n : Gap B a x) : B a x = false := by
  cases e : B a x with
  | false => rfl
  | true => exact (n (C a x e)).elim

theorem internal (T : Table B) (C : closed B) (n : Gap B a x)
    {p : X} (ap : B a p = false) (e : B x p = true) : Gap B a p := by
  obtain ⟨z,u⟩ := C x p e
  exact (two T C n (off C n) ap e u).1

theorem restricted (T : Table B) (C : closed B) (a : X) : Table (sub B a) := by
  refine ⟨fun x y => T.sym _ _,fun x => T.diag _,?_⟩
  intro u v k
  apply Subtype.ext
  by_contra ne
  have eq : quiet B a u.val = quiet B a v.val := by
    apply agree.mpr
    intro p ap
    by_cases g : Gap B a p
    · exact k ⟨p,g⟩
    have l : B u.val p ≠ true := fun h => g (internal T C u.property ap h)
    have r : B v.val p ≠ true := fun h => g (internal T C v.property ap h)
    simp_all
  exact u.property ⟨v.val,sharp (((characterization T).mp C a).2) eq ne⟩

theorem inherited (T : Table B) (C : closed B) (a : X) : closed (sub B a) := by
  intro u v h
  obtain ⟨z,k,l⟩ := gapClosed T C u.property v.property h
  exact ⟨⟨z,l⟩,fun p => k p.val⟩

theorem toggles (T : Table B) (C : closed B) (a : X) :
    ZeroRow (sub B a) ↔ ¬ ZeroRow B := by
  constructor
  · rintro ⟨u,h⟩ z
    obtain ⟨b,_,_,m,_,e,_⟩ := through T C z u.property
    exact Bool.false_ne_true ((h ⟨b,m⟩).symm.trans e)
  intro n
  have k : Gap B a a := by
    rintro ⟨y,h⟩
    exact n ⟨y,fun p => by rw [h]; cases B a p <;> rfl⟩
  exact ⟨⟨a,k⟩,fun p => off (B := B) C p.property⟩

theorem decodes (T : Table B) (C : closed B) (a : X) :
    Rec (sub B a) id := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  exact fun _ _ e => (restricted T C a).sep _ _ (congrFun e)

theorem smaller [Fintype X] [Fintype (Rem B a)] (C : closed B) (ac : active B a) :
    Fintype.card (Rem B a) < Fintype.card X := by
  obtain ⟨y,h⟩ := ac
  apply Fintype.card_lt_of_injective_not_surjective (fun u : Rem B a => u.val)
    Subtype.val_injective
  intro k
  obtain ⟨u,q⟩ := k y
  change u.val = y at q
  exact Bool.false_ne_true ((off C u.property).symm.trans (q.symm ▸ h))

def Run {Y : Type} (D : Y → Y → Bool) : Nat → Prop
  | 0 => True
  | n+1 => ∃ b, active D b ∧ Run (sub D b) n

theorem bounded [Fintype X] (T : Table B) (C : closed B) {n : Nat} (h : Run B n) :
    n ≤ Fintype.card X := by
  classical
  induction n generalizing X with
  | zero => exact Nat.zero_le _
  | succ n ih =>
    obtain ⟨b,w,r⟩ := h
    let inst : Fintype (Rem B b) := Fintype.ofInjective Subtype.val Subtype.val_injective
    exact Nat.succ_le_of_lt (lt_of_le_of_lt (ih (restricted T C b) (inherited T C b) r) (smaller C w))
end Otherness.Recur

namespace Otherness.Recur
open Third Otherness.Mask
variable {X : Type} {B : X → X → Bool} {a : X}
abbrev J := Fin 3
def Islands (B : X → X → Bool) :=
  ∃ f : Nat → J → X,
    (∀ i j u v, B (f i u) (f j v) = decide (i = j ∧ u ≠ v)) ∧
    ∀ i u x, B (f i u) x = true → ∃ v, x = f i v

theorem keeps (T : Table B) (h : Islands B) (ac : active B a) : Islands (sub B a) := by
  obtain ⟨f,g,d⟩ := h
  obtain ⟨p,k⟩ := ac
  have tail : ∃ n : Nat, ∀ i u, B (f (n+i) u) a = false := by
    by_cases s : ∃ j v, a = f j v
    · obtain ⟨j,v,rfl⟩ := s
      exact ⟨j+1,fun i u => by rw [g]; simp [show j+1+i ≠ j by omega]⟩
    refine ⟨0,fun i u => ?_⟩
    cases e : B (f (0+i) u) a with
    | false => rfl
    | true => exact (s ⟨0+i,d _ _ _ e⟩).elim
  obtain ⟨n,t⟩ := tail
  have silent (i : Nat) (u : J) : B (f (n+i) u) p = false := by
    cases e : B (f (n+i) u) p with
    | false => rfl
    | true =>
      obtain ⟨v,rfl⟩ := d _ _ _ e
      rw [T.sym,t] at k
      contradiction
  have ins (i : Nat) (u : J) : Gap B a (f (n+i) u) := by
    obtain ⟨v,l⟩ := (by decide +kernel : ∀ u : J, ∃ v : J, u ≠ v) u
    rintro ⟨z,c⟩
    have w : B (f (n+i) v) z = true := by
      rw [T.sym,c,T.sym a,t,g]; simp [l]
    obtain ⟨j,rfl⟩ := d _ _ _ w
    have r := c p
    rw [silent,k,silent] at r
    contradiction
  refine ⟨fun i u => ⟨f (n+i) u,ins i u⟩,?_,?_⟩
  · intro i j u v
    simp [sub,g]
  intro i u x e
  obtain ⟨v,l⟩ := d (n+i) u x.val e
  exact ⟨v,Subtype.ext l⟩

theorem hasActive (h : Islands B) : ∃ x, active B x := by
  obtain ⟨f,g,_⟩ := h
  exact ⟨f 0 0,f 0 1,by rw [g]; rfl⟩

theorem obstructed (T : Table B) (h : Islands B) : ¬ Full B := by
  obtain ⟨f,g,d⟩ := h
  intro full
  obtain ⟨z,l⟩ := full (f 0 0) (f 1 0)
  have w := l (f 0 1)
  rw [g,g] at w
  have q := l (f 1 1)
  rw [g,g] at q
  have r : B (f 0 1) z = true := by rw [T.sym]; exact w
  obtain ⟨u,rfl⟩ := d _ _ _ r
  rw [g] at q
  exact Bool.false_ne_true q

theorem unbounded (T : Table B) (C : closed B) (h : Islands B) (n : Nat) : Run B n := by
  induction n generalizing X with
  | zero => trivial
  | succ n ih =>
    obtain ⟨x,k⟩ := hasActive h
    exact ⟨x,k,ih (restricted T C x) (inherited T C x) (keeps T h k)⟩

def sea (x y : Nat × J) : Bool := decide (x.1 = y.1 ∧ x.2 ≠ y.2)
theorem exampleSea : Table sea ∧ closed sea ∧ Islands sea := by
  refine ⟨⟨?_,?_,?_⟩,?_,?_⟩
  · intro x y
    simp only [sea,eq_comm (a := x.1),ne_comm (a := x.2)]
  · intro x; simp [sea]
  · rintro ⟨i,u⟩ ⟨j,v⟩ e
    have k := e (i,u)
    by_cases q : j = i
    · subst j; simp [sea] at k; simp [k]
    obtain ⟨w,l⟩ := (by decide +kernel : ∀ u : J, ∃ v : J, u ≠ v) u
    have r := e (i,w)
    simp [sea,q,l] at r
  · rintro ⟨i,u⟩ ⟨j,v⟩ e
    simp [sea] at e
    obtain ⟨rfl,l⟩ := e
    obtain ⟨w,k⟩ := (by decide +kernel : ∀ u v : J, u ≠ v → ∃ w : J,
      ∀ t : J, decide (w ≠ t) = (decide (u ≠ t) ^^ decide (v ≠ t))) u v l
    refine ⟨(i,w),?_⟩
    rintro ⟨j,t⟩
    by_cases q : i = j
    · simpa [sea,q] using k t
    simp [sea,q]
  refine ⟨fun i u => (i,u),fun _ _ _ _ => rfl,?_⟩
  rintro i u ⟨j,v⟩ k
  simp [sea] at k
  exact ⟨v,Prod.ext k.1.symm rfl⟩
end Otherness.Recur

namespace Otherness.Recur
open Third Otherness.Mask
variable {X : Type} {B : X → X → Bool}

theorem exchange (T : Table B) (C : closed B) {a b : X} (p : B a b = true) :
    ∃ f : X → X, Function.Involutive f ∧ (∀ x y, B (f x) (f y) = B x y) ∧
    f a = b ∧ ∀ x, Gap B a x ↔ Gap B b (f x) := by
  obtain ⟨z,k⟩ := C a b p
  obtain ⟨f,h⟩ := realization C z
  have eq : f a = b := by
    apply T.sep
    intro q
    rw [h,k,k,T.diag,T.sym b a,p]
    cases B a q <;> cases B b q <;> rfl
  have fwd (u v : X) (g : Gap B u v) : Gap B (f u) (f v) := by
    rintro ⟨w,t⟩
    apply g
    refine ⟨f w,fun q => ?_⟩
    have e := t (f q)
    rw [preserve T h,preserve T h] at e
    simpa only [invol T h] using (preserve T h w (f q)).trans e
  refine ⟨f,invol T h,preserve T h,eq,fun x => ?_⟩
  rw [← eq]
  exact ⟨fwd _ _,fun g => by simpa only [invol T h] using fwd _ _ g⟩

theorem separate (T : Table B) {a x : X} (ac : active B a) (xc : active B x)
    (cut : X → Prop) (keep : ∀ u v, cut u → B u v = true → cut v)
    (inside : cut a) (outside : ¬ cut x) : Gap B a x := by
  obtain ⟨p,i⟩ := ac
  obtain ⟨q,j⟩ := xc
  have u := keep _ _ inside i
  have v : B x p = false := by
    cases k : B x p with
    | false => rfl
    | true => exact (outside (keep p x u ((T.sym p x).trans k))).elim
  have w : B a q = false := by
    cases k : B a q with
    | false => rfl
    | true => exact (outside (keep q x (keep a q inside k) ((T.sym q x).trans j))).elim
  rintro ⟨y,h⟩
  have py : B p y = true := by rw [T.sym,h,i,v]; rfl
  have yq : B y q = true := by rw [h,w,j]; rfl
  exact outside (keep q x (keep y q (keep p y u py) yq) ((T.sym q x).trans j))

/-- Abstract one-step diamond, on isomorphism classes. -/
inductive Done {Y : Type} (R : Y → Y → Prop) : Y → Nat → Prop
 | stop {x} : (∀ y, ¬ R x y) → Done R x 0
 | next {x y n} : R x y → Done R y n → Done R x (n+1)

theorem equalDepth {Y : Type} {R : Y → Y → Prop}
    (diamond : ∀ x y z, R x y → R x z → y = z ∨ ∃ w, R y w ∧ R z w)
    {x : Y} {n : Nat} (h : Done R x n) :
    ∀ m, Done R x m → n = m := by
  have step {u : Y} {k : Nat} (d : Done R u k) :
      ∀ v, R u v → ∃ j, k = j+1 ∧ Done R v j := by
    induction d with
    | stop l => exact fun v g => (l v g).elim
    | @next u v k e d ih =>
      intro z f
      rcases diamond u v z e f with rfl|⟨w,l,r⟩
      · exact ⟨k,rfl,d⟩
      obtain ⟨j,rfl,t⟩ := ih w l
      exact ⟨j+1,rfl,.next r t⟩
  induction h with
  | stop l =>
    intro m d
    cases d with
    | stop => rfl
    | next e _ => exact (l _ e).elim
  | next e _ ih =>
    intro m d
    obtain ⟨j,rfl,t⟩ := step d _ e
    exact congrArg Nat.succ (ih j t)
end Otherness.Recur

namespace Otherness.Recur
open Third Otherness.Mask
def ocean : Option (Nat × J) → Option (Nat × J) → Bool
 | some x, some y => sea x y
 | _, _ => false

theorem infiniteWithZero : Table ocean ∧ closed ocean ∧ ZeroRow ocean ∧ Islands ocean := by
  obtain ⟨t,c,f,g,d⟩ := exampleSea
  have pos (y : Nat × J) : ∃ p, sea y p = true := by
    obtain ⟨i,u⟩ := y
    obtain ⟨v,n⟩ := (by decide +kernel : ∀ u : J, ∃ v : J, u ≠ v) u
    exact ⟨(i,v),by simp [sea,n]⟩
  refine ⟨⟨?_,?_,?_⟩,?_,⟨none,fun _ => rfl⟩,?_⟩
  · intro x y
    cases x <;> cases y <;> first | rfl | exact t.sym _ _
  · intro x
    cases x with
    | none => rfl
    | some x => exact t.diag x
  · intro x y k
    cases x with
    | none =>
      cases y with
      | none => rfl
      | some y =>
        obtain ⟨p,l⟩ := pos y
        exact (Bool.false_ne_true ((k (some p)).trans l)).elim
    | some x =>
      cases y with
      | none =>
        obtain ⟨p,l⟩ := pos x
        exact (Bool.false_ne_true ((k (some p)).symm.trans l)).elim
      | some y => exact congrArg some (t.sep x y fun p => k (some p))
  · intro x y e
    cases x with
    | none => contradiction
    | some x =>
      cases y with
      | none => contradiction
      | some y =>
        obtain ⟨z,h⟩ := c x y e
        refine ⟨some z,fun p => ?_⟩
        cases p with
        | none => rfl
        | some p => exact h p
  refine ⟨fun i u => some (f i u),g,?_⟩
  intro i u x h
  cases x with
  | none => contradiction
  | some x =>
    obtain ⟨v,k⟩ := d i u x h
    exact ⟨v,congrArg some k⟩
end Otherness.Recur
