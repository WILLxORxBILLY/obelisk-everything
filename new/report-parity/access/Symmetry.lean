import Envelope

/-! Individual labels under the starting turns, and ambiguity after two values
are specified. The stabilizer of two items need not move every extra label. -/
namespace Symmetry
open Orbit Envelope
set_option autoImplicit false

variable {A V D : Type} [Add V] [Zero V] {f : Form V} {e : A → V}

def Invariant (f : Form V) (e : A → V) (g : V → D) :=
  ∀ i x, S f e x → g (turn f (e i) x) = g x

theorem constant (c : Connected f e) {g : V → D} (inv : Invariant f e g)
    {x y : V} (hx : S f e x) (hy : S f e y) : g x = g y := by
  obtain ⟨w,rfl⟩ := transitive c hx hy
  clear hy
  induction w generalizing x with
  | nil => rfl
  | cons i w ih =>
    exact (inv i x hx).symm.trans (ih (stable [i] hx))

theorem zero (c : Connected f e) {g : V → Bool} (inv : Invariant f e g)
    {a b : V} (ha : S f e a) (hb : S f e b) (ab : f.B a b = true)
    (law : g (a+b) = (g a ^^ g b)) {x : V} (hx : S f e x) : g x = false := by
  rw [constant c inv hx (.fire ha hb ab),law,constant c inv ha hb,Bool.xor_self]

/-- The actor changes an additive label at a particular item exactly when
it meets that item and has label one. -/
theorem changed (f : Form V) {l : V → Bool} (m : Additive l) (t x : V) :
    l (turn f t x) ≠ l x ↔ f.B x t = true ∧ l t = true := by
  unfold turn
  cases f.B x t with
  | false => simp
  | true => simp [m x t]; cases l x <;> cases l t <;> decide

/-- Agreement on all radical values identifies the same class modulo
additive functions of old profiles, given spanning (Envelope.on_queries). -/
def SameClass (f : Form V) (l u : V → Bool) :=
  Additive u ∧ ∀ r, R f r → u r = l r

def Agrees (f : Form V) (a b : V) (l u : V → Bool) :=
  SameClass f l u ∧ u a = l a ∧ u b = l b

def shift (f : Form V) (l : V → Bool) (t : V) := Delta l (fun x => f.B x t)

theorem shift_class (f : Form V) {l : V → Bool} (m : Additive l) (t : V) :
    SameClass f l (shift f l t) := by
  refine ⟨plus m (fun x y => f.linear x y t),?_⟩
  intro r h
  simp [shift,Delta,h t]

theorem shift_through {l : V → Bool} {P : V → Prop}
    (span : Spans e) (h : Through f e l P) (t : V) :
    Through f e (shift f l t) P := by
  rw [factor] at *
  intro x y hx hy p
  have k := (profile_iff f span x y).mp p t
  rw [f.linear] at k
  have d : f.B x t = f.B y t := by simpa using k
  rw [shift,Delta,Delta,h x y hx hy p,d]

/-- Profiles in the span of the two anchors, including the zero profile. -/
def Inside (f : Form V) (a b x : V) :=
  R f x ∨ R f (x+a) ∨ R f (x+b) ∨ R f (x+(a+b))

/-- Cancel the two anchor comparisons of a proposed linear test. -/
private def clearPair (f : Form V) (a b y : V) :=
  let z := if f.B a y then y+b else y
  if f.B b y then z+a else z

private theorem cleared {a b : V} (ab : f.B a b = true) (y : V) :
    f.B a (clearPair f a b y) = false ∧ f.B b (clearPair f a b y) = false := by
  unfold clearPair
  cases h : f.B a y <;> cases k : f.B b y <;>
    simp [right f,h,k,ab,f.sym b a,f.diag]

private theorem dual (f : Form V) (a b x y : V) :
    f.B x (clearPair f a b y) = f.B (clearPair f a b x) y := by
  unfold clearPair
  cases hx : f.B a x <;> cases kx : f.B b x <;>
    cases hy : f.B a y <;> cases ky : f.B b y <;>
      simp [f.linear,right f,f.sym x a,f.sym x b,hx,kx,hy,ky]

theorem ambiguity {l : V → Bool} (m : Additive l) {a b : V} (ab : f.B a b = true)
    {x : V} (outside : ¬ Inside f a b x) :
    ∃ t, f.B a t = false ∧ f.B b t = false ∧ f.B x t = true ∧
      Agrees f a b l (shift f l t) ∧ shift f l t x ≠ l x := by
  have n : ¬ R f (clearPair f a b x) := by
    intro h
    apply outside
    unfold clearPair at h
    cases hx : f.B a x <;> cases kx : f.B b x <;> simp only [hx,kx,Bool.false_eq_true,
      ↓reduceIte] at h
    · exact .inl h
    · exact .inr (.inl h)
    · exact .inr (.inr (.inl h))
    · rw [f.assoc,f.comm b a] at h
      exact .inr (.inr (.inr h))
  have hit : ∃ y, f.B (clearPair f a b x) y = true := by
    apply Classical.byContradiction
    intro no
    exact n fun y => Bool.eq_false_iff.mpr fun p => no ⟨y,p⟩
  obtain ⟨y,hy⟩ := hit
  obtain ⟨p,q⟩ := cleared ab y
  have r := (dual f a b x y).trans hy
  refine ⟨clearPair f a b y,p,q,r,⟨shift_class f m _,?_,?_⟩,?_⟩
  · simp [shift,Delta,p]
  · simp [shift,Delta,q]
  · simp [shift,Delta,r]

