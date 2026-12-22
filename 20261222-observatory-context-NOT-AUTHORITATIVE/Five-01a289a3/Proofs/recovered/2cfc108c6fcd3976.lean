import Substitution
namespace Cancellation
open Substitution Complement
def ac := add a c
def bc := add b c
def zeroMask : S := (false,false,false)
def abc := add ab c
def Seed (q : S → Bool) := q a = false ∧ q b = false ∧ q c = true
def six (x : S) := row x ≠ (false,false)
def Law (q : S → Bool) (g : Bool → Bool → Bool) :=
  ∀ x y, legal x y → q (add x y) = g (q x) (q y)
def mirror (x : S) := !(xor x.1 x.2.1)
def record (q : S → Bool) (x : S) := (row x,q x)
def opposite (p r : Bool) := !(xor p r)

-- Same primitive answers, even with a single reversible gate at this witness.
theorem alternatives :
    Seed test ∧ Seed mirror ∧ test ab = false ∧ mirror ab = true ∧
    (∀ x y, test (add x y) = xor (test x) (test y)) ∧
    (∀ x y, mirror (add x y) = opposite (mirror x) (mirror y)) ∧
    ¬ Decodes (record mirror) parity := by
  refine ⟨by constructor <;> first | rfl | exact ⟨rfl,rfl⟩,⟨rfl,rfl,rfl⟩,rfl,rfl,?_,?_,?_⟩
  · intro x y; rfl
  · simp only [Prod.forall]; decide
  · unfold Decodes
    rw [Obelisk.recovery_iff_constant_on_fibres]
    intro h
    have := h c ab rfl
    contradiction

-- Same original answers and correct A+B, yet both updates can fail.
theorem lost_updates :
    Seed (fun s => decide (s = c)) ∧ partialRow a = partialRow bc ∧
    partialRow b = partialRow ac ∧ partialRow (add a b) ≠ partialRow (add bc b) ∧
    partialRow (add b a) ≠ partialRow (add ac a) ∧ legal a b ∧ legal bc b ∧
    legal b a ∧ legal ac a ∧ ¬ Decodes partialRow parity := by
  exact ⟨⟨rfl,rfl,rfl⟩,rfl,rfl,by decide,by decide,by unfold legal; decide,
    by unfold legal; decide,by unfold legal; decide,by unfold legal; decide,unstable.2⟩

-- Reuse just the mixed pattern on three legal questions.
def Mixed (q : S → Bool) :=
  ∀ x y, legal x y → q x ≠ q y → q (add x y) = true

theorem mechanism (q : S → Bool) (h : Seed q) (m : Mixed q) :
    q ab = false ∧ q ac = true ∧ q bc = true := by
  obtain ⟨ha,hb,hc⟩ := h
  refine ⟨?_,m a c (by unfold legal; decide) (by simp [ha,hc]),
    m b c (by unfold legal; decide) (by simp [hb,hc])⟩
  cases e : q ab with
  | false => rfl
  | true =>
    have k := m a ab (by unfold legal; decide) (by simp [ha,e])
    change q b = true at k
    simp [hb] at k

theorem six_cases : ∀ s, six s → s=a ∨ s=b ∨ s=c ∨ s=ab ∨ s=ac ∨ s=bc := by
  unfold six
  simp only [Prod.forall]; decide

theorem on_six (q : S → Bool) (h : Seed q) (m : Mixed q) :
    ∀ s, six s → q s = test s := by
  obtain ⟨d,e,f⟩ := mechanism q h m
  intro s hs
  rcases six_cases s hs with rfl|rfl|rfl|rfl|rfl|rfl
  · exact h.1
  · exact h.2.1
  · exact h.2.2
  · exact d
  · exact e
  · exact f

