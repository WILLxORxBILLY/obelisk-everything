import Init

/-! Positive closure, words in the starting turns, and translation fibres.
All sets are predicates. The seed type and parity space may be infinite. -/
namespace Orbit
set_option autoImplicit false

structure Form (V : Type) [Add V] [Zero V] where
  B : V → V → Bool
  comm : ∀ x y : V, x + y = y + x
  assoc : ∀ x y z : V, x + y + z = x + (y + z)
  zero : ∀ x : V, x + 0 = x
  twice : ∀ x : V, x + x = 0
  diag : ∀ x, B x x = false
  sym : ∀ x y, B x y = B y x
  linear : ∀ x y z, B (x + y) z = (B x z ^^ B y z)

variable {A V : Type} [Add V] [Zero V] (f : Form V)

include f in
theorem cancel (x y : V) : x + y + y = x := by
  rw [f.assoc,f.twice,f.zero]

include f in
theorem remove (x y : V) : x + (x + y) = y := by
  rw [f.comm x (x + y),f.comm x y,cancel f]

theorem right (x y z : V) : f.B x (y + z) = (f.B x y ^^ f.B x z) := by
  rw [f.sym,f.linear,f.sym y x,f.sym z x]

theorem empty (x : V) : f.B 0 x = false := by
  rw [← f.twice x,f.linear,f.diag]; rfl

def turn (a x : V) := if f.B x a then x + a else x

theorem involution (a x : V) : turn f a (turn f a x) = x := by
  unfold turn
  cases h : f.B x a <;> simp [f.linear,h,f.diag,cancel f]

theorem additive (a x y : V) :
    turn f a (x + y) = turn f a x + turn f a y := by
  unfold turn
  rw [f.linear]
  cases f.B x a <;> cases f.B y a
  · rfl
  · exact f.assoc x y a
  · change x + y + a = x + a + y
    rw [f.assoc,f.comm y a,f.assoc]
  · change x + y = x + a + (y + a)
    rw [f.assoc x a,f.comm y a,remove f]

theorem preserves (a x y : V) : f.B (turn f a x) (turn f a y) = f.B x y := by
  unfold turn
  cases h : f.B x a <;> cases k : f.B y a <;>
    simp [f.linear,right f,f.sym a y,h,k,f.diag]

theorem conjugate (a b x : V) :
    turn f (turn f a b) x = turn f a (turn f b (turn f a x)) := by
  have move (y : V) : turn f (turn f a b) (turn f a y) = turn f a (turn f b y) := by
    have e := preserves f a y b
    by_cases h : f.B y b = true
    · rw [show turn f (turn f a b) (turn f a y) = turn f a y + turn f a b
            from ite_eq_left (e.trans h),
          show turn f b y = y + b from ite_eq_left h,additive f]
    · rw [show turn f (turn f a b) (turn f a y) = turn f a y
            from ite_eq_right (fun p => h (e.symm.trans p)),
          show turn f b y = y from ite_eq_right h]
  have e := move (turn f a x)
  rw [involution f] at e
  exact e

variable (seed : A → V)

/-- Exactly the finitary positive-pair closure, including the starting items. -/
inductive S : V → Prop where
  | start (i : A) : S (seed i)
  | fire {x y : V} : S x → S y → f.B x y = true → S (x + y)

/-- Letters are applied from left to right. -/
def run : List A → V → V
  | [], x => x
  | i :: w, x => run w (turn f (seed i) x)

theorem append (u v : List A) (x : V) :
    run f seed (u ++ v) x = run f seed v (run f seed u x) := by
  induction u generalizing x with
  | nil => rfl
  | cons i u ih => rw [List.cons_append,run,run,ih]

theorem undo (w : List A) (x : V) :
    run f seed w.reverse (run f seed w x) = x := by
  induction w generalizing x with
  | nil => rfl
  | cons i w ih =>
    rw [run,List.reverse_cons,append,ih,run,run,involution f]

theorem word_pair (w : List A) (x y : V) :
    f.B (run f seed w x) (run f seed w y) = f.B x y := by
  induction w generalizing x y with
  | nil => rfl
  | cons i w ih => rw [run,run,ih,preserves f]

