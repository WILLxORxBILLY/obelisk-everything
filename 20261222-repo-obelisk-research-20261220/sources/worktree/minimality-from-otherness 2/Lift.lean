import Record

/-! The Answer Row Theorem. All comparisons inside future continuations
give one signature. A raw implementation also has to supply the first
answer of each continuation. Once its initial row is chosen, the changes
force every later row. No replay law or state bound is used. -/
namespace ChangeQuestion.Lift
open Return
set_option autoImplicit false
variable {Q S T H : Type}

abbrev View (Q : Type) := List Q → Q → Q → Bool
abbrev Pair (Q : Type) := View Q × (Q → Bool)

def signature (M : Machine Q S) (p : S) : View Q :=
  fun u i j => diff M (go M p u) i j

def point (M : Machine Q S) (p : S) : Pair Q :=
  (signature M p,fun i => M.answer i p)

/-- Shift the change signature and reconstruct the entire next row.
The current answer to i is the shared endpoint of all comparisons i,j. -/
def ambient (Q : Type) : Machine Q (Pair Q) where
  step i z := (fun u j k => z.1 (i::u) j k,fun j => xor (z.2 i) (z.1 [] i j))
  answer i z := z.2 i

def coord (M : Machine Q S) (s : S) (b : Q → Bool) (w : List Q) :=
  go (ambient Q) (signature M s,b) w

def Fits (M : Machine Q S) (s : S) (N : Machine Q T) (t : T) :=
  ∀ w, Agrees M N s t w

variable (M : Machine Q S) (s : S) (b : Q → Bool)

theorem view (w : List Q) : (coord M s b w).1 = signature M (go M s w) := by
  have aux (u : List Q) (p : S) (r : Q → Bool) :
      (go (ambient Q) (signature M p,r) u).1 = signature M (go M p u) := by
    induction u generalizing p r with
    | nil => rfl
    | cons i u ih =>
      exact ih (M.step i p) (fun j => xor (r i) (diff M p i j))
  exact aux w s b

theorem advance (w : List Q) (i : Q) :
    (ambient Q).step i (coord M s b w) = coord M s b (w ++ [i]) := by
  rw [coord,coord,Return.append]; rfl

theorem row_zero : (coord M s b []).2 = b := rfl

theorem row_step (u : List Q) (i j : Q) :
    (coord M s b (u ++ [i])).2 j =
      xor ((coord M s b u).2 i) (diff M (go M s u) i j) := by
  rw [← advance]
  change xor _ ((coord M s b u).1 [] i j) = _
  rw [view]; rfl

