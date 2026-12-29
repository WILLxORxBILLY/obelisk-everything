import Self
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
namespace SelfView
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
local notation "B" => pairD D
local notation "T" => turnProfile D
local infixl:65 " +ₒ " => otherProfile
local notation "Z" => (fun _ : Fin n => false)
variable (p : P n) (H : P n → Prop)

-- Equal comparison rows identify profiles even with a degenerate dictionary.
def Only := ∀ z, Quiet D p H z ↔ Row D z Z ∨ Row D z p
def Identity (a : P n) := ∀ t y, B t y = true →
    SameView D p H p a t y → Row D t p

theorem addQuiet {z} (i : Quiet D p H z) (j : Quiet D p H p) :
    Quiet D p H (z +ₒ p) :=
  ⟨by rw [Routing.addR,i.1,j.1];rfl,fun r e => by rw [Routing.addR,i.2 _ e,j.2 _ e];rfl⟩

theorem quietPairs {x y} :
    Marks D p H x y ↔ Quiet D p H (x +ₒ y) := by
  have lemma1 (m : P n) : B m x = B m y ↔ B m (x +ₒ y) = false := by
    rw [Routing.addR];cases B m x <;> cases B m y <;> decide
  exact ⟨fun h => ⟨(lemma1 p).mp h.1,fun m e => (lemma1 m).mp (h.2 m e)⟩,
    fun h => ⟨(lemma1 p).mpr h.1,fun m e => (lemma1 m).mpr (h.2 m e)⟩⟩

theorem two {x y} (o : Only D p H) :
    Marks D p H x y ↔ Row D y x ∨ Row D y (x +ₒ p) := by
  rw [quietPairs,o]
  have f (m : P n) : B m (x +ₒ y) = B m Z ↔ B m y = B m x := by
    rw [Routing.addR,zero_read]; cases B m x <;> cases B m y <;> decide
  have g (m : P n) : B m (x +ₒ y) = B m p ↔ B m y = B m (x +ₒ p) := by
    rw [Routing.addR,Routing.addR]; cases B m x <;> cases B m y <;> cases B m p <;> decide
  exact or_congr (forall_congr' f) (forall_congr' g)

include sym diag
theorem sharp {a} (hit : B p a = true) :
    (Identity D p H a ∧ SameView D p H p a p (a +ₒ p)) ↔ Only D p H := by
  constructor
  · rintro ⟨i,v⟩
    have q := (blind D sym diag p H a).mp v
    have matchFirst (t) (s : Quiet D p H t) (e : B t a = true) : Row D t p :=
      i t a e ((exact D sym diag p H).mpr
        ⟨hit.trans e.symm,⟨q.1.trans s.1.symm,fun m l => (q.2 m l).trans (s.2 m l).symm⟩,
          rfl,fun _ _ => rfl⟩)
    intro z
    constructor
    · intro s
      cases h : B z a with
      | true => exact .inr (matchFirst z s h)
      | false =>
        have w := matchFirst (z +ₒ p) (addQuiet D p H s q) (by rw [Routing.add,h,hit];rfl)
        left; intro r
        have l := w r
        rw [Routing.addR] at l
        rw [zero_read]
        cases x : B r z <;> cases y : B r p <;> simp [x,y] at l ⊢
    · rintro (s|s)
      · exact ⟨by rw [s,zero_read],fun m _ => by rw [s,zero_read]⟩
      · exact ⟨by rw [s,q.1],fun m e => by rw [s,q.2 m e]⟩
  · intro o
    have q := (o p).mpr (.inr (fun _ => rfl))
    refine ⟨?_,(blind D sym diag p H a).mpr q⟩
    intro t y h e
    have s := ((exact D sym diag p H).mp e).2.1
    have l : Quiet D p H t :=
      ⟨s.1.symm.trans q.1,fun m j => (s.2 m j).symm.trans (q.2 m j)⟩
    rcases (o t).mp l with r|r
    · have k := (pairD_symm D sym y t).trans h
      rw [r,zero_read] at k
      contradiction
    · exact r

theorem fiber {a t y} (hit : B p a = true) (o : Only D p H) :
    SameView D p H p a t y ↔ Row D t p ∧ (Row D y a ∨ Row D y (a +ₒ p)) := by
  rw [← two D p H o]
  constructor
  · intro e
    have g := (exact D sym diag p H).mp e
    exact ⟨((sharp D sym diag p H hit).mpr o).1 t y (g.1.symm.trans hit) e,g.2.2⟩
  · rintro ⟨r,s⟩
    refine (exact D sym diag p H).mpr ⟨?_,⟨(r p).symm,fun m _ => (r m).symm⟩,s⟩
    rw [pairD_symm D sym t y,r,pairD_symm D sym y p,s.1]

theorem sustain {a} (hit : B p a = true) (q : Quiet D p H p) :
    T p a = a +ₒ p ∧ T p (T p a) = a ∧ B a (T p a) = true ∧
    B p (T p a) = true ∧ SameView D p H p a p (T p a) := by
  have l : T p a = a +ₒ p := by simp [turnProfile,hit]
  refine ⟨l,?_,(own_bit D sym diag p a).trans hit,?_,?_⟩
  · rw [l];simp [turnProfile,Routing.addR,hit,q.1,Activity.comm _ p,Activity.cancel]
  · rw [l,Routing.addR,hit,q.1];rfl
  · rw [l]; exact (blind D sym diag p H a).mpr q

end SelfView
#print axioms SelfView.addQuiet
#print axioms SelfView.quietPairs
#print axioms SelfView.two
#print axioms SelfView.sharp
#print axioms SelfView.fiber
#print axioms SelfView.sustain
