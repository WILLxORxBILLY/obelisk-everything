import Obelisk
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms Obelisk.BinarySign.compiled_action
#check FormOverlap.minimum_overlap
#check ObeliskSearch.memory_iff

namespace Klein
set_option maxRecDepth 16000
set_option maxHeartbeats 12000000
abbrev V := BitVec 6
abbrev E := BitVec 4
abbrev T := BitVec 2

def q (x : V) : Bool :=
  let i := x.toNat &&& (x.toNat >>> 3)
  i == 1 || i == 2 || i == 4 || i == 7

def cap (z : E) : Bool := z == 1 || z == 2 || z == 4 || z == 8 || z == 15
def minus (z : E) : Bool :=
  let a := z.getLsbD 0
  let b := z.getLsbD 1
  let c := z.getLsbD 2
  let d := z.getLsbD 3
  (a && b) ^^ (a && c) ^^ (a && d) ^^ (b && c) ^^ (b && d) ^^ (c && d)

def off (a b : V) : Bool :=
  q a && q b && q (a ^^^ b) && decide (a.toNat < b.toNat) && decide (b.toNat < (a ^^^ b).toNat)
def vectors : List V := (List.finRange 64).map BitVec.ofFin
def lines := vectors.flatMap fun a => (vectors.filter (off a)).map (fun b => (a,b))
structure Chart where
  a : V
  b : V
  e : V
  f : V
  g : V
  h : V
def sc (t : Bool) (x : V) : V := if t then x else 0
def val (s : Chart) (z : E) (t : T) : V :=
  sc (z.getLsbD 0) s.e ^^^ sc (z.getLsbD 1) s.f ^^^ sc (z.getLsbD 2) s.g ^^^
  sc (z.getLsbD 3) s.h ^^^ sc (t.getLsbD 0) s.a ^^^ sc (t.getLsbD 1) s.b
def check (s : Chart) : Bool :=
  ((List.finRange 16).all fun i => (List.finRange 4).all fun j =>
    let z : E := BitVec.ofFin i
    let t : T := BitVec.ofFin j
    let v := val s z t
    (q v == (minus z ^^ (t != 0))) && ((v == 0) == ((z == 0) && (t == 0))))
