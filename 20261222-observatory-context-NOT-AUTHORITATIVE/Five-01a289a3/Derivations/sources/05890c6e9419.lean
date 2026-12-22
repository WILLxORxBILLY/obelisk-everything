import OrbitTransport

/-! Construct a one-site face using only the two-site face and its own
exchange line. No primitive of a direct overlap is used. -/
namespace Resolve
open Cross Junction Med
set_option maxHeartbeats 1500000
variable {R : Obj} {p : Arrow}

def Strict (p : Arrow) := ∀ a b, (p a b + p (turn a) (turn b)) % 16 = 0

theorem strict_iff (z : invariant R halfTurn) (e : Exchanges R p) :
    Strict p ↔ lag p = 0 := by
  constructor
  · intro h
    exact h 0 1
  · intro h
    have n := (slide_iff z e 1).mpr (by rw [h]; decide)
    obtain ⟨v,a,b⟩ := n
    have w (i : K4) : (v i - v 0)%16=0 := by
      have i0 := a 0
      have i1 := a 1
      have i2 := a 2
      change (v 1-v 0)%16=0 at i0
      change (v 2-v 1)%16=0 at i1
      change (v 3-v 2)%16=0 at i2
      have k : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 :=
        (by decide : ∀ i : K4, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3) i
      rcases k with g|g|g|g <;> subst i <;> omega
    intro i j
    have m := b i j
    change (v j-v i+(p i j+(p (turn i) (turn j)+0)))%16=0 at m
    have u := w i
    have l := w j
    omega

def coin (p : Arrow) (a : K4) : Int := p 0 a % 2
def clean (p : Arrow) : Arrow := fun i j => p i j + coin p i - coin p j

theorem cleanLine (e : Exchanges R p) (l : lag p = 0) :
    Exchanges R (clean p) ∧ lag (clean p) = 0 ∧ Same p (clean p) ∧
    ∀ i j, clean p i j % 2 = 0 := by
  have k : (p 0 1+p 1 2)%16=0 := l
  have m := e.1 0 1 2
  have iv (x) : coin p (halfTurn x) = coin p x := by
    have a := e.1 0 2 (halfTurn x)
    have b : (p 2 (halfTurn x) - p 0 x)%16=0 := e.2 0 x
    unfold coin
    omega
  refine ⟨⟨?_,?_⟩,?_,⟨fun x => -coin p x,?_,?_⟩,?_⟩
  · intro i j u
    have d := e.1 i j u
    unfold clean
    omega
  · intro i j
    simp only [clean,iv]
    have d := e.2 i j
    omega
  · change ((p 0 1+coin p 0-coin p 1)+(p 1 2+coin p 1-coin p 2))%16=0
    have d : coin p 2 = coin p 0 := iv 0
    omega
  · intro x
    simp only [Cross.Zero,iv]
    omega
  · intro i j
    simp only [Cross.Zero,clean]
    omega
  · intro i j
    have a := e.1 0 i j
    unfold clean coin
    omega

def baseChange (p : Arrow) : Arrow := fun i j => if bit i then 0 else p i j

theorem primitive (e : Exchanges R p) (v : Strict p) :
    Stable (baseChange p) ∧
    ∀ i j, (baseChange p i j - baseChange p (turn i) (turn j) - p i j)%16=0 := by
  have h : ∀ i, bit (halfTurn i) = bit i := by decide
  constructor
  · intro i j
    simp only [baseChange,h]
    have q := e.2 i j
    split <;> omega
  · intro i j
    have q := v i j
    simp only [baseChange,bitNext]
    cases bit i <;> simp <;> omega

def folded (R : Obj) (p : Arrow) : Obj := fun i j k =>
  let q := baseChange (clean p)
  (R i j k + (q j k - q i k + q i j)/2)%8

theorem lower (z : invariant R halfTurn) (e : Exchanges R p) (l : lag p = 0) :
    Hom R (folded R p) (baseChange (clean p)) ∧ rotF (folded R p) = folded R p := by
  obtain ⟨d,g,_,u⟩ := cleanLine e l
  have v := primitive d ((strict_iff z d).mpr g)
  let q := baseChange (clean p)
  have evenQ (i j) : q i j % 2 = 0 := by
    unfold q baseChange
    split
    · rfl
    · exact u i j
  have a : ArrowLaw R (folded R p) q := by
    intro i j k
    have b := evenQ i j
    have c := evenQ j k
    have f := evenQ i k
    change (q j k - q i k + q i j - 2 * ((R i j k +
      (q j k - q i k + q i j)/2)%8 - R i j k))%16=0
    omega
  refine ⟨⟨a,v.1⟩,?_⟩
  funext i j k
  have m := a i j k
  have n := a (turn i) (turn j) (turn k)
  have x := v.2 i j
  have y := v.2 j k
  have w := v.2 i k
  have h := d.1 i j k
  have bound (i j k) : 0 ≤ folded R p i j k ∧ folded R p i j k < 8 := by
    unfold folded
    dsimp only
    omega
  have b := bound i j k
  have c := bound (turn i) (turn j) (turn k)
  change folded R p (turn i) (turn j) (turn k) = folded R p i j k
  unfold q at m n
  omega

variable {t : Fin 2} (B : Box t) (s r : Bool)
theorem retype {F H : Obj} {u : Arrow} (a : valid B s F) (b : ArrowLaw F H u) :
    valid B s H := by
  intro i j k l
  have m := a i j k l
  have d := b i j k
  have g := b j k l
  have h := b i k l
  have w := b i j l
  omega

theorem build :
    (∃ p, Exchanges (route B s r) p ∧ Strict p ∧
      Realized B s id (fun _ : Unit => folded (route B s r) p) ∧
      Hom (route B s r) (folded (route B s r) p) (baseChange (clean p))) ↔ t = 0 := by
  constructor
  · rintro ⟨p,e,k,_⟩
    have h := (strict_iff (fixedHalf B s r) e).mp k
    have a := residue B s r e
    omega
  · intro h
    obtain ⟨p,e,l⟩ := (spectrum B s r 0).mpr (by omega)
    have a := lower (fixedHalf B s r) e l
    exact ⟨p,e,(strict_iff (fixedHalf B s r) e).mpr l,
      ⟨fun _ => retype B s (typed B s r) a.1.1,fun _ => a.2.symm⟩,a.1⟩
end Resolve
#print axioms Resolve.strict_iff
#print axioms Resolve.cleanLine
#print axioms Resolve.primitive
#print axioms Resolve.lower
#print axioms Resolve.retype
#print axioms Resolve.build
