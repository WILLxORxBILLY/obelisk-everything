import Merge

/-! The Parity Obstruction Theorem. The data specify only selected
changes. Proposed raw state identifications generate further ones by
determinism. A finite closed walk of odd parity is precisely the
obstruction to assigning answers on the resulting quotient. -/
namespace ChangeQuestion.Parity
open Return Merge
set_option autoImplicit false

abbrev Observations (Q : Type) := List Q → Q → Q → Bool → Prop
abbrev Identities (Q : Type) := List Q → List Q → Prop
abbrev Cell (Q : Type) := List Q × Q

variable {Q S : Type} (E : Observations Q) (H : Identities Q)

def Fits (M : Machine Q S) (s : S) :=
  ∀ u i j b, E u i j b → diff M (go M s u) i j = b

def Realizable :=
  ∃ (T : Type) (M : Machine Q T) (s : T), Fits E M s ∧
    ∀ u v, H u v → go M s u = go M s v

/-- An answer cell (u,i) is the answer to i after history u. The
last argument of Walk is the XOR of every edge in a finite walk.
Reversal and concatenation generate all undirected walks. -/
inductive Walk : Cell Q → Cell Q → Bool → Prop where
  | nil (p) : Walk p p false
  | change {u i j b} : E u i j b → Walk (u,i) (u ++ [i],j) b
  | equal {u v} (i) : Close H u v → Walk (u,i) (v,i) false
  | reverse {p q b} : Walk p q b → Walk q p b
  | join {p q r a b} : Walk p q a → Walk q r b → Walk p r (xor a b)

def NoOdd := ∀ p, ¬ Walk E H p p true

def Colors (f : Cell Q → Bool) :=
  ∀ {p q a}, Walk E H p q a → xor (f p) (f q) = a

def answer (M : Machine Q S) (s : S) (p : Cell Q) := M.answer p.2 (go M s p.1)

variable {E H}
theorem telescopes {M : Machine Q S} {s : S} (fits : Fits E M s)
    (eq : ∀ u v, H u v → go M s u = go M s v) : Colors E H (answer M s) := by
  intro p q a walk
  induction walk with
  | nil => exact Bool.xor_self _
  | @change u i j b e =>
    change xor (M.answer i (go M s u)) (M.answer j (go M s (u ++ [i]))) = b
    rw [Return.append]
    exact fits u i j b e
  | @equal u v i h =>
    change xor (M.answer i (go M s u)) (M.answer i (go M s v)) = false
    rw [raw_close eq h,Bool.xor_self]
  | reverse _ ih => exact (Bool.xor_comm _ _).trans ih
  | join _ _ left right =>
    rw [← left,← right]
    simp

theorem necessary (ok : Realizable E H) : NoOdd E H := by
  obtain ⟨_,_,_,fits,eq⟩ := ok
  intro p e
  have odd := telescopes fits eq e
  rw [Bool.xor_self] at odd
  contradiction

variable (E H)
def connected : Setoid (Cell Q) where
  r p q := ∃ b, Walk E H p q b
  iseqv := by
    refine ⟨fun p => ⟨false,.nil p⟩,?_,?_⟩
    · rintro _ _ ⟨b,w⟩
      exact ⟨b,.reverse w⟩
    · rintro _ _ _ ⟨a,w⟩ ⟨b,t⟩
      exact ⟨_,.join w t⟩

/-- One reference cell per component. No reachability or size restriction
is imposed on the comparison graph. -/
noncomputable def anchor (p : Cell Q) : Cell Q :=
  Classical.choose (Quotient.exists_rep (Quotient.mk (connected E H) p))

theorem reaches (p : Cell Q) : ∃ b, Walk E H (anchor E H p) p b :=
  Quotient.exact (s := connected E H)
    (Classical.choose_spec (Quotient.exists_rep (Quotient.mk (connected E H) p)))

variable {E H}
theorem shared {p q b} (w : Walk E H p q b) : anchor E H p = anchor E H q := by
  have e : Quotient.mk (connected E H) p = Quotient.mk (connected E H) q :=
    Quotient.sound ⟨b,w⟩
  exact congrArg (fun a : Quotient (connected E H) => Classical.choose (Quotient.exists_rep a)) e

theorem unique (ok : NoOdd E H) {p q a b} (l : Walk E H p q a) (r : Walk E H p q b) :
    a = b := by
  have loop := l.join r.reverse
  cases a <;> cases b
  · rfl
  · exact (ok p loop).elim
  · exact (ok p loop).elim
  · rfl

noncomputable def color (E : Observations Q) (H : Identities Q) (p : Cell Q) : Bool :=
  Classical.choose (reaches E H p)

theorem sufficient (ok : NoOdd E H) : Colors E H (color E H) := by
  intro p q b w
  have lp : Walk E H (anchor E H p) p (color E H p) := Classical.choose_spec (reaches E H p)
  have lq : Walk E H (anchor E H q) q (color E H q) := Classical.choose_spec (reaches E H q)
  rw [← shared w] at lq
  have eq := unique ok (lp.join w) lq
  rw [← eq]
  simp

