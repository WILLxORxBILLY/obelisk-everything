import Obelisk.Recovery
namespace Cross
def Rec {X Y Z : Type} (r : X → Y) (t : X → Z) :=
  ∃ d : {y // ∃ x, r x = y} → Z, ∀ x, d ⟨r x,x,rfl⟩ = t x

-- A lab may add a single local comparison from a different instance or skip it.
variable {I K : Type}
abbrev Row (I : Type) := I → Bool
abbrev Batch (I K : Type) := K → Row I
def readout (g : Row I → Row I) (sel : K → I → Option K) (x : Batch I K) : Batch I K :=
  fun k i => match sel k i with
    | none => x k i
    | some l => xor (x k i) (g (x l) i)
def covers (g : Row I → Row I) (x y : Batch I K) :=
  ∀ k i, x k i ≠ y k i → ∃ l, g (x l) i ≠ g (y l) i

theorem exactTest (g : Row I → Row I) :
    (∀ sel : K → I → Option K, Rec (readout g sel) id) ↔
    (∀ x y : Batch I K, covers g x y → x = y) := by
  classical
  constructor
  · intro all x y h
    let sel : K → I → Option K := fun k i =>
      if e : x k i ≠ y k i then some (Classical.choose (h k i e)) else none
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mp (all sel) x y
    funext k i
    by_cases d : x k i ≠ y k i
    · let l := Classical.choose (h k i d)
      have b : g (x l) i ≠ g (y l) i := Classical.choose_spec (h k i d)
      simp only [readout,sel,dite_eq_left d]
      change xor (x k i) (g (x l) i) = xor (y k i) (g (y l) i)
      have lemmaX : ∀ a b c d : Bool, a ≠ b → c ≠ d → xor a c = xor b d := by decide
      exact lemmaX _ _ _ _ d b
    · simpa only [readout,sel,dite_eq_right d] using (Classical.byContradiction d : x k i = y k i)
  · intro all sel
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro x y e
    apply all x y
    intro k i d
    have eq := congrFun (congrFun e k) i
    cases v : sel k i with
    | none => simp [readout,v,d] at eq
    | some l =>
      refine ⟨l,?_⟩
      intro same
      apply d
      simpa [readout,v,same] using eq

-- Four participants. C,D are unchanged. Their comparison chooses the direction.
abbrev V := Bool × Bool × Bool × Bool
def A (x : V) := x.1
def B (x : V) := x.2.1
def C (x : V) := x.2.2.1
def D (x : V) := x.2.2.2
def da (x : V) := xor (C x) (D x) && xor (B x) (D x)
def db (x : V) := (!(xor (C x) (D x))) && xor (A x) (D x)
def pick (s x : V) : V :=
  (xor (A x) (A s && da x),xor (B x) (B s && db x), C x, D x)
theorem allCuts : ∀ s x : V, pick s (pick s x) = x := by
  simp only [Prod.forall]; decide +kernel

def cross (w : V × V) : V × V :=
  ((xor (A w.1) (da w.2), B w.1,C w.1,D w.1),
   (A w.2,xor (B w.2) (db w.1),C w.2,D w.2))
def u : V × V := ((false,false,false,false),(false,false,true,false))
def v : V × V := ((true,false,false,false),(false,true,true,false))

theorem lost : ¬Rec cross id := by
  intro h
  have e : u = v := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h u v rfl
  cases e

theorem lower {Y : Type} (aux : V × V → Y)
    (r : Rec (fun w => (cross w,aux w)) id) : aux u ≠ aux v := by
  intro e
  have q : u = v := (Obelisk.recovery_iff_constant_on_fibres _ _).mp r u v (Prod.ext rfl e)
  cases q

def repair (w : V × V) := xor (A w.1) (D w.1)
def undo (z : V × V) (b : Bool) : V × V :=
  let x : V := (xor b (D z.1),B z.1,C z.1,D z.1)
  (x,(A z.2,xor (B z.2) (db x),C z.2,D z.2))

theorem upper : Rec (fun w => (cross w,repair w)) id := by
  have inv : ∀ w, undo (cross w) (repair w) = w := by
    simp only [Prod.forall]; decide +kernel
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y e
  have r := congrArg (fun z => undo z.1 z.2) e
  exact (inv x).symm.trans (r.trans (inv y))

#print axioms exactTest
#print axioms allCuts
#print axioms lost
#print axioms lower
#print axioms upper
end Cross

namespace Cross
variable {I : Type}
-- Every nonempty group has a member whose comparison needs only the outside.
def peel (g : Row I → Row I) : Prop :=
  ∀ S : I → Prop, (∃ i, S i) →
    ∃ i, S i ∧ ∀ x y : Row I, (∀ j, ¬ S j → x j = y j) → g x i = g y i

theorem sufficient {K : Type} {g : Row I → Row I} (h : peel g) :
    ∀ sel : K → I → Option K, Rec (readout g sel) id := by
  apply (exactTest g).mpr
  intro x y cov
  let S : I → Prop := fun i => ∃ k, x k i ≠ y k i
  funext k i
  apply Classical.byContradiction
  intro ne
  obtain ⟨j,hj,stable⟩ := h S ⟨i,k,ne⟩
  obtain ⟨m,e⟩ := hj
  obtain ⟨l,d⟩ := cov m j e
  exact d (stable _ _ (fun t nt => Classical.byContradiction (fun q => nt ⟨l,q⟩)))

theorem necessary {g : Row I → Row I}
    (h : ∀ sel : I → I → Option I, Rec (readout g sel) id) : peel g := by
  classical
  intro S nonempty
  apply Classical.byContradiction
  intro no
  have choose (i : I) : ∃ p : Row I × Row I,
      (∀ j, ¬ S j → p.1 j = p.2 j) ∧ (S i → g p.1 i ≠ g p.2 i) := by
    by_cases hi : S i
    · apply Classical.byContradiction
      intro bad
      apply no
      refine ⟨i,hi,?_⟩
      intro x y same
      exact Classical.byContradiction (fun d => bad ⟨(x,y),same,fun _ => d⟩)
    · exact ⟨(fun _ => false,fun _ => false),fun _ _ => rfl,fun e => (hi e).elim⟩
  let p := fun i => Classical.choose (choose i)
  have spec (i : I) := Classical.choose_spec (choose i)
  let x := fun i => (p i).1
  let y := fun i => (p i).2
  have cover : covers g x y := by
    intro k i ne
    have hi : S i := Classical.byContradiction (fun t => ne ((spec k).1 i t))
    exact ⟨i,(spec i).2 hi⟩
  have eq := (exactTest g).mp h x y cover
  obtain ⟨i,hi⟩ := nonempty
  have d : g (x i) i ≠ g (y i) i := (spec i).2 hi
  exact d (by rw [eq])

theorem classification (g : Row I → Row I) :
    (∀ sel : I → I → Option I, Rec (readout g sel) id) ↔ peel g :=
  ⟨necessary, sufficient⟩
#print axioms sufficient
#print axioms necessary
#print axioms classification
end Cross