def charts : List Chart := [
  ⟨9, 19, 4, 32, 47, 54⟩,
  ⟨9, 23, 4, 34, 45, 48⟩,
  ⟨9, 37, 2, 16, 31, 54⟩,
  ⟨9, 39, 2, 20, 27, 48⟩,
  ⟨9, 51, 6, 20, 31, 32⟩,
  ⟨9, 53, 6, 16, 27, 34⟩,
  ⟨11, 18, 4, 32, 45, 55⟩,
  ⟨11, 22, 4, 34, 47, 49⟩,
  ⟨11, 37, 2, 17, 28, 55⟩,
  ⟨11, 39, 2, 21, 24, 49⟩,
  ⟨11, 50, 6, 21, 28, 32⟩,
  ⟨11, 52, 6, 17, 24, 34⟩,
  ⟨13, 19, 4, 33, 42, 55⟩,
  ⟨13, 23, 4, 35, 40, 49⟩,
  ⟨13, 36, 2, 16, 27, 55⟩,
  ⟨13, 38, 2, 20, 31, 49⟩,
  ⟨13, 50, 6, 20, 27, 33⟩,
  ⟨13, 52, 6, 16, 31, 35⟩,
  ⟨15, 18, 4, 33, 40, 54⟩,
  ⟨15, 22, 4, 35, 42, 48⟩,
  ⟨15, 36, 2, 17, 24, 54⟩,
  ⟨15, 38, 2, 21, 28, 48⟩,
  ⟨15, 51, 6, 21, 24, 33⟩,
  ⟨15, 53, 6, 17, 28, 35⟩,
  ⟨18, 38, 1, 8, 31, 45⟩,
  ⟨18, 39, 1, 12, 27, 40⟩,
  ⟨18, 43, 5, 12, 31, 32⟩,
  ⟨18, 46, 5, 8, 27, 33⟩,
  ⟨19, 38, 1, 10, 28, 47⟩,
  ⟨19, 39, 1, 14, 24, 42⟩,
  ⟨19, 41, 5, 14, 28, 32⟩,
  ⟨19, 44, 5, 10, 24, 33⟩,
  ⟨22, 36, 1, 8, 27, 47⟩,
  ⟨22, 37, 1, 12, 31, 42⟩,
  ⟨22, 41, 5, 12, 27, 34⟩,
  ⟨22, 44, 5, 8, 31, 35⟩,
  ⟨23, 36, 1, 10, 24, 45⟩,
  ⟨23, 37, 1, 14, 28, 40⟩,
  ⟨23, 43, 5, 14, 24, 34⟩,
  ⟨23, 46, 5, 10, 28, 35⟩,
  ⟨25, 37, 3, 14, 16, 42⟩,
  ⟨25, 38, 3, 10, 20, 45⟩,
  ⟨25, 43, 7, 14, 20, 32⟩,
  ⟨25, 44, 7, 10, 16, 35⟩,
  ⟨26, 37, 3, 12, 17, 40⟩,
  ⟨26, 38, 3, 8, 21, 47⟩,
  ⟨26, 41, 7, 12, 21, 32⟩,
  ⟨26, 46, 7, 8, 17, 35⟩,
  ⟨29, 36, 3, 10, 16, 47⟩,
  ⟨29, 39, 3, 14, 20, 40⟩,
  ⟨29, 41, 7, 14, 16, 34⟩,
  ⟨29, 46, 7, 10, 20, 33⟩,
  ⟨30, 36, 3, 8, 17, 45⟩,
  ⟨30, 39, 3, 12, 21, 42⟩,
  ⟨30, 43, 7, 12, 17, 34⟩,
  ⟨30, 44, 7, 8, 21, 33⟩]

theorem catalogue : lines = charts.map (fun c => (c.a,c.b)) := by decide +kernel
theorem count : lines.length = 56 := by rw [catalogue]; decide +kernel
theorem allChecked : charts.all check = true := by decide +kernel
theorem capExact : ∀ z : E, (minus z = false ∧ z ≠ 0) ↔ cap z = true := by decide +kernel
theorem addSc (u v : Bool) (x : V) : sc (u ^^ v) x = sc u x ^^^ sc v x := by
  cases u <;> cases v <;> simp [sc, BitVec.xor_self]

theorem regroup (x y z w : V) : x ^^^ y ^^^ (z ^^^ w) = x ^^^ z ^^^ (y ^^^ w) := by
  rw [BitVec.xor_assoc, ← BitVec.xor_assoc y, BitVec.xor_comm y z, BitVec.xor_assoc, BitVec.xor_assoc]

theorem valAdd (s : Chart) (x y : E) (t u : T) :
    val s (x ^^^ y) (t ^^^ u) = val s x t ^^^ val s y u := by
  unfold val
  simp only [BitVec.getLsbD_xor, addSc]
  have join : ∀ a b c d e : V, a = b ^^^ c → a ^^^ (d ^^^ e) = b ^^^ d ^^^ (c ^^^ e) := by
    intro a b c d e h
    rw [h, regroup]
  apply join
  apply join
  apply join
  apply join
  exact regroup _ _ _ _

theorem lineChart (a b : V) (h : off a b = true) :
    ∃ s : Chart, s ∈ charts ∧ s.a = a ∧ s.b = b ∧ check s = true := by
  have mem (v : V) : v ∈ vectors := List.mem_map.mpr ⟨v.toFin, List.mem_finRange _, rfl⟩
  have hin : (a,b) ∈ lines :=
    List.mem_flatMap.mpr ⟨a, mem a, List.mem_map.mpr ⟨b,List.mem_filter.mpr ⟨mem b,h⟩,rfl⟩⟩
  rw [catalogue] at hin
  obtain ⟨s,hs,eq⟩ := List.mem_map.mp hin
  exact ⟨s,hs,congrArg Prod.fst eq,congrArg Prod.snd eq,List.all_eq_true.mp allChecked s hs⟩