theorem gate_constraint (q : S → Bool) (g : Bool → Bool → Bool) (h : Seed q) (l : Law q g) :
    g = xor ∨ (g false false = true ∧ g false true = false ∧ g true false = false) := by
  obtain ⟨ha,hb,hc⟩ := h
  have i := l a c (by unfold legal; decide)
  have j := l c a (by unfold legal; decide)
  have k := l a ac (by unfold legal; decide)
  have p := l a b (by unfold legal; decide)
  have r := l a ab (by unfold legal; decide)
  have t := l ac bc (by unfold legal; decide)
  have u := l b c (by unfold legal; decide)
  change q ac = _ at i j
  change q c = _ at k
  change q ab = _ at p t
  change q b = _ at r
  change q bc = _ at u
  rw [ha,hc] at i
  rw [hb,hc] at u
  rw [hc,ha] at j
  rw [hc,ha,i] at k
  rw [ha,hb] at p
  rw [hb,ha,p] at r
  rw [p,i,u] at t
  cases e : g false true
  · right
    rw [e] at i
    have w := i.symm.trans j
    rw [e] at k t
    exact ⟨k.symm,rfl,w.symm⟩
  · left
    rw [e] at i
    have w := i.symm.trans j
    have v : g false false = false := by
      cases d : g false false
      · rfl
      · rw [d,e] at r; contradiction
    rw [e,v] at t
    funext x y
    cases x <;> cases y <;> simp [v,e,← w,← t]

def Silence (q : S → Bool) :=
  ∀ x y, legal x y → q x = false → q y = false → q (add x y) = false
def EqualRule (q : S → Bool) :=
  ∀ x y, legal x y → q x = q y → q (add x y) = false

theorem reverse (x y : S) (e : legal x y) :
    legal x (add x y) ∧ add x (add x y) = y ∧
    legal y (add x y) ∧ add y (add x y) = x := by
  have k : ∀ p r, legal p r → legal p (add p r) ∧ add p (add p r) = r ∧
      legal r (add p r) ∧ add r (add p r) = p := by
    unfold legal
    simp only [Prod.forall]; decide
  exact k x y e

theorem equivalence (q : S → Bool) : Silence q ↔ Mixed q := by
  constructor
  · intro h x y e ne
    obtain ⟨l,i,r,j⟩ := reverse x y e
    cases v : q (add x y)
    · cases u : q x
      · have w := h _ _ l u v
        rw [i] at w
        exact False.elim (ne (u.trans w.symm))
      · have f : q y = false := by cases g : q y <;> simp_all
        have w := h _ _ r f v
        rw [j,u] at w; contradiction
    · rfl
  · intro h x y e u v
    cases w : q (add x y)
    · rfl
    · obtain ⟨l,i,_⟩ := reverse x y e
      have k := h _ _ l (by simp [u,w])
      rw [i,v] at k; contradiction

theorem full_rule (q : S → Bool) (seed : Seed q) (m : Mixed q) : EqualRule q := by
  intro x y h same
  have k := on_six q seed m
  rw [k x h.1,k y h.2.1] at same
  rw [k _ (reverse x y h).1.2.1]
  change xor (test x) (test y) = false
  simp [same]

