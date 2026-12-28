import Signed

/-! Two independent extensions of the previous coefficient language.
C allows contraction followed by reinsertion. X allows interchanging
the two tensor positions. Neither is the four-write register word. -/
namespace Duality
open Halfway
open Junction (Arrow Obj halfTurn)
inductive Can (p : Arrow) (C X : Prop) : Map2 → Prop
| old {f} : Build p f → Can p C X f
| bend : C → Can p C X contract
| cross : X → Can p C X swap
| add {f g} : Can p C X f → Can p C X g → Can p C X (fun v x y => f v x y + g v x y)
| scale (r : Rat) {f} : Can p C X f → Can p C X (fun v x y => r * f v x y)
| chain {f g} : Can p C X f → Can p C X g → Can p C X (fun v => g (f v))

def Full (p : Arrow) (C X : Prop) := ∀ i j, Can p C X (rel i j)
variable {p : Arrow} {C X : Prop} {F : Obj}

theorem imitation (h : C) : Can p C X shadow := by
  have e : shadow = (fun v x y =>
      contract v x y + (-1) * coincide (shift 2 2 v) x y) := by
    funext v x y
    simp only [shadow,central]
    grind
  rw [e]
  exact .add (.bend h) (.scale _ (.old (.chain (.move _ _) (coVisible _))))

theorem synthetic (h : C) (k : X) : Can p C X signed := by
  have e : signed = (fun v => shadow (swap v)) := by
    funext v
    rw [crossed]
    rfl
  rw [e]
  exact .chain (.cross k) (imitation h)

theorem fullOfSign (h : Can p C X signed) : Full p C X := by
  have eq : diag = (fun v x y => (1/2 : Rat) * (coincide v x y + signed v x y)) := by
    funext v x y
    by_cases e : y = x
    · subst y; simp [diag,signed,coincide] <;> grind
    · simp only [diag,signed,coincide,e,ite_false]; split <;> grind
  have d : Can p C X diag := by rw [eq]; exact .scale _ (.add (.old (coVisible _)) h)
  intro i j
  have q : (fun v => shift 0 (0-i) (diag (shift 0 j v))) = rel i j := by
    funext v x y
    have w : ∀ x y i : I, y+(0-i)=x ↔ y=x+i := by decide
    simp only [shift,diag,rel,Fin.add_zero,w]
    by_cases b : y = x+i
    · rw [(w x y i).mpr b]
    · simp [b]
  rw [← q]
  exact .chain (.chain (.old (.move _ _)) d) (.old (.move _ _))

theorem interchange (h : Full p C X) : Can p C X swap := by
  have eq := funext fun v => funext fun x => funext (exchangeFormula v x)
  rw [eq]
  exact .add (.add (.add (h 0 0) (.chain (.old (.move 1 1)) (h 1 3)))
    (.chain (.old (.move 2 2)) (h 2 2))) (.chain (.old (.move 3 3)) (h 3 1))

def weights (l r : Rat) (v : PairVec) :=
  (∀ x y, v (halfTurn x) y = l * v x y) ∧
  (∀ x y, v x (halfTurn y) = r * v x y)

theorem prior {l r : Rat} {v : PairVec} (a : weights l r v)
    {g} (m : Build p g) (e : Cross.Hom F F p) (n : ¬ odd p) : weights l r (g v) := by
  induction m generalizing v with
  | move d f =>
    have h : ∀ x u : I, halfTurn x + u = halfTurn (x+u) := by decide
    constructor <;> intro x y <;> simp only [shift,h,a.1,a.2]
  | mask f =>
    constructor <;> intro x y <;> simp only [screen,duplicate,a.1,a.2] <;> grind
  | compare =>
    rw [Halfway.null e n]
    constructor <;> intro x y <;> simp only [coincide,duplicate,a.1,a.2] <;> split <;> grind
  | add _ _ ih jh =>
    constructor <;> intro x y <;>
      simp only [(ih a).1,(ih a).2,(jh a).1,(jh a).2] <;> grind
  | scale _ _ ih =>
    constructor <;> intro x y <;> simp only [(ih a).1,(ih a).2] <;> grind
  | chain _ _ ih jh => exact jh (ih a)

theorem keeps {l r : Rat} {v : PairVec} (a : weights l r v)
    {g} (m : Can p C X g) (e : Cross.Hom F F p) (n : ¬ odd p)
    (c : C → l*r = -1) (d : X → l = r) : weights l r (g v) := by
  induction m generalizing v with
  | old b => exact prior a b e n
  | bend u =>
    have z : ∀ x, v x x + v (halfTurn x) (halfTurn x) = 0 := by
      intro x
      rw [a.1,a.2,← Rat.mul_assoc,c u]
      grind
    constructor <;> intro x y <;> simp [contract,z] <;> grind
  | cross u =>
    have b := d u
    constructor <;> intro x y <;> simp only [swap,a.1,a.2,b]
  | add _ _ ih jh =>
    constructor <;> intro x y <;>
      simp only [(ih a).1,(ih a).2,(jh a).1,(jh a).2] <;> grind
  | scale _ _ ih =>
    constructor <;> intro x y <;> simp only [(ih a).1,(ih a).2] <;> grind
  | chain _ _ ih jh => exact jh (ih a)

def mixed : PairVec := fun _ y => if y.val < 2 then 1 else -1

theorem mixedLaw : weights 1 (-1) mixed := by
  constructor
  · intro x y; unfold mixed; grind
  · intro x y
    have w : ∀ i : I, (halfTurn i).val < 2 ↔ ¬ i.val < 2 := by decide
    simp only [mixed,w]
    split <;> grind

theorem exactClosure (e : Cross.Hom F F p) :
    Full p C X ↔ odd p ∨ (C ∧ X) := by
  constructor
  · intro h
    by_cases o : odd p
    · exact .inl o
    right
    constructor
    · apply Classical.byContradiction
      intro k
      have a : weights 1 1 (fun _ _ => 1) := by constructor <;> intros <;> grind
      have t := (keeps a (h 0 0) e o (fun u => (k u).elim) (fun _ => rfl)).1 0 0
      simp [rel,halfTurn] at t <;> grind
    · apply Classical.byContradiction
      intro k
      have t := (keeps mixedLaw (h 0 0) e o (by intros; grind) (fun u => (k u).elim)).1 0 0
      simp [rel,halfTurn,mixed] at t <;> grind
  · rintro (o|⟨h,k⟩)
    · exact fun i j => .old (construct e o i j)
    · exact fullOfSign (synthetic h k)
end Duality
#print axioms Duality.imitation
#print axioms Duality.synthetic
#print axioms Duality.fullOfSign
#print axioms Duality.interchange
#print axioms Duality.prior
#print axioms Duality.keeps
#print axioms Duality.mixedLaw
#print axioms Duality.exactClosure
