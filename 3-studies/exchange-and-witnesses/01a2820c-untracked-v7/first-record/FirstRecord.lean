import Obelisk.Pairs
import Obelisk.Recovery

/-!
Standalone. A cross-field incidence is a definable relation, with no time
index. Encoding, local factorization, and composition are separate hypotheses.
-/
namespace FirstRecord
open Obelisk

def hit (p q : Pt Rat Unit) : Prop :=
  radialSetpoint p = radialSetpoint q ∨ radialSetpoint p = verticalSetpoint q ∨
  verticalSetpoint p = radialSetpoint q ∨ verticalSetpoint p = verticalSetpoint q

variable {V : Type}
def meet (a b c d : V) : Prop := a = c ∨ a = d ∨ b = c ∨ b = d

theorem incidence (a b c d : Rat) :
    hit (ofPair a b ()) (ofPair d c ()) ↔ meet a b c d := by
  simp only [hit, meet, radialSetpoint,verticalSetpoint,ofPair,Pt.mk.injEq]
  grind

theorem fields (a b : Rat) (ha : 0 < a) (hab : a < b) (hb : b ≤ 1) :
    IsCell (ofPair a b ()) ∧ InStrictExterior (ofPair a b ()) ∧
    InStrictInterior (ofPair b a ()) ∧ swap (ofPair a b ()) = ofPair b a () := by
  rw [isCell_ofPair_iff]
  simp only [InStrictExterior,InStrictInterior,ofPair,swap,Pt.mk.injEq]
  grind

theorem sample : InStrictExterior (ofPair (1/4 : Rat) (3/4) ()) ∧
    InStrictInterior (ofPair (3/4 : Rat) (1/4) ()) :=
  ⟨(fields _ _ (by grind) (by grind) (by grind)).2.1,
   (fields _ _ (by grind) (by grind) (by grind)).2.2.1⟩

-- Two cuts are different even if neither endpoint is used to witness this.
theorem open_cut (a b : Rat) (h : a < b) :
    ∃ t, a < t ∧ t < b ∧ ¬ b < t ∧ ¬ t < a := by
  refine ⟨(a+b)/2, ?_⟩
  grind

theorem meet_symm (a b c d : V) : meet a b c d ↔ meet c d a b := by
  unfold meet
  grind

-- Distinguish two different offers using a third mark outside the other offer.
theorem separates (a b c d t : V) (ac : a ≠ c) (ad : a ≠ d)
    (tc : t ≠ c) (td : t ≠ d) (ta : t ≠ a) :
    a ≠ t ∧ meet a b a t ∧ ¬ meet c d a t := by
  unfold meet
  grind

-- A 3-arm star already isolates its entire opposite star.
theorem three_arms (a b c d x y : V) (bc : b ≠ c) (bd : b ≠ d) (cd : c ≠ d) :
    meet a b x y ∧ meet a c x y ∧ meet a d x y ↔ a = x ∨ a = y := by
  unfold meet
  grind

-- Two disjoint offers have only the four cross choices as common neighbors.
theorem four_only (a b c d x y : V)
    (apart : ¬ meet a b c d) (p : meet a b x y) (q : meet c d x y) :
    ((x = a ∨ x = b) ∧ (y = c ∨ y = d)) ∨
    ((y = a ∨ y = b) ∧ (x = c ∨ x = d)) := by
  unfold meet at *
  grind

-- Any edge meeting a triangle is one of the three sides.
theorem triangle (a b c x y : V) (ab : a ≠ b) (bc : b ≠ c) (ca : c ≠ a)
    (p : meet a b x y) (q : meet b c x y) (r : meet c a x y) :
    (x = a ∨ x = b ∨ x = c) ∧ (y = a ∨ y = b ∨ y = c) ∧ x ≠ y := by
  unfold meet at *
  grind

-- Saturating a latent label into a full star cannot give two different centers.
theorem unique_center (a b c t : V) (bc : b ≠ c)
    (h : t = a ∨ t = b) (k : t = a ∨ t = c) : t = a := by grind

-- The first one-bit relation already forces all local labels by factorization.
theorem local_forced {L R : Type} (encode : V → L) (other : V → R)
    (judge : L → R → Prop) (contact : V → V → Prop)
    (factor : ∀ i j, judge (encode i) (other j) ↔ contact i j)
    (profile : ∀ i k, (∀ j, contact i j ↔ contact k j) → i = k) :
    Function.Injective encode := by
  intro i k h
  apply profile
  intro j
  rw [← factor, ← factor, h]