variable {f seed}

/-- Every turn of an attainable item is already a word in the seed turns. -/
theorem generated {x : V} (h : S f seed x) :
    ∃ w : List A, ∀ v, run f seed w v = turn f x v := by
  induction h with
  | start i => exact ⟨[i],fun _ => rfl⟩
  | @fire x y _ _ edge a b =>
    obtain ⟨u,hu⟩ := a
    obtain ⟨v,hv⟩ := b
    refine ⟨v ++ u ++ v,?_⟩
    intro t
    rw [append,append,hv,hu,hv,← conjugate,show turn f y x = x + y from ite_eq_left edge]

theorem stable (w : List A) {x : V} (h : S f seed x) : S f seed (run f seed w x) := by
  induction w generalizing x with
  | nil => exact h
  | cons i w ih =>
    apply ih
    unfold turn
    split
    · exact .fire h (.start i) (by assumption)
    · exact h

theorem union_orbits {x : V} :
    S f seed x ↔ ∃ (i : A) (w : List A), run f seed w (seed i) = x := by
  constructor
  · intro h
    induction h with
    | start i => exact ⟨i,[],rfl⟩
    | @fire x y _ hy edge a _ =>
      obtain ⟨i,u,e⟩ := a
      obtain ⟨v,hv⟩ := generated hy
      exact ⟨i,u ++ v,by rw [append,e,hv]; exact ite_eq_left edge⟩
  · rintro ⟨i,w,rfl⟩
    exact stable w (.start i)

inductive Path {I : Type} (edge : I → I → Prop) (i : I) : I → Prop where
  | here : Path edge i i
  | next {j k : I} : Path edge i j → edge j k → Path edge i k

def Connected (f : Form V) (seed : A → V) :=
  ∀ i j, Path (fun a b => f.B (seed a) (seed b) = true) i j

theorem along (c : Connected f seed) (i j : A) :
    ∃ w : List A, run f seed w (seed i) = seed j := by
  induction c i j with
  | here => exact ⟨[],rfl⟩
  | @next a b _ h ih =>
    obtain ⟨w,hw⟩ := ih
    refine ⟨w ++ [b,a],?_⟩
    have k : f.B (seed a + seed b) (seed a) = true := by
      rw [f.linear,f.diag,f.sym (seed b),h]; rfl
    rw [append,hw,run,run,run,
      show turn f (seed b) (seed a) = seed a + seed b from ite_eq_left h,
      show turn f (seed a) (seed a + seed b) = seed a + seed b + seed a from ite_eq_left k,
      f.comm (seed a + seed b),remove f]

theorem one_orbit (c : Connected f seed) (i : A) (x : V) :
    S f seed x ↔ ∃ w : List A, run f seed w (seed i) = x := by
  constructor
  · intro h
    obtain ⟨j,v,e⟩ := union_orbits.mp h
    obtain ⟨u,a⟩ := along c i j
    exact ⟨u ++ v,by rw [append,a,e]⟩
  · rintro ⟨w,rfl⟩; exact stable w (.start i)

theorem transitive (c : Connected f seed) {x y : V} (a : S f seed x) (b : S f seed y) :
    ∃ w : List A, run f seed w x = y := by
  obtain ⟨i,u,rfl⟩ := union_orbits.mp a
  obtain ⟨v,e⟩ := (one_orbit c i _).mp b
  exact ⟨u.reverse ++ v,by rw [append,undo,e]⟩

theorem graph (c : Connected f seed) {x y : V} (a : S f seed x) (b : S f seed y) :
    Path (fun u v => S f seed u ∧ S f seed v ∧ f.B u v = true) x y := by
  obtain ⟨w,rfl⟩ := transitive c a b
  clear b
  have walk (u : V) (p : Path (fun s t => S f seed s ∧ S f seed t ∧ f.B s t = true) x u)
      (g : S f seed u) (v : List A) :
      Path (fun s t => S f seed s ∧ S f seed t ∧ f.B s t = true) x (run f seed v u) := by
    induction v generalizing u with
    | nil => exact p
    | cons i v ih =>
      rw [run,turn]
      split
      next e =>
        have r := S.fire g (.start i) e
        exact ih _ (.next p ⟨g,r,by rw [right f,f.diag,e]; rfl⟩) r
      next => exact ih _ p g
  exact walk x .here a w

