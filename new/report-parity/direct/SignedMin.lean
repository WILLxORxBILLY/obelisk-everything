import SeedClose

/-! State bounds from retaining the source sign on legal derivations. -/
namespace SignedMin
open TwoIsForced TwoIsForced.Reading
set_option autoImplicit false
variable {R : Reading}

def Retains (R : Reading) :=
  ∀ u v, Made u → Made v → R.say u = R.say v → rd u = rd v

/-- An injection into reached outputs, with a legal tree for every index. -/
def Reaches (R : Reading) (D : Type) :=
  ∃ w : D → Th, (∀ i, Made (w i)) ∧ ∀ i j, R.say (w i) = R.say (w j) → i = j

abbrev Label := M × Bool
def label (w : Th) : Label := (mean w,rd w)
def Split (R : Reading) (p : Label) :=
  ∃ u v, Made u ∧ Made v ∧ label u = p ∧ label v = p ∧ R.say u ≠ R.say v

private def xy := Th.made .x .y
private def yx := Th.made .y .x
private theorem lx : Made xy := .fire _ _ .x .y (by decide)
private theorem ly : Made yx := .fire _ _ .y .x (by decide)

private def base : Label → Th
  | (.x,false) => .x
  | (.x,true) => .made xy .y
  | (.y,false) => .y
  | (.y,true) => .made .x xy
  | (.z,false) => xy
  | (.z,true) => yx

private theorem legal (p : Label) : Made (base p) := by
  obtain ⟨i,e⟩ := p
  cases i <;> cases e
  · exact .x
  · exact .fire _ _ lx .y (by decide)
  · exact .y
  · exact .fire _ _ .x lx (by decide)
  · exact lx
  · exact ly

private theorem tag (p : Label) : label (base p) = p := by
  obtain ⟨i,e⟩ := p
  cases i <;> cases e <;> rfl

/-- Each split label contributes at least one reading beyond the six
signed representatives. No hypothesis on unreachable states is needed. -/
theorem count {I : Type} (keep : Retains R) (p : I → Label)
    (distinct : ∀ i j, p i = p j → i = j) (more : ∀ i, Split R (p i)) :
    Reaches R (Label ⊕ I) := by
  have find (i : I) : ∃ w, Made w ∧ label w = p i ∧ R.say w ≠ R.say (base (p i)) := by
    obtain ⟨u,v,hu,hv,tu,tv,ne⟩ := more i
    by_cases e : R.say u = R.say (base (p i))
    · exact ⟨v,hv,tv,fun h => ne (e.trans h.symm)⟩
    · exact ⟨u,hu,tu,e⟩
  let extra := fun i => Classical.choose (find i)
  have spec (i : I) : Made (extra i) ∧ label (extra i) = p i ∧
      R.say (extra i) ≠ R.say (base (p i)) := Classical.choose_spec (find i)
  let w := Sum.elim base extra
  have made (a : Label ⊕ I) : Made (w a) := by
    cases a with
    | inl r => exact legal r
    | inr i => exact (spec i).1
  refine ⟨w,made,?_⟩
  intro a b eq
  have tags : label (w a) = label (w b) := by
    apply Prod.ext
    · exact ((R.say_mean _ (made a)).symm.trans (congrArg R.m eq)).trans (R.say_mean _ (made b))
    · exact keep _ _ (made a) (made b) eq
  cases a <;> cases b
  · rename_i r s
    change label (base r) = label (base s) at tags
    rw [tag,tag] at tags
    exact congrArg Sum.inl tags
  · rename_i r i
    change label (base r) = label (extra i) at tags
    rw [tag,(spec i).2.1] at tags
    subst r
    exact ((spec i).2.2 eq.symm).elim
  · rename_i i r
    change label (extra i) = label (base r) at tags
    rw [tag,(spec i).2.1] at tags
    subst r
    exact ((spec i).2.2 eq).elim
  · rename_i i j
    change label (extra i) = label (extra j) at tags
    rw [(spec i).2.1,(spec j).2.1] at tags
    exact congrArg Sum.inr (distinct _ _ tags)

def Forward (R : Reading) :=
  R.op R.X R.Y = R.op R.X (R.op R.X (R.op R.Y R.X))
def Reverse (R : Reading) :=
  R.op R.Y R.X = R.op R.Y (R.op R.Y (R.op R.X R.Y))

