import Mathlib.Data.Finset.Card
import Mathlib.Algebra.Group.Basic
import Mathlib.Data.Fintype.Basic

/-! Flow of binary switches through arbitrary finite operators.

A vertex denotes either a *whole* varying block or a fixed two-element line.
Gates are fixed functions of ambient data. Their arguments may be assembled
using arbitrary terms on the separate vertices. The statement concerns
arbitrary composition with available block masks and separating final readers.
-/

namespace SwitchFlow
set_option autoImplicit false

variable {P J L K : Type} [AddCommGroup P]

def Affine (f : P → Bool) : Prop :=
  ∀ x y, (f 0 ^^ f (x+y)) = (f x ^^ f y)

structure Labels (P L : Type) [AddCommGroup P] where
  bit : L → P → Bool
  linear : ∀ i x y, bit i (x+y) = (bit i x ^^ bit i y)
  live : ∀ i, ∃ x, bit i x = true
  distinct : Function.Injective bit

namespace Labels
variable (D : Labels P L)
theorem zero (i : L) : D.bit i 0 = false := by
  have h := D.linear i 0 0
  rw [zero_add, Bool.xor_self] at h
  exact h

theorem independent {i j : L} (ne : i ≠ j) :
    ∃ x : P, D.bit i x = true ∧ D.bit j x = false := by
  obtain ⟨a,ha⟩ := D.live i
  by_contra h
  have imp : ∀ x, D.bit i x = true → D.bit j x = true := by
    intro x hx
    cases hy : D.bit j x
    · exact False.elim (h ⟨x,hx,hy⟩)
    · rfl
  have ja := imp a ha
  apply ne
  apply D.distinct
  funext x
  cases hx : D.bit i x with
  | true => exact (imp x hx).symm
  | false =>
    cases hy : D.bit j x with
    | false => rfl
    | true =>
      have t := imp (a+x) (by rw [D.linear,ha,hx]; rfl)
      rw [D.linear,ja,hy] at t
      contradiction

def mux {A : Type} (i : L) (a b : A) (x : P) : A :=
  if D.bit i x then b else a

theorem affine_mux {A : Type} (i : L) (a b : A) (read : A → Bool) :
    Affine (fun x => read (D.mux i a b x)) := by
  intro x y
  simp only [mux,D.zero,D.linear]
  cases D.bit i x <;> cases D.bit i y <;> simp
  rw [Bool.xor_comm]

end Labels

structure System (P L J K : Type) [AddCommGroup P] where
  D : Labels P L
  A : J → Type
  off : ∀ j, A j
  on : ∀ j, A j
  proper : ∀ j, on j ≠ off j
  seed : J → Option L
  plain : ∀ j, seed j = none → ∀ a : A j, a = off j ∨ a = on j
  plus : ∀ j, A j → A j → A j
  meet : ∀ j, P → A j → A j → A j
  annihilate : ∀ j p a, meet j p a (off j) = off j
  unit : ∀ j p a, meet j p a (on j) = a
  localize : ∀ j p q, (∀ i, seed j = some i → D.bit i p = D.bit i q) →
    ∀ a b, meet j p a b = meet j q a b
  args : K → Type
  gate : ∀ k, (args k → ∀ j, A j) → ∀ j, A j
  reader : ∀ j, (A j → Bool) → Prop
  separates : ∀ j, ∀ a b : A j, a ≠ b → ∃ r, reader j r ∧ r a ≠ r b

namespace System
variable (S : System P L J K)

/-- An essential input component, optionally in several ports at once. -/
def Edge (i j : J) : Prop :=
  ∃ k, ∃ X Y : S.args k → ∀ n, S.A n,
    (∀ s n, n ≠ i → X s n = Y s n) ∧ S.gate k X j ≠ S.gate k Y j

/-- A switch reaches its own block even in the absence of extra gates. -/
inductive Reach (l : L) : J → Prop
  | start (j : J) : S.seed j = some l → Reach l j
  | step {i j : J} : Reach l i → S.Edge i j → Reach l j

/-- Semantics of the fragment in component form. -/
inductive Term : ∀ j : J, (P → S.A j) → Prop
  | const (j : J) (a : S.A j) : Term j (fun _ => a)
  | seed {j : J} {l : L} : S.seed j = some l →
      ∀ a b : S.A j, Term j (S.D.mux l a b)
  | xor {j : J} {f g : P → S.A j} : Term j f → Term j g →
      Term j (fun x => S.plus j (f x) (g x))
  | prod {j : J} {f g : P → S.A j} : Term j f → Term j g →
      Term j (fun x => S.meet j x (f x) (g x))
  | call (k : K) (f : S.args k → ∀ j, P → S.A j) :
      (∀ s j, Term j (f s j)) → ∀ j, Term j (fun x => S.gate k (fun s i => f s i x) j)