theorem determined {l : V → Bool} (m : Additive l) {a b : V} (ab : f.B a b = true)
    (x : V) : (∀ u, Agrees f a b l u → u x = l x) ↔ Inside f a b x := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro out
    obtain ⟨t,_,_,_,a',n⟩ := ambiguity m ab out
    exact n (h _ a')
  · rintro (r|r|r|r) u ⟨⟨k,e⟩,s,t⟩
    · exact e _ r
    · have d := e _ r
      rw [k,m,s] at d
      simpa using d
    · have d := e _ r
      rw [k,m,t] at d
      simpa using d
    · have d := e _ r
      rw [k,m,k,m,s,t] at d
      simpa using d

def Extra (f : Form V) (e : A → V) (l : V → Bool) :=
  Additive l ∧ Through f e l (S f e) ∧ ¬Through f e l (fun _ => True)

theorem alternatives (span : Spans e) {l : V → Bool} (a : Extra f e l)
    {u v x : V} (pos : f.B u v = true) (out : ¬ Inside f u v x) :
    ∃ t, Agrees f u v l (shift f l t) ∧ Extra f e (shift f l t) ∧ shift f l t x ≠ l x := by
  obtain ⟨t,_,_,_,same,n⟩ := ambiguity a.1 pos out
  refine ⟨t,same,⟨same.1.1,shift_through span a.2.1 t,?_⟩,n⟩
  intro old
  apply a.2.2
  exact (on_queries f span a.1).mpr fun r h =>
    (same.1.2 r h).symm.trans ((on_queries f span same.1.1).mp old r h)

/-- If a marked attainable actor misses the two anchors, its turn fixes
them and changes the marking at every item it meets. -/
theorem moving {l : V → Bool} (m : Additive l) {a b t x : V}
    (g : S f e t) (p : f.B a t = false) (q : f.B b t = false)
    (z : l t = true) (h : f.B x t = true) :
    ∃ w, run f e w a = a ∧ run f e w b = b ∧ l (run f e w x) ≠ l x := by
  obtain ⟨w,d⟩ := generated g
  refine ⟨w,?_,?_,?_⟩
  · rw [d,turn,p]; rfl
  · rw [d,turn,q]; rfl
  · rw [d,changed f m]; exact ⟨h,z⟩

/-! The complete positive start on five names has an extra label fixed
by the whole stabilizer of any two distinct starting items. -/
namespace Five
abbrev I := Fin 5
variable {s : I → V}
def Complete (f : Form V) (s : I → V) := ∀ i j, f.B (s i) (s j) = true ↔ i ≠ j

private theorem hit (c : Complete f s) (i j k : I)
    (p : f.B (s i+s j) (s k) = true) : i = k ∨ j = k := by
  by_cases a : i = k
  · exact .inl a
  by_cases b : j = k
  · exact .inr b
  rw [f.linear,(c i k).mpr a,(c j k).mpr b] at p
  cases p

private theorem shape (c : Complete f s) {x : V} (h : S f s x) :
    (∃ i, x = s i) ∨ ∃ i j, x = s i+s j := by
  obtain ⟨i,w,rfl⟩ := union_orbits.mp h
  rw [← List.reverse_reverse w]
  generalize w.reverse = z
  induction z with
  | nil => exact .inl ⟨i,rfl⟩
  | cons k u ih =>
    rw [List.reverse_cons,Orbit.append,run,run,turn]
    split
    next a =>
      rcases ih with ⟨j,e⟩|⟨j,t,e⟩
      · exact .inr ⟨j,k,by rw [e]⟩
      rw [e] at a ⊢
      rcases hit c j t k a with rfl|rfl
      · exact .inl ⟨t,by rw [f.comm (s j),cancel f]⟩
      · exact .inl ⟨j,cancel f _ _⟩
    next => exact ih

private theorem separate (c : Complete f s) (i j k : I) :
    profile f s (s i) ≠ profile f s (s j+s k) := by
  have spare : ∀ a b d : I, ∃ t : I, a ≠ t ∧ b ≠ t ∧ d ≠ t := by decide
  obtain ⟨t,u,v,w⟩ := spare i j k
  intro h
  have m : f.B (s i) (s t) = f.B (s j+s k) (s t) := congrFun h t
  rw [f.linear,(c i t).mpr u,(c j t).mpr v,(c k t).mpr w] at m
  cases m

variable {l : V → Bool}

theorem extra (c : Complete f s) (m : Additive l) (on : ∀ i, l (s i) = true) :
    Extra f s l := by
  have single (x) (h : S f s x) : l x = true ↔ ∃ i, profile f s x = profile f s (s i) := by
    rcases shape c h with ⟨i,rfl⟩|⟨i,j,rfl⟩
    · exact ⟨fun _ => ⟨i,rfl⟩,fun _ => on i⟩
    · rw [m,on,on]
      constructor
      · intro e; cases e
      · rintro ⟨k,p⟩; exact (separate c k i j p.symm).elim
  refine ⟨m,factor.mpr ?_,?_⟩
  · intro x y hx hy p
    apply Bool.eq_iff_iff.mpr
    rw [single _ hx,single _ hy,p]
  · intro h
    let r := s 0 + s 1 + s 2 + s 3 + s 4
    have t (i j : I) : f.B (s i) (s j) = decide (i ≠ j) := by apply Bool.eq_iff_iff.mpr; simp [c i j]
    have same : profile f s r = profile f s 0 := by
      funext j
      unfold profile r
      simp only [f.linear,t,empty f]
      revert j; decide
    have u := factor.mp h _ _ trivial trivial same
    have z := m 0 0
    rw [f.zero,Bool.xor_self] at z
    unfold r at u
    unfold Additive at m
    simp only [m,on,z] at u
    cases u

theorem formula (c : Complete f s) (m : Additive l) (on : ∀ i, l (s i) = true)
    {a b : I} (ne : a ≠ b) {x : V} (h : S f s x) :
    l x = true ↔ x = s a ∨ x = s b ∨
      (x ≠ s a+s b ∧ f.B x (s a) = true ∧ f.B x (s b) = true) := by
  rcases shape c h with ⟨i,rfl⟩|⟨i,j,rfl⟩
  · refine ⟨fun _ => ?_,fun _ => on i⟩
    by_cases ia : i = a
    · exact .inl (congrArg s ia)
    by_cases ib : i = b
    · exact .inr (.inl (congrArg s ib))
    exact .inr (.inr ⟨fun d => separate c i a b (congrArg _ d),
      (c _ _).mpr ia,(c _ _).mpr ib⟩)
  · rw [m,on,on]
    constructor
    · intro e; cases e
    · rintro (p|p|⟨q,u,v⟩)
      · exact (separate c a i j (congrArg _ p.symm)).elim
      · exact (separate c b i j (congrArg _ p.symm)).elim
      exfalso
      rcases hit c i j a u with rfl|rfl <;> rcases hit c i j b v with rfl|rfl
      · exact ne rfl
      · exact q rfl
      · exact q (f.comm _ _)
      · exact ne rfl

/-- Any injective symmetry preserving the two anchors, their product,
and their comparison tests preserves this marking. -/
theorem fixed (c : Complete f s) (m : Additive l) (on : ∀ i, l (s i) = true)
    {a b : I} (ne : a ≠ b) {x : V} (h : S f s x)
    (w : List I) (p : run f s w (s a) = s a) (q : run f s w (s b) = s b) :
    l (run f s w x) = l x := by
  have sum (y z : V) : run f s w (y+z) = run f s w y + run f s w z := by
    clear p q
    induction w generalizing y z with
    | nil => rfl
    | cons i w ih => rw [run,additive f,ih,run,run]
  have atFixed (y : V) (j : run f s w y = y) :
      (run f s w x = y ↔ x = y) ∧ f.B (run f s w x) y = f.B x y := by
    constructor
    · refine ⟨fun k => ?_,fun k => by rw [k,j]⟩
      have d := congrArg (run f s w.reverse) (k.trans j.symm)
      rwa [undo,undo] at d
    · exact (congrArg (f.B (run f s w x)) j.symm).trans (word_pair f s w x y)
  have r := atFixed (s a+s b) (by rw [sum,p,q])
  apply Bool.eq_iff_iff.mpr
  rw [formula c m on ne (stable w h),formula c m on ne h]
  simp only [(atFixed _ p).1,(atFixed _ q).1,Ne,r.1,(atFixed _ p).2,(atFixed _ q).2]

theorem counterexample (c : Complete f s) (free : Free s) :
    Connected f s ∧ ∃ l, Extra f s l ∧ ∀ a b : I, a ≠ b →
      ∀ w, run f s w (s a) = s a → run f s w (s b) = s b →
        ∀ x, S f s x → l (run f s w x) = l x := by
  obtain ⟨l,m,on⟩ := free (fun _ => true)
  refine ⟨?_,l,extra c m on,fun _ _ ne w p q _ h => fixed c m on ne h w p q⟩
  intro i j
  by_cases h : i = j
  · subst j; exact .here
  · exact .next .here ((c i j).mpr h)

end Five

#print axioms constant
#print axioms zero
#print axioms changed
#print axioms shift_class
#print axioms shift_through
#print axioms ambiguity
#print axioms determined
#print axioms alternatives
#print axioms moving
#print axioms Five.extra
#print axioms Five.formula
#print axioms Five.fixed
#print axioms Five.counterexample
end Symmetry