/-- The carrier includes exactly those pairs reached by some history. -/
def Carrier := {z : Pair Q // ∃ u, coord M s b u = z}

def name (u : List Q) : Carrier M s b := ⟨coord M s b u,u,rfl⟩

def model : Machine Q (Carrier M s b) where
  answer i z := z.val.2 i
  step i z := ⟨(ambient Q).step i z.val,by
    obtain ⟨w,e⟩ := z.property
    exact ⟨w ++ [i],by rw [← e,advance]⟩⟩

theorem step_name (u : List Q) (i : Q) :
    (model M s b).step i (name M s b u) = name M s b (u ++ [i]) :=
  Subtype.ext (advance M s b u i)

theorem run (w : List Q) :
    go (model M s b) (name M s b []) w = name M s b w := by
  have path (v u : List Q) : go (model M s b) (name M s b u) v = name M s b (u ++ v) := by
    induction v generalizing u with
    | nil => simp [go]
    | cons i v ih => rw [go,step_name,ih]; simp
  exact path w []

theorem reachable (z : Carrier M s b) :
    ∃ w, go (model M s b) (name M s b []) w = z := by
  obtain ⟨w,e⟩ := z.property
  exact ⟨w,(run M s b w).trans (Subtype.ext e)⟩

theorem realizes : Fits M s (model M s b) (name M s b []) := by
  intro _ u i j _ _
  rw [run]
  conv => rhs; rw [diff,step_name]
  change _ = xor ((coord M s b u).2 i) ((coord M s b (u ++ [i])).2 j)
  rw [row_step]
  simp

theorem point_step (i : Q) : point M (M.step i s) = (ambient Q).step i (point M s) := by
  refine Prod.ext rfl ?_
  funext j
  change _ = xor (M.answer i s) (diff M s i j)
  simp [diff,point]

theorem point_run (w : List Q) :
    point M (go M s w) = go (ambient Q) (point M s) w := by
  induction w generalizing s with
  | nil => rfl
  | cons i w ih => rw [go,go,ih,point_step]

variable {M s b} {N : Machine Q T} {t : T}

theorem forced (fits : Fits M s N t) (initial : ∀ i, N.answer i t = b i) (u : List Q) :
    point N (go N t u) = coord M s b u := by
  have e : point N t = (signature M s,b) := by
    apply Prod.ext
    · funext w i j
      exact (fits (w ++ [i,j]) w i j [] rfl).symm
    · exact funext initial
  rw [point_run,e,coord]

def Live (N : Machine Q T) (t : T) := { p : T // ∃ u, go N t u = p }

/-- A concrete factor map on reachable states, requiring no choice of
representative histories. -/
def factor (fits : Fits M s N t) (initial : ∀ i, N.answer i t = b i)
    (p : Live N t) : Carrier M s b := ⟨point N p.val,by
  obtain ⟨u,e⟩ := p.property
  exact ⟨u,by rw [← e,forced fits initial]⟩⟩

theorem onto (fits : Fits M s N t) (initial : ∀ i, N.answer i t = b i) :
    Function.Surjective (factor fits initial) := by
  intro z
  obtain ⟨u,e⟩ := z.property
  exact ⟨⟨go N t u,u,rfl⟩,Subtype.ext ((forced fits initial u).trans e)⟩

theorem embeds (fits : Fits M s N t) (initial : ∀ i, N.answer i t = b i) :
    ∃ f : Carrier M s b → T, Function.Injective f ∧
      ∀ z, ∃ u, go N t u = f z := by
  let p := fun z => Classical.choose (onto fits initial z)
  have h (z) : factor fits initial (p z) = z := Classical.choose_spec (onto fits initial z)
  refine ⟨fun z => (p z).val,?_,fun z => (p z).property⟩
  intro a c e
  exact (h a).symm.trans ((congrArg (factor fits initial) (Subtype.ext e)).trans (h c))


/-- Any injection into an available storage type suffices. States
outside the image cannot be reached from the distinguished start. -/
theorem extend (f : S → H) (hf : Function.Injective f) (M : Machine Q S) (s : S) :
    ∃ N : Machine Q H, Fits M s N (f s) := by
  classical
  let g (y : H) : S := if e : ∃ p, f p = y then Classical.choose e else s
  have back (p : S) : g (f p) = p := by
    have e : ∃ q, f q = f p := ⟨p,rfl⟩
    simp only [g,dite_eq_left e]
    exact hf (Classical.choose_spec e)
  let N : Machine Q H := ⟨fun i y => f (M.step i (g y)),fun i y => M.answer i (g y)⟩
  have path (p : S) (u : List Q) : go N (f p) u = f (go M p u) := by
    induction u generalizing p with
    | nil => rfl
    | cons i u ih =>
      change go N (f (M.step i (g (f p)))) u = f (go M (M.step i p) u)
      rw [back,ih]
  refine ⟨N,?_⟩
  intro _ u i j _ _
  rw [path]
  simp [N,diff,back]

/-- An exact capacity criterion valid even for infinite memory. For a
finite budget take H to be Fin n. The starting row varies freely. -/
theorem capacity (M : Machine Q S) (s : S) (H : Type) :
    (∃ (N : Machine Q H) (t : H), Fits M s N t) ↔
    ∃ (b : Q → Bool) (f : Carrier M s b → H), Function.Injective f := by
  constructor
  · rintro ⟨N,t,h⟩
    let b := fun i => N.answer i t
    obtain ⟨f,hf,_⟩ := embeds (b := b) h (fun _ => rfl)
    exact ⟨b,f,hf⟩
  · rintro ⟨r,f,hf⟩
    obtain ⟨N,a⟩ := extend f hf (model M s r) (name M s r [])
    exact ⟨N,f (name M s r []),fun w u i j v e =>
      (realizes M s r w u i j v e).trans (a w u i j v e)⟩


/-- The two starts can differ by an arbitrary vector. Beyond the first
letter only one common polarity difference remains on each branch. -/
theorem polarity (M : Machine Q S) (s : S) (b c : Q → Bool) (i : Q) (u : List Q) (j : Q) :
    xor ((coord M s b (i::u)).2 j) ((coord M s c (i::u)).2 j) = xor (b i) (c i) := by
  have same (x y a : Bool) : xor (xor x a) (xor y a) = xor x y := by
    cases x <;> cases y <;> cases a <;> rfl
  have walk (v : List Q) (x y : Pair Q) (e : x.1 = y.1) (d : Bool)
      (h : ∀ k, xor (x.2 k) (y.2 k) = d) :
      xor ((go (ambient Q) x v).2 j) ((go (ambient Q) y v).2 j) = d := by
    induction v generalizing x y with
    | nil => exact h j
    | cons a v ih =>
      rw [go,go]
      apply ih
      · change (fun w k l => x.1 (a::w) k l) = fun w k l => y.1 (a::w) k l
        rw [e]
      intro k
      change xor (xor (x.2 a) (x.1 [] a k)) (xor (y.2 a) (y.1 [] a k)) = _
      rw [e,same,h]
  exact walk u ((ambient Q).step i (signature M s,b)) ((ambient Q).step i (signature M s,c))
    rfl _ (fun k => same (b i) (c i) (diff M s i k))

/-- The map onto canonical states is forced on every reachable input.
It preserves both the raw answers and the transitions. -/
def liveStep (N : Machine Q T) (t : T) (i : Q) (p : Live N t) : Live N t :=
  ⟨N.step i p.val,by
    obtain ⟨u,e⟩ := p.property
    exact ⟨u ++ [i],by rw [Return.append,e]; rfl⟩⟩

theorem factor_step (fits : Fits M s N t) (initial : ∀ i, N.answer i t = b i)
    (i : Q) (p : Live N t) :
    factor fits initial (liveStep N t i p) = (model M s b).step i (factor fits initial p) ∧
    (model M s b).answer i (factor fits initial p) = N.answer i p.val :=
  ⟨Subtype.ext (point_step N p.val i),rfl⟩

def history (N : Machine Q T) (t : T) (w : List Q) : Live N t := ⟨go N t w,w,rfl⟩

theorem unique (fits : Fits M s N t) (initial : ∀ i, N.answer i t = b i)
    (f : Live N t → Carrier M s b) (zero : f (history N t []) = name M s b [])
    (step : ∀ i p, f (liveStep N t i p) = (model M s b).step i (f p)) :
    f = factor fits initial := by
  have aux (u : List Q) (p : Live N t) : ∃ r : Live N t,
      r.val = go N p.val u ∧ f r = go (model M s b) (f p) u := by
    induction u generalizing p with
    | nil => exact ⟨p,rfl,rfl⟩
    | cons i u ih =>
      obtain ⟨r,e,h⟩ := ih (liveStep N t i p)
      exact ⟨r,e,by rw [h,step,go]⟩
  funext p
  obtain ⟨u,e⟩ := p.property
  obtain ⟨r,a,h⟩ := aux u (history N t [])
  have eq : r = p := Subtype.ext (a.trans e)
  rw [eq,zero,run] at h
  rw [h]
  apply Subtype.ext
  change coord M s b u = point N p.val
  rw [← e,forced fits initial]

end ChangeQuestion.Lift
#print axioms ChangeQuestion.Lift.view
#print axioms ChangeQuestion.Lift.advance
#print axioms ChangeQuestion.Lift.row_zero
#print axioms ChangeQuestion.Lift.row_step
#print axioms ChangeQuestion.Lift.step_name
#print axioms ChangeQuestion.Lift.run
#print axioms ChangeQuestion.Lift.reachable
#print axioms ChangeQuestion.Lift.realizes
#print axioms ChangeQuestion.Lift.point_step
#print axioms ChangeQuestion.Lift.point_run
#print axioms ChangeQuestion.Lift.forced
#print axioms ChangeQuestion.Lift.onto
#print axioms ChangeQuestion.Lift.embeds
#print axioms ChangeQuestion.Lift.extend
#print axioms ChangeQuestion.Lift.capacity
#print axioms ChangeQuestion.Lift.polarity
#print axioms ChangeQuestion.Lift.factor_step
#print axioms ChangeQuestion.Lift.unique