theorem chartSpec (s : Chart) (hc : check s = true) (z : E) (t : T) :
    q (val s z t) = (minus z ^^ (t != 0)) ∧
    (val s z t = 0 ↔ z = 0 ∧ t = 0) := by
  have h := List.all_eq_true.mp (List.all_eq_true.mp hc z.toFin (List.mem_finRange _))
     t.toFin (List.mem_finRange _)
  simp at h
  refine ⟨h.1, ?_⟩
  have e := congrArg (fun b : Bool => b = true) h.2
  simpa using Iff.of_eq e

theorem inj (s : Chart) (hc : check s = true) (z w : E) (t u : T)
    (h : val s z t = val s w u) : z = w ∧ t = u := by
  have hx : val s (z ^^^ w) (t ^^^ u) = 0 := by
    rw [valAdd, h, BitVec.xor_self]
    rfl
  have eq := (chartSpec s hc _ _).2.mp hx
  exact ⟨(show ∀ a b : E, a ^^^ b = 0 → a = b by decide +kernel) z w eq.1,
    (show ∀ a b : T, a ^^^ b = 0 → a = b by decide +kernel) t u eq.2⟩

def pol (x y : E) := minus (x ^^^ y) ^^ minus x ^^ minus y
def good (a p : E) : Prop := minus a = true ∧ pol a p = false
instance (a p : E) : Decidable (good a p) := by unfold good; infer_instance

theorem testPair : ∀ a p : E, cap p = true →
    ((minus a = true ∧ minus (a ^^^ p) = true) ↔ good a p) := by decide +kernel

def Y (u v : E) (t : T) : E :=
  if t == 0 then 0 else if t == 1 then u else if t == 2 then v else u ^^^ v

theorem yLinear : ∀ (u v : E) (t r : T), Y u v (t ^^^ r) = Y u v t ^^^ Y u v r := by
  decide +kernel

theorem yAll (f : T → E) (hf : ∀ t r, f (t ^^^ r) = f t ^^^ f r) :
    f = Y (f 1) (f 2) := by
  funext t
  have h0 : f 0 = 0 := by
    have k := hf 0 0
    rw [BitVec.xor_self, BitVec.xor_self] at k
    exact k
  rcases (show ∀ r : T, r = 0 ∨ r = 1 ∨ r = 2 ∨ r = 3 by decide +kernel) t with h|h|h|h
  · subst t; exact h0
  · subst t; rfl
  · subst t; rfl
  · subst t; exact hf 1 2

-- A section is generated by (p,0), (a,1), (b,2) in E ⊕ T.
structure Section where
  p : E
  a : E
  b : E

def base (r : Section) (t : T) : E := Y r.a r.b t
def ok (s : Chart) (z : E) (t : T) : Prop :=
  q (val s z t) = false ∧ val s z t ≠ 0

def fibre (s : Chart) (r : Section) (t : T) (y : E) : Prop :=
  ok s (base r t ^^^ y) t ∧ ok s (base r t ^^^ y ^^^ r.p) t

-- A chart checks all seven nonzero vectors, including the kernel vector.
def valid (s : Chart) (r : Section) (f : T → E) : Prop :=
  ok s r.p 0 ∧ fibre s r 1 (f 1) ∧ fibre s r 2 (f 2) ∧ fibre s r 3 (f 3)

theorem atZero (s : Chart) (hc : check s = true) (z : E) :
    ok s z 0 ↔ cap z = true := by
  unfold ok
  rw [(chartSpec s hc z 0).1, ne_eq, (chartSpec s hc z 0).2, ← capExact]
  simp