def Clean : Prop := ∀ j l m, S.Reach l j → S.Reach m j → l = m

def AllAffine : Prop := ∀ j, ∀ f : P → S.A j, S.Term j f →
  ∀ r, S.reader j r → Affine (fun x => r (f x))

def Invariant (j : J) (f : P → S.A j) : Prop :=
  ∀ x y, (∀ l, S.Reach l j → S.D.bit l x = S.D.bit l y) → f x = f y


/-- If changing many components matters then some single change matters. -/
theorem gate_support [Fintype J] (k : K) (j : J)
    (X Y : S.args k → ∀ i, S.A i)
    (agree : ∀ i, S.Edge i j → ∀ s, X s i = Y s i) :
    S.gate k X j = S.gate k Y j := by
  classical
  suffices h : ∀ t : Finset J, ∀ Z : S.args k → ∀ i, S.A i,
      (∀ i, i ∉ t → ∀ s, Z s i = Y s i) →
      (∀ i, S.Edge i j → ∀ s, Z s i = Y s i) → S.gate k Z j = S.gate k Y j by
    exact h Finset.univ X (by simp) agree
  intro t
  induction t using Finset.induction_on with
  | empty =>
    intro Z outside _
    have eq : Z = Y := funext fun s => funext fun i => outside i (by simp) s
    rw [eq]
  | @insert i t _ ih =>
    intro Z outside same
    let W : S.args k → ∀ n, S.A n := fun s n => if n = i then Y s n else Z s n
    have other (s : S.args k) (n : J) (ne : n ≠ i) : Z s n = W s n := by simp [W,ne]
    have first : S.gate k Z j = S.gate k W j := by
      by_contra bad
      have edge : S.Edge i j := ⟨k,Z,W,other,bad⟩
      have eq : Z = W := by
        funext s n
        by_cases e : n = i
        · subst n; simpa [W] using same i edge s
        · exact other s n e
      exact bad (eq ▸ rfl)
    apply first.trans
    apply ih W
    · intro n hn s
      by_cases e : n = i
      · simp [W,e]
      · exact (other s n e).symm.trans (outside n (by simp [hn,e]) s)
    · intro n hn s
      by_cases e : n = i
      · simp [W,e]
      · exact (other s n e).symm.trans (same n hn s)

variable {S} {j : J} {l m : L} {f : P → S.A j}

theorem Term.invariant [Fintype J] (h : S.Term j f) : S.Invariant j f := by
  induction h with
  | const => exact fun _ _ _ => rfl
  | seed h _ _ =>
    intro x y same
    simp only [Labels.mux,same _ (.start _ h)]
  | xor _ _ ih ig =>
    intro x y same
    simp only [ih x y same,ig x y same]
  | prod _ _ ih ig =>
    intro x y same
    simp only [ih x y same,ig x y same]
    exact S.localize _ x y (fun i hi => same i (.start _ hi)) _ _
  | call k args _ j ih =>
    intro x y same
    apply S.gate_support
    exact fun i edge s => ih s i x y (fun l reach => same l (.step reach edge))

theorem Invariant.mux (h : S.Invariant j f) (clean : S.Clean) (w : S.Reach l j) :
    ∃ a b, f = S.D.mux l a b := by
  obtain ⟨z,hz⟩ := S.D.live l
  refine ⟨f 0,f z,?_⟩
  funext x
  unfold Labels.mux
  cases hx : S.D.bit l x
  · simp only [Bool.false_eq_true,ite_false]
    apply h
    intro i hi
    rw [clean j i l hi w,hx,S.D.zero]
  · simp only [ite_true]
    apply h
    intro i hi
    rw [clean j i l hi w,hx,hz]

theorem Invariant.constant (h : S.Invariant j f) (none : ¬∃ l, S.Reach l j) :
    f = fun _ => f 0 := by
  funext x
  exact h x 0 (fun l hl => False.elim (none ⟨l,hl⟩))

theorem Clean.affine [Fintype J] (clean : S.Clean) : S.AllAffine := by
  intro i g hg r _
  by_cases h : ∃ l, S.Reach l i
  · obtain ⟨l,hl⟩ := h
    obtain ⟨a,b,eq⟩ := hg.invariant.mux clean hl
    rw [eq]
    exact S.D.affine_mux l a b r
  · rw [hg.invariant.constant h]
    intro _ _
    rfl


