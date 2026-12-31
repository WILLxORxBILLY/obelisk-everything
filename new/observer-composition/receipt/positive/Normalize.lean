import Upper
/- Construct a normalizing coordinate map, without assuming access to it. -/
set_option autoImplicit false
namespace Receipt

structure Bits (A : Space) : Prop where
  assoc : ∀ a b c, A.plus (A.plus a b) c = A.plus a (A.plus b c)
  comm : ∀ a b, A.plus a b = A.plus b a
  canc : ∀ a, A.plus a a = A.z

theorem planeBits : Bits plane := by
  constructor
  · rintro ⟨a,b⟩ ⟨c,d⟩ ⟨m,n⟩
    simp [plane]
  · rintro ⟨a,b⟩ ⟨c,d⟩
    simp [plane,Bool.xor_comm]
  · rintro ⟨a,b⟩
    simp [plane]
theorem sumBits {A D : Space} (h : Bits A) (k : Bits D) : Bits (sum A D) := by
  constructor
  · intro x y z; exact Prod.ext (h.assoc _ _ _) (k.assoc _ _ _)
  · intro x y; exact Prod.ext (h.comm _ _) (k.comm _ _)
  · intro x; exact Prod.ext (h.canc _) (k.canc _)

theorem Bits.mix {A : Space} (h : Bits A) (a b c d : A.V) :
    A.plus (A.plus a b) (A.plus c d) = A.plus (A.plus a c) (A.plus b d) := by
  rw [h.assoc, ← h.assoc b, h.comm b c, h.assoc c, h.assoc]
theorem Bits.twice {A : Space} (h : Bits A) (a b : A.V) :
    A.plus (A.plus a b) b = a := by rw [h.assoc,h.canc,A.rz]

def ident (A : Space) : Iso A A :=
  ⟨id,fun _ _ => rfl,fun x => ⟨x,rfl⟩,fun _ _ h => h⟩
def chain {A D E : Space} (p : Iso A D) (q : Iso D E) : Iso A E where
  map x := q.map (p.map x)
  add x y := by rw [p.add, q.add]
  inj x y h := p.inj x y (q.inj _ _ h)
  onto z := by
    obtain ⟨y,rfl⟩ := q.onto z
    obtain ⟨x,rfl⟩ := p.onto y
    exact ⟨x,rfl⟩
def invol {A : Space} (g : A.V → A.V)
    (lin : ∀ x y, g (A.plus x y) = A.plus (g x) (g y))
    (undo : ∀ x, g (g x) = x) : Iso A A where
  map := g
  add := lin
  onto x := ⟨g x,undo x⟩
  inj x y h := by simpa [undo] using congrArg g h

def slant {A D : Space} (h : Bits D) (g : A.V → D.V)
    (lin : ∀ x y, g (A.plus x y) = D.plus (g x) (g y)) :
    Iso (sum A D) (sum A D) :=
  invol (A:=sum A D) (fun x => (x.1,D.plus x.2 (g x.1)))
    (fun x y => Prod.ext rfl (by
      change D.plus _ (g (A.plus x.1 y.1)) = _
      rw [lin]; exact h.mix _ _ _ _))
    (fun x => Prod.ext rfl (h.twice _ _))
def tilt {A D : Space} (h : Bits A) (g : D.V → A.V)
    (lin : ∀ x y, g (D.plus x y) = A.plus (g x) (g y)) :
    Iso (sum A D) (sum A D) :=
  invol (A:=sum A D) (fun x => (A.plus x.1 (g x.2),x.2))
    (fun x y => Prod.ext (by
      change A.plus _ (g (D.plus x.2 y.2)) = _
      rw [lin]; exact h.mix _ _ _ _) rfl)
    (fun x => Prod.ext (h.twice _ _) rfl)

def coordinate {D : Space} (w : D.V) (a : plane.V) : D.V :=
  if a.2 then w else D.z

def adjust {D : Space} (h : Bits D) (w : D.V) : Iso (sum plane D) (sum plane D) :=
  slant (A:=plane) h (coordinate (D:=D) w) (by
    rintro ⟨a,_|_⟩ ⟨b,_|_⟩ <;> simp [coordinate,D.rz,D.lz,h.canc])

def fit {D : Space} (B : Pairing (sum plane D)) (x : D.V) : plane.V :=
  (B (L plane D f) (R plane D x),B (L plane D e) (R plane D x))

theorem fit_add {D : Space} {B : Pairing (sum plane D)} (h : Alt (sum plane D) B)
    (x y : D.V) :
    fit (D:=D) B (D.plus x y) = plane.plus (fit (D:=D) B x) (fit (D:=D) B y) := by
  have k : R plane D (D.plus x y) = (sum plane D).plus (R plane D x) (R plane D y) :=
    Prod.ext (plane.lz _).symm rfl
  simp only [fit,k,h.right]

