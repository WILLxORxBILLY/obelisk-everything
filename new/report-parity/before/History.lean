import ByDepth

/-! Finite tests on the original ordered construction trees, for arbitrary starts.
A test reads a tree after construction. It does not choose which acts occur. -/
namespace History
open ByDepth
set_option autoImplicit false

/-- The starting *positions* may be read separately, even for equal meanings. -/
structure Reader (S : Type) where
  seed : Nat → S
  join : S → S → S

variable {S V : Type}

def Reader.read (r : Reader S) : Item → S
  | .start i => r.seed i
  | .made x y => r.join (r.read x) (r.read y)

variable [Inhabited V] (add : V → V → V) (B : V → V → Bool) (first : List V)

abbrev Legal := {w : Item // Good add B first w}

/-- Obligations only at available positions and legal products. -/
def Extends (r : Reader S) (f : Legal add B first → S) :=
  (∀ i (hi : i < first.length), f ⟨.start i,hi⟩ = r.seed i) ∧
  (∀ x y (hx : Good add B first x) (hy : Good add B first y)
    (a : B (mean add first x) (mean add first y) = true),
    f ⟨.made x y,hx,hy,a⟩ = r.join (f ⟨x,hx⟩) (f ⟨y,hy⟩))

theorem initial (r : Reader S) :
    ∃ f : Legal add B first → S, Extends add B first r f ∧
      ∀ g, Extends add B first r g → g = f := by
  refine ⟨fun w => r.read w.val,⟨fun _ _ => rfl,fun _ _ _ _ _ => rfl⟩,?_⟩
  intro g hg
  funext w
  obtain ⟨w,hw⟩ := w
  change g ⟨w,hw⟩ = r.read w
  induction w with
  | start i => exact hg.1 i hw
  | made x y a b =>
    rw [hg.2 x y hw.1 hw.2.1 hw.2.2,a,b,Reader.read]

/-- All occurrences, with the item itself first. -/
def parts : Item → List Item
  | .start i => [.start i]
  | .made x y => .made x y :: (parts x ++ parts y)

private theorem self_part (w : Item) : w ∈ parts w := by
  cases w <;> exact List.mem_cons_self _ _

private theorem inherit_part {w x y : Item} (h : Item.made x y ∈ parts w) :
    x ∈ parts w ∧ y ∈ parts w := by
  induction w with
  | start => simp [parts] at h
  | made a b ha hb =>
    simp only [parts,List.mem_cons,List.mem_append] at h ⊢
    rcases h with e|e|e
    · cases e
      exact ⟨.inr (.inl (self_part _)),.inr (.inr (self_part _))⟩
    · exact ⟨.inr (.inl (ha e).1),.inr (.inl (ha e).2)⟩
    · exact ⟨.inr (.inr (hb e).1),.inr (.inr (hb e).2)⟩

def pool (Q : List Item) := Q.flatMap parts

/-- Membership is a proposition, so duplicate occurrences do not duplicate states. -/
abbrev Part (Q : List Item) := {w : Item // w ∈ pool Q}

variable {Q : List Item}
private theorem included {x : Item} (h : x ∈ Q) : x ∈ pool Q :=
  List.mem_flatMap.mpr ⟨x,h,self_part _⟩

private theorem closed {x y : Item} (h : Item.made x y ∈ pool Q) :
    x ∈ pool Q ∧ y ∈ pool Q := by
  obtain ⟨w,hw,e⟩ := List.mem_flatMap.mp h
  exact ⟨List.mem_flatMap.mpr ⟨w,hw,(inherit_part e).1⟩,
         List.mem_flatMap.mpr ⟨w,hw,(inherit_part e).2⟩⟩

def mark (Q : List Item) (w : Item) : Option (Part Q) :=
  if h : w ∈ pool Q then some ⟨w,h⟩ else none

def probe (Q : List Item) : Reader (Option (Part Q)) where
  seed i := mark Q (.start i)
  join
    | some x, some y => mark Q (.made x.val y.val)
    | _, _ => none

theorem probe_read (Q : List Item) (w : Item) : (probe Q).read w = mark Q w := by
  induction w with
  | start => rfl
  | made x y a b =>
    rw [Reader.read,a,b]
    by_cases u : x ∈ pool Q
    · by_cases v : y ∈ pool Q
      · unfold mark; rw [dif_pos u,dif_pos v]; rfl
      · have e : Item.made x y ∉ pool Q := fun h => v (closed h).2
        unfold mark; rw [dif_pos u,dif_neg v,dif_neg e]; rfl
    · have e : Item.made x y ∉ pool Q := fun h => u (closed h).1
      unfold mark; rw [dif_neg u,dif_neg e]; rfl

theorem probe_exact {x : Item} (h : x ∈ pool Q) (y : Item) :
    (probe Q).read x = (probe Q).read y ↔ x = y := by
  rw [probe_read,probe_read]
  by_cases e : y ∈ pool Q
  · simp [mark,h,e]
  · have ne : x ≠ y := fun p => e (p ▸ h)
    simp [mark,h,e,ne]

def Listed (S : Type) := ∃ l : List S, ∀ s, s ∈ l

private theorem option_list (l : List S) : Listed (Option {s : S // s ∈ l}) := by
  refine ⟨none :: l.attach.map some,?_⟩
  intro x
  cases x with
  | none => exact List.mem_cons_self _ _
  | some w => exact List.mem_cons_of_mem _ (List.mem_map_of_mem _ (List.mem_attach _ w))

theorem probe_finite (Q : List Item) : Listed (Option (Part Q)) :=
  option_list (pool Q)

/-- One finite reader for each query, even if meanings themselves are infinite. -/
theorem finite_identity (x y : Item) :
    (∀ (S : Type) (_ : Listed S) (r : Reader S), r.read x = r.read y) ↔ x = y := by
  constructor
  · intro h
    exact (probe_exact (included (List.mem_cons_self x [])) y).mp
      (h _ (probe_finite [x]) (probe [x]))
  · rintro rfl _ _ _; rfl

theorem run_test (h : Nat → Item × Item) (run : Run add B first h)
    (complete : Complete add B first h) (x : Item) :
    (∃ t w, present first h t w ∧ (probe [x]).read w = (probe [x]).read x) ↔
      Good add B first x := by
  rw [← same_in_every_order h run complete]
  constructor
  · rintro ⟨t,w,p,e⟩
    rw [(probe_exact (included (List.mem_cons_self x [])) w).mp e.symm]
    exact ⟨t,p⟩
  · rintro ⟨t,p⟩; exact ⟨t,x,p,rfl⟩

/-! If the reading must also determine meaning, legality is stable under
replacement by a tree of the same reading. This gives a sharp converse. -/

def Keeps (r : Reader S) :=
  ∀ x y, Good add B first x → Good add B first y →
    r.read x = r.read y → mean add first x = mean add first y

def Singles (r : Reader S) (x : Item) :=
  ∀ y, Good add B first y → r.read x = r.read y → x = y

def Answers (Q : List Item) (r : Reader S) :=
  ∀ x, x ∈ Q → Singles add B first r x

def Allowed (Q : List Item) := ∀ x, x ∈ Q → Good add B first x

variable {add B first}

private theorem descend {r : Reader S} (k : Keeps add B first r)
    {w : Item} (g : Good add B first w) (s : Singles add B first r w) :
    ∀ x, x ∈ parts w → Good add B first x ∧ Singles add B first r x := by
  induction w with
  | start i =>
    intro x old
    have e : x = .start i := by simpa [parts] using old
    subst x
    exact ⟨g,s⟩
  | made a b ha hb =>
    intro x old
    simp only [parts,List.mem_cons,List.mem_append] at old
    rcases old with e|e|e
    · subst x; exact ⟨g,s⟩
    · refine ha g.1 ?_ _ e
      intro y gy eq
      have m := k a y g.1 gy eq
      have fire : Good add B first (.made y b) :=
        ⟨gy,g.2.1,by rw [← m]; exact g.2.2⟩
      have l := s _ fire (by rw [Reader.read,Reader.read,eq])
      cases l
      rfl
    · refine hb g.2.1 ?_ _ e
      intro y gy eq
      have m := k b y g.2.1 gy eq
      have fire : Good add B first (.made a y) :=
        ⟨g.1,gy,by rw [← m]; exact g.2.2⟩
      have l := s _ fire (by rw [Reader.read,Reader.read,eq])
      cases l
      rfl

theorem required {r : Reader S} (valid : Allowed add B first Q)
    (k : Keeps add B first r) (a : Answers add B first Q r) {x : Item}
    (old : x ∈ pool Q) : Good add B first x ∧ Singles add B first r x := by
  obtain ⟨w,hw,e⟩ := List.mem_flatMap.mp old
  exact descend k (valid _ hw) (a _ hw) x e

variable (add first Q)

/-- Read the meaning along with the finite test. -/
def watch : Reader (V × Option (Part Q)) where
  seed i := (first.getD i default,(probe Q).seed i)
  join x y := (add x.1 y.1,(probe Q).join x.2 y.2)

theorem watch_read (x : Item) :
    (watch add first Q).read x = (mean add first x,mark Q x) := by
  rw [← probe_read]
  induction x with
  | start => rfl
  | made x y a b => rw [Reader.read,a,b]; rfl

variable {add first Q}

theorem watch_works :
    Keeps add B first (watch add first Q) ∧ Answers add B first Q (watch add first Q) := by
  constructor
  · intro x y _ _ e
    rw [watch_read,watch_read] at e
    exact congrArg Prod.fst e
  · intro x h y _ e
    rw [watch_read,watch_read] at e
    apply (probe_exact (included h) y).mp
    rw [probe_read,probe_read]
    exact congrArg Prod.snd e

/-- A reader answers the individual queries and keeps meaning exactly when
its identifications on legal trees are contained in those made by watch. -/
theorem coarsest (valid : Allowed add B first Q) (r : Reader S) :
    Keeps add B first r ∧ Answers add B first Q r ↔
      ∀ x y, Good add B first x → Good add B first y → r.read x = r.read y →
        (watch add first Q).read x = (watch add first Q).read y := by
  constructor
  · rintro ⟨k,a⟩ x y gx gy e
    rw [watch_read,watch_read,k x y gx gy e]
    by_cases u : x ∈ pool Q
    · rw [(required valid k a u).2 y gy e]
    by_cases v : y ∈ pool Q
    · rw [(required valid k a v).2 x gx e.symm]
    simp [mark,u,v]
  · intro h
    have both := watch_works (add := add) (B := B) (first := first) (Q := Q)
    exact ⟨fun x y gx gy e => both.1 x y gx gy (h _ _ gx gy e),
      fun x hx y gy e => both.2 x hx y gy (h _ _ (valid _ hx) gy e)⟩

variable (add B first)

def Reached (r : Reader S) (s : S) := ∃ x, Good add B first x ∧ r.read x = s

abbrev Image (r : Reader S) := {s : S // Reached add B first r s}

variable {add B first}

/-- The exact reached states. One per distinct subtree, plus one per
meaning that also occurs outside the pool. -/
theorem image (valid : Allowed add B first Q) (v : V) (p : Option (Part Q)) :
    Reached add B first (watch add first Q) (v,p) ↔
      match p with
      | some w => mean add first w.val = v
      | none => ∃ x, Good add B first x ∧ x ∉ pool Q ∧ mean add first x = v := by
  have both := watch_works (add := add) (B := B) (first := first) (Q := Q)
  cases p with
  | some w =>
    constructor
    · rintro ⟨x,_,e⟩
      rw [watch_read] at e
      have m : mean add first x = v := congrArg Prod.fst e
      have f : mark Q x = some w := congrArg Prod.snd e
      unfold mark at f
      split at f
      · have d : x = w.val := congrArg Subtype.val (Option.some.inj f)
        change mean add first w.val = v
        rw [← d]; exact m
      · cases f
    · intro m
      exact ⟨w.val,(required valid both.1 both.2 w.property).1,
        by rw [watch_read,m,mark,dif_pos w.property]⟩
  | none =>
    constructor
    · rintro ⟨x,g,e⟩
      rw [watch_read] at e
      refine ⟨x,g,?_,congrArg Prod.fst e⟩
      intro h
      rw [mark,dif_pos h] at e
      cases e
    · rintro ⟨x,g,h,e⟩
      exact ⟨x,g,by rw [watch_read,e,mark,dif_neg h]⟩

theorem minimum (valid : Allowed add B first Q) {r : Reader S}
    (k : Keeps add B first r) (a : Answers add B first Q r) :
    ∃ f : Image add B first (watch add first Q) → Image add B first r,
      ∀ s t, f s = f t → s = t := by
  let w := fun s : Image add B first (watch add first Q) => Classical.choose s.property
  have e (s : Image add B first (watch add first Q)) :
      Good add B first (w s) ∧ (watch add first Q).read (w s) = s.val :=
    Classical.choose_spec s.property
  refine ⟨fun s => ⟨r.read (w s),w s,(e s).1,rfl⟩,?_⟩
  intro s t eq
  have d := (coarsest valid r).mp ⟨k,a⟩ _ _ (e s).1 (e t).1 (congrArg Subtype.val eq)
  rw [(e s).2,(e t).2] at d
  exact Subtype.ext d

/-- Trim any reader to a supplied finite cover of its legal outputs.
The extra state handles arguments outside the legal domain. -/
private theorem trim (r : Reader S) (l : List S)
    (covers : ∀ x, Good add B first x → r.read x ∈ l) :
    ∃ (T : Type) (f : Reader T), Listed T ∧
      ∀ x y, Good add B first x → Good add B first y → f.read x = f.read y → r.read x = r.read y := by
  classical
  let T := Option {s : S // s ∈ l}
  let pack : S → T := fun s => if h : s ∈ l then some ⟨s,h⟩ else none
  let introState (i : Nat) := pack (r.seed i)
  let combine : T → T → T
    | some a, some b => pack (r.join a.val b.val)
    | _, _ => none
  let f : Reader T := ⟨introState,combine⟩
  have eval (x : Item) (g : Good add B first x) : f.read x = some ⟨r.read x,covers x g⟩ := by
    induction x with
    | start i =>
      change pack (r.read (.start i)) = _
      exact dif_pos (covers _ g)
    | made x y a b =>
      rw [Reader.read,a g.1,b g.2.1]
      change pack (r.read (.made x y)) = _
      exact dif_pos (covers _ g)
  refine ⟨T,f,option_list l,?_⟩
  intro x y gx gy e
  rw [eval x gx,eval y gy] at e
  exact congrArg Subtype.val (Option.some.inj e)

def FiniteMeanings (add : V → V → V) (B : V → V → Bool) (first : List V) :=
  ∃ l : List V, ∀ x, Good add B first x → mean add first x ∈ l

/-- No assumption on the size of the ambient type of meanings. -/
theorem finite_iff (valid : Allowed add B first Q) :
    FiniteMeanings add B first ↔ ∃ (S : Type) (r : Reader S), Listed S ∧
      Keeps add B first r ∧ Answers add B first Q r := by
  constructor
  · rintro ⟨l,covers⟩
    obtain ⟨p,all⟩ := probe_finite Q
    let states := l.flatMap fun v => p.map (Prod.mk v)
    have hit (x : Item) (g : Good add B first x) :
        (watch add first Q).read x ∈ states := by
      rw [watch_read]
      exact List.mem_flatMap.mpr ⟨_,covers x g,List.mem_map_of_mem _ (all _)⟩
    obtain ⟨S,r,fin,h⟩ := trim _ _ hit
    exact ⟨S,r,fin,(coarsest valid r).mpr h⟩
  · classical
    rintro ⟨S,r,⟨l,all⟩,k,_⟩
    let decode : S → V := fun s => if h : Reached add B first r s then
      mean add first (Classical.choose h) else default
    refine ⟨l.map decode,?_⟩
    intro x g
    refine List.mem_map.mpr ⟨r.read x,all _,?_⟩
    have h : Reached add B first r (r.read x) := ⟨x,g,rfl⟩
    dsimp [decode]
    rw [dif_pos h]
    exact k _ _ (Classical.choose_spec h).1 g (Classical.choose_spec h).2

theorem legal_identity (fin : FiniteMeanings add B first) {x y : Item}
    (gx : Good add B first x) (gy : Good add B first y) :
    (∀ (S : Type) (r : Reader S), Listed S → Keeps add B first r → r.read x = r.read y)
      ↔ x = y := by
  constructor
  · intro h
    have valid : Allowed add B first [x] := by
      intro z m
      have e : z = x := by simpa using m
      exact e.symm ▸ gx
    obtain ⟨S,r,f,k,a⟩ := (finite_iff valid).mp fin
    exact a x (List.mem_cons_self _ _) y gy (h S r f k)
  · rintro rfl _ _ _ _; rfl

private theorem below {x w : Item} (g : Good add B first w) (h : x ∈ parts w) :
    Good add B first x ∧ depth x ≤ depth w := by
  induction w with
  | start i =>
    have e : x = .start i := by simpa [parts] using h
    subst x
    exact ⟨g,Nat.le_refl _⟩
  | made a b ha hb =>
    simp only [parts,List.mem_cons,List.mem_append] at h
    rcases h with e|e|e
    · subst x; exact ⟨g,Nat.le_refl _⟩
    · obtain ⟨gx,hx⟩ := ha g.1 e
      exact ⟨gx,by rw [depth]; omega⟩
    · obtain ⟨gx,hx⟩ := hb g.2.1 e
      exact ⟨gx,by rw [depth]; omega⟩

theorem round_pool (d : Nat) (x : Item) :
    x ∈ pool (upTo add B first d) ↔ Good add B first x ∧ depth x ≤ d := by
  constructor
  · intro h
    obtain ⟨w,hw,e⟩ := List.mem_flatMap.mp h
    obtain ⟨gw,b⟩ := (upTo_iff _ _).mp hw
    obtain ⟨gx,c⟩ := below gw e
    exact ⟨gx,Nat.le_trans c b⟩
  · intro h; exact included ((upTo_iff _ _).mpr h)

/-- A single finite test for a whole round. On legal arguments its only
possible collisions between distinct trees are beyond the depth cut. -/
theorem round_probe (d : Nat) {x y : Item} (gx : Good add B first x)
    (gy : Good add B first y) :
    let r := probe (upTo add B first d)
    r.read x = r.read y ↔ x = y ∨ d < depth x ∧ d < depth y := by
  let q := upTo add B first d
  constructor
  · intro h
    by_cases a : x ∈ pool q
    · exact Or.inl ((probe_exact a y).mp h)
    by_cases b : y ∈ pool q
    · exact Or.inl ((probe_exact b x).mp h.symm).symm
    exact Or.inr ⟨Nat.lt_of_not_ge fun e => a ((round_pool d x).mpr ⟨gx,e⟩),
      Nat.lt_of_not_ge fun e => b ((round_pool d y).mpr ⟨gy,e⟩)⟩
  · rintro (rfl|⟨a,b⟩)
    · rfl
    have nx : x ∉ pool q := fun h => Nat.not_le_of_lt a ((round_pool d x).mp h).2
    have ny : y ∉ pool q := fun h => Nat.not_le_of_lt b ((round_pool d y).mp h).2
    change (probe q).read x = (probe q).read y
    rw [probe_read,probe_read]
    unfold mark
    rw [dif_neg nx,dif_neg ny]

#print axioms initial
#print axioms probe_read
#print axioms probe_exact
#print axioms probe_finite
#print axioms finite_identity
#print axioms run_test
#print axioms required
#print axioms watch_works
#print axioms coarsest
#print axioms image
#print axioms minimum
#print axioms finite_iff
#print axioms legal_identity
#print axioms round_pool
#print axioms round_probe
end History
