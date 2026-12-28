import Cross
import Obelisk.Recovery
namespace Repair
open Cross
variable {I K Z : Type}
def withSide (g : Row I → Row I) (h : Row I → Z) (sel : K → I → Option K)
    (x : Batch I K) := (readout g sel x, fun k => h (x k))

def available (h : Row I → Z) (S : I → Prop) (x : Row I) :=
  (h x, fun i : {i // ¬ S i} => x i.val)
def early (g : Row I → Row I) (h : Row I → Z) : Prop :=
  ∀ S : I → Prop, (∃ i, S i) →
    ∃ i, S i ∧ Rec (available h S) (fun x => g x i)

theorem exact (g : Row I → Row I) (h : Row I → Z) :
    (∀ sel : K → I → Option K, Rec (withSide g h sel) id) ↔
    (∀ x y : Batch I K, (∀ k, h (x k) = h (y k)) → covers g x y → x = y) := by
  classical
  constructor
  · intro all x y same e
    let sel : K → I → Option K := fun k i =>
      if d : x k i ≠ y k i then some (Classical.choose (e k i d)) else none
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mp (all sel) x y
    refine Prod.ext ?_ (funext same)
    change readout g sel x = readout g sel y
    funext k i
    by_cases d : x k i ≠ y k i
    · let l := Classical.choose (e k i d)
      have b : g (x l) i ≠ g (y l) i := Classical.choose_spec (e k i d)
      simp only [readout,sel,dite_eq_left d]
      have flip : ∀ a b c f : Bool, a ≠ b → c ≠ f → xor a c = xor b f := by decide
      exact flip _ _ _ _ d b
    · simpa only [readout,sel,dite_eq_right d] using (Classical.byContradiction d : x k i = y k i)
  · intro all sel
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro x y e
    apply all x y (fun k => congrFun (congrArg Prod.snd e) k)
    intro k i ne
    have eq : readout g sel x k i = readout g sel y k i :=
      congrFun (congrFun (congrArg Prod.fst e) k) i
    cases v : sel k i with
    | none => simp [readout,v,ne] at eq
    | some l =>
      refine ⟨l,?_⟩
      intro same
      apply ne
      simpa [readout,v,same] using eq

theorem enough {g : Row I → Row I} {h : Row I → Z} (a : early g h) :
    ∀ sel : K → I → Option K, Rec (withSide g h sel) id := by
  apply (exact g h).mpr
  intro x y same cov
  let S : I → Prop := fun i => ∃ k, x k i ≠ y k i
  funext k i
  apply Classical.byContradiction
  intro ne
  obtain ⟨j,hj,stable⟩ := a S ⟨i,k,ne⟩
  obtain ⟨m,d⟩ := hj
  obtain ⟨l,q⟩ := cov m j d
  apply q
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mp stable
  exact Prod.ext (same l) (funext fun t =>
    Classical.byContradiction (fun p => t.property ⟨l,p⟩))

theorem needed {g : Row I → Row I} {h : Row I → Z}
    (a : ∀ sel : I → I → Option I, Rec (withSide g h sel) id) : early g h := by
  classical
  intro S nonempty
  apply Classical.byContradiction
  intro no
  have choose (i : I) : ∃ p : Row I × Row I,
      available h S p.1 = available h S p.2 ∧ (S i → g p.1 i ≠ g p.2 i) := by
    by_cases hi : S i
    · apply Classical.byContradiction
      intro bad
      apply no
      refine ⟨i,hi,?_⟩
      apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
      intro x y same
      exact Classical.byContradiction (fun d => bad ⟨(x,y),same,fun _ => d⟩)
    · exact ⟨(fun _ => false,fun _ => false),rfl,fun e => (hi e).elim⟩
  let p := fun i => Classical.choose (choose i)
  have spec (i : I) := Classical.choose_spec (choose i)
  let x := fun i => (p i).1
  let y := fun i => (p i).2
  have cover : covers g x y := by
    intro k i ne
    have hi : S i := Classical.byContradiction
      (fun t => ne (congrFun (congrArg Prod.snd (spec k).1) ⟨i,t⟩))
    exact ⟨i,(spec i).2 hi⟩
  have eq := (exact g h).mp a x y (fun k => congrArg Prod.fst (spec k).1) cover
  obtain ⟨i,hi⟩ := nonempty
  have d : g (x i) i ≠ g (y i) i := (spec i).2 hi
  exact d (by rw [eq])

theorem classification (g : Row I → Row I) (h : Row I → Z) :
    (∀ sel : I → I → Option I, Rec (withSide g h sel) id) ↔ early g h :=
  ⟨needed,enough⟩
#print axioms exact
#print axioms enough
#print axioms needed
#print axioms classification
end Repair

namespace ExampleRepair
open Cross
abbrev W := V × Bool
def h (x : V) := xor (A x) (D x)
def alt (x : V) := xor (B x) (D x)
def passive (s : W) (z : W) : W :=
  (pick s.1 z.1,xor z.2 (s.2 && h z.1))
def undoPassive (s : W) (z : W) : W :=
  let x := pick s.1 z.1
  (x, xor z.2 (s.2 && h x))

theorem passiveAll : ∀ s z : W, undoPassive s (passive s z) = z ∧
    passive s (undoPassive s z) = z := by
  simp only [Prod.forall]; decide +kernel

def backup (w : (V × V) × Bool) := (cross w.1, w.2, xor w.2 (h w.1.1))
theorem backupWorks : Rec backup id := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y e
  have t : x.2 = y.2 := congrArg (fun p => p.2.1) e
  have a : xor x.2 (h x.1.1) = xor y.2 (h y.1.1) := congrArg (fun p => p.2.2) e
  have b : h x.1.1 = h y.1.1 := by simpa [t] using a
  have eq : cross x.1 = cross y.1 := congrArg Prod.fst e
  exact Prod.ext ((Obelisk.recovery_iff_constant_on_fibres _ _).mp upper x.1 y.1
    (Prod.ext eq b)) t

theorem backupNecessary {Z : Type} (extra : (V × V) × Bool → Z)
    (ok : Rec (fun w => (cross w.1,w.2,extra w)) id) :
    extra (u,false) ≠ extra (v,false) := by
  intro e
  have he : (u,false) = (v,false) :=
    (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok (u,false) (v,false)
      (Prod.ext rfl (Prod.ext rfl e))
  cases he

-- The dependence on A and B persists at every fixed auxiliary value.
def edgeBA (f : W → W) := ∀ z : Bool,
  A (f ((false,false,true,false),z)).1 ≠ A (f ((false,true,true,false),z)).1
def edgeAB (f : W → W) := ∀ z : Bool,
  B (f ((false,false,false,false),z)).1 ≠ B (f ((true,false,false,false),z)).1

theorem remains : edgeBA (passive ((true,true,true,true),true)) ∧
    edgeAB (passive ((true,true,true,true),true)) := by
  unfold edgeBA edgeAB
  decide +kernel

-- A fixed auxiliary slice preserving all old ends retains both dependencies.
theorem fixedSlice {Z : Type} (z : Z) (F : V → Z → V)
    (agree : ∀ x, F x z = pick (true,true,true,true) x) :
    A (F (false,false,true,false) z) ≠ A (F (false,true,true,false) z) ∧
    B (F (false,false,false,false) z) ≠ B (F (true,false,false,false) z) := by
  simp only [agree]
  decide +kernel

-- Prepared extensions. Five raw marks, z is an independent mark when off the slice.
def useA (x : V) (z : Bool) : V :=
  (xor (A x) (da x),xor (B x) ((!(xor (C x) (D x))) && xor z (D x)), C x,D x)
def useB (x : V) (z : Bool) : V :=
  (xor (A x) ((xor (C x) (D x)) && xor z (D x)),xor (B x) (db x), C x,D x)
theorem oppositeOrders : ∀ x : V,
    useA x (A x) = pick (true,true,true,true) x ∧
    useB x (B x) = pick (true,true,true,true) x := by
  intro x
  exact ⟨rfl,rfl⟩

theorem oppositeEdges : (∀ x : V, ∀ z a : Bool,
    B (useA (a,B x,C x,D x) z) = B (useA x z)) ∧
    (∀ x : V, ∀ z b : Bool, A (useB (A x,b,C x,D x) z) = A (useB x z)) ∧
    edgeBA (fun w => (useA w.1 w.2,w.2)) ∧ edgeAB (fun w => (useB w.1 w.2,w.2)) := by
  unfold edgeBA edgeAB
  simp only [Prod.forall]
  decide +kernel

-- Exchanging A,B and C <- C XOR 1 conjugates the two repairs.
def mirror (x : V) : V := (B x,A x,!C x,D x)
theorem symmetry : ∀ x : V, ∀ z : Bool,
    mirror (useA x z) = useB (mirror x) z ∧ mirror (mirror x) = x := by
  simp only [Prod.forall]; decide +kernel

#print axioms passiveAll
#print axioms backupWorks
#print axioms backupNecessary
#print axioms remains
#print axioms fixedSlice
#print axioms oppositeOrders
#print axioms oppositeEdges
#print axioms symmetry
end ExampleRepair

namespace ExampleRepair
open Cross
def chosen (x : V) := if xor (C x) (D x) then B x else A x
def balanced (x : V) (z : Bool) : V :=
  (xor (A x) (xor (C x) (D x) && xor z (D x)),
   xor (B x) ((!(xor (C x) (D x))) && xor z (D x)), C x,D x)

theorem symmetricRepair : ∀ x : V, ∀ z : Bool,
    chosen (mirror x) = chosen x ∧
    mirror (balanced x z) = balanced (mirror x) z ∧
    balanced x (chosen x) = pick (true,true,true,true) x ∧
    balanced (balanced x z) z = x := by
  simp only [Prod.forall]; decide +kernel

def oneEnd (s : Bool) (w : (V × V) × Bool) :=
  (cross w.1, xor w.2 (s && h w.1.1))
theorem stillLost (s : Bool) : ¬ Rec (oneEnd s) id := by
  intro r
  have e : (u,false) = (v,s) :=
    (Obelisk.recovery_iff_constant_on_fibres _ _).mp r (u,false) (v,s) (by cases s <;> rfl)
  cases e

-- A repair for any one simultaneous batch, with its two types interchanged
-- by the selectors. Saving the smaller family costs min(number of each type).
def sense (x : V) := xor (C x) (D x)
variable {K : Type}
def get (b : K → Bool) (t : Option K) : Bool := match t with
  | none => false
  | some j => b j
def mixed (l r : K → Option K) (x : K → V) (i : K) : V :=
  (xor (A (x i)) (get (fun j => da (x j)) (l i)),
   xor (B (x i)) (get (fun j => db (x j)) (r i)),C (x i),D (x i))

theorem smallerSide (l r : K → Option K) (side : Bool) :
    Rec (fun x : K → V => (mixed l r x, fun i =>
      if side then da (x i) else db (x i))) id := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y e
  have outputs : mixed l r x = mixed l r y := congrArg Prod.fst e
  have read (i : K) := congrFun outputs i
  have c (i : K) : C (x i) = C (y i) := by exact (congrArg C (read i) : C (mixed l r x i) = C (mixed l r y i))
  have d (i : K) : D (x i) = D (y i) := by exact (congrArg D (read i) : D (mixed l r x i) = D (mixed l r y i))
  have ra (g : (fun j => da (x j)) = (fun j => da (y j))) (i : K) :
      A (x i) = A (y i) := by
    have t : xor (A (x i)) (get (fun j => da (x j)) (l i)) =
        xor (A (y i)) (get (fun j => da (y j)) (l i)) := congrArg A (read i)
    rw [g] at t
    simpa using t
  have rb (g : (fun j => db (x j)) = (fun j => db (y j))) (i : K) :
      B (x i) = B (y i) := by
    have t : xor (B (x i)) (get (fun j => db (x j)) (r i)) =
        xor (B (y i)) (get (fun j => db (y j)) (r i)) := congrArg B (read i)
    rw [g] at t
    simpa using t
  have finish (a : ∀ i, A (x i) = A (y i)) (b : ∀ i, B (x i) = B (y i)) :
      x = y := by
    funext i
    exact Prod.ext (a i) (Prod.ext (b i) (Prod.ext (c i) (d i)))
  cases side
  · have g : (fun j => db (x j)) = (fun j => db (y j)) := congrArg Prod.snd e
    apply finish _ (rb g)
    apply ra
    funext j
    simp only [da,c,d,rb g]
  · have g : (fun j => da (x j)) = (fun j => da (y j)) := congrArg Prod.snd e
    apply finish (ra g)
    apply rb
    funext j
    simp only [db,c,d,ra g]

variable {J : Type}
def duplicate (b : J → Bool) (i : J) := if b i then v else u
theorem batchLower {Z : Type} (aux : (J → V × V) → Z)
    (ok : Rec (fun w : J → V × V => (fun i => cross (w i), aux w)) id) :
    Function.Injective (fun b : J → Bool => aux (duplicate b)) := by
  intro a b eq
  have e : duplicate a = duplicate b := by
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok
    apply Prod.ext _ eq
    funext i
    change cross (duplicate a i) = cross (duplicate b i)
    unfold duplicate
    cases a i <;> cases b i <;> rfl
  funext i
  have f := congrArg (fun w => A w.1) (congrFun e i)
  unfold duplicate at f
  cases ea : a i <;> cases eb : b i <;> simp [ea,eb,u,v,A] at f <;> rfl
#print axioms symmetricRepair
#print axioms stillLost
#print axioms smallerSide
#print axioms batchLower
end ExampleRepair