theorem forward (fail : ¬ Forward R) :
    Split R (.y,false) ∧ Split R (.z,false) := by
  have hy : Made (.made .x yx) := .fire _ _ .x ly (by decide)
  exact ⟨⟨_,_,.y,hy,rfl,rfl,fun e => fail (congrArg (R.op R.X) e)⟩,
    ⟨_,_,lx,.fire _ _ .x hy (by decide),rfl,rfl,fail⟩⟩

theorem reverse (fail : ¬ Reverse R) :
    Split R (.x,false) ∧ Split R (.z,true) := by
  have hx : Made (.made .y xy) := .fire _ _ .y lx (by decide)
  exact ⟨⟨_,_,.x,hx,rfl,rfl,fun e => fail (congrArg (R.op R.Y) e)⟩,
    ⟨_,_,ly,.fire _ _ .y hx (by decide),rfl,rfl,fail⟩⟩

private def point (order answer : Bool) : Label :=
  if answer then (.z,order) else (if order then .x else .y,false)

theorem eight (keep : Retains R) (fail : ¬ SeedSteps.Two R) :
    Reaches R (Label ⊕ Bool) := by
  by_cases f : Forward R
  · have q := reverse (R := R) (fun g => fail ⟨f,g⟩)
    apply count keep (point true)
    · intro i j; cases i <;> cases j <;> decide
    · intro i; cases i; exact q.1; exact q.2
  · have q := forward f
    apply count keep (point false)
    · intro i j; cases i <;> cases j <;> decide
    · intro i; cases i; exact q.1; exact q.2

theorem ten (keep : Retains R) (x : ¬ Forward R) (y : ¬ Reverse R) :
    Reaches R (Label ⊕ (Bool × Bool)) := by
  apply count keep (fun i => point i.1 i.2)
  · rintro ⟨a,b⟩ ⟨c,d⟩
    cases a <;> cases b <;> cases c <;> cases d <;> decide
  · rintro ⟨a,b⟩
    cases a <;> cases b
    · exact (forward x).1
    · exact (forward x).2
    · exact (reverse y).1
    · exact (reverse y).2

/-- Dual of KeepsSecond, with a common second maker. -/
def KeepsFirst (R : Reading) :=
  ∀ u v c, R.m u ≠ R.m c → R.m v ≠ R.m c → R.op u c = R.op v c → u = v

private def mul (p q : Label) : Label :=
  (third p.1 q.1, (p.2 ^^ q.2) ^^ sign p.1 q.1)

private theorem tags {u v : Th} {p q : Label} (a : label u = p) (b : label v = q) :
    label (.made u v) = mul p q := by rw [← a,← b]; rfl

/-- Any family of distinct reached readings under one specified label. -/
def Family (R : Reading) (p : Label) (I : Type) :=
  ∃ w : I → Th, (∀ i, Made (w i)) ∧ (∀ i, label (w i) = p) ∧
    ∀ i j, R.say (w i) = R.say (w j) → i = j

variable {I : Type}

private theorem step {p : Label} (h : Family R p I) (q : Label) (o : p.1 ≠ q.1) :
    (R.KeepsSecond → Family R (mul q p) I) ∧ (KeepsFirst R → Family R (mul p q) I) := by
  obtain ⟨w,hw,tw,inj⟩ := h
  have a (i : I) : mean (w i) ≠ mean (base q) := by
    change (label (w i)).1 ≠ (label (base q)).1
    rw [tw,tag]; exact o
  have b (i : I) : R.m (R.say (w i)) ≠ R.m (R.say (base q)) := by
    rw [R.say_mean _ (hw i),R.say_mean _ (legal q)]; exact a i
  constructor
  · intro k
    exact ⟨fun i => .made (base q) (w i),fun i => .fire _ _ (legal q) (hw i) (a i).symm,
      fun i => tags (tag q) (tw i),fun i j e => inj i j (k _ _ _ (b i).symm (b j).symm e)⟩
  · intro k
    exact ⟨fun i => .made (w i) (base q),fun i => .fire _ _ (hw i) (legal q) (a i),
      fun i => tags (tw i) (tag q),fun i j e => inj i j (k _ _ _ (b i) (b j) e)⟩