def clear {D : Space} {B : Pairing (sum plane D)} (h : Alt (sum plane D) B) :
    Iso (sum plane D) (sum plane D) :=
  tilt (D:=D) planeBits (fit (D:=D) B) (fit_add (D:=D) h)


theorem partner {D : Space} {B : Pairing (sum plane D)} (h : Alt (sum plane D) B)
    (n : Ndeg (sum plane D) B) : ∃ w : D.V, B (L plane D e) (f,w) = true := by
  by_cases v : B (L plane D e) (f,D.z) = true
  · exact ⟨D.z,v⟩
  · apply Classical.byContradiction
    intro bad
    have silence : ∀ w : D.V, B (L plane D e) (f,w) = false :=
      fun w => by cases u : B (L plane D e) (f,w) <;> first | rfl | exact False.elim (bad ⟨w,u⟩)
    have u := n (L plane D e) (h.emptyRow _ (by
      intro y hy
      rcases List.mem_append.mp hy with pl|qu
      · obtain ⟨p,hp,rfl⟩ := List.mem_map.mp pl
        change p ∈ [e,f] at hp
        simp only [List.mem_cons,List.not_mem_nil,or_false] at hp
        rcases hp with rfl|rfl
        · exact h.diag _
        · exact silence _
      · obtain ⟨x,_,rfl⟩ := List.mem_map.mp qu
        have t := silence x
        have t0 : B (L plane D e) (L plane D f) = false := silence _
        have eq : (sum plane D).plus (L plane D f) (R plane D x) = (f,x) :=
          Prod.ext rfl (D.lz _)
        rw [← eq,h.right,t0] at t
        simpa using t))
    have : e = plane.z := congrArg Prod.fst u
    exact absurd this (by decide)

theorem firstPlane {D : Space} {B : Pairing (sum plane D)} (h : Alt (sum plane D) B)
    (v : B (L plane D e) (L plane D f) = true) :
    pullL plane D B = J := by
  have a := (restriction plane D h).1
  apply a.det planeAlt
  intro x hx y hy
  change x ∈ [e,f] at hx
  change y ∈ [e,f] at hy
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hx hy
  rcases hx with rfl | rfl <;> rcases hy with rfl | rfl
  · exact (a.diag _).trans (planeAlt.diag _).symm
  · exact v
  · exact (a.symm f e).trans v
  · exact (a.diag _).trans (planeAlt.diag _).symm

theorem clearLeft {D : Space} {B : Pairing (sum plane D)} (h : Alt (sum plane D) B)
    (a : plane.V) : (clear (D:=D) h).map (L plane D a) = L plane D a := by
  have z : fit (D:=D) B D.z = plane.z :=
    Prod.ext (h.zr _) (h.zr _)
  exact Prod.ext (by change plane.plus a (fit (D:=D) B D.z) = a; rw [z,plane.rz]) rfl

theorem ortho {D : Space} {B : Pairing (sum plane D)} (h : Alt (sum plane D) B)
    (v : pullL plane D B = J) (a : plane.V) (d : D.V) :
    (clear (D:=D) h).pull B (L plane D a) (R plane D d) = false := by
  let g := fit (D:=D) B d
  have r : (clear (D:=D) h).map (R plane D d) =
      (sum plane D).plus (L plane D g) (R plane D d) :=
    Prod.ext ((plane.lz g).trans (plane.rz g).symm) (D.lz _).symm
  have u : B (L plane D a) (L plane D g) = J a g := congrFun (congrFun v a) g
  rw [Iso.pull,clearLeft h,r,h.right,u]
  apply xzero.mpr
  have plain : (sum plane D).plus (L plane D e) (L plane D f) =
      L plane D (true,true) := Prod.ext rfl (D.lz _)
  rcases a with ⟨_|_,_|_⟩
  · exact (h.zl _).symm
  · simp [J,g,fit,L,f]
  · simp [J,g,fit,L,e]
  · rw [← plain,h.lin]
    simp [J,g,fit]


def Classify (A : Space) (K : Pairing A) : Prop :=
  Bits A ∧ (∀ B, Alt A B → Ndeg A B → ∃ i : Iso A A, i.pull B = K)

