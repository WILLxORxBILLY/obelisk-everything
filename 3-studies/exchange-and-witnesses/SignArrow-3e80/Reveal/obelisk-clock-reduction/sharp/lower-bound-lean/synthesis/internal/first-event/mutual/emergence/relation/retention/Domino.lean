abbrev Site := ℤ × Bool
def pair (b : Bool) (x : Site) : Site :=
  (if b then x.1 else if x.2 then x.1+1 else x.1-1, !x.2)
theorem inv : Return.involutions pair := by
  rintro b ⟨i,t⟩;cases b <;> cases t <;> simp [pair]
theorem perfect (b : Bool) (x : Site) : pair b x ≠ x := by
  rcases x with ⟨i,t⟩;cases t <;> simp [pair]
def mirror (z : ℤ) (x : Site) : Site := (-1-2*z-x.1,!x.2)
theorem refl (z : ℤ) : Function.Involutive (mirror z) := by
  rintro ⟨i,t⟩;simp [mirror]
theorem commute (z : ℤ) (b : Bool) (x : Site) :
    pair b (mirror z x) = mirror z (pair b x) := by
  rcases x with ⟨i,t⟩;cases b <;> cases t <;> simp [pair,mirror] <;> omega
def test (a : Option Bool) (x : Site) : Site :=
  match a with
  | none => x
  | some b => pair b x
theorem localFixed (z : ℤ) (a : Option Bool) (x y : Site) :
    test a (mirror z x) = mirror z y ↔ test a x = y := by
  cases a with
  | none => exact (refl z).injective.eq_iff
  | some b => simp only [test,commute,(refl z).injective.eq_iff]
theorem reciprocal (a : Option Bool) (x y : Site) : test a x = y ↔ test a y = x := by
  have h : Function.Involutive (test a) := by cases a with
    | none => exact fun _ => rfl
    | some b => exact inv b
  exact ⟨fun e => e ▸ h x, fun e => e ▸ h y⟩
def leftRoot : Site := (0,false)
def rightRoot (z : ℤ) := mirror z leftRoot
theorem contact (z : ℤ) : (∃ b, pair b leftRoot = rightRoot z) ↔ z=0 := by
  constructor
  · rintro ⟨b,e⟩;cases b <;> simp [pair,leftRoot,rightRoot,mirror] at e <;> omega
  · rintro rfl;exact ⟨false,rfl⟩
def heads (z : ℤ) := (leftRoot,rightRoot z)
def common (b : Bool) (p : Site × Site) := (pair b p.1,pair b p.2)
def slide (i : ℤ) (x : Site) : Site := (x.1+i,x.2)
theorem sliding (i : ℤ) :
    Function.Bijective (slide i) ∧ ∀ b x, slide i (pair b x) = pair b (slide i x) := by
  have a (j : ℤ) (x : Site) : slide (-j) (slide j x) = x := by simp [slide]
  refine ⟨⟨(show Function.LeftInverse (slide (-i)) (slide i) from a i).injective,
    fun x => ⟨slide (-i) x,by simpa using a (-i) x⟩⟩,?_⟩
  rintro b ⟨k,t⟩;cases b <;> cases t <;> simp [slide,pair] <;> omega
theorem moving (z : ℤ) (b : Bool) :
    common (!b) (heads z) = Prod.map (slide (if b then -2*z else -1-2*z))
      (slide (if b then -2*z else -1-2*z)) ((heads (RelationLine.step b z)).swap) := by
  cases b <;> simp [common,heads,leftRoot,rightRoot,mirror,slide,pair,RelationLine.step,Prod.map] <;> omega
theorem trim (z : ℤ) (x : Site) :
    mirror z (slide 1 x) = slide 1 (mirror (z+1) x) := by
  simp [mirror,slide];omega
theorem turn (z : ℤ) :
    common false (common true (heads z)) =
      Prod.map (slide 1) (slide 1) (heads (z+1)) := by
  simp [common,heads,leftRoot,rightRoot,mirror,slide,pair,Prod.map];omega
