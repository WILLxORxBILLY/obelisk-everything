import Std
set_option autoImplicit false

/- Relative coordinates. V tells where lights can be read, L which
   lights are on. A normalized word gives a displacement and the finite
   list of sites toggled an odd number of times, relative to the start. -/
namespace Motion
abbrev Bits := Int → Bool
abbrev Word := Int × List Int

def touched (w : Word) (x : Int) : Bool := decide (x ∈ w.2)
def mark (v : Bits) (w : Word) (j : Int) := v (w.1+j)
def lamp (l : Bits) (w : Word) (j : Int) :=
  xor (l (w.1+j)) (touched w (w.1+j))

/-- From the endpoint of w, travel to relative offset j and optionally
    toggle there. Each such choice is a single common further experiment. -/
def reads (v l : Bits) (w : Word) (j : Int) (b : Bool) : Bool :=
  mark v w j && xor (lamp l w j) b

def eqv (v l : Bits) (s t : Word) :=
  ∀ j b, reads v l s j b = reads v l t j b

theorem test (a b c d : Bool) :
    (∀ x : Bool, (a && xor b x) = (c && xor d x)) ↔
    (a=c ∧ (a=true → b=d)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem classify (v l : Bits) (s t : Word) :
    eqv v l s t ↔ ∀ j, mark v s j = mark v t j ∧
      (mark v s j = true → lamp l s j = lamp l t j) := by
  unfold eqv reads
  exact forall_congr' (fun _ => test _ _ _ _)

def move (v : Bits) (d : Int) : Bits := fun x => v (x+d)
def safe (v l : Bits) (d : Int) (next : Bits) :=
  ∀ s t, eqv (move v d) next s t → eqv v l s t

theorem witness (v l : Bits) (i : Int) :
    eqv v l (0,[]) (0,[i]) ↔ v i = false := by
  rw [classify]
  constructor
  · intro h
    have f := (h i).2
    cases e : v i <;> cases a : l i <;>
      simp [lamp,mark,touched,e,a] at *
  · intro h j
    refine ⟨rfl,?_⟩
    by_cases e : j=i
    · simp [mark,e,h]
    · simp [lamp,touched,e]

def contains (v : Bits) (d : Int) := ∀ i, v i = true → v (i+d) = true

def agrees (v l next : Bits) :=
  ∀ a b : Int, (∀ j, v (a+j) = v (b+j)) → v a = true →
    xor (l a) (next a) = xor (l b) (next b)

theorem cancel : ∀ a b c d x y : Bool,
    xor a b = xor c d → xor b x = xor d y → xor a x = xor c y := by decide

theorem enough {v l : Bits} {d : Int} {next : Bits}
    (h : contains v d) (k : agrees v l next) : safe v l d next := by
  intro s t e
  rw [classify] at e ⊢
  have old : ∀ j, v (s.1+j) = v (t.1+j) := by
    intro j
    have u := (e (j-d)).1
    simpa [mark,move,Int.add_assoc] using u
  intro j
  refine ⟨old j,?_⟩
  intro g
  have f := k (s.1+j) (t.1+j) (fun i => by
    simpa only [Int.add_assoc] using old (j+i)) g
  exact cancel _ _ _ _ _ _ f ((e j).2 (h _ g))

theorem inclusion {v l : Bits} {d : Int} {next : Bits}
    (h : safe v l d next) : contains v d := by
  intro i a
  cases b : v (i+d)
  · have c := h (0,[]) (0,[i]) ((witness _ _ _).mpr b)
    have := (witness v l i).mp c
    simp [a] at this
  · rfl

theorem criterion (v l : Bits) (d : Int) (next : Bits)
    (finite : ∃ xs : List Int, ∀ i, next i = decide (i ∈ xs)) :
    safe v l d next ↔ contains v d ∧ agrees v l next := by
  refine ⟨fun h => ⟨inclusion h,?_⟩, fun g => enough g.1 g.2⟩
  obtain ⟨xs,hx⟩ := finite
  intro a b e g
  have post : eqv (move v d) next (a,xs) (b,xs) := by
    rw [classify]
    intro j
    constructor
    · simpa [mark,move,Int.add_assoc] using e (j+d)
    · simp [lamp,touched,hx]
  have pre := (classify _ _ _ _).mp (h _ _ post)
  have diff := (pre 0).2 (by simpa [mark] using g)
  simpa [lamp,touched,hx] using diff

def ray (cut : Int) : Bits := fun x => decide (cut ≤ x)

theorem right (cut : Int) (l next : Bits) (d : Int) :
    safe (ray cut) l d next ↔ 0 ≤ d := by
  constructor
  · intro h
    have := inclusion h cut (by simp [ray])
    simp [ray] at this
    omega
  · intro hd
    apply enough
    · intro i g
      simp [ray] at *
      omega
    · intro a b e _
      have x := e (cut-a)
      have y := e (cut-b)
      simp [ray] at x y
      have : a=b := by omega
      rw [this]

theorem gain (cut : Int) (l next : Bits) (d : Int) (p : 0 < d) :
    ∃ s t, eqv (ray cut) l s t ∧ ¬ eqv (move (ray cut) d) next s t := by
  refine ⟨(0,[]),(0,[cut-1]),?_⟩
  rw [witness,witness]
  simp [move,ray]
  omega

#print axioms classify
#print axioms criterion
#print axioms right
#print axioms gain
end Motion
