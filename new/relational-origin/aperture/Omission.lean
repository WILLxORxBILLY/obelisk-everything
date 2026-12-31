import Std

/- The source and return signatures s,r are projections of the actor moved
   through the reversed prefix and the forward suffix respectively.
   The two factorisations of the full transfer and independence are
   hypotheses here. Report 44 derives them and the rank-one defect formula. -/
namespace Omission
variable {V I : Type}
abbrev Pairing (V : Type) := V → V → Bool

def move (B : Pairing V) (plus : V → V → V) (a d : I → V)
    (i : I) (x : V × V) : V × V :=
  if B (a i) x.1 = B (d i) x.2 then x else (plus x.1 (a i),plus x.2 (d i))

theorem untouched (B : Pairing V) (plus : V → V → V) (a d : I → V)
    (w : V) (ok : ∀ i, B (a i) w = B (d i) w) (l : List I) :
    l.foldl (fun z i => move B plus a d i z) (w,w) = (w,w) := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    simp only [List.foldl_cons, move, ok, if_true]
    exact ih

theorem proportional (B : Pairing V) (plus : V → V → V)
    (lin : ∀ z x y, B z (plus x y) = (B z x ^^ B z y))
    (sep : ∀ u v, (∀ x, B u x = B v x) → u = v)
    {u v : V} (hit : ∃ z, B u z = true)
    (ker : ∀ x, B v x = false → B u x = false) : u = v := by
  obtain ⟨z,h⟩ := hit
  have wz : B v z = true := by
    cases e : B v z
    · have := ker z e
      simp [h] at this
    · rfl
  apply sep
  intro x
  cases e : B v x
  · exact ker x e
  · have hx := ker (plus x z) (by simp [lin,e,wz])
    simpa [lin,h] using hx

def assemble (plus : V → V → V) (zero : V) (l : List I)
    (p : I → V) (f : I → Bool) :=
  l.foldr (fun i z => if f i then plus (p i) z else z) zero

theorem same (plus : V → V → V) (zero : V) (l : List I)
    (p q : I → V) (f : I → Bool) (ok : ∀ i, f i = true → p i = q i) :
    assemble plus zero l p f = assemble plus zero l q f := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    unfold assemble at *
    cases e : f i
    · simp [e,ih]
    · simp [e,ih,ok i e]

theorem rigidity (B : Pairing V) (plus : V → V → V) (zero : V)
    (lin : ∀ z x y, B z (plus x y) = (B z x ^^ B z y))
    (sep : ∀ u v, (∀ x, B u x = B v x) → u = v)
    (alt : ∀ w, B w w = false)
    (l : List I) (j : I) (a d r s : I → V) (pre post : I → List I)
    (before : ∀ i, s i = ((pre i).foldl (fun z k => move B plus a d k z) (a i,d i)).1)
    (after : ∀ i, r i = ((post i).foldl (fun z k => move B plus a d k z) (a i,d i)).2)
    (hit : ∀ i, ∃ x, B (a i) x = true)
    (visible : ∀ i, ∃ y, B (r i) y = true)
    (sensed : ∀ i, ∃ y, B (s i) y = true)
    (indep : ∀ {f g}, assemble plus zero l r f = assemble plus zero l r g → f = g)
    (full : ∀ x, assemble plus zero l r (fun i => B (a i) x) =
                 assemble plus zero l s (fun i => B (d i) x))
    (tests : ∀ i, i ≠ j → ∀ x y, (B (s i) x && B (r i) y) =
                                      (B (s i) y && B (r i) x)) :
    ∀ i, a i = d i := by
  have known : ∀ i, i ≠ j → r i = s i := by
    intro i h
    obtain ⟨y,hy⟩ := visible i
    obtain ⟨z,hz⟩ := sensed i
    have hs : B (s i) y = true := by
      have E := tests i h z y
      cases e : B (s i) y
      · simp [hz,hy,e] at E
      · rfl
    apply sep
    intro x
    simpa [hs,hy] using (tests i h x y).symm
  have onker : ∀ x, B (d j) x = false → ∀ i, B (a i) x = B (d i) x := by
    intro x hx
    have E := full x
    rw [same plus zero l s r _ (by
        intro i hi
        exact (known i (by intro e; subst i; simp [hx] at hi)).symm)] at E
    exact congrFun (indep E)
  have aj := proportional B plus lin sep (hit j) (v:=d j)
            (fun x hx => (onker x hx j).trans hx)
  have ok := onker (d j) (alt (d j))
  have allEq : ∀ i, r i = s i := by
    intro i
    by_cases h : i = j
    · subst i
      rw [before,after,aj,untouched B plus a d (d j) ok,untouched B plus a d (d j) ok]
    · exact known i h
  intro i
  apply sep
  intro x
  have E := full x
  rw [same plus zero l s r _ (fun k _ => (allEq k).symm)] at E
  exact congrFun (indep E) i

#print axioms rigidity
end Omission