abbrev Live := {s : S // six s}
def obs (q : S → Bool) (s : Live) := record q s.val
def bit (s : Live) := parity s.val
theorem separate (q : S → Bool) (seed : Seed q) (m : Mixed q)
    (s t : Live) (e : obs q s = obs q t) : s = t := by
  have k := on_six q seed m
  unfold obs record at e
  rw [k _ s.property,k _ t.property] at e
  have inj : ∀ x y, (row x,test x) = (row y,test y) → x = y := by
    simp only [Prod.forall]; decide
  exact Subtype.ext (inj _ _ e)

theorem all_updates (q : S → Bool) (seed : Seed q) (m : Mixed q)
    {Y : Type} (target : Live → Y) : Decodes (obs q) target := by
  unfold Decodes
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact fun s t e => congrArg target (separate q seed m s t e)

theorem minimum : ¬ Decodes (fun s : Live => row s.val) bit ∧
    Decodes (obs test) bit := by
  constructor
  · unfold Decodes
    rw [Obelisk.recovery_iff_constant_on_fibres]
    intro h
    have := h ⟨c,by unfold six; decide⟩ ⟨ab,by unfold six; decide⟩ rfl
    contradiction
  · apply all_updates _ ⟨rfl,rfl,rfl⟩
    intro x y _ h
    exact (Recursive.xor_iff _ _).mpr h

def cut (s : S) := if row s = (false,false) then false else test s

theorem boundary : Seed cut ∧ Mixed cut ∧ ¬ Decodes (record cut) parity ∧
    ¬ Stable (record cut) := by
  refine ⟨⟨rfl,rfl,rfl⟩,?_,?_,?_⟩
  · intro x y h ne
    simp only [cut,ite_eq_right h.1,ite_eq_right h.2.1] at ne
    rw [cut,ite_eq_right (reverse x y h).1.2.1]
    exact (Recursive.xor_iff _ _).mpr ne
  · unfold Decodes
    rw [Obelisk.recovery_iff_constant_on_fibres]
    intro f
    have := f zeroMask abc rfl
    contradiction
  · intro h
    have := h zeroMask abc rfl a (Or.inl rfl)
    contradiction

theorem complete_eight (q : S → Bool) (seed : Seed q) (m : Mixed q) :
    Decodes (record q) parity ↔ q zeroMask ≠ q abc := by
  unfold Decodes
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h eq
    have e := h zeroMask abc (Prod.ext rfl eq)
    contradiction
  intro sep s t e
  have r : row s = row t := congrArg Prod.fst e
  by_cases hs : six s
  · have ht : six t := by unfold six at *; rw [← r]; exact hs
    exact congrArg bit (separate q seed m ⟨s,hs⟩ ⟨t,ht⟩ e)
  · have law : ∀ x : S, ¬ six x → x = zeroMask ∨ x = abc := by
      unfold six; simp only [Prod.forall]; decide
    have ht : ¬ six t := by unfold six at *; rw [← r]; exact hs
    have d : q s = q t := congrArg Prod.snd e
    rcases law s hs with rfl|rfl <;> rcases law t ht with rfl|rfl
    · rfl
    · exact False.elim (sep d)
    · exact False.elim (sep d.symm)
    · rfl

theorem total_mixed (q : S → Bool) (seed : Seed q)
    (m : ∀ x y, q x ≠ q y → q (add x y) = true) : q = test := by
  have live := on_six q seed (fun x y _ => m x y)
  have law : ∀ x, six x ∨ x = zeroMask ∨ x = abc := by
    unfold six; simp only [Prod.forall]; decide
  funext s
  rcases law s with h|rfl|rfl
  · exact live _ h
  · cases e : q zeroMask
    · rfl
    · have k := m zeroMask a (by simp [e,seed.1])
      change q a = true at k
      simp [seed.1] at k
  · exact m ab c (by rw [live ab (by unfold six; decide),seed.2.2]; decide)

#print axioms alternatives
#print axioms lost_updates
#print axioms gate_constraint
#print axioms equivalence
#print axioms full_rule
#print axioms all_updates
#print axioms minimum
#print axioms boundary
#print axioms complete_eight
#print axioms total_mixed

theorem shape (q : S → Bool) (g : Bool → Bool → Bool) (h : Seed q) (l : Law q g) :
    (∀ x, six x → q x = test x) ∨ (∀ x, six x → q x = mirror x) := by
  rcases gate_constraint q g h l with rfl|⟨d,e,_⟩
  · left
    apply on_six q h
    intro x y k ne
    rw [l _ _ k]
    exact (Recursive.xor_iff _ _).mpr ne
  right
  intro x hx
  rcases six_cases x hx with rfl|rfl|rfl|rfl|rfl|rfl
  · exact h.1
  · exact h.2.1
  · exact h.2.2
  · rw [ab,l _ _ (by unfold legal; decide),h.1,h.2.1,d]; rfl
  · rw [ac,l _ _ (by unfold legal; decide),h.1,h.2.2,e]; rfl
  · rw [bc,l _ _ (by unfold legal; decide),h.2.1,h.2.2,e]; rfl

-- Fix any operand, with no restriction to generators.
theorem update (q : S → Bool) (g : Bool → Bool → Bool) (l : Law q g) (i : S) :
    Decodes (fun s : {s // legal s i} => record q s.val)
      (fun s => record q (add s.val i)) := by
  unfold Decodes
  rw [Obelisk.recovery_iff_constant_on_fibres]
  rintro ⟨s,hs⟩ ⟨t,ht⟩ e
  have k : row s = row t := congrArg Prod.fst e
  have v : q s = q t := congrArg Prod.snd e
  have law : ∀ x y u, row x = row y → row (add x u) = row (add y u) := by
    simp only [Prod.forall]; decide
  exact Prod.ext (law s t i k) (by
    change q (add s i) = q (add t i)
    rw [l s i hs,l t i ht,v])

theorem choice (q : S → Bool) (g : Bool → Bool → Bool) (h : Seed q) (l : Law q g) :
    Decodes (obs q) bit ↔ q ab = false := by
  unfold Decodes
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro f
    cases e : q ab
    · rfl
    · have k := f ⟨c,by unfold six; decide⟩ ⟨ab,by unfold six; decide⟩
        (Prod.ext rfl (h.2.2.trans e.symm))
      contradiction
  intro e s t same
  rcases shape q g h l with k|k
  · have m : Mixed q := by
      intro x y d ne
      rw [k x d.1,k y d.2.1] at ne
      rw [k _ (reverse x y d).1.2.1]
      exact (Recursive.xor_iff _ _).mpr ne
    exact congrArg bit (separate q h m s t same)
  · rw [k ab (by unfold six; decide)] at e
    contradiction

#print axioms shape
#print axioms update
#print axioms choice

def Can (q : S → Bool) (i : S) :=
    Decodes (fun s : {s // legal s i} => record q s.val)
      (fun s => record q (add s.val i))

theorem converse (q : S → Bool) (h : Seed q) :
    Can q a ∧ Can q b ↔ ∃ g, Law q g := by
  refine ⟨?_,fun ⟨g,l⟩ => ⟨update q g l a,update q g l b⟩⟩
  rintro ⟨u,v⟩
  unfold Can Decodes at u v
  rw [Obelisk.recovery_iff_constant_on_fibres] at u v
  have r : q ab = true → q ac = false ∧ q bc = false := by
    intro d
    have eq : record q c = record q ab := Prod.ext rfl (h.2.2.trans d.symm)
    exact ⟨(congrArg Prod.snd (u ⟨c,by unfold legal; decide⟩ ⟨ab,by unfold legal; decide⟩ eq)).trans h.2.1,
      (congrArg Prod.snd (v ⟨c,by unfold legal; decide⟩ ⟨ab,by unfold legal; decide⟩ eq)).trans h.1⟩
  have s : q ac = false → q ab = true := by
    intro d
    have eq : record q b = record q ac := Prod.ext rfl (h.2.1.trans d.symm)
    exact (congrArg Prod.snd (u ⟨b,by unfold legal; decide⟩ ⟨ac,by unfold legal; decide⟩ eq)).trans h.2.2
  have t : q bc = false → q ab = true := by
    intro d
    have eq : record q a = record q bc := Prod.ext rfl (h.1.trans d.symm)
    exact (congrArg Prod.snd (v ⟨a,by unfold legal; decide⟩ ⟨bc,by unfold legal; decide⟩ eq)).trans h.2.2
  have patterns : (∀ x, six x → q x = test x) ∨ (∀ x, six x → q x = mirror x) := by
    cases d : q ab
    · left
      have j : q ac = true := by cases e : q ac; exact False.elim (Bool.false_ne_true (d.symm.trans (s e))); rfl
      have k : q bc = true := by cases e : q bc; exact False.elim (Bool.false_ne_true (d.symm.trans (t e))); rfl
      intro x hx
      rcases six_cases x hx with rfl|rfl|rfl|rfl|rfl|rfl
      exact h.1
      exact h.2.1
      exact h.2.2
      exact d
      exact j
      exact k
    · right
      intro x hx
      rcases six_cases x hx with rfl|rfl|rfl|rfl|rfl|rfl
      exact h.1
      exact h.2.1
      exact h.2.2
      exact d
      exact (r d).1
      exact (r d).2
  rcases patterns with k|k
  · refine ⟨xor,fun x y e => ?_⟩
    rw [k _ (reverse x y e).1.2.1,k x e.1,k y e.2.1]
    rfl
  · refine ⟨opposite,fun x y e => ?_⟩
    rw [k _ (reverse x y e).1.2.1,k x e.1,k y e.2.1]
    exact alternatives.2.2.2.2.2.1 x y
#print axioms converse
end Cancellation
