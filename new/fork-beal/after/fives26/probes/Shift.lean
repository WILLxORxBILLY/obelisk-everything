import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Prod
import Protected

namespace ForkBeal.Shift
variable {V : Type} [AddCommGroup V] {A : Bank V} {u p : Wire V}

/-- On every difference in the chosen kernel, this bit has constant derivative. -/
def Stable (K : V → Prop) (w : Wire V) :=
  ∀ h, K h → ∀ x y, (w (x+h) ^^ w x) = (w (y+h) ^^ w y)

theorem closed {K : V → Prop} (h : ∀ w, A w → Stable K w)
    (hu : Free A u) : Stable K u := by
  induction hu with
  | raw r => exact h _ r
  | bit b => intro t _ x y; rfl
  | @other f g _ _ ih jh =>
    intro t ht x y
    have a := ih t ht x y
    have b := jh t ht x y
    change ((f (x+t) ^^ g (x+t)) ^^ (f x ^^ g x)) = ((f (y+t) ^^ g (y+t)) ^^ (f y ^^ g y))
    generalize f (x+t) = x1, f x = x2, f (y+t) = y1, f y = y2 at *
    generalize g (x+t) = x3, g x = x4, g (y+t) = y3, g y = y4 at *
    revert a b
    decide +revert

omit [AddCommGroup V] in
theorem split (h : Free (adjoin A p) u) :
    ∃ b : Bool, Free A (fun x => u x ^^ (b && p x)) := by
  induction h with
  | raw r =>
    rcases r with r|rfl
    · exact ⟨false,by simpa using (Free.raw r : Free A _)⟩
    · exact ⟨true, by simpa using Free.bit (A:=A) false⟩
  | bit b => exact ⟨false,by simpa using Free.bit (A:=A) b⟩
  | @other u v _ _ a b =>
    obtain ⟨i,hi⟩ := a
    obtain ⟨j,hj⟩ := b
    refine ⟨i ^^ j, ?_⟩
    convert hi.other hj using 1
    funext x
    change ((u x ^^ v x) ^^ ((i ^^ j) && p x)) = ((u x ^^ (i && p x)) ^^ (v x ^^ (j && p x)))
    cases i <;> cases j <;> cases p x <;> cases u x <;> cases v x <;> decide

def first (O : Bool → Wire V) (i : Option Bool) : Wire V :=
  match i with
  | none => fun x => O false x ^^ O true x
  | some b => O b

omit [AddCommGroup V] in
theorem early {n : Nat} {O : Bool → Wire V} (h : Can A (n+1) O) :
    ∃ i, Can A n (fun _ : Unit => first O i) := by
  induction n generalizing A with
  | zero =>
    cases h with
    | pay _ _ r =>
      cases r with
      | done g =>
        obtain ⟨a,ha⟩ := split (g false)
        obtain ⟨b,hb⟩ := split (g true)
        cases a
        · exact ⟨some false,.done (fun _ => by simpa [first] using ha)⟩
        cases b
        · exact ⟨some true,.done (fun _ => by simpa [first] using hb)⟩
        refine ⟨none,.done (fun _ => ?_)⟩
        simp only [Bool.true_and] at ha hb
        convert ha.other hb using 1
        funext x
        simp [first, Bool.xor_comm, Bool.xor_left_comm]
  | succ n ih =>
    cases h with
    | pay a b r =>
      obtain ⟨i,hi⟩ := ih r
      exact ⟨i,.pay a b hi⟩


def ker {C : Type} (f : V → C) (t : V) := ∃ x, f (x+t) = f x

theorem budget [Fintype V] {n : Nat} {O : Unit → Wire V} (c : Can A n O)
    (hard : ∀ t : V, t ≠ 0 → ∃ x y,
      (O () (x+t) ^^ O () x) ≠ (O () (y+t) ^^ O () y))
    {C : Type} [Fintype C] (f : V → C) (h : ∀ w, A w → Stable (ker f) w) :
    Fintype.card V ≤ Fintype.card C * 4^n := by
  induction c generalizing C with
  | done g =>
    simp only [pow_zero, mul_one]
    apply Fintype.card_le_of_injective f
    intro x y hxy
    by_contra ne
    have ht : ker f (x-y) := ⟨y,by simpa [add_comm] using hxy⟩
    obtain ⟨p,q,bad⟩ := hard (x-y) (sub_ne_zero.mpr ne)
    exact bad (closed h (g ()) (x-y) ht p q)
  | @pay B P n u v a b _ ih =>
    let r := fun x => (f x,u x,v x)
    have k : ∀ w, adjoin B (change u v) w → Stable (ker r) w := by
      rintro w hw t ⟨z,hz⟩ x y
      simp only [r,Prod.mk.injEq] at hz
      have t0 : ker f t := ⟨z,hz.1⟩
      rcases hw with hw|rfl
      · exact h w hw t t0 x y
      have same (l : Wire V) (hl : Free B l) (e : l (z+t)=l z) (p : V) : l (p+t)=l p := by
        have u0 := closed h hl t t0 p z
        simpa [e] using u0
      simp [change,same u a hz.2.1,same v b hz.2.2]
    have m := ih hard r k
    simpa [Fintype.card_prod,pow_succ,mul_assoc,mul_comm,mul_left_comm] using m

theorem barrier [Fintype V] {n : Nat} {O : Bool → Wire V}
    (c : Can A (n+1) O) (h : ∀ w, A w → Stable (fun _ => True) w)
    (hard : ∀ i t, t ≠ 0 → ∃ x y,
      (first O i (x+t) ^^ first O i x) ≠ (first O i (y+t) ^^ first O i y)) :
    Fintype.card V ≤ 4^n := by
  obtain ⟨i,hi⟩ := early c
  have b := budget hi (hard i) (fun _ => ()) (fun w hw t _ => h w hw t trivial)
  simpa using b

#print axioms closed
#print axioms split
#print axioms early
#print axioms budget
#print axioms barrier
end ForkBeal.Shift