theorem away (s : Chart) (hc : check s = true) (z : E) (t : T) (ht : t ≠ 0) :
    ok s z t ↔ minus z = true := by
  unfold ok
  rw [(chartSpec s hc z t).1, ne_eq, (chartSpec s hc z t).2]
  have k : t ≠ 0#2 := ht
  have hn : (t != 0#2) = true := by exact bne_iff_ne.mpr k
  simp [hn,k]

theorem fibreIff (s : Chart) (hc : check s = true) (r : Section) (t : T)
    (ht : t ≠ 0) (y : E) (hp : cap r.p = true) :
    fibre s r t y ↔ good (base r t ^^^ y) r.p := by
  unfold fibre
  rw [away s hc _ t ht, away s hc _ t ht, testPair _ _ hp]

variable {I : Type}
def S (rows : I → Section) (t : T) (y : E) : Prop :=
  ∀ i, good (base (rows i) t ^^^ y) (rows i).p

def meets (rows : I → Section) : Prop :=
  ∃ z : E, (∃ x y : E, S rows 1 x ∧ S rows 2 y ∧ x ^^^ y = z) ∧ S rows 3 z

def liftable (s : Chart) (rows : I → Section) : Prop :=
  ∃ f : T → E, (∀ u v, f (u ^^^ v) = f u ^^^ f v) ∧ ∀ i, valid s (rows i) f

theorem liftIff (s : Chart) (hc : check s = true) (rows : I → Section) :
    liftable s rows ↔ (∀ i, cap (rows i).p = true) ∧ meets rows := by
  have h1 : (1:T) ≠ 0 := by decide +kernel
  have h2 : (2:T) ≠ 0 := by decide +kernel
  have h3 : (3:T) ≠ 0 := by decide +kernel
  constructor
  · rintro ⟨f,hf,h⟩
    have hp := fun i => (atZero s hc _).mp (h i).1
    refine ⟨hp, f 3, ⟨f 1,f 2,?_,?_,(hf 1 2).symm⟩,?_⟩
    · exact fun i => (fibreIff s hc _ _ h1 _ (hp i)).mp (h i).2.1
    · exact fun i => (fibreIff s hc _ _ h2 _ (hp i)).mp (h i).2.2.1
    · exact fun i => (fibreIff s hc _ _ h3 _ (hp i)).mp (h i).2.2.2
  · rintro ⟨hp,z,⟨x,y,hx,hy,rfl⟩,hz⟩
    refine ⟨Y x y,yLinear x y,fun i => ⟨(atZero s hc _).mpr (hp i),?_,?_,?_⟩⟩
    · exact (fibreIff s hc _ _ h1 x (hp i)).mpr (hx i)
    · exact (fibreIff s hc _ _ h2 y (hp i)).mpr (hy i)
    · exact (fibreIff s hc _ _ h3 (x ^^^ y) (hp i)).mpr (hz i)

-- Pairings recover the coefficients of the two orthogonal summands.
def B (x y : V) := q (x ^^^ y) ^^ q x ^^ q y
def digit (b : Bool) (n : Nat) := if b then n else 0
def inverse (s : Chart) (v : V) : E × T :=
  let e := B v s.e
  let f := B v s.f
  let g := B v s.g
  let h := B v s.h
  let k := e ^^ f ^^ g ^^ h
  (BitVec.ofNat 4 (digit (e ^^ k) 1 + digit (f ^^ k) 2 + digit (g ^^ k) 4 + digit (h ^^ k) 8),
   BitVec.ofNat 2 (digit (B v s.b) 1 + digit (B v s.a) 2))

def invCheck (s : Chart) := vectors.all fun v => val s (inverse s v).1 (inverse s v).2 == v
theorem inverses : charts.all invCheck = true := by decide +kernel
theorem onto (s : Chart) (hs : s ∈ charts) (v : V) :
    ∃ z t, val s z t = v := by
  have hv : v ∈ vectors := List.mem_map.mpr ⟨v.toFin,List.mem_finRange _,rfl⟩
  exact ⟨_,_,beq_iff_eq.mp (List.all_eq_true.mp (List.all_eq_true.mp inverses s hs) v hv)⟩

theorem axes (s : Chart) : val s 0 1 = s.a ∧ val s 0 2 = s.b := by
  simp [val, sc]

theorem concreteKlein :
    lines.length = 56 ∧
    (∀ a b : V, off a b = true →
      ∃ s : Chart, val s 0 1 = a ∧ val s 0 2 = b ∧
        (∀ x y t u, val s (x ^^^ y) (t ^^^ u) = val s x t ^^^ val s y u) ∧
        (∀ x y t u, val s x t = val s y u → x = y ∧ t = u) ∧
        (∀ v, ∃ z t, val s z t = v) ∧
        (∀ z t, q (val s z t) = (minus z ^^ (t != 0))) ∧
        (∀ z, ok s z 0 ↔ cap z = true) ∧
        (∀ (J : Type) (r : J → Section),
          liftable s r ↔ (∀ j, cap (r j).p = true) ∧ meets r)) := by
  refine ⟨count,?_⟩
  intro a b h
  obtain ⟨s,hs,ha,hb,hc⟩ := lineChart a b h
  exact ⟨s,(axes s).1.trans ha,(axes s).2.trans hb,valAdd s,inj s hc,onto s hs,
    fun z t => (chartSpec s hc z t).1, atZero s hc, fun _ r => liftIff s hc r⟩
end Klein

namespace Repair

-- One arbitrary Boolean coordinate is the target. Permitted refinements
-- add a symbol computed on the same input, leaving the old read intact.
def decoder {X R Z : Type} (r : X → R) (f : X → Z) :=
  ∃ d : {y // ∃ x, r x = y} → Z, ∀ x, d ⟨r x, x, rfl⟩ = f x

theorem minimum {X R : Type} (r : X → R) (f : X → Bool) (u v : X)
    (he : r u = r v) (hne : f u ≠ f v) :
    ¬ decoder r f ∧
    (∀ (S : Type) (extra : X → S), decoder (fun x => (r x, extra x)) f → extra u ≠ extra v) ∧
    decoder (fun x => (r x, f x)) f := by
  unfold decoder
  constructor
  · intro d
    exact hne ((Obelisk.recovery_iff_constant_on_fibres _ _).mp d u v he)
  constructor
  · intro S extra d k
    apply hne
    exact (Obelisk.recovery_iff_constant_on_fibres _ _).mp d u v (Prod.ext he k)
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro x y e
    exact congrArg Prod.snd e

theorem profile {X R I U : Type} (r : X → R) (edges : I → U → Prop)
    (ir : ObeliskSearch.Irredundant edges) (state : X → U → Prop) :
    decoder r (fun x i => ObeliskSearch.Hit (edges i) (state x)) ↔
    (∀ x y, r x = r y → ObeliskSearch.SameFuture edges (state x) (state y)) := by
  unfold decoder
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h x y e
    apply (ObeliskSearch.memory_iff ir _ _).mpr
    intro i
    exact Iff.of_eq (congrFun (h x y e) i)
  · intro h x y e
    funext i
    exact propext ((ObeliskSearch.memory_iff ir _ _).mp (h x y e) i)
end Repair
#print axioms Klein.catalogue
#print axioms Klein.count
#print axioms Klein.allChecked
#print axioms Klein.capExact
#print axioms Klein.addSc
#print axioms Klein.regroup
#print axioms Klein.valAdd
#print axioms Klein.lineChart
#print axioms Klein.chartSpec
#print axioms Klein.inj
#print axioms Klein.testPair
#print axioms Klein.yLinear
#print axioms Klein.yAll
#print axioms Klein.atZero
#print axioms Klein.away
#print axioms Klein.fibreIff
#print axioms Klein.liftIff
#print axioms Klein.inverses
#print axioms Klein.onto
#print axioms Klein.axes
#print axioms Klein.concreteKlein
#print axioms Repair.minimum
#print axioms Repair.profile

namespace Klein
set_option maxHeartbeats 12000000
abbrev R := BitVec 3

def col (a b c : T) (i : R) :=
  (if i.getLsbD 0 then a else 0) ^^^
  (if i.getLsbD 1 then b else 0) ^^^ (if i.getLsbD 2 then c else 0)

theorem cols (f : R → T) (h : ∀ i j, f (i ^^^ j) = f i ^^^ f j) :
    f = col (f 1) (f 2) (f 4) := by
  have hz : f 0 = 0 := by
    have eq := h 0 0
    rw [BitVec.xor_self, BitVec.xor_self] at eq
    exact eq
  funext i
  have split : i = ((if i.getLsbD 0 then 1 else 0) ^^^ (if i.getLsbD 1 then 2 else 0) ^^^
       (if i.getLsbD 2 then 4 else 0)) := by
    exact (show ∀ j : R, j = ((if j.getLsbD 0 then 1 else 0) ^^^ (if j.getLsbD 1 then 2 else 0) ^^^
       (if j.getLsbD 2 then 4 else 0)) by decide +kernel) i
  conv => lhs; rw [split, h, h]
  unfold col
  split <;> split <;> split <;> simp [show f 0#3 = 0#2 from hz]

theorem dimTest : ∀ a b c : T,
    (∀ i j : R, i ≠ 0 → j ≠ 0 → col a b c i = 0 → col a b c j = 0 → i = j) →
    ((∃ x : R, x ≠ 0 ∧ col a b c x = 0) ∧
      (∀ t : T, ∃ i : R, col a b c i = t)) := by decide +kernel

theorem noCapTriple : ∀ x y : E, cap x = true → cap y = true → cap (x ^^^ y) = false := by
  decide +kernel

-- Any singular injection on three bits must project onto the two-bit axis.
theorem forcedProjection (s : Chart) (hc : check s = true) (z : R → E) (t : R → T)
    (hz : ∀ i j, z (i ^^^ j) = z i ^^^ z j) (ht : ∀ i j, t (i ^^^ j) = t i ^^^ t j)
    (h : ∀ i, i ≠ 0 → ok s (z i) (t i)) :
    (∃ x, x ≠ 0 ∧ t x = 0 ∧ cap (z x) = true ∧
      ∀ y, y ≠ 0 → t y = 0 → y = x) ∧ (∀ b, ∃ i, t i = b) := by
  have inside : ∀ i, i ≠ 0 → t i = 0 → cap (z i) = true := by
    intro i hi he
    apply (atZero s hc _).mp
    have hh := h i hi
    rwa [he] at hh
  have uniq : ∀ i j, i ≠ 0 → j ≠ 0 → t i = 0 → t j = 0 → i = j := by
    intro i j hi hj ei ej
    apply Classical.byContradiction
    intro ne
    have nz := (show ∀ a b : R, a ≠ b → a ^^^ b ≠ 0 by decide +kernel) i j ne
    have hx := inside (i ^^^ j) nz (by rw [ht,ei,ej,BitVec.xor_self]; rfl)
    rw [hz, noCapTriple _ _ (inside i hi ei) (inside j hj ej)] at hx
    contradiction
  have step : (∃ x : R, x ≠ 0 ∧ t x = 0) ∧ (∀ b, ∃ i, t i = b) := by
    have e := cols t ht
    rw [e] at uniq ⊢
    exact dimTest _ _ _ uniq
  obtain ⟨⟨x,hx,tx⟩,sur⟩ := step
  exact ⟨⟨x,hx,tx,inside x hx tx,fun y hy ty => uniq y x hy hx ty tx⟩,sur⟩
end Klein
#print axioms Klein.cols
#print axioms Klein.dimTest
#print axioms Klein.noCapTriple
#print axioms Klein.forcedProjection
