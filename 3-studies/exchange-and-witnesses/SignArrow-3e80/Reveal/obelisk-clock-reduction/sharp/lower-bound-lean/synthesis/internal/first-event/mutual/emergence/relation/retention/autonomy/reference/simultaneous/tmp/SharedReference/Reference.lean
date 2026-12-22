import BoundaryLaw
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Native.rigid
#print axioms Capacity.least
#print axioms Capacity.witness
#print axioms RationalPorts.sentence

namespace RefFrame
open Obelisk.One
noncomputable section
variable {P : Type} {H : Op P}
def preserves (H : Op P) (f : P → P) :=
  ∀ a b x, f (s H a b x) = s H (f a) (f b) (f x)
def Aut (H : Op P) := {e : P ≃ P // preserves H e}
def identity (H : Op P) : Aut H := ⟨Equiv.refl _,fun _ _ _ => rfl⟩
def join (e f : Aut H) : Aut H :=
  ⟨e.val.trans f.val,by intro a b x;simp only [Equiv.trans_apply];rw [e.property,f.property]⟩
def inverse (e : Aut H) : Aut H :=
  ⟨e.val.symm,by intro a b x;apply e.val.injective;rw [Equiv.apply_symm_apply,e.property]
                 simp⟩
def exchange (h : Axiom H) (a b : P) : Aut H :=
  let L := (axiom_iff H).mp h
  ⟨⟨s H a b,s H a b,L.twice a b,L.twice a b⟩,L.carry a b⟩
theorem ext {e f : Aut H} (k : ∀ x, e.val x = f.val x) : e = f :=
  Subtype.ext (Equiv.ext k)
def rigid (H : Op P) (A : Set P) := ∀ e : Aut H, (∀ x ∈ A, e.val x = x) → ∀ x, e.val x = x
def observe (A : Set P) (e : Aut H) := fun x : A => e.val x.val
theorem base (A : Set P) :
    Return.solve (observe (H:=H) A) id ↔ rigid H A := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro t e k x
    have u : e = identity H := t e (identity H) (funext fun x => k _ x.property)
    rw [u];rfl
  · intro t e f h
    apply ext;intro x
    have g : ∀ y ∈ A, (join e (inverse f)).val y = y := by
      intro y m
      exact f.val.symm_apply_eq.mpr (congrFun h ⟨y,m⟩)
    exact f.val.symm_apply_eq.mp (t _ g x)
theorem pairFails (h : Axiom H) (m : Room P) {a b : P} (ab : a ≠ b) :
    ¬rigid H {a,b} := by
  intro k
  have f := ((axiom_iff H).mp h).fixed m a b ab
  obtain ⟨c,u,v⟩ := m a b ab
  have d := k (exchange h a b) (fun x e => (f x).mpr e) c
  exact (not_or.mpr ⟨u.symm,v.symm⟩) ((f c).mp d)
end
end RefFrame
#print axioms RefFrame.ext
#print axioms RefFrame.base
#print axioms RefFrame.pairFails

namespace Generators
open Obelisk.One RefFrame RationalPorts
noncomputable section
variable {P : Type} {H : Op P} {A : Set P}

inductive has (H : Op P) (A : Set P) : P → Prop where
  | seed {x} : x ∈ A → has H A x
  | use {a b x} : has H A a → has H A b → has H A x → has H A (s H a b x)

def total (H : Op P) (A : Set P) := ∀ x, has H A x
theorem map {f : P → P} (e : preserves H f) {B : Set P} (k : ∀ x ∈ A, f x ∈ B)
    {x} (r : has H A x) : has H B (f x) := by
  induction r with
  | seed t => exact .seed (k _ t)
  | use _ _ _ i j l => rw [e];exact .use i j l
theorem unique {f g : P → P} (u : preserves H f) (v : preserves H g)
    (k : ∀ x ∈ A, f x = g x) {x} (r : has H A x) : f x = g x := by
  induction r with
  | seed t => exact k _ t
  | use _ _ _ i j l => rw [u,v,i,j,l]
theorem locks (k : total H A) : rigid H A :=
  fun e h x => unique e.property (g:=id) (fun _ _ _ => rfl) h (k x)

def std : Set Pt := {none,some 0,some 1}
theorem pole : has op std none := .seed (by simp [std])
theorem zero : has op std (some 0) := .seed (by simp [std])
theorem unit : has op std (some 1) := .seed (by simp [std])
theorem negate {x : ℚ} (k : has op std (some x)) : has op std (some (-x)) := by
  have e := has.use pole zero k
  simpa [affine] using e
theorem reciprocate {p : ℚ} (e : p ≠ 0) (u : has op std (some p)) :
    has op std (some p⁻¹) := by
  have k : s op (some 1) (some (-1)) (some p) = some p⁻¹ := by
    rw [harmonic (by norm_num)]
    simp only [form,det];field_simp;ring
  rw [← k];exact .use unit (negate unit) u
theorem scaleNat {p : ℚ} (j : p ≠ 0) (g : has op std (some p)) (n : ℕ) :
    has op std (some (n*p)) := by
  induction n with
  | zero => simpa using zero
  | succ n ih =>
    have v := has.use pole (has.use zero g pole) (has.use pole zero ih)
    rw [← Coordinates.step,Concrete.stepQ _ _ j] at v
    simpa [add_mul] using v
theorem scaleInt {p : ℚ} (j : p ≠ 0) (g : has op std (some p)) (n : ℤ) :
    has op std (some (n*p)) := by
  cases n with
  | ofNat n => simpa using scaleNat j g n
  | negSucc n =>
    have u := negate (scaleNat j g (n+1))
    convert u using 2
    push_cast;ring
theorem rational : total op std := by
  rintro (_|q)
  · exact pole
  have d : (q.den:ℚ) ≠ 0 := by exact_mod_cast q.den_ne_zero
  have v : has op std (some (q.den:ℚ)) := by simpa using scaleNat one_ne_zero unit q.den
  have k := scaleInt (inv_ne_zero d) (reciprocate d v) q.num
  rwa [← div_eq_mul_inv,Rat.num_div_den] at k
theorem triple {a b c : Pt} (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    total op {a,b,c} := by
  obtain ⟨g,h,l,m,n⟩ := TripleLoss.normalize ab ac bc
  intro x
  have k (y : Pt) (p : y ∈ std) : g.symm y ∈ ({a,b,c}:Set Pt) := by
    simp only [std,Set.mem_insert_iff,Set.mem_singleton_iff] at p ⊢
    rcases p with p|p|p
    · exact Or.inl (g.symm_apply_eq.mpr (p.trans l.symm))
    · exact Or.inr (Or.inl (g.symm_apply_eq.mpr (p.trans m.symm)))
    · exact Or.inr (Or.inr (g.symm_apply_eq.mpr (p.trans n.symm)))
  simpa using map (H:=op) (f:=g.symm) (natural (undo h)) k (rational (g x))
end
end Generators
#print axioms Generators.map
#print axioms Generators.unique
#print axioms Generators.locks
#print axioms Generators.pole
#print axioms Generators.zero
#print axioms Generators.unit
#print axioms Generators.negate
#print axioms Generators.reciprocate
#print axioms Generators.scaleNat
#print axioms Generators.scaleInt
#print axioms Generators.rational
#print axioms Generators.triple

namespace Worlds
open RefFrame Obelisk.One
noncomputable section
variable {P Y : Type} {H : Op P}
def avoid (A B : Set P) (e : Aut H) := ∀ x ∈ A, e.val x ∉ B
def separate (A B : Set P) (e f : Aut H) := ∀ a ∈ A, ∀ b ∈ B, e.val a ≠ f.val b
theorem move (h : Axiom H) (j : ℕ → P) (inj : Function.Injective j)
    {A B : Set P} (a : A.Finite) (b : B.Finite) : ∃ e : Aut H, avoid A B e := by
  have l := (axiom_iff H).mp h
  obtain ⟨o,ho⟩ := Capacity.fresh j inj a
  let bad (x : P) := {t | t ≠ o ∧ s H o t x ∈ B}
  have d (x : P) (k : x ∈ A) : (bad x).Finite := by
    have xo : x ≠ o := fun t => ho (t ▸ k)
    have i : Set.InjOn (fun t => s H o t x) (bad x) := by
      intro r v t w m
      change s H o r x = s H o t x at m
      have g : s H o r (s H o t x) = x := by rw [← m,l.twice]
      exact ((l.contact (Ne.symm v.1) (Ne.symm w.1) (.inl rfl) (.inl rfl) x).mp g).resolve_right xo
    exact Set.Finite.of_finite_image (b.subset (by rintro _ ⟨t,k,rfl⟩;exact k.2)) i
  obtain ⟨t,u⟩ := Capacity.fresh j inj ((a.biUnion d).insert o)
  refine ⟨exchange h o t,fun x k f => ?_⟩
  exact u (Or.inr (Set.mem_biUnion k (show t ∈ bad x from ⟨fun y => u (Or.inl y),f⟩)))

theorem bridge (h : Axiom H) (j : ℕ → P) (inj : Function.Injective j)
    {A B : Set P} (a : A.Finite) (b : B.Finite) (e f : Aut H) :
    ∃ g : Aut H, separate A B e g ∧ separate A B f g := by
  obtain ⟨g,w⟩ := move h j inj b ((a.image e.val).union (a.image f.val))
  exact ⟨g,fun x k y l t => w y l (Or.inl ⟨x,k,t⟩),
    fun x k y l t => w y l (Or.inr ⟨x,k,t⟩)⟩

theorem agreement (h : Axiom H) (j : ℕ → P) (inj : Function.Injective j)
    {A B : Set P} (a : A.Finite) (b : B.Finite) (r t : Aut H → Y)
    (same : ∀ e f, separate A B e f → r e = t f) :
    ∃ c, (∀ e, r e = c) ∧ ∀ f, t f = c := by
  have d (e f : Aut H) : r e = r f := by
    obtain ⟨g,u,v⟩ := bridge h j inj a b e f
    exact (same e g u).trans (same f g v).symm
  refine ⟨r (identity H),fun e => d e _,fun f => ?_⟩
  obtain ⟨g,u,_⟩ := bridge h j inj b a f f
  exact (same g f (fun x k y l => (u y l x k).symm)).symm.trans (d _ _)

theorem noPoint (h : Axiom H) (j : ℕ → P) (inj : Function.Injective j)
    {A B : Set P} (a : A.Finite) (b : B.Finite) (r t : Aut H → P)
    (equiv : ∀ e g, r (join e g) = g.val (r e)) :
    ∃ e f, separate A B e f ∧ r e ≠ t f := by
  by_contra! k
  obtain ⟨c,u,_⟩ := agreement h j inj a b r t k
  have m := of_triple (inj.ne (show 0≠1 by decide))
    (inj.ne (show 0≠2 by decide)) (inj.ne (show 1≠2 by decide))
  obtain ⟨y,p⟩ := Capacity.fresh j inj (Set.finite_singleton c)
  obtain ⟨l,w,d⟩ := Native.transit h m c y
  have z := equiv (identity H) (exchange h l w)
  rw [u,u] at z
  exact p (Eq.symm (z.trans d))
end
end Worlds
#print axioms Worlds.move
#print axioms Worlds.bridge
#print axioms Worlds.agreement
#print axioms Worlds.noPoint

namespace Gauge
open RefFrame Obelisk.One Capacity
noncomputable section
variable {P Y Z : Type} {H : Op P}

def rel (e f : Aut H) := join f (inverse e)
theorem coord (e f : Aut H) (x : P) : e.val ((rel e f).val x) = f.val x :=
  e.val.apply_symm_apply _
theorem intrinsic (e f g : Aut H) : rel (join e g) (join f g) = rel e f := by
  apply RefFrame.ext;intro x
  change e.val.symm (g.val.symm (g.val (f.val x))) = e.val.symm (f.val x)
  simp
theorem complete (e f u v : Aut H) :
    rel e f = rel u v ↔ ∃ g, join e g = u ∧ join f g = v := by
  constructor
  · intro k
    refine ⟨join (inverse e) u,?_,?_⟩
    · apply RefFrame.ext;intro x
      change u.val (e.val.symm (e.val x)) = u.val x
      simp
    · apply RefFrame.ext;intro x
      change u.val ((rel e f).val x) = v.val x
      rw [k,coord]
  · rintro ⟨g,rfl,rfl⟩
    exact (intrinsic e f g).symm

def shift (e : Aut H) (p : Edge P) : Edge P := ⟨e.val p.a,e.val p.b,e.val.injective.ne p.ne⟩
def allowed (H : Op P) (A : Set P) (r : Edge P → Y) :=
  ∀ e : Aut H, (∀ x ∈ A, e.val x=x) → ∀ p, r (shift e p) = r p
def profile (H : Op P) (A : Set P) (p : Edge P) (r : {f : Edge P → Prop // allowed H A f}) := r.val p
theorem legal (H : Op P) (A : Set P) : allowed H A (profile H A) := by
  intro e k p;funext r;exact r.property e k p
theorem frozen (h : Axiom H) (m : Room P) (A : Set P) (r : Edge P → Y) (t : Edge P → Z)
    (u : allowed H A r) (k : Return.solve (message r t) (bit H)) : rigid H A := by
  have L := ((Capacity.exact h m r t).mp k).1
  intro e g x
  by_contra bad
  obtain ⟨y,b,d⟩ := m (e.val x) x bad
  let p : Edge P := ⟨x,y,d⟩
  have z : e.val x ∈ ends (shift e p) := Or.inl rfl
  rw [L _ _ (u e g p)] at z
  exact z.elim bad b
theorem remembers {A : Set P} (j : rigid H A) : keeps (profile H A) := by
  intro p q e
  have k : allowed H A (fun t => t = p) := by
    intro f a z
    have v : shift f z = z := by
      rcases z with ⟨x,y,l⟩;simp [shift,j f a]
    rw [v]
  have v : p=p ↔ q=p := (congrFun e ⟨_,k⟩).to_iff
  exact congrArg ends (v.mp rfl).symm

theorem criterion (h : Axiom H) (m : Room P) (A : Set P) :
    Return.solve (message (profile H A) (profile H A)) (bit H) ↔ rigid H A :=
  ⟨frozen h m A _ _ (legal H A),fun v => (Capacity.exact h m _ _).mpr ⟨remembers v,remembers v⟩⟩
theorem equivalence (h : Axiom H) (m : Room P) (A : Set P) :
    Return.solve (message (profile H A) (profile H A)) (bit H) ↔
    Return.solve (observe (H:=H) A) id :=
  (criterion h m A).trans (base A).symm
theorem strong (h : Axiom H) (m : Room P) {a b : P} (ab : a ≠ b)
    (r : Edge P → Y) (t : Edge P → Z) (u : allowed H {a,b} r) :
    ¬Return.solve (message r t) (bit H) :=
  fun k => pairFails h m ab (frozen h m _ r t u k)
end
end Gauge
#print axioms Gauge.coord
#print axioms Gauge.intrinsic
#print axioms Gauge.complete
#print axioms Gauge.legal
#print axioms Gauge.frozen
#print axioms Gauge.remembers
#print axioms Gauge.criterion
#print axioms Gauge.equivalence
#print axioms Gauge.strong

namespace Triple
open RefFrame Obelisk.One RationalPorts Generators Worlds
noncomputable section
def L : Set Pt := {none,some 0,some 1,some (-1)}
def R : Set Pt := {some 2,some 3,some 4,some 5}
theorem leftFinite : L.Finite := by
  unfold L;exact (((Set.finite_singleton _).insert _).insert _).insert _
theorem rightFinite : R.Finite := by
  unfold R;exact (((Set.finite_singleton _).insert _).insert _).insert _
theorem apart : separate L R (identity op) (identity op) := by
  intro a u b v
  change a ≠ b
  simp only [L,R,Set.mem_insert_iff,Set.mem_singleton_iff] at u v
  rcases u with rfl|rfl|rfl|rfl <;> rcases v with rfl|rfl|rfl|rfl <;> norm_num
theorem yes : s op none (some 0) (some 1) = some (-1) := by rw [affine];norm_num
theorem no : s op (some 2) (some 3) (some 4) ≠ some 5 := by
  rw [Ne,harmonic (by norm_num)];norm_num [form,det]
theorem noMap : ¬∃ g : Aut op, g.val none = some 2 ∧ g.val (some 0)=some 3 ∧
    g.val (some 1)=some 4 ∧ g.val (some (-1))=some 5 := by
  rintro ⟨g,a,b,c,d⟩
  rw [← yes,g.property,a,b,c] at d
  exact no d

theorem full : total op L ∧ total op R := by
  have widen {A B : Set Pt} (t : total op A) (i : A ⊆ B) : total op B :=
    fun x => Generators.map (f:=id) (H:=op) (fun _ _ _ => rfl) (fun _ h => i h) (t x)
  refine ⟨widen rational ?_,widen (triple (a:=some 2) (b:=some 3) (c:=some 4)
    (by norm_num) (by norm_num) (by norm_num)) ?_⟩
  · intro x; simp only [std,L,Set.mem_insert_iff,Set.mem_singleton_iff];tauto
  · intro x; simp only [R,Set.mem_insert_iff,Set.mem_singleton_iff];tauto

theorem counterexample : Axiom op ∧ separate L R (identity op) (identity op) ∧
    s op none (some 0) (some 1) = some (-1) ∧
    s op (some 2) (some 3) (some 4) ≠ some 5 ∧ total op L ∧ total op R :=
  ⟨sentence,apart,yes,no,full⟩
theorem anchored {a b c : Pt} (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    Return.solve (Capacity.message (Gauge.profile op {a,b,c}) (Gauge.profile op {a,b,c})) (Capacity.bit op) :=
  (Gauge.criterion sentence Concrete.roomPt _).mpr (locks (triple ab ac bc))
end
end Triple
#print axioms Triple.leftFinite
#print axioms Triple.rightFinite
#print axioms Triple.apart
#print axioms Triple.yes
#print axioms Triple.no
#print axioms Triple.noMap
#print axioms Triple.full
#print axioms Triple.counterexample
#print axioms Triple.anchored

namespace Alignment
open RefFrame Obelisk.One RationalPorts Worlds TripleLoss
noncomputable section
variable {A B : Set Pt}
abbrev State (A B : Set Pt) := {e : Aut op // avoid A B e}
def image (x : Pt) (u : State A B) := u.val.val x
def next (a : Pt) (q : Pt → Pt) (u : State A B) :=
  (image a u,image (q (image a u)) u)
def answers (u : State A B) (x y : Pt) := image x u = y
theorem identifies : Function.Injective (answers (A:=A) (B:=B)) := by
  intro u v e;apply Subtype.ext;apply RefFrame.ext;intro x
  have t : answers u x (image x u) := rfl
  rw [e] at t
  exact Eq.symm t
theorem determine {a b c : Pt} (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    {u v : State A B} (i : image a u = image a v) (j : image b u = image b v)
    (k : image c u = image c v) : u=v := by
  apply Subtype.ext;apply RefFrame.ext;intro x
  apply Generators.unique u.val.property v.val.property _ (Generators.triple ab ac bc x)
  intro y p
  simp only [Set.mem_insert_iff,Set.mem_singleton_iff] at p
  rcases p with rfl|rfl|rfl
  · exact i
  · exact j
  · exact k
theorem three {a b c : Pt} (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    Return.solve (fun u : State A B => (image a u,image b u,image c u)) answers := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro u v e
  obtain ⟨i,g⟩ := Prod.mk.inj e
  exact congrArg answers (determine ab ac bc i (Prod.mk.inj g).1 (Prod.mk.inj g).2)

theorem nzQ (n : ℕ) : (n:ℚ)+1 ≠ 0 := by
  have k : (0:ℚ) ≤ n := by exact_mod_cast Nat.zero_le n
  linarith
def twist (g : Pt ≃ Pt) (k : good g) (n : ℕ) : Aut op :=
  ⟨(g.trans (dilate _ (nzQ n))).trans g.symm,
    natural (compose (compose k (dilation _ (nzQ n))) (undo k))⟩
theorem through {g : Pt ≃ Pt} (k : good g) {a b : Pt}
    (x : g a=none) (y : g b=some 0) (n : ℕ) :
    (twist g k n).val a = a ∧ (twist g k n).val b = b := by
  constructor <;> apply g.injective <;> simp [twist,dilate,x,y]
theorem varies {g : Pt ≃ Pt} (k : good g) {a b : Pt}
    (x : g a=none) (y : g b=some 0) {z : Pt} (u : z ≠ a) (v : z ≠ b) :
    Function.Injective (fun n => (twist g k n).val z) := by
  cases r : g z with
  | none => exact (u (g.injective (r.trans x.symm))).elim
  | some d =>
    have p : d ≠ 0 := by intro e;subst d;exact v (g.injective (r.trans y.symm))
    intro i j h
    simp [twist,dilate,r] at h
    have l : d*((j:ℚ)+1) = d*((i:ℚ)+1) :=
      (div_eq_div_iff (nzQ i) (nzQ j)).mp h
    have z' : (j:ℚ)+1=(i:ℚ)+1 := mul_left_cancel₀ p l
    exact_mod_cast (add_right_cancel z').symm

theorem abundant (l : A.Finite) (r : B.Finite) (u : State A B)
    {a b : Pt} (ab : a ≠ b) :
    ∃ f : ℕ → State A B, Function.Injective f ∧
      ∀ i, image a (f i) = image a u ∧ image b (f i) = image b u := by
  obtain ⟨g,k,x,y⟩ := normal ab
  let rot := fun n => join (twist g k n) u.val
  have fix (n) : (rot n).val a = image a u ∧ (rot n).val b = image b u :=
    ⟨congrArg u.val.val (through k x y n).1,congrArg u.val.val (through k x y n).2⟩
  have distinct {z : Pt} (p : z ≠ a) (q : z ≠ b) :
      Function.Injective (fun n => (rot n).val z) :=
    u.val.val.injective.comp (varies k x y p q)
  let bad := fun z => {n | (rot n).val z ∈ B}
  have finiteBad (z) (e : z ∈ A) : (bad z).Finite := by
    by_cases p : z = a
    · subst z
      exact Set.finite_empty.subset (fun n t => u.property _ e (Eq.mp (congrArg (fun z => z ∈ B) (fix n).1) t))
    by_cases q : z = b
    · subst z
      exact Set.finite_empty.subset (fun n t => u.property _ e (Eq.mp (congrArg (fun z => z ∈ B) (fix n).2) t))
    exact r.preimage (distinct p q).injOn
  let E := (Set.univ : Set ℕ) \ (⋃ z ∈ A, bad z)
  have i : E.Infinite := Set.infinite_univ.sdiff (l.biUnion finiteBad)
  have := i.to_subtype
  let t := Infinite.natEmbedding E
  have valid (n : ℕ) : avoid A B (rot (t n).val) := by
    intro z h j
    exact (t n).property.2 (Set.mem_biUnion h (show (t n).val ∈ bad z from j))
  refine ⟨fun n => ⟨rot (t n).val,valid n⟩,?_,fun n => fix _⟩
  obtain ⟨c,p,q⟩ := Concrete.roomPt a b ab
  intro n m e
  exact t.injective (Subtype.ext (distinct p.symm q.symm (congrArg (image c) e)))

theorem adaptive (l : A.Finite) (r : B.Finite) (u : State A B) (a : Pt) (q : Pt → Pt) :
    ∃ f : ℕ → State A B, Function.Injective f ∧ ∀ i, next a q (f i) = next a q u := by
  by_cases d : a = q (image a u)
  · obtain ⟨b,e⟩ : ∃ b : Pt, a ≠ b := by
      by_cases w : a = none
      · exact ⟨some 0,by simp [w]⟩
      · exact ⟨none,w⟩
    obtain ⟨f,g,h⟩ := abundant l r u e
    exact ⟨f,g,fun i => by unfold next;rw [(h i).1,← d,(h i).1]⟩
  obtain ⟨f,g,h⟩ := abundant l r u d
  exact ⟨f,g,fun i => by unfold next;rw [(h i).1,(h i).2]⟩
theorem noFinite {Y : Type} [Finite Y] (l : A.Finite) (r : B.Finite)
    (u : State A B) (a : Pt) (q : Pt → Pt) (tag : State A B → Y) :
    ¬Return.solve (fun v => (next a q v,tag v)) answers := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  obtain ⟨f,g,h⟩ := adaptive l r u a q
  intro k
  have j : Function.Injective (tag ∘ f) := fun i j e =>
    g (identifies (k (f i) (f j) (Prod.ext ((h i).trans (h j).symm) e)))
  have : Finite ℕ := Finite.of_injective _ j
  exact not_finite ℕ
end
end Alignment
#print axioms Alignment.identifies
#print axioms Alignment.determine
#print axioms Alignment.three
#print axioms Alignment.nzQ
#print axioms Alignment.through
#print axioms Alignment.varies
#print axioms Alignment.abundant
#print axioms Alignment.adaptive
#print axioms Alignment.noFinite

namespace Binary
open Alignment RationalPorts
noncomputable section
variable {A B : Set Pt} {n k : ℕ}

structure Family (A B : Set Pt) (n : ℕ) where
  f : Fin n → State A B
  inj : Function.Injective f
  a : Pt
  b : Pt
  diff : a ≠ b
  fst : ∀ i j, image a (f i) = image a (f j)
  snd : ∀ i j, image b (f i) = image b (f j)

theorem existsFamily (l : A.Finite) (r : B.Finite) (s : State A B)
    {a b : Pt} (ab : a ≠ b) (n : ℕ) : Nonempty (Family A B n) := by
  obtain ⟨f,u,v⟩ := abundant l r s ab
  exact ⟨⟨fun i => f i.val,u.comp Fin.val_injective,a,b,ab,
    fun i j => (v i.val).1.trans (v j.val).1.symm,
    fun i j => (v i.val).2.trans (v j.val).2.symm⟩⟩

inductive Plan : ℕ → Type where
  | stop : Plan 0
  | ask {k : ℕ} (x y : Pt) (yes no : Plan k) : Plan (k+1)
def run (v : State A B) : {k : ℕ} → Plan k → List Bool
  | _, .stop => []
  | _, .ask x y yes no => if image x v = y then true :: run v yes else false :: run v no

variable (F : Family A B n)
theorem point {x : Pt} (a : F.a ≠ x) (b : F.b ≠ x) :
    Function.Injective (fun i => image x (F.f i)) :=
  fun i j e => F.inj (determine F.diff a b (F.fst i j) (F.snd i j) e)
theorem needle (x y : Pt) :
    (∀ i, image x (F.f i) = y) ∨
    (∀ i j, image x (F.f i) = y → image x (F.f j) = y → i=j) := by
  by_cases h : ∀ i, image x (F.f i) = y
  · exact Or.inl h
  right;intro i j u v
  by_cases a : F.a = x
  · subst x;exact (h fun k => (F.fst k i).trans u).elim
  by_cases b : F.b = x
  · subst x;exact (h fun k => (F.snd k i).trans u).elim
  exact point F a b (u.trans v.symm)

theorem residual (q : Plan k) :
    ∃ S : Finset (Fin n), S.card ≤ k ∧ ∃ w, ∀ i ∉ S, run (F.f i) q = w := by
  induction q with
  | stop => exact ⟨∅,by simp,[],fun _ _ => rfl⟩
  | @ask k x y yes no ih jh =>
    rcases needle F x y with all|few
    · obtain ⟨S,t,w,p⟩ := ih
      exact ⟨S,by omega,true::w,fun i u => by simp [run,all,p i u]⟩
    obtain ⟨S,t,w,p⟩ := jh
    by_cases k' : ∃ i, image x (F.f i) = y
    · obtain ⟨j,l⟩ := k'
      refine ⟨insert j S,(Finset.card_insert_le _ _).trans (by omega),false::w,?_⟩
      intro i g
      have u : image x (F.f i) ≠ y := fun e => g (by rw [few i j e l];simp)
      have z : i ∉ S := fun r => g (Finset.mem_insert_of_mem r)
      simp [run,u,p _ z]
    · push Not at k'
      exact ⟨S,by omega,false::w, fun i u => by simp [run,k',p i u]⟩

def goal (i : Fin n) := answers (F.f i)
def read {Y : Type} (q : Plan k) (tag : Fin n → Y) (i : Fin n) := (run (F.f i) q,tag i)
theorem lower {Y : Type} [Fintype Y] (q : Plan k) (tag : Fin n → Y)
    (u : Return.solve (read F q tag) (goal F)) : n ≤ k + Fintype.card Y := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at u
  obtain ⟨S,t,w,p⟩ := residual F q
  have eq : (Finset.univ \ S).card + S.card = n := by
    simpa using Finset.card_sdiff_add_card_eq_card (Finset.subset_univ S)
  have d : (Finset.univ \ S).card ≤ (Finset.univ : Finset Y).card := by
    apply Finset.card_le_card_of_injOn tag (fun _ _ => Finset.mem_univ _)
    intro a ha b hb e
    exact F.inj (identifies (u a b (Prod.ext ((p a (Finset.mem_sdiff.mp ha).2).trans
      (p b (Finset.mem_sdiff.mp hb).2).symm) e)))
  rw [Finset.card_univ] at d
  omega

def scan (x : Pt) : (j : ℕ) → j ≤ n → Plan j
  | 0, _ => .stop
  | j+1, t => .ask x (image x (F.f ⟨j,t⟩)) (scan x j (by omega)) (scan x j (by omega))
theorem resolves {x : Pt} (a : F.a ≠ x) (b : F.b ≠ x) (t : k ≤ n) (i j : Fin n)
    (e : run (F.f i) (scan F x k t) = run (F.f j) (scan F x k t)) :
    i=j ∨ k ≤ i.val ∧ k ≤ j.val := by
  induction k with
  | zero => exact Or.inr ⟨Nat.zero_le _,Nat.zero_le _⟩
  | succ k ih =>
    have m := point F a b
    simp only [scan,run,show ∀ r l, image x (F.f r) = image x (F.f l) ↔ r=l from
        fun _ _ => m.eq_iff] at e
    split at e <;> split at e
    · left;exact Eq.trans (by assumption) (Eq.symm (by assumption))
    · simp at e
    · simp at e
    · rename_i hi hj
      have di : i.val ≠ k := fun q => hi (Fin.ext q)
      have dj : j.val ≠ k := fun q => hj (Fin.ext q)
      rcases ih (by omega) (List.cons.inj e).2 with h|⟨u,v⟩
      · exact Or.inl h
      · right;constructor <;> omega

theorem exactPrice (pos : 0 < n) (t : k ≤ n) (m : ℕ) :
    (∃ (q : Plan k) (tag : Fin n → Fin m), Return.solve (read F q tag) (goal F)) ↔
      0 < m ∧ n ≤ k+m := by
  constructor
  · rintro ⟨q,tag,e⟩
    have z := (tag ⟨0,pos⟩).isLt
    have j := lower F q tag e
    rw [Fintype.card_fin] at j;omega
  · rintro ⟨p,u⟩
    obtain ⟨x,a,b⟩ := Concrete.roomPt _ _ F.diff
    let tag : Fin n → Fin m := fun i => ⟨i.val-k,by omega⟩
    refine ⟨scan F x k t,tag,?_⟩
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
    intro i j e
    have v : tag i = tag j := (Prod.mk.inj e).2
    have w : i.val-k = j.val-k := congrArg Fin.val v
    apply congrArg (goal F)
    rcases resolves F a b t i j (Prod.mk.inj e).1 with h|⟨l,r⟩
    · exact h
    · omega
end
end Binary
#print axioms Binary.existsFamily
#print axioms Binary.point
#print axioms Binary.needle
#print axioms Binary.residual
#print axioms Binary.lower
#print axioms Binary.resolves
#print axioms Binary.exactPrice

namespace Common
open RefFrame Obelisk.One RationalPorts Generators Worlds Alignment
noncomputable section
def state : State Triple.R Triple.L :=
  ⟨identity op,fun _ v h => Triple.apart _ h _ v rfl⟩
theorem instances :
    (∀ n, Nonempty (Binary.Family Triple.R Triple.L n)) ∧
    (∀ (Y : Type) [Finite Y] (a : Pt) (q : Pt → Pt) (tag : State Triple.R Triple.L → Y),
      ¬Return.solve (fun v => (Alignment.next a q v,tag v)) answers) ∧
    Return.solve (fun v : State Triple.R Triple.L =>
      (image none v, image (some 0) v, image (some 1) v)) answers :=
  ⟨Binary.existsFamily Triple.rightFinite Triple.leftFinite state TripleLoss.pre.1,
    fun _ _ => Alignment.noFinite Triple.rightFinite Triple.leftFinite state,
    three TripleLoss.pre.1 TripleLoss.pre.2.1 TripleLoss.pre.2.2⟩

def val4 (i : Fin 4) : Pt := some (2+(i.val:ℚ))
theorem enumerated {x : Pt} (h : x ∈ Triple.R) : ∃ i : Fin 4, val4 i=x := by
  simp only [Triple.R,Set.mem_insert_iff,Set.mem_singleton_iff] at h
  rcases h with rfl|rfl|rfl|rfl
  · exact ⟨0,by norm_num [val4]⟩
  · exact ⟨1,by norm_num [val4]⟩
  · exact ⟨2,by norm_num [val4]⟩
  · exact ⟨3,by norm_num [val4]⟩
theorem excluded (i j k t : Fin 4) (ij : i ≠ j) (ik : i ≠ k) (jk : j ≠ k) :
    form (val4 i) (val4 j) (val4 k) (val4 t) ≠ 0 := by
  have e : ∀ a b c d : Fin 4, a ≠ b → a ≠ c → b ≠ c →
      ((a.val:ℤ)-c.val)*(b.val-d.val : ℤ) + ((a.val:ℤ)-d.val)*(b.val-c.val : ℤ) ≠ 0 := by
    decide +kernel
  have k' : ((i.val:ℚ)-k.val)*(j.val-t.val : ℚ) + ((i.val:ℚ)-t.val)*(j.val-k.val : ℚ) ≠ 0 := by
    exact_mod_cast e i j k t ij ik jk
  simp only [form,val4,det,add_sub_add_left_eq_sub]
  exact k'
theorem intrinsic : ¬∃ e : Aut op, ∀ x ∈ Triple.L, e.val x ∈ Triple.R := by
  rintro ⟨e,u⟩
  obtain ⟨i,a⟩ := enumerated (u none (by simp [Triple.L]))
  obtain ⟨j,b⟩ := enumerated (u (some 0) (by simp [Triple.L]))
  obtain ⟨k,c⟩ := enumerated (u (some 1) (by simp [Triple.L]))
  obtain ⟨t,d⟩ := enumerated (u (some (-1)) (by simp [Triple.L]))
  have neq {i j : Fin 4} {x y : Pt} (f : val4 i = e.val x) (g : val4 j = e.val y)
      (p : x ≠ y) : i ≠ j := fun z => p (e.val.injective (f.symm.trans ((congrArg val4 z).trans g)))
  have a' := excluded i j k t (neq a b TripleLoss.pre.1)
    (neq a c TripleLoss.pre.2.1) (neq b c TripleLoss.pre.2.2)
  rw [a,b,c,d] at a'
  apply a'
  rw [← harmonic (e.val.injective.ne TripleLoss.pre.1),← e.property,Triple.yes]

theorem commonConstant {Y : Type} (r t : Aut op → Y)
    (same : ∀ e f, separate Triple.L Triple.R e f → r e=t f) :
    ∃ c, (∀ e, r e = c) ∧ ∀ f, t f=c :=
  agreement sentence _ (Coordinates.infinite sentence TripleLoss.pre.1
    TripleLoss.pre.2.1 TripleLoss.pre.2.2).1 Triple.leftFinite Triple.rightFinite r t same

theorem inaccessible (r t : Aut op → Pt) (u : ∀ e g, r (join e g) = g.val (r e)) :
    ∃ e f, separate Triple.L Triple.R e f ∧ r e ≠ t f :=
  noPoint sentence _ (Coordinates.infinite sentence TripleLoss.pre.1
    TripleLoss.pre.2.1 TripleLoss.pre.2.2).1 Triple.leftFinite Triple.rightFinite r t u
end
end Common
#print axioms Common.instances
#print axioms Common.enumerated
#print axioms Common.excluded
#print axioms Common.intrinsic
#print axioms Common.commonConstant
#print axioms Common.inaccessible

namespace Price
open RefFrame Obelisk.One RationalPorts Generators
noncomputable section

def cook (x y z : Pt) : Pt × Pt × Pt :=
  let p := s op x z y
  (p,s op p x z,s op p x y)

theorem recipe (e : Aut op) : cook (e.val (some 2)) (e.val (some 3)) (e.val (some 4)) =
    (e.val none,e.val (some 0),e.val (some 1)) := by
  have pole : s op (some 2) (some 4) (some 3) = none := by
    rw [harmonic (by norm_num)];norm_num [form,det]
  have k (a b t : Pt) : s op (e.val a) (e.val b) (e.val t) = e.val (s op a b t) := (e.property a b t).symm
  simp only [cook,k,pole,affine]
  norm_num

abbrev Lab := Aut op × Bool × Bool
abbrev Reading := (Pt × Pt × Pt) × Pt × Pt
def privateL (i : Bool) : Pt := if i then some (-2) else some (-3)
def privateR (i : Bool) : Pt := if i then some 6 else some 7
def left (x : Lab) : Reading :=
  ((x.1.val none,x.1.val (some 0),x.1.val (some 1)),x.1.val (some (-1)),x.1.val (privateL x.2.1))
def right (x : Lab) : Reading :=
  ((x.1.val (some 2),x.1.val (some 3),x.1.val (some 4)),x.1.val (some 5),x.1.val (privateR x.2.2))
def ports (r : Reading) : Set Pt := {r.1.1,r.1.2.1,r.1.2.2,r.2.1,r.2.2}
theorem apart (x : Lab) : Disjoint (ports (left x)) (ports (right x)) := by
  rw [Set.disjoint_left]
  rintro y a b
  rcases x with ⟨g,u,v⟩
  simp only [ports,left,right,Set.mem_insert_iff,Set.mem_singleton_iff] at a b
  rcases a with rfl|rfl|rfl|rfl|rfl <;> simp only [g.val.injective.eq_iff] at b
  all_goals cases u <;> cases v <;> norm_num [privateL,privateR] at b

theorem frameEq {x y : Lab} (e : (left x).1=(left y).1) : x.1=y.1 := by
  obtain ⟨a,b⟩ := Prod.mk.inj e
  obtain ⟨c,d⟩ := Prod.mk.inj b
  apply RefFrame.ext;intro z
  apply Generators.unique x.1.property y.1.property _ (rational z)
  intro i k;simp only [std,Set.mem_insert_iff,Set.mem_singleton_iff] at k
  rcases k with rfl|rfl|rfl
  · exact a
  · exact c
  · exact d
theorem equalLeft (x y : Lab) : left x = left y ↔ x.1=y.1 ∧ x.2.1=y.2.1 := by
  constructor
  · intro u
    have e := frameEq (x:=x) (y:=y) (congrArg Prod.fst u)
    have b : x.1.val (privateL x.2.1)=y.1.val (privateL y.2.1) := congrArg (fun z : Reading => z.2.2) u
    rw [e] at b;apply y.1.val.injective at b
    refine ⟨e,?_⟩
    revert b;cases x.2.1 <;> cases y.2.1 <;> norm_num [privateL]
  · rintro ⟨a,b⟩;unfold left;rw [a,b]
theorem equalRight (x y : Lab) : right x = right y ↔ x.1=y.1 ∧ x.2.2=y.2.2 := by
  constructor
  · intro u
    have v := congrArg (fun z : Reading => cook z.1.1 z.1.2.1 z.1.2.2) u
    simp only [right,recipe] at v
    have e := frameEq (x:=x) (y:=y) v
    have b : x.1.val (privateR x.2.2)=y.1.val (privateR y.2.2) := congrArg (fun z : Reading => z.2.2) u
    rw [e] at b;apply y.1.val.injective at b
    refine ⟨e,?_⟩
    revert b;cases x.2.2 <;> cases y.2.2 <;> norm_num [privateR]
  · rintro ⟨a,b⟩;unfold right;rw [a,b]
theorem intersection {Y : Type} (goal : Lab → Y) :
    Return.solve left goal ∧ Return.solve right goal ↔ Return.solve Prod.fst goal := by
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres,equalLeft,equalRight]
  constructor
  · rintro ⟨p,q⟩ x y e
    exact (p x (x.1,x.2.1,y.2.2) ⟨rfl,rfl⟩).trans (q _ y ⟨e,rfl⟩)
  · intro h;exact ⟨fun x y k => h x y k.1,fun x y k => h x y k.1⟩

theorem privateFacts : ¬Return.solve left right ∧ ¬Return.solve right left := by
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres,equalLeft,equalRight]
  constructor
  · intro k
    have p : false = true := (k (identity op,false,false) (identity op,false,true) ⟨rfl,rfl⟩).2
    contradiction
  · intro k
    have p : false = true := (k (identity op,false,false) (identity op,true,false) ⟨rfl,rfl⟩).2
    contradiction
theorem joint : Return.solve (fun x => (left x,right x)) id := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  have u := (equalLeft x y).mp (Prod.mk.inj e).1
  have v := (equalRight x y).mp (Prod.mk.inj e).2
  exact Prod.ext u.1 (Prod.ext u.2 v.2)
theorem coexist : (∀ x, Disjoint (ports (left x)) (ports (right x))) ∧
    (¬Return.solve left right ∧ ¬Return.solve right left) ∧
    (Return.solve left Prod.fst ∧ Return.solve right Prod.fst) ∧
    Return.solve (fun x => (left x,right x)) id := by
  refine ⟨apart,privateFacts,(intersection _).mpr ?_,joint⟩
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  exact fun _ _ e => e
end
end Price
#print axioms Price.recipe
#print axioms Price.apart
#print axioms Price.frameEq
#print axioms Price.equalLeft
#print axioms Price.equalRight
#print axioms Price.intersection
#print axioms Price.privateFacts
#print axioms Price.joint
#print axioms Price.coexist

namespace Unlabelled
open RationalPorts RefFrame Obelisk.One
def turn (a b x : Pt) : Pt :=
  if a=b then x else
  match a,b,x with
  | none,some y,some z => some (2*y-z)
  | some y,none,some z => some (2*y-z)
  | some p,some q,none => some ((p+q)/2)
  | some p,some q,some z =>
    if 2*z-p-q=0 then none else some (((p+q)*z-2*p*q)/(2*z-p-q))
  | _,_,_ => none
theorem arithmetic (a b x : Pt) : s op a b x = turn a b x := by
  by_cases w : a=b
  · subst b;simp [turn]
  unfold turn;rw [ite_eq_right w]
  rcases a with _|p <;> rcases b with _|q <;> rcases x with _|z
  · contradiction
  · contradiction
  · exact RationalPorts.pole _
  · exact affine _ _
  · rw [symmetry];exact RationalPorts.pole _
  · rw [symmetry];exact affine _ _
  · rw [harmonic w];simp only [form,det];ring
  · rw [harmonic w]
    by_cases j : 2*z-p-q=0
    · simp only [ite_eq_left j,form,det];linarith
    · simp only [ite_eq_right j,form,det];linear_combination div_mul_cancel₀ ((p+q)*z-2*p*q) j

def shape (U : Set Pt) (a b c : Pt) : Prop :=
  a ∈ U ∧ b ∈ U ∧ c ∈ U ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c ∧
    s op a b c ∈ U ∧ s op a c (s op b c a) ∈ U

def LA : List Pt := [none,some 0,some 1,some (-1),some (3/2),some 11,some 12]
def RA : List Pt := [some 2,some 3,some 4,some (8/3),some 6,some 13,some 17,some 19]
def certificate (l : List Pt) (p q r : Pt) : Bool := l.all fun a =>
  l.all fun b => l.all fun c =>
    if a=b ∨ a=c ∨ b=c then true else
    if turn a b c ∈ l then
      if turn a c (turn b c a) ∈ l then decide (a=p ∧ b=q ∧ c=r) else true
    else true
set_option maxHeartbeats 3200000 in
theorem first : certificate LA none (some 0) (some 1) = true := by decide +kernel
set_option maxHeartbeats 3200000 in
theorem second : certificate RA (some 2) (some 3) (some 4) = true := by decide +kernel

theorem recognizes {l : List Pt} {p q r a b c : Pt} (h : certificate l p q r = true)
    {U : Set Pt} (k : ∀ x ∈ U, x ∈ l) (e : shape U a b c) : a=p ∧ b=q ∧ c=r := by
  obtain ⟨u,v,w,d,f,g,m,n⟩ := e
  have t := List.all_eq_true.mp (List.all_eq_true.mp (List.all_eq_true.mp h a (k _ u)) b (k _ v)) c (k _ w)
  simp only [arithmetic] at m n
  simpa [d,f,g,k _ m,k _ n] using t

theorem transport (g : Aut op) {U V : Set Pt} (h : ∀ x ∈ U, g.val x ∈ V) {a b c}
    (t : shape U a b c) : shape V (g.val a) (g.val b) (g.val c) := by
  obtain ⟨u,v,w,d,f,k,m,n⟩ := t
  refine ⟨h a u,h b v,h c w,g.val.injective.ne d,g.val.injective.ne f,g.val.injective.ne k,?_,?_⟩
  · rw [← g.property];exact h _ m
  · rw [← g.property b c a,← g.property];exact h _ n
end Unlabelled
#print axioms Unlabelled.arithmetic
#print axioms Unlabelled.first
#print axioms Unlabelled.second
#print axioms Unlabelled.recognizes
#print axioms Unlabelled.transport

namespace Raw
open Unlabelled Price RefFrame RationalPorts
noncomputable section

def A (i : Bool) : Finset Pt := {none,some 0,some 1,some (-1),some (3/2),some (if i then 11 else 12)}
def B (i : Bool) : Finset Pt := {some 2,some 3,some 4,some (8/3),some 6,some 13,some (if i then 17 else 19)}
def L (x : Lab) := (A x.2.1).image x.1.val
def R (x : Lab) := (B x.2.2).image x.1.val
theorem sizes (x : Lab) : (L x).card = 6 ∧ (R x).card = 7 := by
  unfold L R
  rw [Finset.card_image_of_injective _ x.1.val.injective,Finset.card_image_of_injective _ x.1.val.injective]
  cases x.2.1 <;> cases x.2.2 <;> decide +kernel
theorem disjoint (x : Lab) : Disjoint (L x) (R x) := by
  apply Finset.disjoint_left.mpr
  intro z p q
  obtain ⟨t,h,rfl⟩ := Finset.mem_image.mp p
  obtain ⟨y,k,m⟩ := Finset.mem_image.mp q
  have d : ∀ i j, Disjoint (A i) (B j) := by decide +kernel
  exact Finset.disjoint_left.mp (d _ _) h (x.1.val.injective m ▸ k)
theorem markedL (i : Bool) : shape (A i) none (some 0) (some 1) := by
  unfold shape;simp only [arithmetic]
  cases i <;> decide +kernel
theorem markedR (i : Bool) : shape (B i) (some 2) (some 3) (some 4) := by
  unfold shape;simp only [arithmetic]
  cases i <;> decide +kernel

theorem seen {U : Finset Pt} (g : Aut op) {a b c : Pt}
    (h : shape U a b c) : shape (U.image g.val) (g.val a) (g.val b) (g.val c) :=
  transport g (fun _ k => Finset.mem_image_of_mem _ k) h
theorem back {U : Finset Pt} (g : Aut op) {a b c : Pt}
    (h : shape (U.image g.val) a b c) : shape U (g.val.symm a) (g.val.symm b) (g.val.symm c) := by
  apply transport (inverse g) _ h
  intro x e
  obtain ⟨y,k,rfl⟩ := Finset.mem_image.mp e
  change g.val.symm (g.val y) ∈ U
  rwa [Equiv.symm_apply_apply]

theorem selectL (x : Lab) (a b c : Pt) :
    shape (L x) a b c ↔ (a,b,c) = (left x).1 := by
  constructor
  · intro h
    have sub (z : Pt) (k : z ∈ A x.2.1) : z ∈ LA := by
      have t : ∀ i, A i ⊆ LA.toFinset := by decide +kernel
      exact List.mem_toFinset.mp (t _ k)
    obtain ⟨u,v,w⟩ := recognizes first sub (back x.1 h)
    exact Prod.ext (x.1.val.symm_apply_eq.mp u) (Prod.ext
      (x.1.val.symm_apply_eq.mp v) (x.1.val.symm_apply_eq.mp w))
  · intro e
    obtain ⟨rfl,g⟩ := Prod.mk.inj e
    obtain ⟨rfl,rfl⟩ := Prod.mk.inj g
    exact seen x.1 (markedL _)
theorem selectR (x : Lab) (a b c : Pt) :
    shape (R x) a b c ↔ (a,b,c) = (right x).1 := by
  constructor
  · intro h
    have sub (z : Pt) (k : z ∈ B x.2.2) : z ∈ RA := by
      have t : ∀ i, B i ⊆ RA.toFinset := by decide +kernel
      exact List.mem_toFinset.mp (t _ k)
    obtain ⟨u,v,w⟩ := recognizes second sub (back x.1 h)
    exact Prod.ext (x.1.val.symm_apply_eq.mp u) (Prod.ext
      (x.1.val.symm_apply_eq.mp v) (x.1.val.symm_apply_eq.mp w))
  · intro e
    obtain ⟨rfl,g⟩ := Prod.mk.inj e
    obtain ⟨rfl,rfl⟩ := Prod.mk.inj g
    exact seen x.1 (markedR _)

theorem Lfib (x y : Lab) : L x = L y ↔ left x = left y := by
  rw [equalLeft]
  constructor
  · intro h
    have e : shape (L y) (x.1.val none) (x.1.val (some 0)) (x.1.val (some 1)) := by
      rw [← h];exact seen x.1 (markedL _)
    have j := frameEq (x:=x) (y:=y) ((selectL y _ _ _).mp e)
    refine ⟨j,?_⟩
    unfold L at h;rw [j] at h
    have u : (y.1.val (some 11) ∈ (A x.2.1).image y.1.val) ↔
        (y.1.val (some 11) ∈ (A y.2.1).image y.1.val) := by rw [h]
    revert u;cases x.2.1 <;> cases y.2.1 <;> simp [A,y.1.val.injective.eq_iff] <;> norm_num
  · rintro ⟨l,r⟩;unfold L;rw [l,r]
theorem Rfib (x y : Lab) : R x = R y ↔ right x = right y := by
  rw [equalRight]
  constructor
  · intro h
    have e : shape (R y) (x.1.val (some 2)) (x.1.val (some 3)) (x.1.val (some 4)) := by
      rw [← h];exact seen x.1 (markedR _)
    have w := congrArg (fun t : Pt × Pt × Pt => cook t.1 t.2.1 t.2.2) ((selectR y _ _ _).mp e)
    simp only [right,recipe] at w
    have j := frameEq (x:=x) (y:=y) w
    refine ⟨j,?_⟩
    unfold R at h;rw [j] at h
    have u : (y.1.val (some 17) ∈ (B x.2.2).image y.1.val) ↔
        (y.1.val (some 17) ∈ (B y.2.2).image y.1.val) := by rw [h]
    revert u;cases x.2.2 <;> cases y.2.2 <;> simp [B,y.1.val.injective.eq_iff] <;> norm_num
  · rintro ⟨l,r⟩;unfold R;rw [l,r]

theorem fullCommon {Y : Type} (target : Lab → Y) :
    Return.solve L target ∧ Return.solve R target ↔ Return.solve Prod.fst target := by
  rw [← intersection]
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres,Lfib,Rfib]
theorem survives :
    (∀ x, (L x).card = 6 ∧ (R x).card = 7 ∧ Disjoint (L x) (R x)) ∧
    (¬Return.solve L R ∧ ¬Return.solve R L) ∧
    (Return.solve L Prod.fst ∧ Return.solve R Prod.fst) ∧
    Return.solve (fun x => (L x,R x)) id := by
  refine ⟨fun x => ⟨(sizes x).1,(sizes x).2,disjoint x⟩,?_,?_,?_⟩
  · have k := privateFacts
    simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres,Lfib,Rfib] at k ⊢
    exact k
  · exact (fullCommon _).mpr (by rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres];exact fun _ _ e => e)
  · have k := Price.joint
    simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres,Prod.mk.injEq,Lfib,Rfib] at k ⊢
    exact k
end
end Raw
#print axioms Raw.sizes
#print axioms Raw.disjoint
#print axioms Raw.markedL
#print axioms Raw.markedR
#print axioms Raw.seen
#print axioms Raw.back
#print axioms Raw.selectL
#print axioms Raw.selectR
#print axioms Raw.Lfib
#print axioms Raw.Rfib
#print axioms Raw.fullCommon
#print axioms Raw.survives

namespace Synchrony
open RefFrame Worlds RationalPorts Alignment
noncomputable section

-- T consists of the admitted changes of coordinates from the right to the left.
abbrev motion := Aut op
def localRule (r : motion → Pt) := ∀ e g, r (join e g) = g.val (r e)
def shared (T : Set motion) (x : Pt) :=
  ∃ r t : motion → Pt, localRule r ∧ localRule t ∧ t (identity op) = x ∧
    ∀ e : motion, ∀ h ∈ T, r e = t (join h e)

theorem readAt (r : motion → Pt) (k : localRule r) (e : motion) :
    r e = e.val (r (identity op)) := by
  have t : join (identity op) e = e := RefFrame.ext (fun _ => rfl)
  simpa only [t] using k (identity op) e

theorem equalizer (T : Set motion) (x : Pt) :
    shared T x ↔ ∃ y, ∀ h ∈ T, h.val x=y := by
  constructor
  · rintro ⟨r,t,_,k,u,s⟩
    refine ⟨r (identity op),fun h v => ?_⟩
    have j := s (identity op) h v
    rw [readAt t k,u] at j
    exact j.symm
  · rintro ⟨y,l⟩
    exact ⟨fun e => e.val y,fun e => e.val x,fun _ _ => rfl,fun _ _ => rfl,rfl,
      fun e h u => congrArg e.val (l h u).symm⟩

theorem locks {T : Set motion} {a b c : Pt} (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    (l : shared T a) (m : shared T b) (n : shared T c) : T.Subsingleton := by
  obtain ⟨_,p⟩ := (equalizer _ _).mp l
  obtain ⟨_,q⟩ := (equalizer _ _).mp m
  obtain ⟨_,r⟩ := (equalizer _ _).mp n
  intro g h u v
  apply RefFrame.ext;intro z
  apply Generators.unique g.property u.property _ (Generators.triple ab ac bc z)
  intro x j
  simp only [Set.mem_insert_iff,Set.mem_singleton_iff] at j
  rcases j with rfl|rfl|rfl
  · exact (p g h).trans (p u v).symm
  · exact (q g h).trans (q u v).symm
  · exact (r g h).trans (r u v).symm
theorem full (T : Set motion) : (∀ x, shared T x) ↔ T.Subsingleton := by
  constructor
  · intro j;exact locks TripleLoss.pre.1 TripleLoss.pre.2.1 TripleLoss.pre.2.2 (j _) (j _) (j _)
  · intro k x
    apply (equalizer T x).mpr
    by_cases b : T.Nonempty
    · obtain ⟨u,m⟩ := b
      exact ⟨u.val x,fun g e => congrArg (fun f : motion => f.val x) (k e m)⟩
    · exact ⟨x,fun _ h => (b ⟨_,h⟩).elim⟩
theorem twoSharp {a b : Pt} (ab : a ≠ b) (x : Pt) :
    shared {identity op,exchange sentence a b} x ↔ x=a ∨ x=b := by
  rw [equalizer]
  have f := ((Obelisk.One.axiom_iff op).mp sentence).fixed Concrete.roomPt _ _ ab x
  constructor
  · rintro ⟨_,p⟩
    exact f.mp ((p _ (Or.inr rfl)).trans (p _ (Or.inl rfl)).symm)
  · intro d
    refine ⟨x,fun h u => ?_⟩
    rcases u with rfl|rfl
    · rfl
    · exact f.mpr d

theorem empty {A B : Set Pt} (l : A.Finite) (r : B.Finite) (x : Pt) :
    ¬shared {h : motion | avoid A B h} x := by
  rw [equalizer]
  rintro ⟨y,k⟩
  have j := (Coordinates.infinite sentence TripleLoss.pre.1 TripleLoss.pre.2.1 TripleLoss.pre.2.2).1
  obtain ⟨g,t⟩ := move sentence _ j (l.insert x) (r.insert y)
  have v : avoid A B g := fun _ f e => t _ (Or.inr f) (Or.inr e)
  exact t x (Or.inl rfl) (Or.inl (k g v))

-- Independent placements of the very same unlabelled systems.
abbrev Possible (i j : Bool) := State (Raw.B j) (Raw.A i)
def initial (i j : Bool) : Possible i j :=
  ⟨identity op,fun x k h => by
    have p := Raw.disjoint (identity op,i,j)
    exact Finset.disjoint_left.mp p
      (Finset.mem_image_of_mem (identity op).val (show x ∈ Raw.A i from h))
      (Finset.mem_image_of_mem (identity op).val (show x ∈ Raw.B j from k))⟩
theorem noneShared (i j : Bool) (x : Pt) :
    ¬shared {h : motion | avoid (Raw.B j) (Raw.A i) h} x :=
  empty (Raw.B j).finite_toSet (Raw.A i).finite_toSet x

def scalar {Y : Type} (r : motion → Y) := ∀ g h, r (join g h)=r g
def isolated {Y Z : Type} (r : motion → Y) (t : motion → Z) {i j : Bool}
    (v : Possible i j) := (r (identity op),t v.val)
theorem price {i j : Bool} {Y Z U : Type} (r : motion → Y) (t : motion → Z)
    (s : scalar t) (tag : Possible i j → U) :
    Return.solve (fun v => (isolated r t v,tag v)) answers ↔ Function.Injective tag := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  have e (h : motion) : t h = t (identity op) := by
    have f : join (identity op) h = h := RefFrame.ext (fun _ => rfl)
    simpa only [f] using s (identity op) h
  exact ⟨fun k a b u => identifies (k a b (Prod.ext (Prod.ext rfl ((e _).trans (e _).symm)) u)),
    fun k _ _ u => congrArg answers (k (Prod.mk.inj u).2)⟩
theorem impossible {i j : Bool} {Y Z U : Type} [Finite U] (r : motion → Y) (t : motion → Z)
    (s : scalar t) (tag : Possible i j → U) :
    ¬Return.solve (fun v => (isolated r t v,tag v)) answers := by
  rw [price r t s]
  obtain ⟨f,d,_⟩ := abundant (Raw.B j).finite_toSet (Raw.A i).finite_toSet (initial i j) TripleLoss.pre.1
  intro z
  have : Finite ℕ := Finite.of_injective (tag ∘ f) (z.comp d)
  exact not_finite ℕ
theorem rawCost (i j : Bool) (n : ℕ) :
    Nonempty (Binary.Family (Raw.B j) (Raw.A i) n) :=
  Binary.existsFamily (Raw.B j).finite_toSet (Raw.A i).finite_toSet (initial i j) TripleLoss.pre.1 n
end
end Synchrony
#print axioms Synchrony.readAt
#print axioms Synchrony.equalizer
#print axioms Synchrony.locks
#print axioms Synchrony.full
#print axioms Synchrony.twoSharp
#print axioms Synchrony.empty
#print axioms Synchrony.noneShared
#print axioms Synchrony.price
#print axioms Synchrony.impossible
#print axioms Synchrony.rawCost

namespace Spectrum
open RefFrame Worlds RationalPorts Synchrony
noncomputable section
def reverse : motion := ⟨neg,natural reflected⟩
def slide : motion := ⟨tr (-20),natural (translated _)⟩
def quarter : motion := ⟨inversion.trans neg,natural (compose inverted reflected)⟩
theorem common (f : motion) (x : Pt) :
    shared {identity op,f} x ↔ f.val x = x := by
  rw [equalizer]
  constructor
  · rintro ⟨_,p⟩
    exact (p _ (Or.inr rfl)).trans (p _ (Or.inl rfl)).symm
  · intro w;refine ⟨x,fun g k => ?_⟩
    rcases k with rfl|rfl
    · rfl
    · exact w
theorem zero (x : Pt) : ¬shared {identity op,quarter} x := by
  rw [common]
  cases x with
  | none => simp [quarter,neg,inversion,RationalPorts.flip]
  | some r =>
    by_cases d : r=0
    · simp [quarter,neg,inversion,RationalPorts.flip,d]
    · simp [quarter,neg,inversion,RationalPorts.flip,d]
      intro e
      have g := congrArg (fun t : ℚ => t*r) e
      simp [d] at g
      nlinarith [sq_nonneg r]
theorem one (x : Pt) : shared {identity op,slide} x ↔ x=none := by
  rw [common]
  cases x <;> norm_num [slide,tr]
theorem two (x : Pt) : shared {identity op,reverse} x ↔ x=none ∨ x=some 0 := by
  rw [common]
  cases x with
  | none => simp [reverse,neg]
  | some x =>
    simp only [reverse,neg,Equiv.coe_fn_mk,Option.map_some,Option.some.injEq,reduceCtorEq,false_or]
    constructor <;> intro t <;> linarith
theorem all (x : Pt) : shared {identity op} x :=
  (full _).mpr (Set.subsingleton_singleton) x

theorem valid (i j : Bool) :
    avoid (Raw.B j) (Raw.A i) (identity op) ∧
    avoid (Raw.B j) (Raw.A i) reverse ∧
    avoid (Raw.B j) (Raw.A i) slide ∧
    avoid (Raw.B j) (Raw.A i) quarter := by
  have d : ∀ i j, ∀ x ∈ Raw.B j, x ∉ Raw.A i ∧ neg x ∉ Raw.A i ∧
      tr (-20) x ∉ Raw.A i ∧ neg (inversion x) ∉ Raw.A i := by decide +kernel
  exact ⟨fun x p => (d i j x p).1,fun x p => (d i j x p).2.1,
    fun x p => (d i j x p).2.2.1,fun x p => (d i j x p).2.2.2⟩
end
end Spectrum
#print axioms Spectrum.common
#print axioms Spectrum.zero
#print axioms Spectrum.one
#print axioms Spectrum.two
#print axioms Spectrum.all
#print axioms Spectrum.valid

namespace Orbit
open RefFrame RationalPorts Synchrony Spectrum
noncomputable section
variable {T : Set motion} {Y : Type}

-- An edge says the two left readings admit exactly the same right placement.
inductive Chain (T : Set motion) : motion → motion → Prop where
  | stay (a) : Chain T a a
  | link {a b h k} : h ∈ T → k ∈ T → join h a = join k b → Chain T a b
  | back {a b} : Chain T a b → Chain T b a
  | glue {a b c} : Chain T a b → Chain T b c → Chain T a c

def cls (T : Set motion) (a : motion) : Set motion := {b | Chain T a b}
theorem same {e f : motion} : cls T e = cls T f ↔ Chain T e f := by
  constructor
  · intro u
    have k : f ∈ cls T f := Chain.stay _
    rw [← u] at k
    exact k
  · intro d
    exact Set.ext fun _ => ⟨fun p => Chain.glue (.back d) p,fun p => Chain.glue d p⟩

structure World (T : Set motion) where
  e : motion
  h : T
  i : Bool
  j : Bool
def right (w : World T) := join w.h.val w.e
def L (w : World T) := Raw.L (w.e,w.i,w.j)
def R (w : World T) := Raw.R (right w,w.i,w.j)
def sharedRecord (w : World T) := cls T w.e

theorem leftEq (x y : World T) : L x = L y ↔ x.e=y.e ∧ x.i=y.i :=
  (Raw.Lfib _ _).trans (Price.equalLeft _ _)
theorem rightEq (x y : World T) : R x = R y ↔ right x=right y ∧ x.j=y.j :=
  (Raw.Rfib _ _).trans (Price.equalRight _ _)

theorem both : Return.solve (fun x : World T => (L x,R x)) id := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  rintro ⟨e,h,i,j⟩ ⟨f,k,l,m⟩ u
  obtain ⟨a,b⟩ := (leftEq _ _).mp (Prod.mk.inj u).1
  obtain ⟨d,c⟩ := (rightEq _ _).mp (Prod.mk.inj u).2
  change e=f at a
  change i=l at b
  change j=m at c
  subst f;subst l;subst m
  have eq : h=k := by
    apply Subtype.ext;apply RefFrame.ext;intro x
    apply e.val.injective
    exact congrArg (fun r : motion => r.val x) d
  subst k;rfl

theorem maximal (goal : World T → Y) :
    Return.solve L goal ∧ Return.solve R goal ↔ Return.solve sharedRecord goal := by
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres,leftEq,rightEq,sharedRecord,same]
  constructor
  · rintro ⟨l,r⟩ x y u
    let z := fun e : motion => World.mk e x.h false false
    have fix (v : World T) : goal v = goal (z v.e) := by
      let p := {v with j := false}
      exact (l v p ⟨rfl,rfl⟩).trans (r p {p with i := false} ⟨rfl,rfl⟩ |>.trans
        (l _ (z v.e) ⟨rfl,rfl⟩))
    have path {a b : motion} (w : Chain T a b) : goal (z a) = goal (z b) := by
      induction w with
      | stay => rfl
      | @link a b h k s t v =>
        let p : World T := ⟨a,⟨h,s⟩,false,false⟩
        let q : World T := ⟨b,⟨k,t⟩,false,false⟩
        exact (l (z a) p ⟨rfl,rfl⟩).trans ((r p q ⟨v,rfl⟩).trans (l q (z b) ⟨rfl,rfl⟩))
      | back _ i => exact i.symm
      | glue _ _ i j => exact i.trans j
    exact (fix x).trans ((path u).trans (fix y).symm)
  · intro h
    exact ⟨fun x y u => h _ _ (u.1 ▸ Chain.stay x.e : Chain T x.e y.e),
      fun x y u => h x y (.link x.h.property y.h.property u.1)⟩

theorem price (tag : motion → Y) :
    Return.solve (fun e => (cls T e,tag e)) id ↔
    ∀ a b, Chain T a b → tag a = tag b → a=b := by
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres,Prod.mk.injEq,same,id_eq,and_imp]

theorem exactLoss : Return.solve (cls T) id ↔ T.Subsingleton := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro d h u k v
    let g := join (inverse k) h
    have t : join h (identity op) = join k g := by
      apply RefFrame.ext;intro x
      change h.val x = h.val (k.val.symm (k.val x))
      rw [Equiv.symm_apply_apply]
    have m : identity op = g := d _ _ (same.mpr (.link u v t))
    rw [← m] at t
    exact RefFrame.ext fun x => congrArg (fun f : motion => f.val x) t
  · intro d a b u
    change a=b
    have w := same.mp u
    clear u
    induction w with
    | stay => rfl
    | @link a b h k l r v =>
      have y := d l r
      subst h
      apply RefFrame.ext;intro x
      have z := congrArg (fun f : motion => f.val (k.val.symm x)) v
      change a.val (k.val (k.val.symm x)) = b.val (k.val (k.val.symm x)) at z
      simpa using z
    | back _ i => exact i.symm
    | glue _ _ i j => exact i.trans j

theorem invariantTag (tag : motion → Y) (s : scalar tag) :
    Return.solve (fun e => (cls T e,tag e)) id ↔ T.Subsingleton := by
  have c (e : motion) : tag e = tag (identity op) := by
    have d : join (identity op) e=e := RefFrame.ext fun _ => rfl
    exact d ▸ s (identity op) e
  rw [← exactLoss]
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres,Prod.mk.injEq]
  exact ⟨fun h a b t => h _ _ ⟨t,(c a).trans (c b).symm⟩,fun h a b t => h a b t.1⟩

def options (p : motion) : Set motion := {identity op,p}
def act (p e : motion) := join p e
theorem edge (p e : motion) : Chain (options p) e (act p e) :=
  .link (Or.inr rfl : p ∈ options p) (Or.inl rfl : identity op ∈ options p)
    (RefFrame.ext fun _ => rfl)
theorem quarterTwice (e : motion) : act quarter (act quarter e)=e := by
  apply RefFrame.ext;intro x
  change e.val (quarter.val (quarter.val x))=e.val x
  apply congrArg e.val
  cases x with
  | none => simp [quarter,neg,inversion,RationalPorts.flip]
  | some x =>
    by_cases t : x=0
    · simp [quarter,neg,inversion,RationalPorts.flip,t]
    · simp [quarter,neg,inversion,RationalPorts.flip,t]

theorem double {a b : motion} : Chain (options quarter) a b ↔ b=a ∨ b=act quarter a := by
  constructor
  · intro w
    induction w with
    | stay => exact Or.inl rfl
    | @link a b h k s t u =>
      have v (x : motion) : join (identity op) x=x := RefFrame.ext fun _ => rfl
      rcases s with rfl|rfl <;> rcases t with rfl|rfl
      · rw [v,v] at u;exact Or.inl u.symm
      · rw [v] at u
        exact Or.inr (u.symm ▸ (quarterTwice b).symm : b=act quarter a)
      · rw [v] at u;exact Or.inr u.symm
      · exact Or.inl (RefFrame.ext fun x => by
          have d := congrArg (fun r : motion => r.val (quarter.val.symm x)) u
          change a.val (quarter.val (quarter.val.symm x)) = b.val (quarter.val (quarter.val.symm x)) at d
          simpa using d.symm)
    | @back a b _ i =>
      rcases i with rfl|rfl
      · exact Or.inl rfl
      · exact Or.inr (quarterTwice a).symm
    | @glue a b c _ _ i j =>
      rcases i with rfl|rfl <;> rcases j with rfl|rfl
      · exact Or.inl rfl
      · exact Or.inr rfl
      · exact Or.inr rfl
      · exact Or.inl (quarterTwice a)
  · rintro (rfl|rfl)
    · exact .stay _
    · exact edge _ _

theorem keepsPair :
    Return.solve (cls (options quarter)) (fun e : motion => ({e.val none,e.val (some 0)} : Set Pt)) := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro a b u
  rcases double.mp (same.mp u) with rfl|rfl
  · rfl
  · have d : quarter.val none=some 0 := by decide +kernel
    have f : quarter.val (some 0)=none := by decide +kernel
    change _ = ({a.val (quarter.val none),a.val (quarter.val (some 0))} : Set Pt)
    rw [d,f,Set.pair_comm]

theorem lost : ¬Return.solve (cls (options quarter)) id := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have d : identity op = act quarter (identity op) := h _ _ (same.mpr (edge _ _))
  exact Spectrum.zero none ((Spectrum.common _ _).mpr
    (congrArg (fun r : motion => r.val none) d.symm))

theorem bit : ∃ tag : motion → Bool,
    Return.solve (fun e => (cls (options quarter) e,tag e)) id := by
  classical
  let pick (S : Set motion) : motion := if h : S.Nonempty then h.choose else identity op
  let C := cls (options quarter)
  have ok (e : motion) : pick (C e) ∈ C e := by
    have m : (C e).Nonempty := ⟨e,Chain.stay _⟩
    simp only [pick,dite_eq_left m];exact m.choose_spec
  refine ⟨fun e => decide (e=pick (C e)),(price _).mpr ?_⟩
  intro a b d h
  have f : C a = C b := same.mpr d
  rw [← f] at h
  rcases double.mp d with rfl|rfl
  · rfl
  rcases double.mp (ok a) with v|v
  · rw [v] at h;symm;simpa using h
  · rw [v] at h;simpa using h

def drift : ℕ → motion
  | 0 => identity op
  | n+1 => act slide (drift n)
theorem chainDrift (n : ℕ) : Chain (options slide) (identity op) (drift n) := by
  induction n with
  | zero => exact .stay _
  | succ n h => exact h.glue (edge _ _)
theorem value (n : ℕ) (x : ℚ) : (drift n).val (some x)=some (x+20*(n:ℚ)) := by
  induction n generalizing x with
  | zero => simp [drift,identity]
  | succ n h =>
    change (drift n).val (some (x - (-20))) = _
    rw [h,Nat.cast_succ];congr 1;ring
theorem distinct : Function.Injective drift := by
  intro i j d
  have v := value i 0
  rw [d,value] at v
  have eq : (j:ℚ)=(i:ℚ) := by linarith [Option.some.inj v]
  exact_mod_cast eq.symm
theorem infinite [Finite Y] (tag : motion → Y) :
    ¬Return.solve (fun e => (cls (options slide) e,tag e)) id := by
  rw [price]
  intro d
  have i : Function.Injective (tag ∘ drift) :=
    fun a b k => distinct (d _ _ ((chainDrift a).back.glue (chainDrift b)) k)
  have : Finite ℕ := Finite.of_injective _ i
  exact not_finite ℕ

theorem countable (U : Set motion) :
    ∃ tag : motion → ℕ, Return.solve (fun e => (cls U e,tag e)) id := by
  let f := fun e : motion => (e.val none,e.val (some 0),e.val (some 1))
  have u : Function.Injective f := by
    intro e g k
    exact Price.frameEq (x:=(e,false,false)) (y:=(g,false,false)) k
  have : Countable motion := Function.Injective.countable u
  obtain ⟨g,h⟩ := Countable.exists_injective_nat motion
  exact ⟨g,(price _).mpr fun _ _ _ e => h e⟩
end
end Orbit
#print axioms Orbit.same
#print axioms Orbit.leftEq
#print axioms Orbit.rightEq
#print axioms Orbit.both
#print axioms Orbit.maximal
#print axioms Orbit.price
#print axioms Orbit.exactLoss
#print axioms Orbit.invariantTag
#print axioms Orbit.edge
#print axioms Orbit.quarterTwice
#print axioms Orbit.double
#print axioms Orbit.keepsPair
#print axioms Orbit.lost
#print axioms Orbit.bit
#print axioms Orbit.chainDrift
#print axioms Orbit.value
#print axioms Orbit.distinct
#print axioms Orbit.infinite
#print axioms Orbit.countable