def Carries (T : System P L J K) (i : L) (n : J) : Prop :=
  ∀ a b, T.Term n (T.D.mux i a b)


/-- One local multiplication of two unary terms exposes an AND up to a fixed complement. -/
def HasAnd (T : System P L J K) : Prop :=
  ∃ j l m a b r, l ≠ m ∧ T.reader j r ∧
    T.Term j (T.D.mux l a b) ∧ T.Term j (T.D.mux m (T.off j) (T.on j)) ∧
    ∀ p, r (T.meet j p (T.D.mux l a b p) (T.D.mux m (T.off j) (T.on j) p)) =
      (r (T.off j) ^^ (T.D.bit l p && T.D.bit m p))

theorem AllAffine.noAnd (h : S.AllAffine) : ¬ S.HasAnd := by
  rintro ⟨j,l,m,a,b,r,ne,hr,u,v,eq⟩
  obtain ⟨x,lx,mx⟩ := S.D.independent ne
  obtain ⟨y,my,ly⟩ := S.D.independent ne.symm
  have q := h j _ (.prod u v) r hr x y
  simp [eq,S.D.linear,S.D.zero,lx,mx,ly,my] at q

private theorem orient (a b c : Bool) (h : b ≠ c) :
    (b = a ∧ c = !a) ∨ (c = a ∧ b = !a) := by
  cases a <;> cases b <;> cases c <;> simp_all

theorem mixed (ne : l ≠ m) {a b : S.A j} (ab : a ≠ b)
    (u : S.Term j (S.D.mux l a b)) (w : S.Term j (S.D.mux l b a))
    (v : S.Term j (S.D.mux m (S.off j) (S.on j))) : S.HasAnd := by
  obtain ⟨r,hr,neq⟩ := S.separates j a b ab
  have make (x y : S.A j) (t : S.Term j (S.D.mux l x y))
      (hx : r x = r (S.off j)) (hy : r y = !r (S.off j)) : S.HasAnd := by
    refine ⟨j,l,m,x,y,r,ne,hr,t,v,?_⟩
    intro p
    cases hl : S.D.bit l p <;> cases hm : S.D.bit m p <;>
      simp [Labels.mux,hl,hm,S.annihilate,S.unit,hx,hy]
  rcases orient (r (S.off j)) _ _ neq with ⟨ha,hb⟩ | ⟨hb,ha⟩
  · exact make a b u ha hb
  · exact make b a w hb ha

theorem transport {i : J} (c : S.Carries l i) (k : K)
    (X Y : S.args k → ∀ n, S.A n)
    (same : ∀ s n, n ≠ i → X s n = Y s n) (j : J) :
    S.Term j (S.D.mux l (S.gate k X j) (S.gate k Y j)) := by
  let Z : S.args k → ∀ n, P → S.A n := fun s n => S.D.mux l (X s n) (Y s n)
  have hz : ∀ s n, S.Term n (Z s n) := by
    intro s n
    by_cases e : n = i
    · subst n
      exact c _ _
    · have eq : Z s n = fun _ => Y s n := by
        funext p
        simp [Z,Labels.mux,same s n e]
      rw [eq]
      exact .const _ _
  have eq : S.D.mux l (S.gate k X j) (S.gate k Y j) =
      fun p => S.gate k (fun s n => Z s n p) j := by
    funext p
    cases hp : S.D.bit l p <;> simp [Z,Labels.mux,hp]
  rw [eq]
  exact .call k Z hz j


theorem Term.samePair (S : System P L J K) (j : J) (l : L) (a : S.A j) :
    S.Term j (S.D.mux l a a) := by
  have h : S.D.mux l a a = fun _ => a := by funext p; simp [Labels.mux]
  rw [h]
  exact .const _ _

/-- On a two-point line either orientation and the two constants exhaust all pairs. -/
theorem plain_pairs (hs : S.seed j = none) {a b : S.A j} (ne : a ≠ b)
    (u : S.Term j (S.D.mux l a b)) (v : S.Term j (S.D.mux l b a)) :
    S.Carries l j := by
  have pair (w : S.A j) : w = a ∨ w = b := by
    rcases S.plain j hs a with rfl | rfl <;> rcases S.plain j hs b with rfl | rfl
    · contradiction
    · exact S.plain j hs w
    · exact (S.plain j hs w).symm
    · contradiction
  intro x y
  rcases pair x with rfl | rfl <;> rcases pair y with rfl | rfl
  · exact Term.samePair S _ _ _
  · exact u
  · exact v
  · exact Term.samePair S _ _ _

