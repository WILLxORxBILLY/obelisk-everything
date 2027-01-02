import Closure
open Return Closure
namespace Collective
variable {I : Type} (B : I → I → Bool)
def above (x y z : I) := ∀ t, B x t = false → B y t = true → B z t = true
def agrees (x y : I) (S : I → Prop) :=
  (∀ a, S a → B a ≠ B y) ∧
  ∀ t, B x t = false → (common (edge B) S t ↔ B y t = true)
def Test := ∀ x y, B x y = true →
  (∃ S, agrees B x y S ∧ ∃ z, S z) ∧
  ∀ S, agrees B x y S → (∃ a, S a) → ∀ t, B x t = true →
    ¬ (common (edge B) S t ↔ B y t = true)

variable {x y z : I}
theorem addMember {S : I → Prop} (m : agrees B x y S)
    (k : above B x y z) (n : B z ≠ B y) :
    agrees B x y (fun a => S a ∨ a = z) := by
  constructor
  · rintro a (g|rfl)
    · exact m.1 a g
    · exact n
  intro t f
  constructor
  · exact fun h => (m.2 t f).mp (fun a p => h a (.inl p))
  · rintro e a (p|rfl)
    · exact (m.2 t f).mpr e a p
    · exact k t f e

theorem sees (d : ∀ t, B t t = false) (h : Test B)
    (p : B x y = true) (k : above B x y z) (n : B z ≠ B y) : B z y = true := by
  obtain ⟨S,m,_⟩ := (h x y p).1
  have v := (h x y p).2 _ (addMember B m k n) ⟨z,.inr rfl⟩ y p
  have g : common (edge B) (fun a => S a ∨ a = z) y := by
    apply Classical.byContradiction
    intro u
    exact v ⟨fun a => (u a).elim,fun e => (Bool.false_ne_true ((d y).symm.trans e)).elim⟩
  exact g _ (.inr rfl)

theorem reverse (s : ∀ a b, B a b = B b a) (d : ∀ t, B t t = false) (h : Test B)
    (p : B x y = true) (k : above B x y z) : above B x z y := by
  by_cases e : B z = B y
  · intro t _ g; rwa [← e]
  have q : B x z = true := (s x z).trans (k x (d x) ((s y x).trans p))
  obtain ⟨S,m,nonempty⟩ := (h x z q).1
  have r : B z y = true := sees B d h p k e
  have a : ∃ w, S w ∧ B w y ≠ true := by
    apply Classical.byContradiction
    intro no
    apply (h x z q).2 S m nonempty y p
    exact ⟨fun _ => r,fun _ w u => Classical.byContradiction fun n => no ⟨w,u,n⟩⟩
  obtain ⟨w,u,n⟩ := a
  have l : above B x z w := fun t f g => (m.2 t f).mpr g w u
  have eq : B w = B y := by
    apply Classical.byContradiction
    intro ne
    exact n (sees B d h p (fun t f g => l t f (k t f g)) ne)
  intro t f g
  rw [← eq]
  exact l t f g

theorem forced (s : ∀ a b, B a b = B b a) (d : ∀ t, B t t = false) (h : Test B) :
    Outside.Closed B := by
  intro x y p
  obtain ⟨S,m,a⟩ := (h x y p).1
  obtain ⟨z,u⟩ := a
  have k : above B x y z := fun t f g => (m.2 t f).mpr g z u
  have l := reverse B s d h p k
  have single : agrees B x y (fun a => a = z) := by
    refine ⟨fun a e => e.symm ▸ m.1 z u,?_⟩
    exact fun t f => ⟨fun g => l t f (g z rfl),fun g a e => e.symm ▸ k t f g⟩
  refine ⟨z,?_⟩
  intro t
  cases f : B x t with
  | false =>
    have g := k t f
    have j := l t f
    revert g j
    cases B z t <;> cases B y t <;> decide
  | true =>
    have n : B z t ≠ B y t := by
      intro e
      apply (h x y p).2 _ single ⟨z,rfl⟩ t f
      exact ⟨fun g => e ▸ (show B z t = true from g z rfl),
        fun g a v => v.symm ▸ e.trans g⟩
    revert n
    cases B z t <;> cases B y t <;> decide

