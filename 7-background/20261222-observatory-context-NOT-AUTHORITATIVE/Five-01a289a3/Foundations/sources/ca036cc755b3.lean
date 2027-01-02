import Obelisk
import OrbitRigidity
import Mathlib.Data.Fintype.Perm
import Mathlib.Data.Nat.Log

/-!
# Pairwise otherness, composition and symplectic rigidity
* Orbit.Polar.rawZero uses the generating population's entire polar table.
* Orbit.endpointZero even allows unnamed isolates in the polar table of an extremizer.
* Orbit.completeGraph and Orbit.shadowZero use the two-section of positive triples.
* Orbit.Named.firstCollision gives an attained one-bit obstruction.
* Orbit.fullFibre, Orbit.thirdRepair and Orbit.namedRepair describe the exact repairs.
-/


/-! ## Polar -/
section
open QB QB.Space
open scoped Classical
noncomputable section
namespace Orbit.Polar
variable {V I : Type} {A : Space V} {p : I → V}

/-- An external realization may have arbitrary coordinates. The points span. -/
def Generates (A : Space V) (p : I → V) :=
  ∀ P : V → Prop, P A.z → (∀ i, P (p i)) → (∀ x y, P x → P y → P (A.add x y)) → ∀ x, P x

def gram (A : Space V) (p : I → V) : Table I where
  D i j := decide (A.b (p i) (p j) = -1)
  sym i j := by rw [A.sym]
  diag i := by simp [A.alt]

theorem polarEntry (A : Space V) (p : I → V) (i j : I) :
    sign ((gram A p).D i j) = A.b (p i) (p j) := by
  rcases A.unit (p i) (p j) with h|h <;> simp [gram,h,sign]

theorem separate (g : Generates A p) (x y : V)
    (e : ∀ i, A.b (p i) x = A.b (p i) y) : x = y := by
  have t : ∀ v, A.b x v = A.b y v := g (fun v => A.b x v = A.b y v)
    (by rw [A.bz,A.bz]) (fun i => by rw [A.sym, e i, A.sym])
    (fun u v a b => by rw [A.mul,A.mul,a,b])
  by_contra h
  have d : A.add x y ≠ A.z := by
    intro k
    have w := A.cancel x y
    rw [k,A.zero] at w
    exact h w
  obtain ⟨u,b⟩ := A.nondeg _ d
  rw [A.sym,A.mul,A.sym u x,A.sym u y,t u] at b
  rcases A.unit y u with l|l <;> rw [l] at b <;> contradiction

def tableSum (T : Table I) (i j k : I) : Prop := T.D k = plus (T.D i) (T.D j)

theorem readSum (g : Generates A p) (i j k : I) :
    tableSum (gram A p) i j k ↔ A.add (p i) (p j) = p k := by
  have row (t : I) : (gram A p).D k t = ((gram A p).D i t != (gram A p).D j t) ↔
      A.b (p t) (A.add (p i) (p j)) = A.b (p t) (p k) := by
    rw [A.mul,A.sym (p t) (p i),A.sym (p t) (p j),A.sym (p t) (p k),
        ←polarEntry,←polarEntry,←polarEntry,←signPlus]
    cases (gram A p).D i t <;> cases (gram A p).D j t <;> cases (gram A p).D k t <;> decide
  constructor
  · exact fun h => separate g _ _ (fun t => (row t).mp (congrFun h t))
  exact fun h => funext (fun t => (row t).mpr (by rw [h]))

theorem readPositive (g : Generates A p) (i j k : I) :
    ((gram A p).D i j = true ∧ tableSum (gram A p) i j k) ↔
      A.b (p i) (p j) = -1 ∧ A.add (p i) (p j) = p k := by
  rw [readSum g]
  simp [gram]

theorem profileIso (g : Generates A p) :
    ∃ F : V ≃ (gram A p).V, (∀ i, F (p i) = (gram A p).row i) ∧
      F A.z = (gram A p).origin ∧
      (∀ x y, F (A.add x y) = (gram A p).add (F x) (F y)) ∧
      ∀ x y, A.b x y = (gram A p).space.b (F x) (F y) := by
  let T := gram A p
  have l : ∀ x, ∃ v : T.V, ∀ i, sign (v.val i) = A.b x (p i) := by
    apply g
    · exact ⟨T.origin,fun i => by rw [A.sym,A.bz]; rfl⟩
    · exact fun j => ⟨T.row j,polarEntry A p j⟩
    rintro x y ⟨v,a⟩ ⟨w,b⟩
    refine ⟨T.add v w,fun i => ?_⟩
    change sign (v.val i != w.val i) = _
    rw [signPlus,a,b,A.sym (A.add x y),A.mul,A.sym (p i) x,A.sym (p i) y]
  choose f h using l
  have eq (u v : T.V) (w : ∀ i, sign (u.val i) = sign (v.val i)) : u = v := by
    apply Subtype.ext
    funext i
    specialize w i
    cases a : u.val i <;> cases b : v.val i <;> simp [a,b,sign] at w ⊢
  have z : f A.z = T.origin := eq _ _ (fun i => by rw [h,A.sym,A.bz]; rfl)
  have r (i : I) : f (p i) = T.row i :=
    eq _ _ (fun j => (h _ _).trans (polarEntry A p i j).symm)
  have add (x y : V) : f (A.add x y) = T.add (f x) (f y) := by
    apply eq
    intro i
    change _ = sign ((f x).val i != (f y).val i)
    rw [signPlus,h,h,h,A.sym (A.add x y),A.mul,A.sym (p i) x,A.sym (p i) y]
  have inj : Function.Injective f := by
    intro x y k
    apply separate g
    intro i
    rw [A.sym (p i) x,A.sym (p i) y,←h,←h,k]
  have surj : Function.Surjective f := by
    apply T.inductionV (fun v => ∃ x, f x = v) ⟨_,z⟩ (fun i => ⟨_,r i⟩)
    rintro _ _ ⟨x,rfl⟩ ⟨y,rfl⟩
    exact ⟨_,add x y⟩
  refine ⟨Equiv.ofBijective f ⟨inj,surj⟩,r,z,add,?_⟩
  intro x
  change ∀ y, A.b x y = T.space.b (f x) (f y)
  apply g
  · rw [A.bz,z]; exact (T.space.bz _).symm
  · intro i
    rw [r]
    change _ = sign (T.B _ _)
    rw [T.Br,h]
  intro y u b c
  rw [A.mul,add,b,c]
  exact (T.space.mul _ _ _).symm

variable [Fintype I]
def chosen (A : Space V) (p : I → V) (x : V) :=
  if x = A.z ∨ ∃ i, p i = x then (1 : ℤ) else -1

theorem gramOrbit (g : Generates A p) :
    Same A (chosen A p) (gram A p).space (gram A p).H := by
  obtain ⟨F,r,z,s,b⟩ := profileIso g
  refine ⟨F,s,b,fun x => ?_⟩
  have eq : F x ∈ (gram A p).S ↔ x = A.z ∨ ∃ i, p i = x := by
    rw [Table.memS,←z]
    simp only [←r,F.injective.eq_iff]
  unfold chosen
  split
  · rename_i t
    exact ((gram A p).hs _).mpr (eq.mpr t) |>.symm
  rename_i t
  exact (((gram A p).hu _).resolve_left (fun v => t (eq.mp (((gram A p).hs _).mp v)))).symm