def tailIso {D : Space} (i : Iso D D) : Iso (sum plane D) (sum plane D) where
  map x := (x.1,i.map x.2)
  add x y := Prod.ext rfl (i.add _ _)
  inj x y h := by
    obtain ⟨p,q⟩ := Prod.mk.inj h
    exact Prod.ext p (i.inj _ _ q)
  onto x := by
    obtain ⟨d,e⟩ := i.onto x.2
    exact ⟨(x.1,d),Prod.ext rfl e⟩

theorem nextPlane {D : Space} {K : Pairing D} (h : Classify D K) :
    Classify (sum plane D) (diagSum (A:=plane) (D:=D) J K) := by
  refine ⟨sumBits planeBits h.1,?_⟩
  intro B b n
  obtain ⟨w,p⟩ := partner b n
  let i := adjust h.1 w
  have first : i.pull B (L plane D e) (L plane D f) = true := by
    have u : i.map (L plane D e) = L plane D e := Prod.ext rfl (D.lz _)
    have v : i.map (L plane D f) = (f,w) := Prod.ext rfl (D.lz _)
    rw [Iso.pull,u,v,p]
  obtain ⟨k,s⟩ := i.reindex b n
  have pl := firstPlane k first
  let j := clear (D:=D) k
  obtain ⟨a,u⟩ := j.reindex k s
  have g := split plane D a (ortho k pl)
  have keep : pullL plane D (j.pull (i.pull B)) = J := by
    funext x y
    unfold pullL
    rw [Iso.pull]
    change i.pull B ((clear (D:=D) k).map _) ((clear (D:=D) k).map _) = _
    rw [clearLeft,clearLeft]
    exact congrFun (congrFun pl x) y
  rw [keep] at g
  rw [g] at u
  have t := (restriction plane D a).2
  obtain ⟨v,q⟩ := h.2 _ t (pieces planeAlt t u).2
  refine ⟨chain (tailIso v) (chain j i),?_⟩
  change (tailIso v).pull (j.pull (i.pull B)) = _
  rw [g]
  funext x y
  exact congrArg (fun z => J x.1 y.1 ^^ z) (congrFun (congrFun q x.2) y.2)


def toRight (D : Space) : Iso (sum Q D) (sum plane (sum plane D)) where
  map x := (x.1.1,(x.1.2,x.2))
  add _ _ := rfl
  onto x := ⟨((x.1,x.2.1),x.2.2),rfl⟩
  inj x y h := by
    have e := congrArg (fun z => ((z.1,z.2.1),z.2.2)) h
    exact e
def toLeft (D : Space) : Iso (sum plane (sum plane D)) (sum Q D) where
  map x := ((x.1,x.2.1),x.2.2)
  add _ _ := rfl
  onto x := ⟨(x.1.1,(x.1.2,x.2)),rfl⟩
  inj x y h := by
    have e := congrArg (fun z => (z.1.1,(z.1.2,z.2))) h
    exact e

theorem canonicalClass : ∀ t, Classify (canonical t).S (canonical t).form
  | 0 => by
    refine ⟨⟨fun _ _ _ => rfl,fun _ _ => rfl,fun _ => rfl⟩,?_⟩
    intro F h _
    refine ⟨ident _,?_⟩
    funext x y
    exact h.diag x
  | 1 => by
    refine ⟨planeBits,?_⟩
    intro F h n
    exact ⟨ident _,planeCert _ h n⟩
  | t+2 => by
    have z := canonicalClass t
    refine ⟨sumBits (sumBits planeBits planeBits) z.1,?_⟩
    intro B h n
    let D := (canonical t).S
    let i := toLeft D
    obtain ⟨k,m⟩ := i.reindex h n
    obtain ⟨v,b⟩ := (nextPlane (nextPlane z)).2 _ k m
    refine ⟨chain (toRight D) (chain v i),?_⟩
    change (toRight D).pull (v.pull (i.pull B)) = _
    rw [b]
    funext x y
    change (J x.1.1 y.1.1 ^^ (J x.1.2 y.1.2 ^^ (canonical t).form x.2 y.2)) =
      ((J x.1.1 y.1.1 ^^ J x.1.2 y.1.2) ^^ (canonical t).form x.2 y.2)
    exact (Bool.xor_assoc ..).symm

/-- No chosen or known basis in this statement. All axes are ordinary labelled
    adjacent coordinate pairs, grouped into fours with an optional final plane. -/
theorem upper (t : Nat) (B : Pairing (canonical t).S)
    (h : Alt (canonical t).S B) (n : Ndeg (canonical t).S B) :
    Certificate (canonical t).S B (2*t*(t-1)) := by
  obtain ⟨i,v⟩ := (canonicalClass t).2 B h n
  exact transport t _ B i v

#print axioms partner
#print axioms ortho
#print axioms canonicalClass
#print axioms upper
end Receipt