/-- The transition quotient is prescribed independently of the
answer labels. Consistency guarantees that colors descend to it. -/
abbrev State (H : Identities Q) := Quotient (Merge.setoid H)
def name (H : Identities Q) (u : List Q) : State H := Quotient.mk (Merge.setoid H) u

theorem flat {f : Cell Q → Bool} (c : Colors E H f) (i : Q)
    {u v : List Q} (h : Close H u v) : f (u,i) = f (v,i) := by
  have e := c (.equal i h)
  simpa using e

def machine {f : Cell Q → Bool} (c : Colors E H f) : Machine Q (State H) where
  step i := Quotient.lift (fun u => name H (u ++ [i]))
    (fun _ _ h => Quotient.sound (Close.step i h))
  answer i := Quotient.lift (fun u => f (u,i)) (fun _ _ h => flat c i h)

theorem run {f : Cell Q → Bool} (c : Colors E H f) (u w : List Q) :
    go (machine c) (name H u) w = name H (u ++ w) := by
  induction w generalizing u with
  | nil => simp [go]
  | cons i w ih =>
    change go (machine c) (name H (u ++ [i])) w = _
    rw [ih]; simp

theorem exact_quotient (ok : NoOdd E H) :
    ∃ (M : Machine Q (State H)) (s : State H), Fits E M s ∧
      (∀ u v, go M s u = go M s v ↔ Close H u v) ∧
      (∀ p, ∃ w, go M s w = p) := by
  have c : Colors E H (color E H) := sufficient ok
  refine ⟨machine c,name H [],?_,?_,?_⟩
  · intro u i j b e
    rw [run,List.nil_append]
    exact c (.change e)
  · intro u v
    rw [run,run,List.nil_append,List.nil_append]
    exact ⟨fun eq => Quotient.exact eq,fun e => Quotient.sound e⟩
  · intro p
    obtain ⟨w,h⟩ := Quotient.exists_rep p
    exact ⟨w,by rw [run,List.nil_append]; exact h⟩

theorem criterion (E : Observations Q) (H : Identities Q) :
    Realizable E H ↔ NoOdd E H := by
  refine ⟨necessary,fun ok => ?_⟩
  obtain ⟨M,s,fits,exactly,_⟩ := exact_quotient ok
  exact ⟨State H,M,s,fits,fun u v h => (exactly u v).mpr (.base h)⟩

/-- Two assignments satisfy the same graph precisely when their
pointwise XOR is constant on each connected component. -/
theorem freedom {f : Cell Q → Bool} (c : Colors E H f) (g : Cell Q → Bool) :
    Colors E H g ↔ ∃ k : Quotient (connected E H) → Bool, ∀ p,
      g p = xor (f p) (k (Quotient.mk (connected E H) p)) := by
  constructor
  · intro d
    have constant (p q : Cell Q) (h : (connected E H).r p q) :
        xor (f p) (g p) = xor (f q) (g q) := by
      obtain ⟨a,w⟩ := h
      have e := (c w).trans (d w).symm
      revert e
      cases f p <;> cases f q <;> cases g p <;> cases g q <;> decide
    refine ⟨Quotient.lift (fun p => xor (f p) (g p)) (fun p q => constant p q),fun p => ?_⟩
    change g p = xor (f p) (xor (f p) (g p))
    simp
  · rintro ⟨k,h⟩ p q a w
    have e : Quotient.mk (connected E H) p = Quotient.mk (connected E H) q :=
      Quotient.sound ⟨a,w⟩
    rw [h,h,e,← c w]
    simp [Bool.xor_left_comm,Bool.xor_comm]

/-- The forced answer differences are exactly the path parities.
A disconnected cell can be flipped without affecting the other. -/
theorem forced (ok : NoOdd E H) (p q : Cell Q) (b : Bool) :
    (∀ f, Colors E H f → xor (f p) (f q) = b) ↔ Walk E H p q b := by
  classical
  refine ⟨?_,fun w _ f => f w⟩
  intro all
  have c : Colors E H (color E H) := sufficient ok
  by_cases h : (connected E H).r p q
  · obtain ⟨a,w⟩ := h
    have e := (c w).symm.trans (all _ c)
    exact e ▸ w
  have ne : Quotient.mk (connected E H) p ≠ Quotient.mk (connected E H) q :=
    fun e => h (Quotient.exact e)
  let k (l : Quotient (connected E H)) := decide (l = Quotient.mk (connected E H) q)
  let g (r : Cell Q) := xor (color E H r) (k (Quotient.mk (connected E H) r))
  have d : Colors E H g := (freedom c g).mpr ⟨k,fun _ => rfl⟩
  have e := (all _ c).trans (all _ d).symm
  simp [g,k,ne] at e