/-- When the start is connected with an edge, even the seeds have positive
product representatives. -/
theorem remade (c : Connected f seed) (edge : ∃ i j, f.B (seed i) (seed j) = true)
    {x : V} (h : S f seed x) :
    ∃ u v, S f seed u ∧ S f seed v ∧ f.B u v = true ∧ u + v = x := by
  cases h with
  | fire a b p => exact ⟨_,_,a,b,p,rfl⟩
  | start i =>
    obtain ⟨a,b,k⟩ := edge
    have neighbor : ∃ j, f.B (seed i) (seed j) = true := by
      cases c a i with
      | here => exact ⟨b,k⟩
      | @next u _ _ e => exact ⟨u,(f.sym _ _).trans e⟩
    obtain ⟨j,t⟩ := neighbor
    exact ⟨_,_,.fire (.start i) (.start j) t,.start j,by rw [f.linear,t,f.diag]; rfl,
      cancel f _ _⟩

def R (f : Form V) (r : V) := ∀ x, f.B r x = false

theorem not_radical (c : Connected f seed) (edge : ∃ i j, f.B (seed i) (seed j) = true)
    {x : V} (h : S f seed x) : ¬ R f x := by
  obtain ⟨u,v,_,_,p,rfl⟩ := remade c edge h
  intro rad
  have e := rad v
  rw [f.linear,p,f.diag] at e
  cases e

/-- A radical translation commutes with any word. -/
theorem translation {r : V} (rad : R f r) (seed : A → V) (w : List A) (x : V) :
    run f seed w (x + r) = run f seed w x + r := by
  induction w generalizing x with
  | nil => rfl
  | cons i w ih =>
    have e : turn f (seed i) r = r := by rw [turn,rad]; rfl
    rw [run,run,additive f,e,ih]

theorem fixed {r : V} (rad : R f r) (seed : A → V) (w : List A) :
    run f seed w r = r := by
  induction w with
  | nil => rfl
  | cons i w ih =>
    have e : turn f (seed i) r = r := by rw [turn,rad]; rfl
    rw [run,e,ih]

def H (f : Form V) (seed : A → V) (r : V) :=
  R f r ∧ ∀ x, S f seed (x + r) ↔ S f seed x

theorem subspace (f : Form V) (seed : A → V) :
    H f seed 0 ∧ ∀ r t, H f seed r → H f seed t → H f seed (r + t) := by
  refine ⟨⟨empty f,fun x => by rw [f.zero]⟩,?_⟩
  intro r t hr ht
  refine ⟨fun x => by rw [f.linear,hr.1,ht.1]; rfl,?_⟩
  intro x
  rw [← f.assoc,ht.2,hr.2]

/-- One witness of the translation suffices for every attainable parity. -/
theorem stabilizer (c : Connected f seed) {s : V} (a : S f seed s) (r : V) :
    H f seed r ↔ R f r ∧ S f seed (s + r) := by
  constructor
  · exact fun h => ⟨h.1,(h.2 _).mpr a⟩
  · rintro ⟨rad,b⟩
    have forward (t : V) (g : S f seed t) : S f seed (t + r) := by
      obtain ⟨w,rfl⟩ := transitive c a g
      rw [← translation rad]
      exact stable w b
    refine ⟨rad,fun x => ⟨?_,forward x⟩⟩
    intro h
    have d := forward _ h
    rw [cancel f] at d
    exact d

theorem loops (c : Connected f seed) (i : A) (r : V) :
    H f seed r ↔ R f r ∧ ∃ w, run f seed w (seed i) = seed i + r := by
  rw [stabilizer c (.start i),one_orbit c i]