private theorem changeMeaning {p q : Label} (k : R.KeepsSecond ∨ KeepsFirst R)
    (h : Family R p I) (o : p.1 ≠ q.1) : Family R q I := by
  obtain ⟨i,u⟩ := p
  obtain ⟨j,v⟩ := q
  change i ≠ j at o
  let r := third i j
  have n : i ≠ r := (third_ne o).1.symm
  rcases k with left|right
  · let a : Label := (r,(v ^^ sign r i) ^^ u)
    have e : mul a (i,u) = (j,v) := by
      apply Prod.ext
      · change third (third i j) i = j
        revert o; cases i <;> cases j <;> decide
      · change ((((v ^^ sign r i) ^^ u) ^^ u) ^^ sign r i) = v
        cases u <;> cases v <;> cases sign r i <;> rfl
    rw [← e]
    exact (step h a n).1 left
  · let a : Label := (r,u ^^ (v ^^ sign i r))
    have e : mul (i,u) a = (j,v) := by
      apply Prod.ext
      · change third i (third i j) = j
        revert o; cases i <;> cases j <;> decide
      · change ((u ^^ (u ^^ (v ^^ sign i r))) ^^ sign i r) = v
        cases u <;> cases v <;> cases sign i r <;> rfl
    rw [← e]
    exact (step h a n).2 right

/-- Either recovery transfers any family into every signed fibre. -/
theorem transfer {p : Label} (k : R.KeepsSecond ∨ KeepsFirst R)
    (h : Family R p I) (q : Label) : Family R q I := by
  by_cases eq : p.1 = q.1
  · have o : p.1 ≠ nx p.1 := by cases p.1 <;> decide
    have m := changeMeaning (q := (nx p.1,false)) k h o
    exact changeMeaning k m (by rw [← eq]; exact o.symm)
  · exact changeMeaning k h eq

theorem sixfold {p : Label} (keep : Retains R) (k : R.KeepsSecond ∨ KeepsFirst R)
    (h : Family R p I) : Reaches R (Label × I) := by
  let w := fun q => Classical.choose (transfer k h q)
  have spec (q : Label) : (∀ i, Made (w q i)) ∧ (∀ i, label (w q i) = q) ∧
      ∀ i j, R.say (w q i) = R.say (w q j) → i = j := Classical.choose_spec (transfer k h q)
  refine ⟨fun z => w z.1 z.2,fun z => (spec z.1).1 z.2,?_⟩
  rintro ⟨r,i⟩ ⟨s,j⟩ (eq : R.say (w r i) = R.say (w s j))
  have a := (spec r).1 i
  have b := (spec s).1 j
  have e : label (w r i) = label (w s j) := by
    apply Prod.ext
    · exact ((R.say_mean _ a).symm.trans (congrArg R.m eq)).trans (R.say_mean _ b)
    · exact keep _ _ a b eq
  rw [(spec r).2.1,(spec s).2.1] at e
  subst s
  rw [(spec r).2.2 i j eq]

theorem split_iff {p : Label} : Split R p ↔ Family R p Bool := by
  constructor
  · rintro ⟨u,v,hu,hv,eu,ev,ne⟩
    refine ⟨fun b => if b then v else u,?_,?_,?_⟩
    · intro i; cases i <;> assumption
    · intro i; cases i <;> assumption
    · intro i j e; cases i <;> cases j <;> first | rfl | exact (ne e).elim | exact (ne e.symm).elim
  · rintro ⟨w,m,t,inj⟩
    exact ⟨_,_,m false,m true,t false,t true,fun e => Bool.noConfusion (inj false true e)⟩

theorem all_split {p : Label} (k : R.KeepsSecond ∨ KeepsFirst R)
    (h : Split R p) (q : Label) : Split R q :=
  split_iff.mpr (transfer k (split_iff.mp h) q)

theorem twelve_of_split {p : Label} (keep : Retains R)
    (k : R.KeepsSecond ∨ KeepsFirst R) (h : Split R p) : Reaches R (Label ⊕ Label) :=
  count keep id (fun _ _ e => e) (all_split k h)

theorem twelve (keep : Retains R) (k : R.KeepsSecond ∨ KeepsFirst R)
    (fail : ¬ SeedSteps.Two R) : Reaches R (Label ⊕ Label) := by
  by_cases f : Forward R
  · exact twelve_of_split keep k (reverse (R := R) (fun g => fail ⟨f,g⟩)).1
  · exact twelve_of_split keep k (forward f).1

#print axioms count
#print axioms forward
#print axioms reverse
#print axioms eight
#print axioms ten
#print axioms transfer
#print axioms sixfold
#print axioms split_iff
#print axioms all_split
#print axioms twelve_of_split
#print axioms twelve
end SignedMin