theorem rawZero {X : Type} (D : X → Type) [∀ x, Fintype (D x)]
    (B : ∀ x, Space (D x)) (u : ∀ x, I → D x) (g : ∀ x, Generates (B x) (u x)) :
    ∃ decode : {d // ∃ x, (gram (B x) (u x)).D = d} → Catalogue × (I → I → I → Prop),
      ∀ x, decode ⟨(gram (B x) (u x)).D,x,rfl⟩ =
        (orbit (B x) (chosen (B x) (u x)), fun i j k =>
          (B x).b (u x i) (u x j) = -1 ∧ (B x).add (u x i) (u x j) = u x k) := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  have d : gram (B x) (u x) = gram (B y) (u y) := by
    generalize gram (B x) (u x) = a at *
    generalize gram (B y) (u y) = b at *
    cases a; cases b; cases e; rfl
  refine Prod.ext (orbit_eq.mpr ?_) ?_
  · have s := gramOrbit (g x)
    rw [d] at s
    exact s.trans (gramOrbit (g y)).symm
  funext i j k
  exact propext (by dsimp only; rw [←readPositive (g x),←readPositive (g y),d])

omit [Fintype I] in
theorem tableSpans (T : Table I) : Generates T.space T.row := T.inductionV
end Orbit.Polar
end
end

/-! ## Trace -/
section
open Finset QB QB.Space
open scoped Classical
noncomputable section
namespace Orbit
variable {V W : Type} [Fintype V] [Fintype W] {q : ℤ}

namespace Chart
variable (C : Chart V q)
def edge (x y : V) := C.A.Full C.h x y = 1
theorem details {x y : V} (h : C.edge x y) :
    C.A.b x y = -1 ∧ C.h x = 1 ∧ C.h y = 1 ∧ C.h (C.A.add x y) = 1 := by
  simpa [edge,Full,line,allBit] using h
theorem flipEdge {x y : V} (h : C.edge x y) : C.edge y x :=
  ((C.A.reg C.h).2.1 y x).trans h
theorem toEdge {x y z : V} (h : C.tri x y z) : C.edge x y := by
  obtain ⟨b,u,v,w,rfl⟩ := h
  simp [edge,Full,line,allBit,b,u,v,w]
theorem see (x : V) : C.U x ↔ ∀ p, C.O p → C.edge p x := by
  refine ⟨fun h p hp => C.toEdge (C.partner h hp),fun h => (C.visible _).mpr ?_⟩
  intro p hp
  obtain ⟨b,u,v,w⟩ := C.details (h p hp)
  exact ⟨_,b,u,v,w,rfl⟩
theorem edgeToLow {x z : V} (hx : C.U x) (gz : C.g z = 1) (h : C.edge x z) :
    C.O (C.A.add x z) := by
  obtain ⟨b,_,_,w⟩ := C.details h
  have k : C.g (C.A.add x z) = -1 := by rw [C.c.base.2.2.1,hx.1.1.1,gz,b]; decide
  refine ⟨by simp [ins,k,w,(C.A.distinct b).2.2.2.2.2],?_⟩
  intro e
  have p := hx.1.2
  rw [←e,leftB,C.A.alt,C.A.sym z x,b] at p
  contradiction
theorem safe {x p : V} (hx : C.U x) (hp : C.O p) :
    C.g (C.A.add p x) = 1 ∧ C.edge x (C.A.add p x) := by
  obtain ⟨b,_,a,h,_⟩ := C.partner hx hp
  refine ⟨by rw [C.c.base.2.2.1,(C.bitsO hp).2,hx.1.1.1,b]; decide,?_⟩
  have r := (C.A.reg C.h).2
  rw [C.A.comm p x]
  exact (r.2.1 x p).trans (C.flipEdge (C.toEdge (C.partner hx hp)))
theorem parityOrd {p r t : V} (hp : C.O p) (hr : C.O r) (ht : C.O t) :
    C.A.b t (C.A.add p r) = C.A.b p r := by
  have h (u v : V) (k : C.O u) (l : C.O v) :
      C.A.b u v = C.A.b u C.a * C.A.b v C.a := by
    obtain ⟨x,hx,i⟩ := (C.f.flat _).mp k
    obtain ⟨y,hy,j⟩ := (C.f.flat _).mp l
    have sym (z : V) (hz : z ∈ C.S) : C.A.b C.a z = 1 ∧ C.A.b C.b z = 1 ∧ C.A.b C.j z = 1 :=
      ⟨(C.A.sym _ _).trans (C.f.sa _ hz),(C.A.sym _ _).trans (C.f.sb _ hz),
       (C.A.sym _ _).trans (C.f.sj _ hz)⟩
    have ba := (C.A.sym _ _).trans C.f.ab
    have ja := (C.A.sym _ _).trans C.f.aj
    have jb := (C.A.sym _ _).trans C.f.bj
    rcases i with rfl|rfl|rfl|rfl <;> rcases j with rfl|rfl|rfl|rfl <;>
      simp [leftB,C.A.mul,C.A.alt,C.f.ab,C.f.aj,C.f.bj,ba,ja,jb,
        C.f.sa _ hx,C.f.sa _ hy,C.f.sb _ hx,C.f.sj _ hx,(sym _ hy).1,(sym _ hy).2.1,
        (sym _ hy).2.2,C.f.ss _ _ hx hy]
  rw [C.A.mul,h _ _ ht hp,h _ _ ht hr,h _ _ hp hr]
  rcases C.A.unit t C.a with i|i <;> rw [i] <;> ring

/-- A single neighbor z records one whole layer as a subset of O. -/
theorem trace {x z p : V} (hx : C.U x) (gz : C.g z = 1) (h : C.edge x z)
    (hp : C.O p) (adj : C.edge p z) :
    C.U (C.A.add p z) ∧ C.A.add x (C.A.add p z) ∈ C.S := by
  have hr := C.edgeToLow hx gz h
  obtain ⟨b,_,_,w⟩ := C.details adj
  have g : C.g (C.A.add p z) = 1 := by
    rw [C.c.base.2.2.1,(C.bitsO hp).2,gz,b]; decide
  have e : C.E (C.A.add p z) := by
    refine ⟨g,fun t ht => ?_⟩
    have a := C.parityOrd hp hr ht
    rw [C.A.mul p,hx.1.1.2 p hp,b] at a
    rw [C.A.mul t p,C.A.mul t x,hx.1.1.2 t ht] at a
    rw [C.A.mul]
    rcases C.A.unit t p with i|i <;> rw [i] at a ⊢ <;> omega
  have u : C.U (C.A.add p z) :=
    ⟨⟨e,(C.A.unit _ _).resolve_right (fun l => by have := C.saturation e l; omega)⟩,w⟩
  exact ⟨u,(C.parallel hx u hr hp (by rw [C.A.cancel,C.A.comm x z,C.A.comm _ x,C.A.rcan])).1⟩
/-- The three indices are proof coordinates. They will disappear in the result. -/
def indexAt (x : V) : Fin 3 := if h : C.base x then ((C.sheet x).mp h).choose else 0
theorem atRoot {x : V} (hx : C.U x) : C.A.add (C.r (C.indexAt x)) x ∈ C.S := by
  rw [indexAt,dite_eq_left hx.1]
  exact ((C.sheet x).mp hx.1).choose_spec
def center (x : V) := C.A.add C.a (C.r (C.indexAt x))
def label (x : V) := C.A.add (C.center x) x
theorem tag {x : V} (hx : C.U x) : C.O (C.label x) := by
  rw [label,center,C.A.assoc]
  exact C.step C.oa (C.atRoot hx)
theorem fixedCenter {x y : V} (hx : C.U x) (hy : C.U y) (h : C.A.add x y ∈ C.S) :
    C.center x = C.center y := by
  have i := C.separate (C.path (C.path (C.atRoot hx) h) (C.rev (C.atRoot hy)))
  rw [center,center,i]
theorem expanded {x : V} : C.A.add (C.label x) x = C.center x := by
  rw [label,C.A.comm _ x,C.A.rcan]
theorem tagged {x : V} (hx : C.U x) :
    C.g (C.center x) = 1 ∧ C.edge x (C.center x) ∧ C.edge (C.label x) (C.center x) := by
  have u := C.safe hx (C.tag hx)
  have w := (C.A.reg C.h).2.2.1 (C.label x) x
  rw [C.expanded] at u w
  exact ⟨u.1,u.2,w.trans (C.toEdge (C.partner hx (C.tag hx)))⟩
theorem pairLabel {x y : V} (hx : C.U x) (hy : C.U y) (h : C.A.add x y ∈ C.S) :
    C.A.add (C.label x) (C.label y) = C.A.add x y := by
  rw [label,label,←C.fixedCenter hx hy h,C.A.comm (C.center x) x,join]
end Chart
end Orbit
end
end

/-! ## Cuts -/
section
open QB QB.Space
namespace Orbit.Chart
variable {V W : Type} [Fintype V] [Fintype W] {q : ℤ}
variable (C : Chart V q)

/-- Translation by j toggles the two matching subcosets of each ordinary half. -/
theorem cutShiftJ {p : V} (hp : C.O p) : C.O (C.A.add C.j p) := by
  obtain ⟨s,hs,k⟩ := (C.f.flat _).mp hp
  refine (C.f.flat _).mpr ⟨s,hs,?_⟩
  rcases k with rfl|rfl|rfl|rfl <;> rw [interchange]
  · exact .inr (.inr (.inl rfl))
  · exact .inr (.inr (.inr rfl))
  · rw [C.A.cancel]; exact .inl rfl
  · rw [C.A.cancel]; exact .inr (.inl rfl)

theorem cutShiftAB {p : V} (hp : C.O p) : C.O (C.A.add (C.A.add C.a C.b) p) := by
  obtain ⟨s,hs,k⟩ := (C.f.flat _).mp hp
  refine (C.f.flat _).mpr ⟨s,hs,?_⟩
  rcases k with rfl|rfl|rfl|rfl
  · rw [C.A.comm C.a C.b,join]; exact .inr (.inl rfl)
  · rw [join]; exact .inl rfl
  · rw [C.A.comm C.a C.b,join]; exact .inr (.inr (.inr rfl))
  · rw [join]; exact .inr (.inr (.inl rfl))

theorem cutShift {p x : V} (hp : C.O p) (hx : C.O x) :
    C.O (C.A.add (C.A.add C.a p) x) := by
  obtain ⟨s,hs,k⟩ := (C.f.flat _).mp hp
  have z := C.step hx hs
  have j : C.O (C.A.add (C.A.add C.j s) x) := by
    rw [C.A.assoc,C.A.comm s x]
    exact C.cutShiftJ z
  rcases k with rfl|rfl|rfl|rfl
  · rw [C.A.cancel,C.A.comm]; exact z
  · rw [←C.A.assoc C.a C.b,C.A.assoc,C.A.comm s x]; exact C.cutShiftAB z
  · rw [C.A.cancel]; exact j
  · rw [←C.A.assoc C.a C.b,C.A.assoc]; exact C.cutShiftAB j

theorem cutTriple {p t x : V} (hp : C.O p) (ht : C.O t) (hx : C.O x) :
    C.O (C.A.add (C.A.add p t) x) := by
  have k := C.cutShift hp (C.cutShift ht hx)
  rwa [←C.A.assoc,C.A.comm C.a p,join] at k

theorem cutPair {p : V} (hp : C.O p) :
    C.A.b p C.j = 1 ∧ C.A.b p (C.A.add C.a C.b) = -1 := by
  obtain ⟨s,hs,k⟩ := (C.f.flat _).mp hp
  have ba := (C.A.sym _ _).trans C.f.ab
  have ja := (C.A.sym _ _).trans C.f.aj
  have jb := (C.A.sym _ _).trans C.f.bj
  rcases k with rfl|rfl|rfl|rfl <;>
    simp [leftB,C.A.mul,C.A.alt,C.f.aj,C.f.bj,C.f.ab,ba,ja,jb,
      C.f.sj _ hs,C.f.sa _ hs,C.f.sb _ hs]

theorem cutSign {x p : V} (h : C.A.Full C.h p x = 1) : C.A.b p x = -1 := by
  simp [Full,line,allBit] at h
  exact h.1

theorem cutFull {x p : V} (hp : C.O p) (h : C.A.Full C.h p x = 1)
    (k : ∀ t, C.O t → C.A.b t x = -1) : ∀ t, C.O t → C.A.Full C.h t x = 1 := by
  simp [Full,line,allBit] at h
  have gx := (C.c.base.2.1 x).resolve_right (fun ng => by
    have n := C.A.distinct h.1
    have g : C.g (C.A.add p x) = -1 := by
      rw [C.c.base.2.2.1,(C.bitsO hp).2,ng,h.1]; decide
    exact C.c.noInternal _ _ hp.1 h.1 ⟨by simp [ins,n.2.2.2.2.1,h.2.2.1,ng],
      by simp [ins,n.2.2.2.2.2,h.2.2.2,g]⟩)
  have hx : C.E x := ⟨gx,k⟩
  have u : C.U x := ⟨⟨hx,(C.A.unit _ _).resolve_right (fun d => by
    have y := C.saturation hx d
    have z := h.2.2.1
    omega)⟩,h.2.2.1⟩
  intro t ht
  obtain ⟨a,b,c,d,_⟩ := C.partner u ht
  simp [Full,line,allBit,a,b,c,d]

/-- Two proper complementary neighborhoods of ordinary vertices are necessarily
the complete contact cuts. Truncation by deletions cannot fake a partition. -/
theorem cutExact {u v : V}
    (partition : ∀ p, C.O p → (C.A.Full C.h p u = 1 ↔ C.A.Full C.h p v ≠ 1))
    (hit : ∃ p, C.O p ∧ C.A.Full C.h p u = 1)
    (miss : ∃ p, C.O p ∧ C.A.Full C.h p v = 1) :
    ∀ p, C.O p → (C.A.Full C.h p u = 1 ↔ C.A.b p u = -1) := by
  obtain ⟨p,hp,pu⟩ := hit
  obtain ⟨r,hr,rv⟩ := miss
  have free (x : V) (hx : C.O x) : C.A.b x u = -1 ∨ C.A.b x v = -1 := by
    by_cases t : C.A.Full C.h x v = 1
    · exact .inr (C.cutSign t)
    exact .inl (C.cutSign ((partition x hx).mpr t))
  obtain ⟨i,hi,iu⟩ : ∃ i, C.O i ∧ C.A.b i u = 1 := by
    by_contra! no
    have w := C.cutFull hp pu (fun t ht => (C.A.unit _ _).resolve_left (no t ht))
    exact (partition r hr).mp (w _ hr) rv
  obtain ⟨j,hj,jv⟩ : ∃ j, C.O j ∧ C.A.b j v = 1 := by
    by_contra! no
    have w := C.cutFull hr rv (fun t ht => (C.A.unit _ _).resolve_left (no t ht))
    exact (partition p hp).mp pu (w _ hp)
  have iv := (free i hi).resolve_left (by omega)
  have ju := (free j hj).resolve_right (by omega)
  intro t ht
  refine ⟨fun h => C.cutSign h,fun h => (partition t ht).mpr (fun e => ?_)⟩
  have z := free _ (C.cutTriple hi hj ht)
  simp [leftB,iu,jv,iv,ju,h,C.cutSign e] at z

theorem cutKept {x : V} (j : C.A.b C.j x = -1) (g : C.g x = 1) : C.h x = 1 := by
  refine (C.hu _).resolve_right (fun v => ?_)
  have k := (C.deleted (x := x) (by simp [del,v,g])).2
  have w := k _ (C.cutShiftJ C.oa)
  rw [leftB,j,k _ C.oa] at w
  contradiction

/-- A test nontrivial on j is represented exactly by an observed neighborhood.
Adding j changes its quadratic sign but preserves all its ordinary responses. -/
theorem cutTest {y : V} (j : C.A.b C.j y = -1) :
    ∃ u, ∀ p, C.O p → (C.A.Full C.h p u = 1 ↔ C.A.b p y = -1) := by
  obtain ⟨u,gu,ju,t⟩ : ∃ u, C.g u = 1 ∧ C.A.b C.j u = -1 ∧
      ∀ p, C.O p → C.A.b p u = C.A.b p y := by
    rcases C.c.base.2.1 y with k|k
    · exact ⟨y,k,j,fun _ _ => rfl⟩
    refine ⟨C.A.add C.j y,?_,by rw [C.A.radd,j],?_⟩
    · rw [C.c.base.2.2.1,C.f.gj,k,j]; decide
    intro p hp
    rw [C.A.mul,(C.cutPair hp).1,one_mul]
  refine ⟨u,?_⟩
  intro p hp
  rw [←t _ hp]
  refine ⟨fun h => C.cutSign h,fun h => ?_⟩
  have a : C.A.b C.j (C.A.add p u) = -1 := by
    rw [C.A.mul,C.A.sym C.j p,(C.cutPair hp).1,ju,one_mul]
  have b : C.g (C.A.add p u) = 1 := by
    rw [C.c.base.2.2.1,(C.bitsO hp).2,gu,h]; decide
  simp [Full,line,allBit,h,(C.bitsO hp).1,C.cutKept ju gu,C.cutKept a b]

theorem cutHits {y : V} (j : C.A.b C.j y = -1) :
    (∃ p, C.O p ∧ C.A.b p y = -1) ∧ (∃ r, C.O r ∧ C.A.b r y = 1) := by
  rcases C.A.unit C.a y with i|i
  · exact ⟨⟨_,C.cutShiftJ C.oa,by rw [leftB,j,i,mul_one]⟩,⟨_,C.oa,i⟩⟩
  exact ⟨⟨_,C.oa,i⟩,⟨_,C.cutShiftJ C.oa,by rw [leftB,j,i]; decide⟩⟩

variable (D : Chart W q) (F : V ≃ W)
theorem pullCut (edge : ∀ x y, C.A.Full C.h x y = D.A.Full D.h (F x) (F y))
    (ord : ∀ p, C.O p ↔ D.O (F p)) {y : W} (j : D.A.b D.j y = -1) :
    ∃ x, ∀ p, C.O p → C.A.b p x = D.A.b (F p) y := by
  let c := D.A.add D.a D.b
  have k : D.A.b D.j (D.A.add y c) = -1 := by
    unfold c
    rw [D.A.mul,j,D.A.mul,D.A.sym D.j D.a,D.A.sym D.j D.b,D.f.aj,D.f.bj]; decide
  obtain ⟨u,U⟩ := D.cutTest j
  obtain ⟨v,V'⟩ := D.cutTest k
  obtain ⟨r,rfl⟩ := F.surjective u
  obtain ⟨s,rfl⟩ := F.surjective v
  have l (p : V) (hp : C.O p) : C.A.Full C.h p r = 1 ↔ D.A.b (F p) y = -1 := by
    rw [edge,U _ ((ord _).mp hp)]
  have m (p : V) (hp : C.O p) : C.A.Full C.h p s = 1 ↔ D.A.b (F p) y = 1 := by
    have o := (ord _).mp hp
    rw [edge,V' _ o,D.A.mul]
    unfold c
    rw [(D.cutPair o).2]
    omega
  have e (p : V) (hp : C.O p) : C.A.Full C.h p r = 1 ↔ C.A.Full C.h p s ≠ 1 := by
    rw [l _ hp,ne_eq,m _ hp]
    rcases D.A.unit (F p) y with i|i <;> omega
  obtain ⟨⟨a,ha,i⟩,⟨b,hb,t⟩⟩ := D.cutHits j
  obtain ⟨p,rfl⟩ := F.surjective a
  obtain ⟨w,rfl⟩ := F.surjective b
  have hp := (ord _).mpr ha
  have hw := (ord _).mpr hb
  have d := C.cutExact e ⟨_,hp,(l _ hp).mpr i⟩ ⟨_,hw,(m _ hw).mpr t⟩
  refine ⟨r,fun x hx => ?_⟩
  have f := (d x hx).symm.trans (l x hx)
  rcases C.A.unit x r with i|i <;> rcases D.A.unit (F x) y with n|n <;> omega

/-- Characters nontrivial at j distinguish every two distinct ambient vectors. -/
theorem cutsSeparate (x y : V) (eq : ∀ t, C.A.b C.j t = -1 → C.A.b x t = C.A.b y t) :
    x = y := by
  by_contra ne
  have nz : C.A.add x y ≠ C.A.z := by
    intro h
    have u := C.A.cancel x y
    rw [h,C.A.zero] at u
    exact ne u
  obtain ⟨t,w⟩ := C.A.nondeg _ nz
  rw [leftB] at w
  have h : C.A.b x t ≠ C.A.b y t := by
    intro k
    rw [k] at w
    rcases C.A.unit y t with i|i <;> rw [i] at w <;> contradiction
  rcases C.A.unit C.j t with j|j
  · have a := eq C.e ((C.A.sym _ _).trans C.f.ej)
    have v := eq (C.A.add C.e t) (by rw [C.A.mul,C.A.sym C.j C.e,C.f.ej,j,mul_one])
    rw [C.A.mul,C.A.mul,a] at v
    rcases C.A.unit y C.e with i|i <;> rw [i] at v <;> omega
  exact h (eq t j)

/-- Every isomorphism of the projected pair graph acts affinely on the ordinary
addition flat. No preservation of third labels appears among the hypotheses. -/
theorem affineShadow (edge : ∀ x y, C.A.Full C.h x y = D.A.Full D.h (F x) (F y))
    (ord : ∀ p, C.O p ↔ D.O (F p)) (x y z w : V)
    (hx : C.O x) (hy : C.O y) (hz : C.O z) (hw : C.O w)
    (eq : C.A.add x y = C.A.add z w) :
    D.A.add (F x) (F y) = D.A.add (F z) (F w) := by
  apply D.cutsSeparate
  intro t jt
  obtain ⟨u,h⟩ := C.pullCut D F edge ord jt
  rw [leftB,leftB,←h _ hx,←h _ hy,←h _ hz,←h _ hw,←leftB,←leftB,eq]

end Orbit.Chart
end

/-! ## Recode -/
section
open Finset QB QB.Space
open scoped Classical
noncomputable section
namespace Orbit
variable {V W : Type} [Fintype V] [Fintype W] {q : ℤ}
structure Shadow (C : Chart V q) (D : Chart W q) where
  F : V ≃ W
  edge : ∀ x y, C.A.Full C.h x y = D.A.Full D.h (F x) (F y)
namespace Shadow
variable {C : Chart V q} {D : Chart W q} (L : Shadow C D)
def inv : Shadow D C := ⟨L.F.symm,fun x y => by
  simpa only [Equiv.apply_symm_apply] using (L.edge (L.F.symm x) (L.F.symm y)).symm⟩
theorem degree (x : V) : deg (C.A.Full C.h) x = deg (D.A.Full D.h) (L.F x) := by
  simp only [deg,L.edge]
  exact L.F.sum_comp _
theorem exceptional : L.F C.e = D.e := by
  by_contra ne
  have a := (C.A.exceptional C.h C.g q C.big C.size C.hu C.e C.c).2
    (L.F.symm D.e) (fun t => ne (by rw [←t]; simp))
  have b := (D.A.exceptional D.h D.g q D.big D.size D.hu D.e D.c).2 _ ne
  rw [L.degree,L.degree,L.F.apply_symm_apply] at a
  omega
theorem ordinary (p : V) : C.O p ↔ D.O (L.F p) := by
  have v {X : Type} [Fintype X] (H : Chart X q) (x : X) :=
    H.A.insertionFromDegree H.h H.g q H.big H.size H.hu H.c.base H.c.added H.c.removed
      H.c.noRepeat H.c.noInternal x
  rw [Chart.O,Chart.O,v,v,L.degree,←L.exceptional,L.F.injective.ne_iff]
theorem send {x : V} (hx : C.U x) : D.U (L.F x) := by
  apply (D.see _).mpr
  intro y hy
  obtain ⟨p,rfl⟩ := L.F.surjective y
  exact (L.edge _ _).symm.trans ((C.see _).mp hx _ ((L.ordinary _).mpr hy))
theorem low {x z : V} (hx : C.U x) (gz : C.g z = 1) (h : C.edge x z) : D.g (L.F z) = 1 := by
  have l : D.edge (L.F x) (L.F z) := (L.edge _ _).symm.trans h
  obtain ⟨b,_,w,_⟩ := D.details l
  refine (D.c.base.2.1 _).resolve_right (fun d => ?_)
  have ne : L.F z ≠ D.e := by
    intro eq
    rw [eq,D.A.sym,(L.send hx).1.2] at b
    contradiction
  have a := (L.ordinary z).mpr ⟨by simp [ins,(D.A.distinct b).2.2.2.2.1,w,d],ne⟩
  have := (C.bitsO a).2
  omega
def recode (x : V) := D.A.add (L.F (C.label x)) (L.F (C.center x))
theorem lands {x : V} (hx : C.U x) :
    D.U (L.recode x) ∧ D.A.add (L.F x) (L.recode x) ∈ D.S := by
  obtain ⟨g,u,t⟩ := C.tagged hx
  exact D.trace (L.send hx) (L.low hx g u) ((L.edge _ _).symm.trans u)
    ((L.ordinary _).mp (C.tag hx)) ((L.edge _ _).symm.trans t)
theorem holds {x y : V} (hx : C.U x) (hy : C.U y) (s : C.A.add x y ∈ C.S) :
    D.A.add (L.F x) (L.F y) ∈ D.S := by
  obtain ⟨g,h,_⟩ := C.tagged hx
  have l := (C.tagged hy).2.1
  rw [←C.fixedCenter hx hy s] at l
  have d := L.low hx g h
  have r := D.edgeToLow (L.send hx) d ((L.edge _ _).symm.trans h)
  have t := D.edgeToLow (L.send hy) d ((L.edge _ _).symm.trans l)
  have v : D.A.add (D.A.add (L.F x) (L.F (C.center x))) (L.F x) =
      D.A.add (D.A.add (L.F y) (L.F (C.center x))) (L.F y) := by
    rw [D.A.comm _ (L.F x),D.A.cancel,D.A.comm _ (L.F y),D.A.cancel]
  exact (D.parallel (L.send hx) (L.send hy) r t v).1
theorem layer {x y : V} (hx : C.U x) (hy : C.U y) :
    C.A.add x y ∈ C.S ↔ D.A.add (L.recode x) (L.recode y) ∈ D.S := by
  have p := (L.lands hx).2
  have q := (L.lands hy).2
  refine ⟨fun s => D.path (D.rev p) (D.path (L.holds hx hy s) q),fun h => ?_⟩
  have a := D.path p (D.path h (D.rev q))
  simpa only [inv,Equiv.symm_apply_apply] using L.inv.holds (L.send hx) (L.send hy) a
theorem recodeInj : Set.InjOn L.recode {x | C.U x} := by
  intro x hx y hy h
  have s := (L.layer hx hy).mpr (by rw [h,D.A.double]; exact D.f.zero)
  unfold recode at h
  rw [C.fixedCenter hx hy s,D.A.comm _ (L.F (C.center y)),D.A.comm (L.F (C.label y))] at h
  have k := L.F.injective (inject _ _ h)
  rw [Chart.label,Chart.label,C.fixedCenter hx hy s] at k
  exact inject _ _ k
theorem pairRecode {x y : V} (hx : C.U x) (hy : C.U y) (s : C.A.add x y ∈ C.S) :
    D.A.add (L.recode x) (L.recode y) = D.A.add (L.F (C.label x)) (L.F (C.label y)) := by
  rw [recode,recode,C.fixedCenter hx hy s,D.A.comm (L.F (C.label y)),join]
theorem preserve (x y z w : V) (hx : C.U x) (hy : C.U y) (hz : C.U z) (hw : C.U w) :
    C.repeatPair x y z w ↔ D.repeatPair (L.recode x) (L.recode y) (L.recode z) (L.recode w) := by
  rw [C.readPair hx hy hz hw,D.readPair (L.lands hx).1 (L.lands hy).1 (L.lands hz).1 (L.lands hw).1]
  constructor
  · rintro ⟨s,k⟩
    have t := k ▸ s
    refine ⟨(L.layer hx hy).mp s,?_⟩
    rw [L.pairRecode hx hy s,L.pairRecode hz hw t]
    exact C.affineShadow D L.F L.edge L.ordinary _ _ _ _ (C.tag hx) (C.tag hy) (C.tag hz) (C.tag hw)
      (by rw [C.pairLabel hx hy s,C.pairLabel hz hw t,k])
  · rintro ⟨p,k⟩
    have s := (L.layer hx hy).mpr p
    have t := (L.layer hz hw).mpr (by rwa [←k])
    rw [L.pairRecode hx hy s,L.pairRecode hz hw t] at k
    have a := D.affineShadow C L.inv.F L.inv.edge L.inv.ordinary _ _ _ _
      ((L.ordinary _).mp (C.tag hx)) ((L.ordinary _).mp (C.tag hy))
      ((L.ordinary _).mp (C.tag hz)) ((L.ordinary _).mp (C.tag hw)) k
    exact ⟨s,by simpa only [inv,Equiv.symm_apply_apply,C.pairLabel hx hy s,C.pairLabel hz hw t] using a⟩
theorem restores (L : Shadow C D) : Same C.A C.h D.A D.h := by
  let P := fun x y => C.U x ∧ L.recode x = y
  obtain ⟨G,g⟩ := enlarge (Fintype.card_congr L.F) P
    (fun _ _ _ h k => L.recodeInj h.1 k.1 (h.2.trans k.2.symm))
    (fun _ _ _ h k => h.2.symm.trans k.2)
  have eq (x : V) (hx : C.U x) := g x _ ⟨hx,rfl⟩
  have v (x : V) (hx : C.U x) : D.U (G x) := by rw [eq _ hx]; exact (L.lands hx).1
  have card : (univ.filter C.U).card = (univ.filter D.U).card := by
    have r := C.survivors
    have t := D.survivors
    rw [sum_boole] at r t
    change 4*((univ.filter C.U).card : ℤ) = q at r
    change 4*((univ.filter D.U).card : ℤ) = q at t
    omega
  apply sketchRigid (C := C) (D := D)
  refine ⟨G,ontoPredicate G C.U D.U v card,?_⟩
  intro x y z w hx hy hz hw
  rw [eq x hx,eq y hy,eq z hz,eq w hw]
  exact L.preserve _ _ _ _ hx hy hz hw
end Shadow
end Orbit
end
end

/-! ## Project -/
section
open Finset QB QB.Space
open scoped Classical
noncomputable section
namespace Orbit
variable {V W : Type} [Fintype V] [Fintype W] {q : ℤ}
variable {N I J : Type} [Fintype I] [Fintype J] [Fintype N]
omit [Fintype N] in
def graphOf (L : N → N → N → Prop) (x y : N) := ∃ z, L x y z
omit [Fintype N] in
theorem projEq {L R : N → N → N → Prop} (e : graphOf L = graphOf R) :
    projected L = projected R := by
  funext x y
  unfold graphOf at e
  unfold projected
  rw [show (∃ z, L x y z) ↔ (∃ z, R x y z) from Iff.of_eq (congrFun (congrFun e x) y)]
omit [Fintype N] in
theorem Chart.observe (C : Chart V q) (f : N → V)
    (cover : ∀ x y, C.A.Full C.h x y = 1 → ∃ j, f j = y)
    (T : N → N → N → Prop) (lines : ∀ i j k, T i j k ↔ C.tri (f i) (f j) (f k))
    (x y : N) : graphOf T x y ↔ C.edge (f x) (f y) := by
  constructor
  · rintro ⟨z,v⟩
    exact C.toEdge ((lines _ _ _).mp v)
  intro v
  obtain ⟨b,h,k,t⟩ := C.details v
  obtain ⟨z,m⟩ := cover _ _ (((C.A.reg C.h).2.2.1 _ _).trans v)
  exact ⟨z,(lines _ _ _).mpr ⟨b,h,k,by rwa [m],m.symm⟩⟩

omit [Fintype N] in
theorem Chart.liftGraph (C : Chart V q) (D : Chart W q) (T R : N → N → N → Prop)
    (t : Gives C.A C.h T) (r : Gives D.A D.h R) (same : graphOf T = graphOf R) :
    Same C.A C.h D.A D.h := by
  obtain ⟨f,i,c,l⟩ := t
  obtain ⟨g,j,d,u⟩ := r
  let P := fun x y => ∃ a, f a = x ∧ g a = y
  have left (x y : V) (z : W) (a : P x z) (b : P y z) : x = y := by
    obtain ⟨s,rfl,h⟩ := a
    obtain ⟨t,rfl,k⟩ := b
    exact congrArg f (j (h.trans k.symm))
  have right (x : V) (y z : W) (a : P x y) (b : P x z) : y = z := by
    obtain ⟨s,h,rfl⟩ := a
    obtain ⟨t,k,rfl⟩ := b
    exact congrArg g (i (h.trans k.symm))
  have size : Fintype.card V = Fintype.card W := by have := C.size.trans D.size.symm; omega
  obtain ⟨F,v⟩ := enlarge size P left right
  have m (a : N) : F (f a) = g a := v _ _ ⟨a,rfl,rfl⟩
  have eq (a b : N) : C.edge (f a) (f b) ↔ D.edge (g a) (g b) := by
    rw [←C.observe f c T l,←D.observe g d R u,same]
  have pair (x y : V) : C.edge x y ↔ D.edge (F x) (F y) := by
    constructor
    · intro h
      obtain ⟨a,rfl⟩ := c _ _ (C.flipEdge h)
      obtain ⟨b,rfl⟩ := c _ _ h
      rw [m,m]; exact (eq _ _).mp h
    intro h
    obtain ⟨a,ha⟩ := d _ _ (D.flipEdge h)
    obtain ⟨b,hb⟩ := d _ _ h
    rw [← F.injective ((m a).trans ha),← F.injective ((m b).trans hb)]
    exact (eq _ _).mpr (by rwa [ha,hb])
  apply Shadow.restores (C := C) (D := D)
  refine ⟨F,?_⟩
  intro x y
  have k := pair x y
  unfold edge at k
  rcases (C.A.reg C.h).2.2.2 x y with h|⟨h,_⟩ <;>
    rcases (D.A.reg D.h).2.2.2 (F x) (F y) with w|⟨w,_⟩ <;> omega

theorem orbitFromPairs (A : Table I) (B : Table J) (m k n l : ℕ)
    (a : Minimum A m k) (b : Minimum B n l) (T R : N → N → N → Prop)
    (t : Gives A.space A.H T) (r : Gives B.space B.H R) (same : graphOf T = graphOf R) :
    (2:ℤ)^m = 2^n ∧ Same A.space A.H B.space B.H := by
  have size := sameSize _ _ a.big b.big (by
    rw [←a.equality,←b.equality,←readCount _ _ T t,←readCount _ _ R r,projEq same])
  obtain ⟨C,x,y⟩ := chartOf A m k a
  have v := chartOf B n l b
  rw [←size] at v
  obtain ⟨D,x',y'⟩ := v
  refine ⟨size,?_⟩
  rw [←x,←y] at t ⊢
  rw [←x',←y'] at r ⊢
  exact C.liftGraph D T R t r same

theorem shadowZero {X : Type} (I : X → Type) [∀ x, Fintype (I x)]
    (T : ∀ x, Table (I x)) (m k : X → ℕ) (a : ∀ x, Minimum (T x) (m x) (k x))
    (L : X → N → N → N → Prop) (r : ∀ x, Gives (T x).space (T x).H (L x)) :
    ∃ decode : {g // ∃ x, graphOf (L x) = g} → Catalogue,
      ∀ x, decode ⟨graphOf (L x),x,rfl⟩ = orbit (T x).space (T x).H := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y v
  exact orbit_eq.mpr (orbitFromPairs _ _ _ _ _ _ (a x) (a y) _ _ (r x) (r y) v).2
end Orbit
end
end

/-! ## Twins -/
section

/-! Named composition on a fixed observed edge. -/
open Finset QB QB.Space
open scoped Classical
noncomputable section
namespace Orbit
variable {V : Type} [Fintype V] {q : ℤ}

namespace Chart
variable (C : Chart V q)

theorem twinEdge {x t : V} (hx : C.U x) :
    C.A.Full C.h x t = 1 ↔ C.O t ∨ C.O (C.A.add x t) := by
  constructor
  · intro a
    obtain ⟨b,_,ht,hz⟩ : C.A.b x t = -1 ∧ C.h x = 1 ∧ C.h t = 1 ∧
        C.h (C.A.add x t) = 1 := by simpa [Full,line,allBit] using a
    have n := C.A.distinct b
    have nx (u : V) (v : C.A.b x u = -1) : u ≠ C.e := by
      intro k
      rw [k,C.A.sym,hx.1.2] at v
      contradiction
    rcases C.c.base.2.1 t with v|v
    · have g : C.g (C.A.add x t) = -1 := by
        rw [C.c.base.2.2.1,hx.1.1.1,v,b]; decide
      exact .inr ⟨by simp [ins,n.2.2.2.2.2,hz,g],nx _ ((C.A.radd _ _).trans b)⟩
    exact .inl ⟨by simp [ins,n.2.2.2.2.1,ht,v],nx _ b⟩
  · have pos (y : V) (hy : C.O y) : C.A.Full C.h x y = 1 := by
      rw [(C.A.reg C.h).2.1]
      obtain ⟨b,u,v,w,_⟩ := C.partner hx hy
      simp [Full,line,allBit,b,u,v,w]
    rintro (u|u)
    · exact pos _ u
    rw [←(C.A.reg C.h).2.2.1 x t]
    exact pos _ u

theorem twinRows {x y : V} (hx : C.U x) (hy : C.U y) (s : C.A.add x y ∈ C.S)
    (t : V) : C.A.Full C.h x t = C.A.Full C.h y t := by
  have tr (x y : V) (v : C.A.add x y ∈ C.S) (a : C.O (C.A.add x t)) :
      C.O (C.A.add y t) := by
    have u := C.step a v
    rwa [C.A.comm x t,join,C.A.comm t y] at u
  have h : C.A.Full C.h x t = 1 ↔ C.A.Full C.h y t = 1 := by
    rw [C.twinEdge hx,C.twinEdge hy]
    exact or_congr Iff.rfl ⟨tr _ _ s,tr _ _ (C.rev s)⟩
  rcases (C.A.reg C.h).2.2.2 x t with v|⟨v,_⟩ <;>
    rcases (C.A.reg C.h).2.2.2 y t with w|⟨w,_⟩ <;> omega

theorem twinSwap {x y : V} (hx : C.U x) (hy : C.U y) (s : C.A.add x y ∈ C.S)
    (p t : V) : C.A.Full C.h (Equiv.swap x y p) (Equiv.swap x y t) = C.A.Full C.h p t := by
  have row (z w : V) : C.A.Full C.h (Equiv.swap x y z) w = C.A.Full C.h z w := by
    by_cases l : z = x
    · rw [l,Equiv.swap_apply_left,C.twinRows hx hy s]
    by_cases k : z = y
    · rw [k,Equiv.swap_apply_right,C.twinRows hx hy s]
    rw [Equiv.swap_apply_of_ne_of_ne l k]
  rw [row,(C.A.reg C.h).2.1,row,(C.A.reg C.h).2.1]

theorem twinNeighborLow {p z : V} (hp : C.O p) (h : C.edge p z) : C.g z = 1 := by
  obtain ⟨b,_,u,v⟩ := C.details h
  have n := C.A.distinct b
  refine (C.c.base.2.1 z).resolve_right (fun ng => ?_)
  have g : C.g (C.A.add p z) = -1 := by
    rw [C.c.base.2.2.1,(C.bitsO hp).2,ng,b]; decide
  exact C.c.noInternal _ _ hp.1 b
    ⟨by simp [ins,n.2.2.2.2.1,u,ng],by simp [ins,n.2.2.2.2.2,v,g]⟩

/-- Every common neighbor of an ordinary addition and a survivor is a possible third,
realized by transposing two survivors with identical rows. -/
theorem commonTwist {p x z : V} (hp : C.O p) (hx : C.U x)
    (a : C.edge p z) (b : C.edge x z) :
    ∃ F : V ≃ V, (∀ i j, C.A.Full C.h (F i) (F j) = C.A.Full C.h i j) ∧
      C.tri (F p) (F x) (F z) := by
  let y := C.A.add p z
  obtain ⟨hy,s⟩ := C.trace hx (C.twinNeighborLow hp a) b hp a
  have A := C.A.distinct (C.details ((C.see _).mp hx _ hp)).1
  have B := C.A.distinct (C.details a).1
  have D := C.A.distinct (C.details b).1
  refine ⟨Equiv.swap x y,C.twinSwap hx hy s,?_⟩
  rw [Equiv.swap_apply_of_ne_of_ne A.1 B.2.1,Equiv.swap_apply_left,
    Equiv.swap_apply_of_ne_of_ne (Ne.symm D.1) B.2.2.1]
  have t := C.partner hy hp
  rwa [C.A.cancel] at t

theorem twinMany : ∃ x y, C.U x ∧ C.U y ∧ x ≠ y ∧ C.A.add x y ∈ C.S := by
  have n : 1 < C.S.card := by have := C.f.card; have := C.big; omega
  obtain ⟨a,ha,b,hb,ne⟩ := Finset.one_lt_card.mp n
  have s := C.f.add _ _ ha hb
  obtain ⟨x,hx,k⟩ := C.dense s
  refine ⟨_,_,hx,k,?_,by rwa [C.A.cancel]⟩
  intro h
  have w := congrArg (C.A.add x) h
  rw [C.A.double,C.A.cancel] at w
  apply ne
  rw [←C.A.zero a,w,C.A.cancel]

theorem commonTwo :
    ∃ p x z w, C.O p ∧ C.U x ∧ z ≠ w ∧
      (C.edge p z ∧ C.edge x z) ∧ (C.edge p w ∧ C.edge x w) := by
  obtain ⟨x,y,hx,hy,ne,s⟩ := C.twinMany
  have hz : C.edge C.a (C.A.add C.a x) :=
    ((C.A.reg C.h).2.2.1 _ _).trans ((C.see _).mp hx _ C.oa)
  have hw : C.edge C.a (C.A.add C.a y) :=
    ((C.A.reg C.h).2.2.1 _ _).trans ((C.see _).mp hy _ C.oa)
  refine ⟨C.a,x,_,_,C.oa,hx,(inject C.A C.a).ne ne,⟨hz,(C.safe hx C.oa).2⟩,hw,?_⟩
  exact (C.twinRows hx hy s _).trans (C.safe hy C.oa).2

end Chart

namespace Named
variable {N : Type} [Fintype N]
/-- The state retains the whole unknown ternary record. The named graph and the
specified argument pair are fixed. All tables satisfying the actual extremizer
hypotheses and all complete endpoint namings are admitted. -/
def Valid (T : N → N → N → Prop) : Prop :=
  ∃ I : Type, ∃ _ : Fintype I, ∃ A : Table I, ∃ m k, Minimum A m k ∧ Gives A.space A.H T

abbrev State (G : N → N → ℤ) (p x : N) :=
  {r : (N → N → N → Prop) × N // Valid r.1 ∧ projected r.1 = G ∧ r.1 p x r.2}

def common (G : N → N → ℤ) (p x : N) := univ.filter fun z => G p z = 1 ∧ G x z = 1

variable {G : N → N → ℤ} {p x : N}

theorem restriction (r : State G p x) : r.val.2 ∈ common G p x := by
  obtain ⟨v,h,t⟩ := r.property
  obtain ⟨I,fi,A,_,_,_,f,_,_,named⟩ := v
  have k := (named p x _).mp t
  obtain ⟨b,i,j,l,u⟩ := k
  have pp : r.val.1 p r.val.2 x := by
    apply (named _ _ _).mpr
    exact ⟨by rw [←u,A.space.radd,b],i,l,j,by rw [←u,A.space.cancel]⟩
  have xx : r.val.1 x r.val.2 p := by
    apply (named _ _ _).mpr
    exact ⟨by rw [←u,A.space.comm,A.space.radd,A.space.sym,b],j,l,i,
      by rw [←u,A.space.rcan]⟩
  rw [common,mem_filter]
  refine ⟨mem_univ _,(congrFun (congrFun h p) r.val.2).symm.trans ?_,
    (congrFun (congrFun h x) r.val.2).symm.trans ?_⟩
  · simp [projected,show ∃ i, r.val.1 p r.val.2 i from ⟨x,pp⟩]
  · simp [projected,show ∃ i, r.val.1 x r.val.2 i from ⟨p,xx⟩]

/-- Any nonzero node of an ordinary/survivor edge in the projected graph
admits every common neighbor as the actual third. -/
theorem fill {I : Type} [Fintype I] (A : Table I) (m k : ℕ) (a : Minimum A m k)
    (C : Chart A.V ((2:ℤ)^m)) (ac : C.A = A.space) (hc : C.h = A.H)
    (f : N → A.V) (inj : Function.Injective f)
    (cover : ∀ u v, C.A.Full C.h u v = 1 → ∃ j, f j = v)
    (edge : ∀ u v, G u v = C.A.Full C.h (f u) (f v))
    (hp : C.O (f p)) (hx : C.U (f x)) (z : N) (hz : z ∈ common G p x) :
    ∃ r : State G p x, r.val.2 = z := by
  obtain ⟨i,j⟩ := (mem_filter.mp hz).2
  rw [edge] at i j
  obtain ⟨F,pair,t⟩ := C.commonTwist hp hx i j
  let L := fun a b c => C.tri (F (f a)) (F (f b)) (F (f c))
  have full (u v : A.V) (w : C.A.Full C.h u v = 1) : ∃ j, F (f j) = v := by
    have e := pair (F.symm u) (F.symm v)
    rw [F.apply_symm_apply,F.apply_symm_apply] at e
    obtain ⟨j,r⟩ := cover _ _ (e.symm.trans w)
    exact ⟨j,by rw [r,F.apply_symm_apply]⟩
  have valid : Valid L := by
    refine ⟨I,inferInstance,A,m,k,a,?_⟩
    rw [←ac,←hc]
    exact ⟨F ∘ f,F.injective.comp inj,full,fun _ _ _ => Iff.rfl⟩
  refine ⟨⟨(L,z),valid,?_,t⟩,rfl⟩
  change projected L = G
  funext u v
  have h : (∃ w, L u v w) ↔ C.A.Full C.h (F (f u)) (F (f v)) = 1 := by
    refine ⟨fun ⟨w,l⟩ => C.toEdge l,fun l => ?_⟩
    obtain ⟨w,r⟩ := full _ _ (((C.A.reg C.h).2.2.1 _ _).trans l)
    refine ⟨w,?_⟩
    unfold L
    rw [r]
    obtain ⟨b,u',v',w'⟩ := C.details l
    exact ⟨b,u',v',w',rfl⟩
  rw [projected,h,pair,edge]
  rcases (C.A.reg C.h).2.2.2 (f u) (f v) with w|⟨w,_⟩ <;> simp [w]

/-- Number of symbols needed with G and the specified pair fixed.
The state type ranges over all compatible extremizers and namings. -/
def Fits (G : N → N → ℤ) (p x : N) (n : ℕ) :=
  ∃ aux : State G p x → Fin n, ∃ d : {y // ∃ r, aux r = y} → N,
    ∀ r, d ⟨aux r,r,rfl⟩ = r.val.2

theorem minimum (real : ∀ z ∈ common G p x, ∃ r : State G p x, r.val.2 = z) (n : ℕ) :
    Fits G p x n ↔ (common G p x).card ≤ n := by
  unfold Fits
  simp only [Obelisk.recovery_iff_constant_on_fibres]
  let Z := common G p x
  constructor
  · rintro ⟨code,correct⟩
    have pick (a : ↥Z) := real _ a.property
    let send (a : ↥Z) := code (pick a).choose
    have inj : Function.Injective send := by
      intro a b e
      exact Subtype.ext ((pick a).choose_spec.symm.trans
        ((correct _ _ e).trans (pick b).choose_spec))
    simpa only [Fintype.card_coe,Fintype.card_fin] using Fintype.card_le_of_injective _ inj
  · intro h
    let label (r : State G p x) : ↥Z := ⟨r.val.2,restriction r⟩
    let f := Fintype.equivFin ↥Z
    have s : Fintype.card ↥Z ≤ n := by rwa [Fintype.card_coe]
    refine ⟨fun r => Fin.castLE s (f (label r)),fun i j e => ?_⟩
    exact congrArg Subtype.val (f.injective (Fin.castLE_injective s e))

theorem layerCount {C : Chart V q} (f : N → V) (inj : Function.Injective f)
    (cover : ∀ u v, C.A.Full C.h u v = 1 → ∃ j, f j = v)
    (edge : ∀ u v, G u v = C.A.Full C.h (f u) (f v))
    (hp : C.O (f p)) (hx : C.U (f x)) :
    (common G p x).card =
     (univ.filter (fun y => C.U y ∧ C.A.add (f x) y ∈ C.S)).card := by
  apply card_bij (fun z _ => C.A.add (f p) (f z))
  · intro z hz
    obtain ⟨i,j⟩ := (mem_filter.mp hz).2
    rw [edge] at i j
    exact mem_filter.mpr ⟨mem_univ _,C.trace hx (C.twinNeighborLow hp i) j hp i⟩
  · exact fun _ _ _ _ e => inj (inject _ _ e)
  · intro y hy
    obtain ⟨u,s⟩ := (mem_filter.mp hy).2
    have v : C.edge (f p) (C.A.add (f p) y) :=
      ((C.A.reg C.h).2.2.1 _ _).trans ((C.see _).mp u _ hp)
    obtain ⟨z,hz⟩ := cover _ _ v
    refine ⟨z,mem_filter.mpr ⟨mem_univ _,?_⟩,by rw [hz,C.A.cancel]⟩
    rw [edge,edge,hz]
    exact ⟨v,(C.twinRows hx u s _).trans (C.safe u hp).2⟩

theorem cap {C : Chart V q} (f : N → V) (inj : Function.Injective f)
    (edge : ∀ u v, G u v = C.A.Full C.h (f u) (f v))
    (hp : C.O (f p)) (hx : C.U (f x)) :
    (common G p x).card ≤ C.S.card := by
  let g (z : N) := C.A.add (f x) (C.A.add (f p) (f z))
  have j : Function.Injective g := (inject _ _).comp ((inject _ _).comp inj)
  rw [←card_image_of_injective _ j]
  apply card_le_card
  intro y h
  obtain ⟨z,hz,rfl⟩ := mem_image.mp h
  obtain ⟨a,b⟩ := (mem_filter.mp hz).2
  rw [edge] at a b
  exact (C.trace hx (C.twinNeighborLow hp a) b hp a).2

/-- An intrinsic obstruction with sharp cost for an unlabelled survivor layer.
The endpoints p and x, the count and both competitors use the supplied names. -/
def Obstruction (G : N → N → ℤ) (p x : N) :=
  G p x = 1 ∧ 2 ≤ (common G p x).card ∧
  (∀ z ∈ common G p x, ∃ r : State G p x, r.val.2 = z) ∧
  (∀ n, Fits G p x n ↔ (common G p x).card ≤ n)

theorem anyExtremizer {I : Type} [Fintype I] (A : Table I) (m k : ℕ) (a : Minimum A m k)
    (L : N → N → N → Prop) (give : Gives A.space A.H L) :
    ∃ p x, Obstruction (projected L) p x ∧
      8*((common (projected L) p x).card : ℤ) ≤ (2:ℤ)^m := by
  obtain ⟨C,ac,hc⟩ := chartOf A m k a
  rw [←ac,←hc] at give
  obtain ⟨f,inj,cover,named⟩ := give
  have edge (u v : N) : projected L u v = C.A.Full C.h (f u) (f v) := by
    have h : (∃ w, L u v w) ↔ C.A.Full C.h (f u) (f v) = 1 := by
      refine ⟨fun ⟨w,l⟩ => C.toEdge ((named _ _ _).mp l),fun l => ?_⟩
      obtain ⟨w,r⟩ := cover _ _ (((C.A.reg C.h).2.2.1 _ _).trans l)
      refine ⟨w,(named _ _ _).mpr ?_⟩
      rw [r]
      obtain ⟨b,u',v',w'⟩ := C.details l
      exact ⟨b,u',v',w',rfl⟩
    rw [projected,h]
    rcases (C.A.reg C.h).2.2.2 (f u) (f v) with w|⟨w,_⟩ <;> simp [w]
  obtain ⟨p,x,z,w,hp,hx,ne,⟨pz,xz⟩,pw,xw⟩ := C.commonTwo
  have h := (C.see x).mp hx p hp
  obtain ⟨i,rfl⟩ := cover _ _ (C.flipEdge h)
  obtain ⟨j,rfl⟩ := cover _ _ h
  obtain ⟨v,rfl⟩ := cover _ _ pz
  obtain ⟨t,rfl⟩ := cover _ _ pw
  have wv : v ≠ t := fun e => ne (congrArg f e)
  have real := fill A m k a C ac hc f inj cover edge hp hx
  refine ⟨i,j,⟨(edge _ _).trans h,?_,real,minimum real⟩,?_⟩
  · apply Finset.one_lt_card.mpr
    exact ⟨v,mem_filter.mpr ⟨mem_univ _,(edge _ _).trans pz,(edge _ _).trans xz⟩,
           t,mem_filter.mpr ⟨mem_univ _,(edge _ _).trans pw,(edge _ _).trans xw⟩,wv⟩
  · have l := cap f inj edge hp hx
    have := C.f.card
    omega

theorem answers (h : Obstruction G p x) :
    ∃ L M, Valid L ∧ Valid M ∧ projected L = G ∧ projected M = G ∧ L ≠ M ∧
      ∃ z w, z ≠ w ∧ L p x z ∧ M p x w := by
  obtain ⟨z,hz,w,hw,ne⟩ := Finset.one_lt_card.mp h.2.1
  obtain ⟨⟨⟨L,t⟩,valid,g,l⟩,e⟩ := h.2.2.1 _ hz
  obtain ⟨⟨⟨M,u⟩,vm,k,m⟩,d⟩ := h.2.2.1 _ hw
  change t = z at e
  change u = w at d
  subst z w
  refine ⟨L,M,valid,vm,g,k,?_,_,_,ne,l,m⟩
  intro q
  subst M
  obtain ⟨I,fi,A,_,_,_,_,inj,_,named⟩ := valid
  exact ne (inj (((named _ _ _).mp l).2.2.2.2.symm.trans
    ((named _ _ _).mp m).2.2.2.2))

/-- The first allowed dimension already has two possible answers to one named
composition query. The naming covers exactly the nonisolated vertices. -/
theorem firstCollision :
    ∃ I : Type, ∃ _ : Fintype I, ∃ A : Table I, Minimum A 4 9 ∧
    ∃ N : Type, ∃ _ : Fintype N, ∃ L : N → N → N → Prop, Gives A.space A.H L ∧
    (∀ x, ∃ y z, L x y z) ∧
    ∃ p x, Obstruction (projected L) p x ∧ (common (projected L) p x).card = 2 ∧
      (∀ n, Fits (projected L) p x n ↔ 2 ≤ n) := by
  obtain ⟨I,fi,A,a,_⟩ := inhabitedEveryRank 4 9 (by decide) (by decide)
  obtain ⟨C,ac,hc⟩ := chartOf A 4 9 a
  let N := {x // ∃ y, C.edge y x}
  let f : N → A.V := Subtype.val
  let L (x y z : N) := C.tri (f x) (f y) (f z)
  have cov (x y : A.V) (h : C.edge x y) : ∃ j, f j = y := ⟨⟨y,x,h⟩,rfl⟩
  have give : Gives A.space A.H L := by
    rw [←ac,←hc]
    exact ⟨f,Subtype.val_injective,cov,fun _ _ _ => Iff.rfl⟩
  refine ⟨I,fi,A,a,N,inferInstance,L,give,?_,?_⟩
  · intro x
    obtain ⟨y,k⟩ := x.property
    have l := C.flipEdge k
    obtain ⟨j,rfl⟩ := cov _ _ l
    obtain ⟨z,hz⟩ := cov _ _ (((C.A.reg C.h).2.2.1 _ _).trans l)
    refine ⟨j,z,?_⟩
    unfold L
    rw [hz]
    obtain ⟨b,u,v,w⟩ := C.details l
    exact ⟨b,u,v,w,rfl⟩
  · obtain ⟨p,x,h,cap'⟩ := anyExtremizer A _ _ a L give
    have c : (common (projected L) p x).card = 2 := by have := h.2.1; norm_num at cap'; omega
    exact ⟨p,x,h,c,fun n => by rw [h.2.2.2,c]⟩
end Named
end Orbit
end

/-! The hardest ordinary/survivor query always requires exactly m-3 bits. -/
open Finset QB QB.Space
open scoped Classical
noncomputable section
namespace Orbit.Named
variable {V N : Type} [Fintype V] [Fintype N] {q : ℤ} (C : Chart V q)

def members (i : Fin 3) := univ.filter fun x => C.U x ∧ C.indexAt x = i

theorem denseLayer : ∃ x, C.U x ∧
    C.S.card < 2*(univ.filter (fun y => C.U y ∧ C.A.add x y ∈ C.S)).card := by
  let w (i : Fin 3) (x : V) : ℤ := if C.U x ∧ C.indexAt x = i then 1 else 0
  have k (x : V) : (if C.U x then (1:ℤ) else 0) = w 0 x + w 1 x + w 2 x := by
    have t : C.indexAt x = 0 ∨ C.indexAt x = 1 ∨ C.indexAt x = 2 := by omega
    rcases t with i|i|i <;> simp [w,i]
  have mass := C.survivors
  simp only [k,sum_add_distrib] at mass
  have cnt (i : Fin 3) : (∑ x, w i x) = ((members C i).card : ℤ) := by
    unfold w
    rw [sum_boole]
    rfl
  rw [cnt,cnt,cnt] at mass
  have size := C.f.card
  obtain ⟨i,big⟩ : ∃ i, C.S.card < 2*(members C i).card := by
    by_contra! no
    have u := no 0
    have v := no 1
    have r := no 2
    have := C.big
    omega
  obtain ⟨x,hx⟩ := card_pos.mp (show 0 < (members C i).card by omega)
  obtain ⟨u,l⟩ := (mem_filter.mp hx).2
  refine ⟨x,u,big.trans_le (Nat.mul_le_mul_left _ (card_le_card ?_))⟩
  intro y hy
  obtain ⟨v,j⟩ := (mem_filter.mp hy).2
  have w' := C.atRoot u
  rw [l,←j] at w'
  exact mem_filter.mpr ⟨mem_univ _,v,C.path (C.rev w') (C.atRoot v)⟩

theorem bitsBound (m b : ℕ) (hm : q = (2:ℤ)^m) :
    C.S.card ≤ 2^b ↔ m ≤ b+3 := by
  have s := C.f.card.trans hm
  have r : 8*C.S.card = 2^m := by exact_mod_cast s
  constructor
  · intro a
    by_contra! no
    have x := Nat.pow_le_pow_right (by decide : 0 < 2) (show b+4 ≤ m by omega)
    rw [pow_add] at x
    norm_num at x
    have pos : 0 < (2:ℕ)^b := Nat.pow_pos (by decide)
    omega
  · intro a
    have x := Nat.pow_le_pow_right (by decide : 0 < 2) a
    rw [pow_add] at x
    norm_num at x
    omega

variable {G : N → N → ℤ}
theorem ordinaryBudget {I : Type} [Fintype I] (A : Table I) (m k : ℕ) (a : Minimum A m k)
    (D : Chart A.V ((2:ℤ)^m)) (ac : D.A = A.space) (hc : D.h = A.H)
    (f : N → A.V) (inj : Function.Injective f)
    (cover : ∀ u v, D.A.Full D.h u v = 1 → ∃ j, f j = v)
    (edge : ∀ u v, G u v = D.A.Full D.h (f u) (f v)) :
    (∀ b, m ≤ b+3 → ∀ p x, D.O (f p) → D.U (f x) → Fits G p x (2^b)) ∧
    ∃ p x, D.O (f p) ∧ D.U (f x) ∧ Obstruction G p x ∧
      ∀ b, Fits G p x (2^b) ↔ m ≤ b+3 := by
  have upper (b : ℕ) (hb : m ≤ b+3) (p x : N) (hp : D.O (f p)) (hx : D.U (f x)) :
      Fits G p x (2^b) := by
    have r := fill A m k a D ac hc f inj cover edge hp hx
    exact (minimum r _).mpr ((cap f inj edge hp hx).trans ((bitsBound D m b rfl).mpr hb))
  refine ⟨upper,?_⟩
  obtain ⟨x,hx,w⟩ := denseLayer D
  have u := (D.see _).mp hx _ D.oa
  obtain ⟨j,rfl⟩ := cover _ _ u
  obtain ⟨p,h⟩ := cover _ _ (D.flipEdge u)
  have hp : D.O (f p) := h.symm ▸ D.oa
  have real := fill A m k a D ac hc f inj cover edge hp hx
  have e := layerCount f inj cover edge hp hx
  rw [←e] at w
  have s := D.f.card
  have n := D.big
  have l : 2 ≤ (common G p j).card := by omega
  refine ⟨p,j,hp,hx,⟨(edge _ _).trans ((D.see _).mp hx _ hp),l,real,minimum real⟩,
    fun b => ⟨?_,fun hb => upper _ hb _ _ hp hx⟩⟩
  intro z
  have le := (minimum real _).mp z
  by_contra! no
  have r : 8*D.S.card = 2^m := by exact_mod_cast s
  have y := Nat.pow_le_pow_right (by decide : 0 < 2) (show b+4 ≤ m by omega)
  rw [pow_add] at y
  norm_num at y
  omega
end Orbit.Named
end

end

/-! ## Repair -/
section

/-! Auxiliary readings are arbitrary functions on states agreeing on a specified
pair graph. The budget is either the number of symbols or fixed-length bits. -/
open scoped Classical
noncomputable section
namespace Orbit.Repair
variable {X Z N : Type}

def Fits (target : X → Z) (Y : Type) : Prop :=
  ∃ aux : X → Y, ∃ decode : {y // ∃ x, aux x = y} → Z,
    ∀ x, decode ⟨aux x,x,rfl⟩ = target x

def count [Fintype Z] (target : X → Z) : ℕ :=
  Fintype.card {z // ∃ x, target x = z}

theorem sharp [Fintype Z] (target : X → Z) (Y : Type) [Fintype Y] :
    Fits target Y ↔ count target ≤ Fintype.card Y := by
  unfold Fits
  simp only [Obelisk.recovery_iff_constant_on_fibres]
  let R := {z // ∃ x, target x = z}
  constructor
  · rintro ⟨aux,h⟩
    let rep (z : R) : X := z.property.choose
    refine Fintype.card_le_of_injective (fun z : R => aux (rep z)) ?_
    intro u v eq
    exact Subtype.ext (u.property.choose_spec.symm.trans ((h _ _ eq).trans v.property.choose_spec))
  · intro h
    obtain ⟨code⟩ := Function.Embedding.nonempty_of_card_le (α := R) (β := Y) h
    refine ⟨fun x => code ⟨target x,x,rfl⟩,fun _ _ eq => ?_⟩
    exact congrArg Subtype.val (code.injective eq)

theorem exactSymbols [Fintype Z] (target : X → Z) (n : ℕ) :
    Fits target (Fin n) ↔ count target ≤ n := by
  rw [sharp,Fintype.card_fin]

theorem exactBits [Fintype Z] (target : X → Z) (b : ℕ) :
    Fits target (Fin b → Bool) ↔ count target ≤ 2^b := by
  rw [sharp,Fintype.card_fun,Fintype.card_bool,Fintype.card_fin]

theorem sameCount {W : Type} [Fintype Z] (a : X → Z) (b : W → Z)
    (eq : ∀ t, (∃ x, a x = t) ↔ ∃ y, b y = t) : count a = count b :=
  Fintype.card_congr (show {t // ∃ x, a x = t} ≃ {t // ∃ y, b y = t} from
    ⟨fun x => ⟨x.val,(eq _).mp x.property⟩,fun y => ⟨y.val,(eq _).mpr y.property⟩,
      fun _ => rfl,fun _ => rfl⟩)

abbrev Aut (G : N → N → Prop) := {f : N ≃ N // ∀ x y, G x y ↔ G (f x) (f y)}
def pull (G : N → N → Prop) (T : N → N → N → Prop) (f : Aut G) :=
  fun x y z => T (f.val x) (f.val y) (f.val z)

variable (G : N → N → Prop) (T : N → N → N → Prop)

abbrev Stab := {f : Aut G // pull G T f = T}
abbrev Label := {t // ∃ f : Aut G, pull G T f = t}

def idAut : Aut G := ⟨Equiv.refl _,fun _ _ => Iff.rfl⟩

def representative (t : Label G T) : Aut G := t.property.choose

def toStab (f : Aut G) (t : Label G T) (h : pull G T f = t.val) : Stab G T := by
  let a := representative G T t
  have l (x y : N) : G x y ↔ G (a.val.symm x) (a.val.symm y) := by
    simpa using (a.property (a.val.symm x) (a.val.symm y)).symm
  refine ⟨⟨a.val.symm.trans f.val,fun x y => (l x y).trans (f.property _ _)⟩,?_⟩
  have k : pull G T f = pull G T a := h.trans t.property.choose_spec.symm
  funext x y z
  have v := congrFun (congrFun (congrFun k (a.val.symm x)) (a.val.symm y)) (a.val.symm z)
  simpa [pull] using v

def fromStab (t : Label G T) (s : Stab G T) : Aut G :=
  let a := representative G T t
  ⟨a.val.trans s.val.val,fun x y => (a.property x y).trans (s.val.property _ _)⟩

theorem fromStab_spec (t : Label G T) (s : Stab G T) : pull G T (fromStab G T t s) = t.val := by
  let a := representative G T t
  refine Eq.trans (b := pull G T a) ?_ t.property.choose_spec
  funext x y z
  exact congrFun (congrFun (congrFun s.property (a.val x)) (a.val y)) (a.val z)

def splitAut : Aut G ≃ Label G T × Stab G T where
  toFun f :=
    let t : Label G T := ⟨pull G T f,f,rfl⟩
    (t,toStab G T f t rfl)
  invFun p := fromStab G T p.1 p.2
  left_inv f := by
    apply Subtype.ext
    apply Equiv.ext
    intro x
    let t : Label G T := ⟨pull G T f,f,rfl⟩
    let a := (representative G T t).val
    change f.val (a.symm (a x)) = f.val x
    rw [a.symm_apply_apply]
  right_inv p := by
    obtain ⟨t,s⟩ := p
    let u : Label G T := ⟨pull G T (fromStab G T t s),fromStab G T t s,rfl⟩
    have eq : u = t := Subtype.ext (fromStab_spec G T t s)
    refine Prod.ext eq ?_
    apply Subtype.ext
    apply Subtype.ext
    apply Equiv.ext
    intro x
    change s.val.val ((representative G T t).val ((representative G T u).val.symm x)) = s.val.val x
    rw [eq,Equiv.apply_symm_apply]

theorem splitCount {S : Type} [Fintype X] [Fintype Z] [Fintype S] (target : X → Z)
    (e : X ≃ {z // ∃ x, target x = z} × S) :
    Fintype.card X = count target * Fintype.card S := by
  rw [Fintype.card_congr e,Fintype.card_prod]
  unfold count
  exact congrArg (fun f : Fintype {z // ∃ x, target x = z} => @Fintype.card _ f * Fintype.card S)
    (Subsingleton.elim _ _)

variable [Fintype N]
def index : ℕ := Fintype.card (Aut G) / Fintype.card (Stab G T)

theorem partition :
    Fintype.card (Aut G) = count (pull G T) * Fintype.card (Stab G T) := by
  exact splitCount (S := Stab G T) (pull G T) (splitAut G T)

theorem count_eq : count (pull G T) = index G T := by
  have pos : 0 < Fintype.card (Stab G T) :=
    Fintype.card_pos_iff.mpr ⟨⟨idAut G,rfl⟩⟩
  rw [index,partition,Nat.mul_div_cancel _ pos]

theorem namedCost (n : ℕ) : Fits (pull G T) (Fin n) ↔ index G T ≤ n := by
  rw [exactSymbols,count_eq]
theorem namedBits (b : ℕ) : Fits (pull G T) (Fin b → Bool) ↔ index G T ≤ 2^b := by
  rw [exactBits,count_eq]
theorem leastBits (b : ℕ) : Fits (pull G T) (Fin b → Bool) ↔ Nat.clog 2 (index G T) ≤ b := by
  rw [namedBits,Nat.clog_le_iff_le_pow (by decide : 1 < 2)]

theorem namedFibre (target : X → N → N → N → Prop)
    (range : ∀ t, (∃ x, target x = t) ↔ ∃ f : Aut G, pull G T f = t) (n : ℕ) :
    Fits target (Fin n) ↔ index G T ≤ n := by
  rw [exactSymbols,sameCount target (pull G T) range,count_eq]
theorem namedFibreBits (target : X → N → N → N → Prop)
    (range : ∀ t, (∃ x, target x = t) ↔ ∃ f : Aut G, pull G T f = t) (b : ℕ) :
    Fits target (Fin b → Bool) ↔ index G T ≤ 2^b := by
  rw [exactBits,sameCount target (pull G T) range,count_eq]

omit [Fintype N] in
theorem readProjection [Fintype Z] (f : (N → N → N → Prop) → Z) (n : ℕ) :
    Fits (fun a : Aut G => f (pull G T a)) (Fin n) ↔
      count (fun a : Aut G => f (pull G T a)) ≤ n :=
  exactSymbols _ _

theorem singleBits (x y : N) (b : ℕ) :
    Fits (fun f : Aut G => pull G T f x y) (Fin b → Bool) ↔
      count (fun f : Aut G => pull G T f x y) ≤ 2^b :=
  exactBits _ _


/-- A finite group-order certificate supplies only the two hypothesis equalities.
Its substitution into the exact general formula is arithmetic. -/
theorem firstCosts
    (h : (Fintype.card (Aut G) = 3221225472 ∧ Fintype.card (Stab G T) = 12288) ∨
       (Fintype.card (Aut G) = 25165824 ∧ Fintype.card (Stab G T) = 3072)) :
    (index G T = 2^18 ∧ ∀ b, Fits (pull G T) (Fin b → Bool) ↔ 18 ≤ b) ∨
    (index G T = 2^13 ∧ ∀ b, Fits (pull G T) (Fin b → Bool) ↔ 13 ≤ b) := by
  rcases h with ⟨u,v⟩ | ⟨u,v⟩
  · have h18 : index G T = 2^18 := by rw [index,u,v]; decide
    exact .inl ⟨h18,fun b => by rw [namedBits,h18,Nat.pow_le_pow_iff_right (by decide : 1 < 2)]⟩
  · have h13 : index G T = 2^13 := by rw [index,u,v]; decide
    exact .inr ⟨h13,fun b => by rw [namedBits,h13,Nat.pow_le_pow_iff_right (by decide : 1 < 2)]⟩

variable {R : Type}
/-- The auxiliary alphabet may be reused in different graph fibres. -/
def Joint (read : X → R) (target : X → Z) (Y : Type) : Prop :=
  ∃ aux : X → Y, ∃ decode : {r // ∃ x, (read x,aux x) = r} → Z,
    ∀ x, decode ⟨(read x,aux x),x,rfl⟩ = target x

theorem jointIff (read : X → R) (target : X → Z) (Y : Type) :
    Joint read target Y ↔ ∀ r, Fits (fun x : {x // read x = r} => target x.val) Y := by
  have h (aux : X → Y) :=
    Obelisk.recovery_iff_constant_on_fibres (fun x => (read x,aux x)) target
  constructor
  · rintro ⟨aux,u⟩ r
    refine ⟨fun x => aux x.val,?_⟩
    rw [Obelisk.recovery_iff_constant_on_fibres]
    exact fun x y eq => (h aux).mp u x.val y.val (Prod.ext (x.property.trans y.property.symm) eq)
  intro v
  unfold Fits at v
  choose aux d using v
  let a (x : X) := aux (read x) ⟨x,rfl⟩
  refine ⟨a,(h a).mpr ?_⟩
  intro x y p
  have r : read x = read y := congrArg Prod.fst p
  have s : a x = a y := congrArg Prod.snd p
  have t (u : X) (w : read u = read x) : a u = aux (read x) ⟨u,w⟩ := by
    have l (r : R) (v : read u = r) : a u = aux r ⟨u,v⟩ := by
      subst r
      rfl
    exact l _ _
  have d' := d (read x)
  rw [Obelisk.recovery_iff_constant_on_fibres] at d'
  exact d' ⟨x,rfl⟩ ⟨y,r.symm⟩ ((t x rfl).symm.trans (s.trans (t y r.symm)))

theorem allGraphs (read : X → N → N → Prop) (target : X → N → N → N → Prop)
    (range : ∀ x t, (∃ y, read y = read x ∧ target y = t) ↔
      ∃ f : Aut (read x), pull (read x) (target x) f = t)
    (Y : Type) [Fintype Y] :
    Joint read target Y ↔ ∀ x, index (read x) (target x) ≤ Fintype.card Y := by
  have row (x : X) :
      Fits (fun y : {y // read y = read x} => target y.val) Y ↔
      index (read x) (target x) ≤ Fintype.card Y := by
    rw [sharp,←count_eq]
    have c : ∀ t, (∃ y : {y // read y = read x}, target y.val = t) ↔
        ∃ f : Aut (read x), pull (read x) (target x) f = t := by
      intro t
      rw [←range x t]
      exact ⟨fun ⟨a,h⟩ => ⟨a.val,a.property,h⟩,fun ⟨a,b,h⟩ => ⟨⟨a,b⟩,h⟩⟩
    rw [sameCount _ _ c]
  rw [jointIff]
  refine ⟨fun v x => (row x).mp (v _),fun v r => ?_⟩
  by_cases h : ∃ x, read x = r
  · obtain ⟨x,rfl⟩ := h
    exact (row x).mpr (v x)
  refine ⟨fun x => (h ⟨x.val,x.property⟩).elim,?_⟩
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact fun x => (h ⟨x.val,x.property⟩).elim

end Orbit.Repair
end
end

/-! ## Fibre -/
section
open Finset QB QB.Space
open scoped Classical
noncomputable section
namespace Orbit
variable {V W : Type} [Fintype V] [Fintype W] {q : ℤ}
open Repair
variable {N : Type} [Fintype N]

theorem Chart.naming (C : Chart V q) (T R : N → N → N → Prop) (t : Gives C.A C.h T)
    (r : Gives C.A C.h R) : ∃ F : N ≃ N, ∀ x y z, R x y z ↔ T (F x) (F y) (F z) := by
  obtain ⟨f,i,c,l⟩ := t
  obtain ⟨g,j,d,u⟩ := r
  obtain ⟨F,v⟩ := enlarge (V := N) (W := N) rfl (fun x y => g x = f y)
    (fun _ _ _ a b => j (a.trans b.symm)) (fun _ _ _ a b => i (a.symm.trans b))
  have eq (x y : N) : F x = y → (∃ a, f a = g x) → g x = f y := by
    rintro rfl ⟨a,h⟩
    rw [v x a h.symm,h]
  have rev (x : N) (h : ∃ a, g a = f (F x)) : g x = f (F x) := by
    obtain ⟨a,k⟩ := h
    rwa [F.injective (v _ _ k)] at k
  refine ⟨F,fun x y z => ?_⟩
  rw [u,l]
  change C.tri (g x) (g y) (g z) ↔ C.tri (f (F x)) (f (F y)) (f (F z))
  constructor
  · intro h
    obtain ⟨a,b,e,A,B,E⟩ := C.namedTriple f c h
    rwa [←eq x _ rfl ⟨a,A⟩,←eq y _ rfl ⟨b,B⟩,←eq z _ rfl ⟨e,E⟩]
  intro h
  obtain ⟨a,b,e,A,B,E⟩ := C.namedTriple g d h
  rwa [rev x ⟨a,A⟩,rev y ⟨b,B⟩,rev z ⟨e,E⟩]

abbrev Input (N : Type) := {T : N → N → N → Prop // Named.Valid T}

def reading (x : Input N) := graphOf x.val

theorem fullFibre (x : Input N) (r : N → N → N → Prop) :
    (∃ y : Input N, reading y = reading x ∧ y.val = r) ↔
      ∃ f : Aut (reading x), pull (reading x) x.val f = r := by
  obtain ⟨I,i,A,m,k,a,t⟩ := x.property
  constructor
  · rintro ⟨y,e,rfl⟩
    obtain ⟨J,j,B,n,l,b,u⟩ := y.property
    have iso := (orbitFromPairs A B _ _ _ _ a b _ _ t u e.symm).2
    obtain ⟨C,v,w⟩ := chartOf B n l b
    have h := iso.transport t
    rw [←v,←w] at h u
    obtain ⟨F,s⟩ := C.naming _ _ h u
    have p (x' y' : N) : reading x x' y' ↔ reading x (F x') (F y') := by
      have b : reading x x' y' ↔ ∃ z, y.val x' y' z := by rw [←e]; rfl
      rw [b]
      constructor
      · exact fun ⟨z,c⟩ => ⟨_,(s _ _ _).mp c⟩
      rintro ⟨z,c⟩
      obtain ⟨z,rfl⟩ := F.surjective z
      exact ⟨_,(s _ _ _).mpr c⟩
    exact ⟨⟨F,p⟩,by funext x' y' z; exact propext (s _ _ _).symm⟩
  rintro ⟨f,rfl⟩
  have h : Named.Valid (pull (reading x) x.val f) := by
    obtain ⟨g,j,c,h⟩ := t
    refine ⟨I,i,A,m,k,a,g ∘ f.val,j.comp f.val.injective,?_,fun _ _ _ => h _ _ _⟩
    intro l u adj
    obtain ⟨d,rfl⟩ := c _ _ adj
    exact ⟨f.val.symm d,by simp⟩
  refine ⟨⟨_,h⟩,?_,rfl⟩
  funext p y
  apply propext
  rw [f.property p y]
  constructor
  · exact fun ⟨z,u⟩ => ⟨f.val z,u⟩
  rintro ⟨z,u⟩
  obtain ⟨z,rfl⟩ := f.val.surjective z
  exact ⟨z,u⟩

theorem globalRepair (N : Type) [Fintype N] (b : ℕ) :
    Joint (reading (N := N)) Subtype.val (Fin b → Bool) ↔
    ∀ x : Input N, Repair.index (reading x) x.val ≤ 2^b := by
  rw [allGraphs _ _ fullFibre,Fintype.card_fun,Fintype.card_bool,Fintype.card_fin]

abbrev fibre (x : Input N) := {y : Input N // reading y = reading x}

theorem namedRepair (x : Input N) (b : ℕ) :
    Fits (fun y : fibre x => y.val.val) (Fin b → Bool) ↔ Repair.index (reading x) x.val ≤ 2^b := by
  apply namedFibreBits
  intro t
  rw [←fullFibre]
  exact ⟨fun ⟨y,h⟩ => ⟨_,y.property,h⟩,fun ⟨y,h,t⟩ => ⟨⟨y,h⟩,t⟩⟩
end Orbit
end
end

/-! ## Support -/
section
open QB QB.Space
open scoped Classical
noncomputable section
namespace Orbit
variable {V I N : Type} [Fintype V] [Fintype I] {q : ℤ}

/-- Every active endpoint is named. Additional selected points may also be named. -/
structure Sample (A : Space V) (h : V → ℤ) (p : N → V) : Prop where
  inj : Function.Injective p
  live : ∀ i, h (p i) = 1
  cover : ∀ x y, A.Full h x y = 1 → ∃ i, p i = y

/-- All ternary participants together generate the whole ambient space. -/
theorem Chart.supportSpans (C : Chart V q) (p : N → V)
    (cover : ∀ x y, C.A.Full C.h x y = 1 → ∃ i, p i = y) : Polar.Generates C.A p := by
  intro P _ names add
  have active (y : V) (h : ∃ x, C.edge x y) : P y := by
    obtain ⟨x,t⟩ := h
    obtain ⟨i,rfl⟩ := cover x y t
    exact names i
  obtain ⟨x,_,hx,_⟩ := C.twinMany
  have op (u : V) (hu : C.O u) : P u :=
    active _ ⟨x,C.flipEdge ((C.see x).mp hx _ hu)⟩
  have j : P C.j := by
    have h := add _ _ (op _ C.oa) (op _ (C.cutShiftJ C.oa))
    rwa [C.A.comm C.j C.a,C.A.cancel] at h
  have singular (y : V) (b : C.A.b C.j y = -1) (g : C.g y = 1) : P y := by
    obtain ⟨u,hu,v⟩ := (C.cutHits b).1
    have d : C.A.b C.j (C.A.add u y) = -1 := by
      rw [C.A.mul,C.A.sym C.j u,(C.cutPair hu).1,b,one_mul]
    have t : C.g (C.A.add u y) = 1 := by
      rw [C.c.base.2.2.1,(C.bitsO hu).2,g,v]; decide
    exact active y ⟨u,by simp [edge,Full,line,allBit,v,(C.bitsO hu).1,C.cutKept b g,C.cutKept d t]⟩
  have odd (y : V) (b : C.A.b C.j y = -1) : P y := by
    rcases C.c.base.2.1 y with g|g
    · exact singular y b g
    have v := singular (C.A.add C.j y) (by rw [C.A.radd,b])
      (by rw [C.c.base.2.2.1,C.f.gj,g,b]; decide)
    simpa only [C.A.cancel] using add _ _ j v
  intro y
  rcases C.A.unit C.j y with w|w
  · have e := (C.A.sym _ _).trans C.f.ej
    have v := odd (C.A.add C.e y) (by rw [C.A.mul,e,w,mul_one])
    simpa only [C.A.cancel] using add _ _ (odd _ e) v
  exact odd _ w

def positive (D : N → N → Bool) (i j k : N) :=
  D i j = true ∧ D k = plus (D i) (D j)

theorem endpointDecode (T : Table I) (m k : ℕ) (a : Minimum T m k)
    (p : N → T.V) (s : Sample T.space T.H p) :
    Polar.Generates T.space p ∧ Gives T.space T.H (positive (Polar.gram T.space p).D) := by
  obtain ⟨C,u,v⟩ := chartOf T m k a
  have g : Polar.Generates T.space p := by
    rw [←u]
    exact C.supportSpans p (by rw [u,v]; exact s.cover)
  refine ⟨g,p,s.inj,s.cover,fun i j t => ?_⟩
  simp only [s.live,true_and]
  exact Polar.readPositive g i j t

variable [Fintype N]
theorem endpointZero {X : Type} (J : X → Type) [∀ x, Fintype (J x)]
    (T : ∀ x, Table (J x)) (m k : X → ℕ) (a : ∀ x, Minimum (T x) (m x) (k x))
    (p : ∀ x, N → (T x).V) (s : ∀ x, Sample (T x).space (T x).H (p x)) :
    ∃ decode : {d // ∃ x, (Polar.gram (T x).space (p x)).D = d} →
      Catalogue × (N → N → N → Prop),
      ∀ x, decode ⟨(Polar.gram (T x).space (p x)).D,x,rfl⟩ =
        (orbit (T x).space (T x).H, fun i j t =>
          (T x).space.b (p x i) (p x j) = -1 ∧
          (T x).space.add (p x i) (p x j) = p x t) := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y h
  obtain ⟨g,u⟩ := endpointDecode _ _ _ (a x) _ (s x)
  obtain ⟨f,v⟩ := endpointDecode _ _ _ (a y) _ (s y)
  refine Prod.ext (orbit_eq.mpr ?_) ?_
  · rw [h] at u
    exact (orbitFromTriples _ _ _ _ _ _ (a x) (a y) _ u v).2
  funext i j t
  apply propext
  dsimp only
  rw [←Polar.readPositive g,←Polar.readPositive f]
  unfold Polar.tableSum
  rw [h]
end Orbit
end
end

/-! ## Boundary -/
section
open QB QB.Space
open scoped Classical
noncomputable section
namespace Orbit.Polar
variable {V I : Type} {A : Space V} {p : I → V}

/-- What row equality says before any spanning argument. -/
theorem silentDefect (A : Space V) (p : I → V) (i j k : I) :
    tableSum (gram A p) i j k ↔
    ∀ t, A.b (p t) (A.add (A.add (p i) (p j)) (p k)) = 1 := by
  unfold tableSum
  rw [funext_iff]
  apply forall_congr'
  intro t
  rw [A.mul,A.mul,A.sym (p t) (p i),A.sym (p t) (p j),A.sym (p t) (p k),
      ←polarEntry,←polarEntry,←polarEntry]
  unfold plus
  cases (gram A p).D i t <;> cases (gram A p).D j t <;> cases (gram A p).D k t <;> decide

namespace Hidden
/-- Two independent symplectic pairs. -/
def base : Table (Fin 4) where
  D i j := decide (i.val / 2 = j.val / 2 ∧ i ≠ j)
  sym i j := by simp [eq_comm]
  diag i := by simp

def third (b : Bool) := if b then base.add (base.add (base.row 0) (base.row 1)) (base.row 2)
  else base.add (base.row 0) (base.row 1)

def points (b : Bool) (i : Fin 3) := if i = 0 then base.row 0 else if i = 1 then base.row 1 else third b

def obs (b : Bool) := (gram base.space (points b)).D
def answer (b : Bool) := base.add (points b 0) (points b 1) = points b 2

theorem sameRows (b : Bool) : obs b = fun i j => decide (i ≠ j) := by
  funext i j
  change decide (sign (base.B _ _) = -1) = _
  have index (i : Fin 3) : i = 0 ∨ i = 1 ∨ i = 2 := by omega
  rcases index i with rfl|rfl|rfl <;> rcases index j with rfl|rfl|rfl <;>
    cases b <;> simp [points,third,Table.Ba,Table.Br,Table.Balt] <;> decide

theorem distinguish (b : Bool) : answer b ↔ b = false := by
  cases b
  · exact iff_of_true rfl rfl
  refine iff_of_false (fun h => ?_) (by decide)
  have k := congrFun (congrArg Subtype.val h) 3
  exact (by decide : (base.add (base.row 0) (base.row 1)).val 3 ≠ (third true).val 3) k

theorem collision :
    ¬ (∃ d : {v // ∃ x, obs x = v} → Prop, ∀ x, d ⟨obs x,x,rfl⟩ = answer x) := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have v := h false true ((sameRows _).trans (sameRows _).symm)
  have w := (distinguish false).mpr rfl
  rw [v,distinguish] at w
  contradiction

theorem repair (n : ℕ) : Repair.Joint obs answer (Fin n) ↔ 2 ≤ n := by
  unfold Repair.Joint
  simp only [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · rintro ⟨a,h⟩
    have inj : Function.Injective a := by
      intro x y eq
      have v := h x y (Prod.ext ((sameRows _).trans (sameRows _).symm) eq)
      have t : (x = false) ↔ (y = false) := by rw [←distinguish,←distinguish,v]
      cases x <;> cases y <;> simp_all
    simpa using Fintype.card_le_of_injective _ inj
  intro h
  obtain ⟨a⟩ := Function.Embedding.nonempty_of_card_le (α := Bool) (β := Fin n) (by simpa)
  exact ⟨a,fun _ _ eq => congrArg answer (a.injective (congrArg Prod.snd eq))⟩
end Hidden
end Orbit.Polar
end
end

/-! ## Probe -/
section
open QB QB.Space
open scoped Classical
noncomputable section
namespace Orbit
variable {N I J : Type} [Fintype N] [Fintype I] [Fintype J]

theorem completeGraph (A : Table I) (B : Table J) (m k n l : ℕ)
    (a : Minimum A m k) (b : Minimum B n l) (L : N → N → N → Prop)
    (t : Gives A.space A.H L) :
    (∃ R, Gives B.space B.H R ∧ graphOf L = graphOf R) ↔ Same A.space A.H B.space B.H := by
  constructor
  · rintro ⟨R,r,h⟩
    exact (orbitFromPairs A B m k n l a b L R t r h).2
  exact fun s => ⟨L,s.transport t,rfl⟩

theorem thirdRepair (x : Input N) (p r : N) (b : ℕ) :
    Repair.Fits (fun y : fibre x => y.val.val p r) (Fin b → Bool) ↔
    Repair.count (fun f : Repair.Aut (reading x) => Repair.pull (reading x) x.val f p r) ≤ 2^b := by
  rw [Repair.exactBits]
  have h (z : N → Prop) : (∃ y : fibre x, y.val.val p r = z) ↔
      ∃ f : Repair.Aut (reading x), Repair.pull (reading x) x.val f p r = z := by
    constructor
    · rintro ⟨y,rfl⟩
      obtain ⟨f,e⟩ := (fullFibre x y.val.val).mp ⟨y.val,y.property,rfl⟩
      exact ⟨f,by rw [e]⟩
    · rintro ⟨f,rfl⟩
      obtain ⟨y,h,e⟩ := (fullFibre x _).mpr ⟨f,rfl⟩
      exact ⟨⟨y,h⟩,by change y.val p r = _; rw [e]⟩
  rw [Repair.sameCount _ _ h]

end Orbit
end
end

/-! ## Phase -/
section
open Finset QB QB.Space
open scoped Classical
noncomputable section
namespace Orbit.Named
variable {N : Type}
abbrev Lines (N : Type) := N → N → N → Prop
def oddSum (a b c : Lines N) : Lines N := fun i j k =>
  ((decide (a i j k) != decide (b i j k)) != decide (c i j k)) = true

theorem functional {T : Lines N} (s : Valid T) {i j x y : N}
    (a : T i j x) (b : T i j y) : x = y := by
  obtain ⟨_,_,_,_,_,_,_,inj,_,h⟩ := s
  exact inj (((h _ _ _).mp a).2.2.2.2.symm.trans ((h _ _ _).mp b).2.2.2.2)

variable [Fintype N]
def Breaks (G : N → N → ℤ) : Prop :=
  ∃ a b c : Lines N, Valid a ∧ Valid b ∧ Valid c ∧
    projected a = G ∧ projected b = G ∧ projected c = G ∧ ¬ Valid (oddSum a b c)

theorem tripleBreak {G : N → N → ℤ} {p x : N}
    (h : Obstruction G p x) (no : ¬ Fits G p x 2) : Breaks G := by
  have k := mt (h.2.2.2 2).mpr no
  obtain ⟨z,hz⟩ := card_pos.mp (show 0 < (common G p x).card by omega)
  have r := card_erase_of_mem hz
  obtain ⟨u,hu,v,hv,uv⟩ := one_lt_card.mp (show 1 < ((common G p x).erase z).card by omega)
  obtain ⟨uz,j⟩ := mem_erase.mp hu
  obtain ⟨vz,l⟩ := mem_erase.mp hv
  have get (y : N) (b : y ∈ common G p x) :
      ∃ T : Lines N, Valid T ∧ projected T = G ∧ T p x y := by
    obtain ⟨⟨⟨T,w⟩,s,d,i⟩,a⟩ := h.2.2.1 _ b
    change w = y at a
    exact ⟨T,s,d,a ▸ i⟩
  obtain ⟨A,a,g,i⟩ := get z hz
  obtain ⟨B,b,d,t⟩ := get u j
  obtain ⟨C,c,e,w⟩ := get v l
  have bu : ¬ B p x z := fun s => uz (functional b t s)
  have cv : ¬ C p x z := fun s => vz (functional c w s)
  have az : ¬ A p x u := fun s => uz (functional a s i)
  have cu : ¬ C p x u := fun s => uv (functional c s w)
  refine ⟨A,B,C,a,b,c,g,d,e,fun ok => uz (functional ok (i := p) (j := x) ?_ ?_)⟩
  · simp [oddSum,az,t,cu]
  simp [oddSum,i,bu,cv]

theorem nonAffine {I : Type} [Fintype I] (A : Table I) (m k : ℕ) (a : Minimum A m k)
    (big : 5 ≤ m) (L : Lines N) (give : Gives A.space A.H L) : Breaks (projected L) := by
  obtain ⟨C,ac,hc⟩ := chartOf A m k a
  rw [←ac,←hc] at give
  obtain ⟨f,inj,cover,named⟩ := give
  have edge (u v : N) : projected L u v = C.A.Full C.h (f u) (f v) := by
    have t := C.observe f cover L named u v
    unfold graphOf Chart.edge at t
    rw [projected,t]
    rcases (C.A.reg C.h).2.2.2 (f u) (f v) with w|⟨w,_⟩ <;> simp [w]
  obtain ⟨p,x,_,_,h,r⟩ := (ordinaryBudget A m k a C ac hc f inj cover edge).2
  apply tripleBreak h
  exact mt (r 1).mp (by omega)
end Orbit.Named
end
end

#print axioms Orbit.Repair.splitAut
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Orbit.Polar.polarEntry
#print axioms Orbit.Polar.separate
#print axioms Orbit.Polar.readSum
#print axioms Orbit.Polar.readPositive
#print axioms Orbit.Polar.profileIso
#print axioms Orbit.Polar.gramOrbit
#print axioms Orbit.Polar.rawZero
#print axioms Orbit.Polar.tableSpans
#print axioms Orbit.Chart.details
#print axioms Orbit.Chart.flipEdge
#print axioms Orbit.Chart.toEdge
#print axioms Orbit.Chart.see
#print axioms Orbit.Chart.edgeToLow
#print axioms Orbit.Chart.safe
#print axioms Orbit.Chart.parityOrd
#print axioms Orbit.Chart.trace
#print axioms Orbit.Chart.atRoot
#print axioms Orbit.Chart.tag
#print axioms Orbit.Chart.fixedCenter
#print axioms Orbit.Chart.expanded
#print axioms Orbit.Chart.tagged
#print axioms Orbit.Chart.pairLabel
#print axioms Orbit.Chart.cutShiftJ
#print axioms Orbit.Chart.cutShiftAB
#print axioms Orbit.Chart.cutShift
#print axioms Orbit.Chart.cutTriple
#print axioms Orbit.Chart.cutPair
#print axioms Orbit.Chart.cutSign
#print axioms Orbit.Chart.cutFull
#print axioms Orbit.Chart.cutExact
#print axioms Orbit.Chart.cutKept
#print axioms Orbit.Chart.cutTest
#print axioms Orbit.Chart.cutHits
#print axioms Orbit.Chart.pullCut
#print axioms Orbit.Chart.cutsSeparate
#print axioms Orbit.Chart.affineShadow
#print axioms Orbit.Shadow.degree
#print axioms Orbit.Shadow.exceptional
#print axioms Orbit.Shadow.ordinary
#print axioms Orbit.Shadow.send
#print axioms Orbit.Shadow.low
#print axioms Orbit.Shadow.lands
#print axioms Orbit.Shadow.holds
#print axioms Orbit.Shadow.layer
#print axioms Orbit.Shadow.recodeInj
#print axioms Orbit.Shadow.pairRecode
#print axioms Orbit.Shadow.preserve
#print axioms Orbit.Shadow.restores
#print axioms Orbit.projEq
#print axioms Orbit.Chart.observe
#print axioms Orbit.Chart.liftGraph
#print axioms Orbit.orbitFromPairs
#print axioms Orbit.shadowZero
#print axioms Orbit.Chart.twinEdge
#print axioms Orbit.Chart.twinRows
#print axioms Orbit.Chart.twinSwap
#print axioms Orbit.Chart.twinNeighborLow
#print axioms Orbit.Chart.commonTwist
#print axioms Orbit.Chart.twinMany
#print axioms Orbit.Chart.commonTwo
#print axioms Orbit.Named.restriction
#print axioms Orbit.Named.fill
#print axioms Orbit.Named.minimum
#print axioms Orbit.Named.layerCount
#print axioms Orbit.Named.cap
#print axioms Orbit.Named.anyExtremizer
#print axioms Orbit.Named.answers
#print axioms Orbit.Named.firstCollision
#print axioms Orbit.Named.denseLayer
#print axioms Orbit.Named.bitsBound
#print axioms Orbit.Named.ordinaryBudget
#print axioms Orbit.Repair.sharp
#print axioms Orbit.Repair.exactSymbols
#print axioms Orbit.Repair.exactBits
#print axioms Orbit.Repair.sameCount
#print axioms Orbit.Repair.fromStab_spec
#print axioms Orbit.Repair.splitCount
#print axioms Orbit.Repair.partition
#print axioms Orbit.Repair.count_eq
#print axioms Orbit.Repair.namedCost
#print axioms Orbit.Repair.namedBits
#print axioms Orbit.Repair.leastBits
#print axioms Orbit.Repair.namedFibre
#print axioms Orbit.Repair.namedFibreBits
#print axioms Orbit.Repair.readProjection
#print axioms Orbit.Repair.singleBits
#print axioms Orbit.Repair.firstCosts
#print axioms Orbit.Repair.jointIff
#print axioms Orbit.Repair.allGraphs
#print axioms Orbit.Chart.naming
#print axioms Orbit.fullFibre
#print axioms Orbit.globalRepair
#print axioms Orbit.namedRepair
#print axioms Orbit.Chart.supportSpans
#print axioms Orbit.endpointDecode
#print axioms Orbit.endpointZero
#print axioms Orbit.Polar.silentDefect
#print axioms Orbit.Polar.Hidden.sameRows
#print axioms Orbit.Polar.Hidden.distinguish
#print axioms Orbit.Polar.Hidden.collision
#print axioms Orbit.Polar.Hidden.repair
#print axioms Orbit.completeGraph
#print axioms Orbit.thirdRepair
#print axioms Orbit.Named.functional
#print axioms Orbit.Named.tripleBreak
#print axioms Orbit.Named.nonAffine