/-- No closure hypothesis on K is needed for this set equality. -/
theorem fibre (c : Connected f seed) {s : V} (a : S f seed s)
    {K : V → Prop} (sub : ∀ r, K r → R f r) (t : V) :
    S f seed t ∧ K (s + t) ↔ K (s + t) ∧ H f seed (s + t) := by
  rw [stabilizer c a,remove f]
  exact ⟨fun h => ⟨h.2,sub _ h.2,h.1⟩,fun h => ⟨h.2.2,h.1⟩⟩

/-- No choice of quadratic refinement is needed for the orbit and fibre results. -/
structure Charge (f : Form V) (seed : A → V) (q : V → Bool) : Prop where
  start : ∀ i, q (seed i) = true
  polar : ∀ x y, q (x + y) = (q x ^^ q y ^^ f.B x y)

def R0 (f : Form V) (q : V → Bool) (r : V) := R f r ∧ q r = false

variable {q : V → Bool}

theorem charged (z : Charge f seed q) {x : V} (a : S f seed x) : q x = true := by
  induction a with
  | start i => exact z.start i
  | fire _ _ h u v => rw [z.polar,u,v,h]; rfl

theorem neutral (z : Charge f seed q) {s : V} (a : S f seed s)
    {r : V} (h : H f seed r) : R0 f q r := by
  have e := charged z ((h.2 s).mpr a)
  rw [z.polar,charged z a,f.sym,h.1] at e
  exact ⟨h.1,by cases b : q r <;> rw [b] at e <;> first | rfl | cases e⟩

theorem charged_fibre (z : Charge f seed q) {s : V} (a : S f seed s) (t : V) :
    q t = true ∧ R f (s + t) ↔ R0 f q (s + t) := by
  have e (h : R f (s + t)) : f.B s t = false := by
    have p := h t
    rw [f.linear,f.diag] at p
    exact (Bool.xor_false _).symm.trans p
  constructor
  · rintro ⟨b,r⟩
    exact ⟨r,by rw [z.polar,charged z a,b,e r]; rfl⟩
  · rintro ⟨r,w⟩
    rw [z.polar,charged z a,e r] at w
    refine ⟨?_,r⟩
    cases b : q t <;> rw [b] at w <;> first | rfl | cases w

/-- The span and row interface for starting positions. -/
def total (seed : A → V) : List A → V
  | [] => 0
  | i :: w => seed i + total seed w

def Spans (seed : A → V) := ∀ x, ∃ w, total seed w = x
def profile (f : Form V) (seed : A → V) (x : V) (i : A) := f.B x (seed i)

theorem profile_iff (f : Form V) (span : Spans seed) (x y : V) :
    profile f seed x = profile f seed y ↔ R f (x + y) := by
  constructor
  · intro same t
    obtain ⟨w,rfl⟩ := span t
    induction w with
    | nil => rw [total,f.sym,empty f]
    | cons i w ih =>
      have e : f.B x (seed i) = f.B y (seed i) := congrFun same i
      rw [total,right f,ih,f.linear,e,Bool.xor_self]; rfl
  · intro h
    funext i
    have e := h (seed i)
    rw [f.linear] at e
    unfold profile
    simpa using e

theorem profile_fibre (c : Connected f seed) (span : Spans seed)
    {s : V} (a : S f seed s) (t : V) :
    S f seed t ∧ profile f seed s = profile f seed t ↔ H f seed (s + t) := by
  rw [profile_iff f span,stabilizer c a,remove f,and_comm]

/-- Exact finite size, expressed by a duplicate-free exhaustive list. -/
def Counts (P : V → Prop) (n : Nat) :=
  ∃ l : List V, l.Nodup ∧ l.length = n ∧ ∀ v, v ∈ l ↔ P v

private theorem count_map (f : Form V) (s : V) {P U : V → Prop} {n : Nat}
    (shift : ∀ t, P t ↔ U (s + t)) (p : Counts P n) : Counts U n := by
  obtain ⟨l,nd,len,all⟩ := p
  refine ⟨l.map (s + ·),?_,by rw [List.length_map,len],?_⟩
  · unfold List.Nodup at *
    rw [List.pairwise_map]
    refine nd.imp fun {a b} ne eq => ne ?_
    have h := congrArg (s + ·) eq
    rw [remove f,remove f] at h
    exact h
  · intro v
    rw [List.mem_map]
    constructor
    · rintro ⟨x,hx,rfl⟩
      exact (shift x).mp ((all x).mp hx)
    · intro h
      exact ⟨s + v,(all _).mpr ((shift _).mpr (by rw [remove f]; exact h)),remove f _ _⟩