/-- No first collision is possible in the absence of a binary AND witness. -/
theorem propagate (ha : ¬ S.HasAnd) {i : J} (c : S.Carries l i) (edge : S.Edge i j) :
    S.Carries l j := by
  obtain ⟨k,X,Y,same,ne⟩ := edge
  have u := transport c k X Y same j
  have v := transport c k Y X (fun s n h => (same s n h).symm) j
  cases hs : S.seed j with
  | none =>
    exact plain_pairs hs ne u v
  | some m =>
    by_cases e : l = m
    · subst l
      exact fun a b => .seed hs a b
    · exact False.elim (ha (mixed e ne u v (.seed hs _ _)))

theorem carries (ha : ¬ S.HasAnd) (w : S.Reach l j) : S.Carries l j := by
  induction w with
  | start _ hs => exact fun a b => .seed hs a b
  | step _ e ih => exact propagate ha ih e

theorem noAnd_clean (ha : ¬ S.HasAnd) : S.Clean := by
  intro n x y hx hy
  by_contra ne
  exact ha (mixed ne (S.proper n).symm (carries ha hx _ _) (carries ha hx _ _)
    (carries ha hy _ _))

theorem obstruction [Fintype J] : ¬ S.Clean ↔ S.HasAnd := by
  constructor
  · intro bad
    by_contra none
    exact bad (noAnd_clean none)
  · exact fun w clean => clean.affine.noAnd w

/-- Exact test for universal affine closure under the fixed gates. -/
theorem universal [Fintype J] : S.AllAffine ↔ S.Clean :=
  ⟨fun ha => noAnd_clean ha.noAnd, Clean.affine⟩

theorem normal [Fintype J] (clean : S.Clean) : S.Term j f ↔ S.Invariant j f := by
  refine ⟨Term.invariant, ?_⟩
  intro h
  by_cases w : ∃ l, S.Reach l j
  · obtain ⟨i,hi⟩ := w
    obtain ⟨a,b,eq⟩ := h.mux clean hi
    rw [eq]
    exact carries clean.affine.noAnd hi _ _
  · rw [h.constant w]
    exact .const _ _


/-- Restrict the available output vertices arbitrarily. On a clean system the
indistinguishability relation is exactly agreement on the labels reaching them. -/
theorem record [Fintype J] (clean : S.Clean) (out : J → Prop) (p q : P) :
    (∀ i, out i → ∀ u, S.Term i u → ∀ r, S.reader i r → r (u p) = r (u q)) ↔
    (∀ i, out i → ∀ l, S.Reach l i → S.D.bit l p = S.D.bit l q) := by
  constructor
  · intro agree n hn l reach
    obtain ⟨r,hr,ne⟩ := S.separates n _ _ (S.proper n)
    have h := agree n hn _ (carries clean.affine.noAnd reach (S.off n) (S.on n)) r hr
    cases hp : S.D.bit l p <;> cases hq : S.D.bit l q
    · rfl
    · exact False.elim (ne (by simpa [Labels.mux,hp,hq] using h.symm))
    · exact False.elim (ne (by simpa [Labels.mux,hp,hq] using h))
    · rfl
  · intro agree i hi u hu r _
    exact congrArg r (hu.invariant p q (agree i hi))

/-- Every admissible reading is fixed throughout a feasible partial record
exactly when all live labels on the specified outputs are fixed there. -/
theorem force [Fintype J] (clean : S.Clean) (out : J → Prop) (F : P → Prop) :
    ((∃ p, F p) ∧ ∀ p q, F p → F q →
      ∀ i, out i → ∀ u, S.Term i u → ∀ r, S.reader i r → r (u p) = r (u q)) ↔
    ((∃ p, F p) ∧ ∀ p q, F p → F q →
      ∀ i, out i → ∀ l, S.Reach l i → S.D.bit l p = S.D.bit l q) := by
  constructor
  · exact fun ⟨w,h⟩ => ⟨w,fun p q hp hq => (record clean out p q).mp (h p q hp hq)⟩
  · exact fun ⟨w,h⟩ => ⟨w,fun p q hp hq => (record clean out p q).mpr (h p q hp hq)⟩

#print axioms Labels.independent
#print axioms Labels.affine_mux
#print axioms gate_support
#print axioms Term.invariant
#print axioms Invariant.mux
#print axioms Clean.affine
#print axioms AllAffine.noAnd
#print axioms mixed
#print axioms transport
#print axioms plain_pairs
#print axioms propagate
#print axioms carries
#print axioms noAnd_clean
#print axioms obstruction
#print axioms universal
#print axioms normal
#print axioms record
#print axioms force

end System
end SwitchFlow