theorem forced_raw (ok : NoOdd E H) (p q : Cell Q) (b : Bool) :
    (∀ (T : Type) (M : Machine Q T) (s : T), Fits E M s →
      (∀ u v, H u v → go M s u = go M s v) →
      xor (answer M s p) (answer M s q) = b) ↔ Walk E H p q b := by
  refine ⟨?_,fun w _ _ _ fits h => telescopes fits h w⟩
  intro all
  apply (forced ok p q b).mp
  intro f c
  have fits : Fits E (machine c) (name H []) := by
    intro u i j a e
    rw [run,List.nil_append]
    exact c (.change e)
  have eq (u v) (h : H u v) : go (machine c) (name H []) u = go (machine c) (name H []) v := by
    rw [run,run,List.nil_append,List.nil_append]
    exact Quotient.sound (Close.base h)
  have e := all _ _ _ fits eq
  rw [answer,answer,run,run,List.nil_append,List.nil_append] at e
  exact e

/-- A failure can always be exhibited with finitely many of the
original changes and proposed identifications, even on infinite sets. -/
inductive Fact (Q : Type) where
  | read (u : List Q) (i j : Q) (b : Bool)
  | same (u v : List Q)

def Present (E : Observations Q) (H : Identities Q) : Fact Q → Prop
  | .read u i j b => E u i j b
  | .same u v => H u v

def Supported (E : Observations Q) (H : Identities Q)
    (P : Observations Q → Identities Q → Prop) :=
  ∃ xs : List (Fact Q), (∀ a ∈ xs, Present E H a) ∧
    ∀ F G, (∀ a ∈ xs, Present F G a) → P F G

variable {P R U : Observations Q → Identities Q → Prop}

theorem transfer (p : Supported E H P)
    (f : ∀ F G, P F G → U F G) : Supported E H U := by
  obtain ⟨xs,a,b⟩ := p
  exact ⟨xs,a,fun F G h => f F G (b F G h)⟩

theorem combine (p : Supported E H P) (r : Supported E H R)
    (f : ∀ F G, P F G → R F G → U F G) : Supported E H U := by
  obtain ⟨xs,a,b⟩ := p
  obtain ⟨ys,c,d⟩ := r
  refine ⟨xs ++ ys,fun i hi => ?_,fun F G h => ?_⟩
  · exact (List.mem_append.mp hi).elim (a i) (c i)
  · exact f F G (b F G (fun i m => h i (List.mem_append.mpr (.inl m))))
      (d F G (fun i m => h i (List.mem_append.mpr (.inr m))))

theorem support_raw {u v} (h : Close H u v) :
    Supported E H (fun _ G => Close G u v) := by
  induction h with
  | @base u v e =>
    exact ⟨[.same u v],by simpa [Present],fun _ _ h => .base (h _ List.mem_cons_self)⟩
  | refl u => exact ⟨[],by simp,fun _ _ _ => .refl u⟩
  | symm _ ih => exact transfer ih (fun _ _ a => .symm a)
  | trans _ _ a b => exact combine a b (fun _ _ l r => .trans l r)
  | step i _ ih => exact transfer ih (fun _ _ a => .step i a)

theorem support_walk {p q b} (w : Walk E H p q b) :
    Supported E H (fun F G => Walk F G p q b) := by
  induction w with
  | nil p => exact ⟨[],by simp,fun _ _ _ => .nil p⟩
  | @change u i j b e =>
    exact ⟨[.read u i j b],by simpa [Present],fun _ _ h => .change (h _ List.mem_cons_self)⟩
  | equal i h =>
    obtain ⟨xs,a,b⟩ := support_raw (E := E) h
    exact ⟨xs,a,fun F G k => .equal i (b F G k)⟩
  | reverse _ ih => exact transfer ih (fun _ _ a => .reverse a)
  | join _ _ a b => exact combine a b (fun _ _ l r => .join l r)

theorem finite_obstruction :
    ¬ Realizable E H ↔ Supported E H (fun F G => ¬ Realizable F G) := by
  constructor
  · intro fail
    have bad := (mt (criterion E H).mpr fail)
    obtain ⟨p,h⟩ := Classical.not_forall.mp bad
    obtain ⟨xs,a,b⟩ := support_walk (Classical.byContradiction h)
    exact ⟨xs,a,fun F G k ok => necessary ok p (b F G k)⟩
  · rintro ⟨_,a,b⟩
    exact b E H a

end ChangeQuestion.Parity
#print axioms ChangeQuestion.Parity.telescopes
#print axioms ChangeQuestion.Parity.necessary
#print axioms ChangeQuestion.Parity.reaches
#print axioms ChangeQuestion.Parity.shared
#print axioms ChangeQuestion.Parity.unique
#print axioms ChangeQuestion.Parity.sufficient
#print axioms ChangeQuestion.Parity.flat
#print axioms ChangeQuestion.Parity.run
#print axioms ChangeQuestion.Parity.exact_quotient
#print axioms ChangeQuestion.Parity.criterion
#print axioms ChangeQuestion.Parity.freedom
#print axioms ChangeQuestion.Parity.forced
#print axioms ChangeQuestion.Parity.forced_raw
#print axioms ChangeQuestion.Parity.transfer
#print axioms ChangeQuestion.Parity.combine
#print axioms ChangeQuestion.Parity.support_raw
#print axioms ChangeQuestion.Parity.support_walk
#print axioms ChangeQuestion.Parity.finite_obstruction