theorem count_iff (f : Form V) (s : V) {P U : V → Prop}
    (shift : ∀ t, P t ↔ U (s + t)) (n : Nat) : Counts P n ↔ Counts U n := by
  refine ⟨count_map f s shift,count_map f s ?_⟩
  intro t
  rw [shift,remove f]

theorem uniform (c : Connected f seed) {s : V} (a : S f seed s)
    {K : V → Prop} (sub : ∀ r, K r → R f r) (n : Nat) :
    Counts (fun t => S f seed t ∧ K (s + t)) n ↔ Counts (fun r => K r ∧ H f seed r) n :=
  count_iff f s (fibre c a sub) n

theorem profile_count (c : Connected f seed) (span : Spans seed)
    {s : V} (a : S f seed s) (n : Nat) :
    Counts (fun t => S f seed t ∧ profile f seed s = profile f seed t) n ↔
      Counts (H f seed) n :=
  count_iff f s (profile_fibre c span a) n

theorem charged_count (z : Charge f seed q) (span : Spans seed)
    {s : V} (a : S f seed s) (n : Nat) :
    Counts (fun t => q t = true ∧ profile f seed s = profile f seed t) n ↔ Counts (R0 f q) n :=
  count_iff f s (by intro t; rw [profile_iff f span]; exact charged_fibre z a t) n

theorem charge_unique (span : Spans seed) (z : Charge f seed q)
    {p : V → Bool} (d : Charge f seed p) : q = p := by
  funext x
  obtain ⟨w,rfl⟩ := span x
  induction w with
  | nil =>
    have zero (u : V → Bool) (h : Charge f seed u) : u 0 = false := by
      have e := h.polar 0 0
      rw [f.zero,Bool.xor_self,f.diag] at e
      exact e
    rw [total,zero _ z,zero _ d]
  | cons i w ih => rw [total,z.polar,d.polar,z.start,d.start,ih]

theorem charge_descends (span : Spans seed) (z : Charge f seed q) :
    (∀ x y, profile f seed x = profile f seed y → q x = q y) ↔
      ∀ r, R f r → R0 f q r := by
  constructor
  · intro agree r rad
    have e := agree r 0 ((profile_iff f span r 0).mpr (by rw [f.zero]; exact rad))
    have d := z.polar 0 0
    rw [f.zero,Bool.xor_self,f.diag] at d
    exact ⟨rad,e.trans d⟩
  · intro h x y e
    have a := (profile_iff f span x y).mp e
    have b := a y
    rw [f.linear,f.diag,Bool.xor_false] at b
    have t := (h _ a).2
    rw [z.polar,b,Bool.xor_false] at t
    simpa using t

theorem toggle (z : Charge f seed q) {r : V} (rad : R f r) (one : q r = true) (x : V) :
    profile f seed (x + r) = profile f seed x ∧ q (x + r) = (! q x) := by
  constructor
  · funext i
    unfold profile
    rw [f.linear,rad,Bool.xor_false]
  · rw [z.polar,f.sym,rad,one,Bool.xor_false]
    cases q x <;> rfl

#print axioms involution
#print axioms additive
#print axioms preserves
#print axioms conjugate
#print axioms undo
#print axioms word_pair
#print axioms generated
#print axioms stable
#print axioms union_orbits
#print axioms one_orbit
#print axioms transitive
#print axioms graph
#print axioms remade
#print axioms not_radical
#print axioms translation
#print axioms fixed
#print axioms subspace
#print axioms stabilizer
#print axioms loops
#print axioms fibre
#print axioms charged
#print axioms neutral
#print axioms charged_fibre
#print axioms profile_iff
#print axioms profile_fibre
#print axioms uniform
#print axioms profile_count
#print axioms charged_count
#print axioms charge_unique
#print axioms charge_descends
#print axioms toggle
end Orbit
