import Kraus

/-! Compare three demands on the SAME input language. Testing pure
states, passing a single spectator check, and full Kraus extension. -/
namespace Duality
open Halfway
open Junction (Arrow Obj halfTurn)
variable {F : Obj} {p : Arrow} {C X : Prop} {g : Map2}
def Pure (p : Arrow) (C X : Prop) := ∃ g, Can p C X g ∧ agrees g
def Checked (p : Arrow) (C X : Prop) := ∃ g, Can p C X g ∧ agrees g ∧ 0 ≤ witness g
def Complete (p : Arrow) (C X : Prop) := ∃ g, Can p C X g ∧ five g ∧ Kraus g

theorem tests (a : agrees g) : five g := by
  have u : uniform = outer (fun _ => 1) := by funext i j; simp [uniform,outer] <;> grind
  exact ⟨fixedBox a,by rw [u,a]⟩

theorem signTests : agrees signed := fun _ => rfl

theorem noBend (m : Can p C X g) (e : Cross.Hom F F p) (n : ¬ odd p)
    (a : agrees g) : C := by
  apply Classical.byContradiction
  intro d
  have q : weights 1 1 uniform := by constructor <;> intros <;> unfold uniform <;> grind
  have h := (keeps q m e n (fun u => (d u).elim) (fun _ => rfl)).1 0 0
  rw [(tests a).2] at h
  simp [signed,uniform,halfTurn,parity,Fin.ofNat] at h <;> grind

theorem pureLaw (e : Cross.Hom F F p) : Pure p C X ↔ odd p ∨ C := by
  constructor
  · rintro ⟨g,m,a⟩
    by_cases n : odd p
    · exact .inl n
    exact .inr (noBend m e n a)
  · rintro (o|d)
    · exact ⟨signed,by rw [← bridge e o]; exact .old .compare,signTests⟩
    · exact ⟨shadow,imitation d,realStates⟩

theorem uniqueExtension (m : Can p C X g) (a : five g) (b : Kraus g) :
    g = signed ∧ Full p C X := by
  have h := rigidity b a
  exact ⟨h,fullOfSign (h ▸ m)⟩

theorem fullGives (e : Cross.Hom F F p) (q : Full p C X) : Can p C X signed := by
  rcases (exactClosure e).mp q with o|⟨d,v⟩
  · rw [← bridge e o]
    exact .old .compare
  · exact synthetic d v

theorem oneWitness (e : Cross.Hom F F p) : Checked p C X ↔ Full p C X := by
  constructor
  · rintro ⟨g,m,a,u⟩
    apply (exactClosure e).mpr
    by_cases o : odd p
    · exact .inl o
    refine .inr ⟨noBend m e o a,?_⟩
    apply Classical.byContradiction
    intro z
    rw [fails a (adds m) (planar m e o z)] at u
    grind
  · intro h
    refine ⟨signed,fullGives e h,signTests,?_⟩
    obtain ⟨l,d⟩ := realizes
    rw [d]
    exact squareTest l

theorem sufficient (e : Cross.Hom F F p) : Complete p C X ↔ Full p C X := by
  constructor
  · rintro ⟨_,m,a,b⟩
    exact (uniqueExtension m a b).2
  · exact fun h => ⟨signed,fullGives e h,tests signTests,realizes⟩

theorem negative (e : Cross.Hom F F p) (o : ¬ odd p) (m : Can p C False g)
    (a : agrees g) : witness g = -2 ∧ ¬ Kraus g := by
  have b := fails a (adds m) (planar m e o id)
  refine ⟨b,?_⟩
  rintro ⟨l,rfl⟩
  have u := squareTest l
  rw [b] at u
  grind

theorem invariant (e : Cross.Hom F F p) (m : Can p C X g) (v : PairVec) :
    g (central v) = central (g v) := by
  induction m generalizing v with
  | old u => exact passes p e 2 2 (.inr ⟨rfl,rfl⟩) u v
  | cross _ => rfl
  | bend _ =>
    funext x y
    have d : ∀ i j : I, i+2=j+2 ↔ i=j := by decide
    simp only [contract,central,shift,halfTurn,d]
  | add _ _ ih jh => funext x y; simp only [ih,jh]; rfl
  | scale _ _ ih => funext x y; simp only [ih]; rfl
  | chain _ _ ih jh => simp only [ih,jh]

theorem noReference (e : Cross.Hom F F p) :
    ¬ Can p C X (fun v x y => if y = 0 then v x y else 0) := by
  intro m
  have h := invariant e m uniform
  exact (by decide : (1 : Rat) ≠ 0) (congrFun (congrFun h 0) 0)
end Duality
#print axioms Duality.tests
#print axioms Duality.signTests
#print axioms Duality.noBend
#print axioms Duality.pureLaw
#print axioms Duality.uniqueExtension
#print axioms Duality.fullGives
#print axioms Duality.oneWitness
#print axioms Duality.sufficient
#print axioms Duality.negative
#print axioms Duality.invariant
#print axioms Duality.noReference