theorem recovered {L : Type} (encode : V → L) (h : Function.Injective encode) :
    ∃ d : {v // ∃ x, encode x = v} → V, ∀ x, d ⟨encode x,x,rfl⟩ = x := by
  apply (recovery_iff_constant_on_fibres encode id).mpr
  intro a b same
  exact h same

-- Even the existence of the full contact relation permits no occurrences.
theorem quiet {X : Type} (contact : X → X → Prop) :
    ∃ fired : X → X → Prop, (∀ x y, fired x y → contact x y) ∧
      ∀ x y, ¬ fired x y := by
  exact ⟨fun _ _ => False, fun _ _ h => False.elim h, fun _ _ h => h⟩

-- Optional ordered composition, only matching middle marks can join.
abbrev Arrow (V : Type) := Option (V × V)
noncomputable def glue (x y : Arrow V) : Arrow V := by
  classical
  exact match x,y with
    | some (a,b), some (c,d) => if b = c then some (a,d) else none
    | _,_ => none

theorem join (a b d : V) : glue (some (a,b)) (some (b,d)) = some (a,d) := by
  simp [glue]

theorem miss (a b c d : V) (h : b ≠ c) :
    glue (some (a,b)) (some (c,d)) = none := by simp [glue,h]

-- No output test or reflected zero is required.
theorem all_or_none {L : Type} (r : Arrow V → L) (op : L → L → L)
    (stable : ∀ x y, r (glue x y) = op (r x) (r y)) :
    Function.Injective r ∨ ∀ x, r x = r none := by
  classical
  by_cases empty : ∀ x, r x = r none
  · exact Or.inr empty
  left
  have live : ∀ a b, r (some (a,b)) ≠ r none := by
    intro a b eq
    apply empty
    rintro (_|⟨i,j⟩)
    · rfl
    · calc
        r (some (i,j)) = r (glue (glue (some (i,a)) (some (a,b))) (some (b,j))) := by
          rw [join, join]
        _ = r (glue (glue (some (i,a)) none) (some (b,j))) := by
          rw [stable,stable,eq,stable (glue _ _),stable _ none]
        _ = r none := rfl
  rintro (_|⟨a,b⟩) (_|⟨c,d⟩) h
  · rfl
  · exact False.elim (live c d h.symm)
  · exact False.elim (live a b h)
  · by_cases ac : a = c
    · by_cases bd : b = d
      · rw [ac,bd]
      · apply False.elim
        apply live c d
        rw [← join c d d, stable, ← h, ← stable, miss _ _ _ _ bd]
    · apply False.elim
      apply live a b
      rw [← join a a b, stable, h, ← stable, miss _ _ _ _ ac]

#print axioms incidence
#print axioms fields
#print axioms sample
#print axioms open_cut
#print axioms meet_symm
#print axioms separates
#print axioms three_arms
#print axioms four_only
#print axioms triangle
#print axioms unique_center
#print axioms local_forced
#print axioms recovered
#print axioms quiet
#print axioms join
#print axioms miss
#print axioms all_or_none

-- A matching identity submatrix. The two anchors both lie outside the index set.
theorem minor (i j p q : V) (ip : i ≠ q) (jq : p ≠ j) (pq : p ≠ q) :
    meet i p j q ↔ i = j := by unfold meet; grind

-- If independent input sets realize only contacts, a fixed opposite pair
-- must hit the entire first support. No output alphabet is presupposed.
theorem no_product (X Y : V → V → Prop)
    (uncovered : ∀ c d, Y c d → ∃ a b, X a b ∧ ¬ meet a b c d)
    (active : ∃ c d, Y c d) :
    ¬ ∀ a b c d, X a b → Y c d → meet a b c d := by
  intro allowed
  obtain ⟨c,d,y⟩ := active
  obtain ⟨a,b,x,h⟩ := uncovered c d y
  exact h (allowed a b c d x y)

-- Denominator-cleared identities in the minimum quantum model.
theorem triangle_sum (x y z : Rat) :
    x*x*(y+z)+y*y*(x+z)+z*z*(x+y) =
      (x+y)*(x+z)*(y+z)-2*x*y*z := by grind

theorem four_sum (a b c d : Rat) :
    (b+c)*(b+d)*(a+d) - (b+c)*(b+d)*(a+c) -
      (a+c)*(a+d)*(b+d) + (a+c)*(a+d)*(b+c) =
      (a-b)*(c-d)*(a+b+c+d) := by grind

-- For a high-sum triangle exactly when it contains p, intersecting
-- the high triangles singles out p provided every other mark can be avoided.
theorem intersection (high : V → V → V → Prop) (p : V)
    (criterion : ∀ a b c, high a b c ↔ (a ≠ b ∧ b ≠ c ∧ a ≠ c) ∧
      (a = p ∨ b = p ∨ c = p))
    (room : ∀ x, x ≠ p → ∃ b c, p ≠ b ∧ b ≠ c ∧ p ≠ c ∧ b ≠ x ∧ c ≠ x)
    (x : V) : (∀ a b c, high a b c → a = x ∨ b = x ∨ c = x) ↔ x = p := by
  constructor
  · intro all
    by_cases h : x = p
    · exact h
    obtain ⟨b,c,pb,bc,pc,bx,cx⟩ := room x h
    have hit := (criterion p b c).mpr ⟨⟨pb,bc,pc⟩,Or.inl rfl⟩
    exact False.elim ((all p b c hit).elim (Ne.symm h) (fun z => z.elim bx cx))
  · rintro rfl a b c good
    exact ((criterion a b c).mp good).2

theorem mixture_weights (x y h t : Rat) (different : h ≠ t)
    (same : x*h-y*h=x*t-y*t) : x=y := by
  have z : (x-y)*(h-t)=0 := by grind
  grind

theorem detector (a b : Rat) :
    (2*a*b)*(2*a*b)+(a*a-b*b)*(a*a-b*b)=(a*a+b*b)*(a*a+b*b) := by grind

#print axioms minor
#print axioms no_product
#print axioms triangle_sum
#print axioms four_sum
#print axioms intersection
#print axioms mixture_weights
#print axioms detector

-- An isolated b-mark subspace of dimension b-2 has the wrong trace.
theorem trace_gap (n b : Int) (hn : 5 ≤ n) (hb : 3 ≤ b) (small : b < n) :
    b*(b-1)*(n-2) < n*(n-1)*(b-2) := by
  have h : 0 ≤ (n-2)*(b-3) := Int.mul_nonneg (by omega) (by omega)
  have pos : 0 < (n-2)*(b-2)-2 := by
    have : (n-2)*(b-2)-2 = (n-2)*(b-3)+(n-4) := by grind
    omega
  have g := Int.mul_pos (Int.sub_pos.mpr small) pos
  have eq : n*(n-1)*(b-2) - b*(b-1)*(n-2) =
      (n-b)*((n-2)*(b-2)-2) := by grind
  omega

-- Abstract finite rank induction. B ranges over proper subsets of size ≥ 2.
-- D X Y means Y deletes one mark from X. The linear-algebra premise is
-- the isolated-subspace trace identity when all deletions span X.
theorem proper_rank {B : Type} (n : Int) (hn : 5 ≤ n)
    (size : B → Nat) (r : B → Int) (D : B → B → Prop)
    (proper : ∀ X, 2 ≤ size X ∧ (size X : Int) < n)
    (base : ∀ X, size X = 2 → 1 ≤ r X)
    (existsDel : ∀ X, 3 ≤ size X → ∃ Y, D X Y)
    (del : ∀ X Y, D X Y → size X = size Y + 1 ∧ r Y ≤ r X)
    (isolated : ∀ X, 3 ≤ size X → (∀ Y, D X Y → r Y = r X) →
      (size X : Int)*(size X-1 : Int)*(n-2) = n*(n-1)*r X)
    (X : B) : (size X : Int) - 1 ≤ r X := by
  suffices ∀ k : Nat, ∀ Y, size Y = k → (size Y : Int) - 1 ≤ r Y from
    this (size X) X rfl
  intro k
  induction k with
  | zero =>
    intro Y h
    have := proper Y
    omega
  | succ k ih =>
    intro Y h
    obtain ⟨lo,hi⟩ := proper Y
    by_cases two : size Y = 2
    · have := base Y two
      omega
    have large : 3 ≤ size Y := by omega
    obtain ⟨Z,d⟩ := existsDel Y large
    obtain ⟨sz,le⟩ := del Y Z d
    have low := ih Z (by omega)
    by_cases enough : (size Y : Int) - 1 ≤ r Y
    · exact enough
    have eq : r Y = (size Y : Int) - 2 := by omega
    have iso := isolated Y large (by
      intro W dw
      obtain ⟨sw,mw⟩ := del Y W dw
      have := ih W (by omega)
      omega)
    rw [eq] at iso
    exact False.elim ((Int.ne_of_lt (trace_gap n (size Y) hn (by omega) hi)) iso)

#print axioms trace_gap
#print axioms proper_rank

-- Recovery from one strict coordinate comparison. The order of marks can
-- be discrete or dense. An interval here is any ordered pair of distinct marks.
section Strict
variable {A : Type} [LE A] [LT A] [Std.IsLinearOrder A] [Std.LawfulOrderLT A]
structure Seg (A : Type) [LT A] where
  l : A
  r : A
  good : l < r

def overlaps (x y : Seg A) : Prop := x.l < y.r ∧ y.l < x.r
def inside (x y : Seg A) : Prop := y.l ≤ x.l ∧ x.r ≤ y.r

theorem strict_bit (a b c d : Rat) :
    ((ofPair d c ()).r < (ofPair a b ()).r ∧
     (ofPair d c ()).h < (ofPair a b ()).h) ↔ a < d ∧ c < b := by
  simp only [ofPair]
  grind

theorem sub_overlap (x y : Seg A) (h : inside x y) : overlaps x y := by
  have := x.good
  unfold inside at h
  unfold overlaps
  grind

-- A failure of containment has a nondegenerate witness even at consecutive marks.
theorem split_witness (x y : Seg A) (h : ¬ inside x y) :
    ∃ z, inside z x ∧ ¬ overlaps z y := by
  have lx := x.good
  unfold inside at h
  by_cases l : x.l < y.l
  · by_cases t : x.r ≤ y.l
    · exact ⟨x,by unfold inside; grind,by unfold overlaps; grind⟩
    · exact ⟨⟨x.l,y.l,l⟩,by simp only [inside]; grind,by simp only [overlaps]; grind⟩
  · have r : y.r < x.r := by grind
    by_cases t : y.r ≤ x.l
    · exact ⟨x,by unfold inside; grind,by unfold overlaps; grind⟩
    · exact ⟨⟨y.r,x.r,r⟩,by simp only [inside]; grind,by simp only [overlaps]; grind⟩

theorem compare_rows (x y : Seg A) :
    (∀ z, overlaps x z → overlaps y z) ↔ inside x y := by
  constructor
  · intro h
    by_cases hxy : inside x y
    · exact hxy
    obtain ⟨z,zx,bad⟩ := split_witness x y hxy
    have t := sub_overlap z x zx
    exact False.elim (bad (And.intro (h z ⟨t.2,t.1⟩).2 (h z ⟨t.2,t.1⟩).1))
  · intro h z a
    unfold inside at h
    unfold overlaps at *
    grind

theorem compare_fields (x y : Seg A) :
    (∀ z, inside z x → overlaps z y) ↔ inside x y := by
  constructor
  · intro h
    by_cases xy : inside x y
    · exact xy
    obtain ⟨z,zx,bad⟩ := split_witness x y xy
    exact False.elim (bad (h z zx))
  · intro h z zx
    apply sub_overlap
    unfold inside at *
    grind

def nestedChain (x y : Seg A) : Prop :=
  inside x y ∧ ∀ u v, inside x u → inside u y → inside x v → inside v y →
    inside u v ∨ inside v u

theorem nested_end (x y : Seg A) :
    nestedChain x y ↔ inside x y ∧ (x.l = y.l ∨ x.r = y.r) := by
  constructor
  · rintro ⟨xy,h⟩
    refine ⟨xy,?_⟩
    have := x.good
    unfold inside at xy h
    have split := h ⟨y.l,x.r,by grind⟩ ⟨x.l,y.r,by grind⟩
    simp only at split
    grind
  · rintro ⟨xy,h⟩
    refine ⟨xy,?_⟩
    intro u v
    unfold inside at *
    grind

def rowUnion (x y : Seg A) : Prop := ∃ w, ∀ z,
  overlaps w z ↔ overlaps x z ∨ overlaps y z

theorem union_end (x y : Seg A) (ord : x.r ≤ y.l) :
    rowUnion x y ↔ x.r = y.l := by
  have l := x.good
  have r := y.good
  constructor
  · rintro ⟨w,h⟩
    have wx := (compare_rows x w).mp (fun z hz => (h z).mpr (Or.inl hz))
    have wy := (compare_rows y w).mp (fun z hz => (h z).mpr (Or.inr hz))
    by_cases e : x.r = y.l
    · exact e
    have gap := h ⟨x.r,y.l,by grind⟩
    unfold inside at wx wy
    simp only [overlaps] at gap
    grind
  · intro e
    refine ⟨⟨x.l,y.r,by grind⟩,?_⟩
    intro z
    have := z.good
    simp only [overlaps]
    grind

theorem decode_ends (x y : Seg A) :
    (nestedChain x y ∨ nestedChain y x ∨ (¬ overlaps x y ∧ rowUnion x y)) ↔
      meet x.l x.r y.l y.r := by
  rw [nested_end,nested_end]
  have gx := x.good
  have gy := y.good
  have xy := union_end x y
  have yx := union_end y x
  have flip : rowUnion y x ↔ rowUnion x y := by
    simp only [rowUnion, or_comm]
  unfold inside overlaps meet
  grind

#print axioms strict_bit
#print axioms sub_overlap
#print axioms split_witness
#print axioms compare_rows
#print axioms compare_fields
#print axioms nested_end
#print axioms union_end
#print axioms decode_ends
end Strict
end FirstRecord