theorem equalSilent (s : ∀ a b, B a b = B b a) (d : ∀ t, B t t = false)
    (c : Outside.Closed B) (p : B x y = true) (q : B x z = true)
    (k : above B x y z) (t : I) (f : B x t = false) : B y t = B z t := by
  cases a : B y t with
  | true => exact (k t f a).symm
  | false =>
    cases b : B z t with
    | false => rfl
    | true =>
      -- A joint probe can be chosen as y+z or x+y+z.
      have ex : ∃ w, B x w = false ∧ B y w = true ∧ B z w = true ∧ B w t = true := by
        cases r : B y z with
        | true =>
          obtain ⟨w,g⟩ := c y z r
          refine ⟨w,?_,?_,?_,?_⟩
          · rw [s,g,s y x,s z x,p,q]; rfl
          · rw [s,g,d,s z y,r]; rfl
          · rw [s,g,d,r]; rfl
          · rw [g,a,b]; rfl
        | false =>
          obtain ⟨v,h⟩ := c x y p
          have m : B v z = true := by rw [h,q,r]; rfl
          obtain ⟨w,g⟩ := c v z m
          refine ⟨w,?_,?_,?_,?_⟩
          · rw [s,g,h,d,s y x,s z x,p,q]; rfl
          · rw [s,g,h,d,p,s z y,r]; rfl
          · rw [s,g,m,d]; rfl
          · rw [g,h,f,a,b]; rfl
      obtain ⟨w,i',j',l',r⟩ := ex
      obtain ⟨v,g⟩ := c w t r
      have e : B x v = false := by rw [s,g,s w x,s t x,i',f]; rfl
      have m : B y v = true := by rw [s,g,s w y,s t y,j',a]; rfl
      have n := k v e m
      rw [s,g,s w z,s t z,l',b] at n
      contradiction

theorem opposite (s : ∀ a b, B a b = B b a) (d : ∀ t, B t t = false)
    (c : Outside.Closed B) (p : B x y = true)
    (k : above B x y z) (n : B z ≠ B y) (t : I) (f : B x t = true) :
    B z t ≠ B y t := by
  have q : B x z = true := (s x z).trans (k x (d x) ((s y x).trans p))
  have e := equalSilent B s d c p q k
  have rule (u : I) (a : B x u = true) (b : B y u = true) :
      B z u = !(B z y) := by
    obtain ⟨w,g⟩ := c y u b
    have l : B x w = false := by rw [s,g,s y x,s u x,p,a]; rfl
    have v := e w l
    rw [s y w,s z w,g,g,d,s u y,s y z,s u z,b] at v
    revert v
    cases B z y <;> cases B z u <;> decide
  have eq (u : I) (a : B x u = true) : B z u = (B y u ^^ B z y) := by
    cases b : B y u with
    | true => rw [rule u a b]; cases B z y <;> rfl
    | false =>
      obtain ⟨w,g⟩ := c x u a
      have i : B x w = true := by rw [s,g,d,s u x,a]; rfl
      have j : B y w = true := by rw [s,g,p,s u y,b]; rfl
      have r := rule w i j
      rw [s z w,g,q,s u z] at r
      revert r
      cases B z y <;> cases B z u <;> decide
  intro same
  have g := eq t f
  rw [same] at g
  have no : B z y = false := by
    revert g
    cases B z y <;> cases B y t <;> decide
  apply n
  funext u
  cases a : B x u with
  | false => exact (e u a).symm
  | true => rw [eq u a,no,Bool.xor_false]

theorem iffTest (s : ∀ a b, B a b = B b a) (d : ∀ t, B t t = false) :
    Outside.Closed B ↔ Test B := by
  refine ⟨?_,forced B s d⟩
  intro c x y p
  obtain ⟨w,g⟩ := c x y p
  have n : B w ≠ B y := by
    intro e
    have h := g y
    rw [e,d,p] at h
    contradiction
  have r (t : I) (f : B x t = false) : B w t = B y t := by
    rw [g,f]; cases B y t <;> rfl
  constructor
  · refine ⟨fun a => a = w,⟨fun a e => e.symm ▸ n,?_⟩,w,rfl⟩
    intro t f
    rw [← r t f]
    exact ⟨fun a => a w rfl,fun a i e => e.symm ▸ a⟩
  · intro S m a t f same
    obtain ⟨z,u⟩ := a
    have flip (i : I) (v : S i) :=
      opposite B s d c p (z := i) (fun t e h => (m.2 t e).mpr h i v) (m.1 i v) t f
    cases b : B y t with
    | true => exact flip z u (((same.mpr b) z u : B z t = true).trans b.symm)
    | false =>
      have l : common (edge B) S t := by
        intro i v
        have h := flip i v
        rw [b] at h
        exact (show B i t = true from by cases j : B i t with | true => rfl | false => exact (h j).elim)
      exact Bool.false_ne_true (b.symm.trans (same.mp l))

theorem forward (s : ∀ a b, B a b = B b a) (d : ∀ t, B t t = false)
    (c : Outside.Closed B) (p : B x y = true) : CoreRows.needed (edge B) x := by
  intro S h
  obtain ⟨⟨z,u⟩,e⟩ := everyMember B s d c p h
  have g := e z u
  refine ⟨z,u,fun t k => ?_,fun t k => ?_⟩
  · unfold edge at *
    rwa [← g]
  · unfold edge at *
    rwa [g]
end Collective
#print axioms Collective.iffTest
#print axioms Collective.forward
