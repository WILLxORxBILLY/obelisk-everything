import Std
/- A binary form certificate with positive receipts in every even dimension. -/
set_option autoImplicit false
set_option maxHeartbeats 2000000
namespace Receipt

structure Space where
  V : Type
  z : V
  plus : V → V → V
  lz : ∀ x, plus z x = x
  rz : ∀ x, plus x z = x
  axes : List V
  spans : ∀ g : V → Bool, (∀ x y, g (plus x y) = (g x ^^ g y)) →
    (∀ x ∈ axes, g x = false) → ∀ x, g x = false

abbrev Pairing (S : Space) := S.V → S.V → Bool
abbrev Tests (S : Space) := List (S.V × S.V)
def Pos {S : Space} (B : Pairing S) (qs : Tests S) :=
  ∀ p ∈ qs, B p.1 p.2 = true

structure Alt (S : Space) (B : Pairing S) : Prop where
  lin : ∀ x y w, B (S.plus x y) w = (B x w ^^ B y w)
  symm : ∀ x y, B x y = B y x
  diag : ∀ x, B x x = false

def Ndeg (S : Space) (B : Pairing S) :=
  ∀ x, (∀ y, B x y = false) → x = S.z

theorem Alt.right {S : Space} {B : Pairing S} (h : Alt S B) (x y w : S.V) :
    B w (S.plus x y) = (B w x ^^ B w y) := by
  rw [h.symm w, h.lin, h.symm x, h.symm y]

theorem Alt.zl {S : Space} {B : Pairing S} (h : Alt S B) (x : S.V) :
    B S.z x = false := by
  have r := h.lin S.z S.z x
  simpa [S.lz] using r

theorem Alt.zr {S : Space} {B : Pairing S} (h : Alt S B) (x : S.V) :
    B x S.z = false := by rw [h.symm, h.zl]

theorem Alt.emptyRow {S : Space} {B : Pairing S} (h : Alt S B)
    (x : S.V) (h0 : ∀ y ∈ S.axes, B x y = false) :
    ∀ y, B x y = false :=
  S.spans (B x) (fun y z => h.right y z x) h0

theorem symX (x y z w : Bool) :
    ((x ^^ y) ^^ (z ^^ w)) = ((x ^^ z) ^^ (y ^^ w)) := by
  cases x <;> cases y <;> cases z <;> cases w <;> decide

theorem xzero {x y : Bool} : (x ^^ y) = false ↔ x = y := by
  cases x <;> cases y <;> decide

theorem Alt.det {S : Space} {B F : Pairing S} (h : Alt S B) (f : Alt S F)
    (g : ∀ x ∈ S.axes, ∀ y ∈ S.axes, B x y = F x y) : B = F := by
  have left : ∀ x ∈ S.axes, ∀ y, B x y = F x y := by
    intro x hx
    have p := S.spans (fun y => B x y ^^ F x y)
      (fun y z => by rw [h.right, f.right, symX])
      (fun y hy => xzero.mpr (g x hx y hy))
    exact fun y => xzero.mp (p y)
  funext x y
  apply xzero.mp
  exact S.spans (fun u => B u y ^^ F u y)
    (fun u v => by rw [h.lin, f.lin, symX])
    (fun u hu => xzero.mpr (left u hu y)) x

def L (A D : Space) (x : A.V) : A.V × D.V := (x,D.z)
def R (A D : Space) (x : D.V) : A.V × D.V := (A.z,x)
abbrev sum (A D : Space) : Space where
  V := A.V × D.V
  z := (A.z, D.z)
  plus x y := (A.plus x.1 y.1, D.plus x.2 y.2)
  lz x := by simp [A.lz,D.lz]
  rz x := by simp [A.rz,D.rz]
  axes := A.axes.map (L A D) ++ D.axes.map (R A D)
  spans := by
    intro g gl gz
    have u := A.spans (fun a => g (L A D a))
      (fun a b => by simpa [L,D.lz] using gl (L A D a) (L A D b))
      (fun a ha => gz _ (List.mem_append_left _ (List.mem_map_of_mem ha)))
    have v := D.spans (fun d => g (R A D d))
      (fun a b => by simpa [R,A.lz] using gl (R A D a) (R A D b))
      (fun d hd => gz _ (List.mem_append_right _ (List.mem_map_of_mem hd)))
    rintro ⟨a,d⟩
    have e := gl (L A D a) (R A D d)
    rw [u,v] at e
    simpa [L,R,A.rz,D.lz] using e

def diagSum {A D : Space} (J : Pairing A) (K : Pairing D) : Pairing (sum A D) :=
  fun x y => J x.1 y.1 ^^ K x.2 y.2
theorem sumAlt {A D : Space} {J : Pairing A} {K : Pairing D}
    (h : Alt A J) (k : Alt D K) : Alt (sum A D) (diagSum (A:=A) (D:=D) J K) := by
  constructor
  · intros; simp only [diagSum,h.lin,k.lin]; exact symX _ _ _ _
  · intro x y; unfold diagSum; rw [h.symm,k.symm]
  · intro x; simp [diagSum,h.diag,k.diag]
theorem sumNdeg {A D : Space} {J : Pairing A} {K : Pairing D}
    (h : Alt A J) (k : Alt D K) (h' : Ndeg A J) (k' : Ndeg D K) :
    Ndeg (sum A D) (diagSum (A:=A) (D:=D) J K) := by
  rintro ⟨a,d⟩ p
  have u := h' a (fun b => by simpa [L, diagSum, k.zr] using p (L A D b))
  have v := k' d (fun e => by simpa [R, diagSum, h.zr] using p (R A D e))
  exact Prod.ext u v

def pullL (A D : Space) (B : Pairing (sum A D)) : Pairing A :=
  fun x y => B (L A D x) (L A D y)
def pullR (A D : Space) (B : Pairing (sum A D)) : Pairing D :=
  fun x y => B (R A D x) (R A D y)
theorem restriction (A D : Space) {B : Pairing (sum A D)} (h : Alt (sum A D) B) :
    Alt A (pullL A D B) ∧ Alt D (pullR A D B) := by
  constructor
  · refine ⟨?_,fun x y => h.symm _ _,fun x => h.diag _⟩
    intro x y z
    simpa [pullL,L,sum,D.lz] using h.lin (L A D x) (L A D y) (L A D z)
  · refine ⟨?_,fun x y => h.symm _ _,fun x => h.diag _⟩
    intro x y z
    simpa [pullR,R,sum,A.lz] using h.lin (R A D x) (R A D y) (R A D z)

theorem split (A D : Space) {B : Pairing (sum A D)} (h : Alt (sum A D) B)
    (block : ∀ a d, B (L A D a) (R A D d) = false) :
    B = diagSum (A:=A) (D:=D) (pullL A D B) (pullR A D B) := by
  funext ⟨x,u⟩ ⟨y,v⟩
  have e : ∀ a d, (sum A D).plus (L A D a) (R A D d) = (a,d) := by
    intros; simp [sum,L,R,A.rz,D.lz]
  change B (x,u) (y,v) = (B (L A D x) (L A D y) ^^ B (R A D u) (R A D v))
  rw [← e x u, ← e y v, h.lin, h.right, h.right, h.symm (R A D u) (L A D y),
      block, block]
  simp
theorem pieces {A D : Space} {J : Pairing A} {K : Pairing D}
    (h : Alt A J) (k : Alt D K) (n : Ndeg (sum A D) (diagSum (A:=A) (D:=D) J K)) :
    Ndeg A J ∧ Ndeg D K := by
  constructor
  · intro x e
    have q := n (L A D x) (fun y => by simp [diagSum,L,e,k.zl])
    exact congrArg Prod.fst q
  · intro x e
    have q := n (R A D x) (fun y => by simp [diagSum,R,e,h.zl])
    exact congrArg Prod.snd q


abbrev e := (true,false)
abbrev f := (false,true)
abbrev plane : Space where
  V := Bool × Bool
  z := (false,false)
  plus a b := (a.1 ^^ b.1, a.2 ^^ b.2)
  lz x := by simp
  rz x := by simp
  axes := [e,f]
  spans := by
    intro g lin hf
    have a := hf e (by simp)
    have b := hf f (by simp)
    have u := lin e e
    have v := lin e f
    rw [a] at u
    rw [a,b] at v
    rintro ⟨_|_,_|_⟩
    · exact u
    · exact b
    · exact a
    · exact v
def J : Pairing plane :=
  fun x y => (x.1 && y.2) ^^ (x.2 && y.1)
theorem planeAlt : Alt plane J := by
  constructor
  · rintro ⟨_|_,_|_⟩ ⟨_|_,_|_⟩ ⟨_|_,_|_⟩ <;> decide
  · rintro ⟨_|_,_|_⟩ ⟨_|_,_|_⟩ <;> decide
  · rintro ⟨_|_,_|_⟩ <;> decide
theorem planeN : Ndeg plane J := by
  intro x h
  have a := h e
  have b := h f
  rcases x with ⟨_|_,_|_⟩ <;> simp_all [J,e,f,plane]
theorem planeCert (B : Pairing plane) (h : Alt plane B) (n : Ndeg plane B) : B = J := by
  have ef : B e f = true := by
    cases he : B e f with
    | true => rfl
    | false =>
      have u := n e (h.emptyRow e (by
        intro y hy
        rcases List.mem_cons.mp hy with rfl | hy
        · exact h.diag _
        · exact (List.mem_singleton.mp hy).symm ▸ he))
      exact absurd u (by decide)
  have fe := (h.symm f e).trans ef
  apply h.det planeAlt
  intro x hx y hy
  change x ∈ [e,f] at hx
  change y ∈ [e,f] at hy
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hx hy
  rcases hx with rfl|rfl <;> rcases hy with rfl|rfl <;> first
    | exact ef
    | exact fe
    | exact (h.diag _).trans (planeAlt.diag _).symm

abbrev Q := sum plane plane
abbrev X := L plane plane e
abbrev Y := L plane plane f
abbrev Z := R plane plane e
abbrev W := R plane plane f
abbrev add := Q.plus
abbrev V3 := add X Y
abbrev V6 := add Y Z
abbrev V7 := add X V6
abbrev V9 := add X W
abbrev V11 := add Y V9
abbrev V12 := add Z W
def four : Tests Q := [(Y,V3),(V6,V7),(V9,V11),(V11,V12)]
def seed : Tests Q := [(Y,V3),(V3,Y),(V6,V7),(V9,V11)]
abbrev stdQ := diagSum (A:=plane) (D:=plane) J J
theorem qa : Alt Q stdQ := sumAlt planeAlt planeAlt
theorem qn : Ndeg Q stdQ := sumNdeg planeAlt planeAlt planeN planeN
theorem qp : Pos (S:=Q) stdQ four := by
  intro p h
  simp only [four,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl <;> decide

theorem qcert (B : Pairing Q) (h : Alt Q B) (n : Ndeg Q B)
    (pos : Pos (S:=Q) B four) : B = stdQ := by
  have a := pos (Y,V3) (by simp [four])
  have b := pos (V6,V7) (by simp [four])
  have c := pos (V9,V11) (by simp [four])
  have d := pos (V11,V12) (by simp [four])
  change B Y (add X Y) = true at a
  change B V6 (add X V6) = true at b
  change B V9 (add Y V9) = true at c
  change B V11 (add Z W) = true at d
  rw [h.right X Y, h.diag, h.symm Y X] at a
  rw [h.right X V6,h.diag,h.lin Y Z,h.symm Y X,h.symm Z X] at b
  rw [h.right Y V9,h.diag,h.lin X W,h.symm W Y] at c
  rw [h.right Z W,h.lin Y V9,h.lin Y V9,h.lin X W,h.lin X W,h.diag,h.symm W Z] at d
  have a1 : B X Y = true := by simpa using a
  have b1 : B X Z = false := by simpa [a1] using b
  have c1 : B Y W = false := by simpa [a1] using c
  have d1 : (B X W ^^ B Y Z ^^ B Z W) = true := by
    cases i : B X W <;> cases j : B Y Z <;> cases k : B Z W <;>
      simp [i,j,k,b1,c1] at d ⊢
  have rows : ∀ y ∈ Q.axes, y = X ∨ y = Y ∨ y = Z ∨ y = W := by
    intro y hy
    change y ∈ [X,Y,Z,W] at hy
    simpa using hy
  have rest : B X W = false ∧ B Y Z = false ∧ B Z W = true := by
    cases g : B Y Z with
    | false =>
      have nz : B Z W = true := by
        cases j : B Z W with
        | true => rfl
        | false =>
          have u := n Z (h.emptyRow Z (by
            intro y hy
            rcases rows y hy with rfl | rfl | rfl | rfl
            · exact (h.symm Z X).trans b1
            · exact (h.symm Z Y).trans g
            · exact h.diag _
            · exact j))
          exact absurd u (by decide)
      exact ⟨by simpa [g,nz] using d1, rfl, nz⟩
    | true =>
      have eq : B X W = B Z W := by
        cases i : B X W <;> cases j : B Z W <;> simp_all
      have u := n (add X Z) (h.emptyRow _ (by
        intro y hy
        rcases rows y hy with rfl | rfl | rfl | rfl <;>
          simp [add,h.lin,h.diag,h.symm Z X,h.symm Z Y,b1,a1,g,eq]))
      exact absurd u (by decide)
  obtain ⟨w1,w2,w3⟩ := rest
  apply h.det qa
  intro x hx y hy
  rcases rows x hx with rfl | rfl | rfl | rfl <;>
    rcases rows y hy with rfl | rfl | rfl | rfl <;>
    simp only [h.diag,h.symm Y X,h.symm Z X,h.symm W X,h.symm Z Y,h.symm W Y,
      h.symm W Z,a1,b1,c1,w1,w2,w3] <;> decide


theorem seedPos {B : Pairing Q} (h : Alt Q B) (pos : Pos (S:=Q) B four) :
    Pos (S:=Q) B seed := by
  intro p k
  simp only [seed,List.mem_cons,List.not_mem_nil,or_false] at k
  rcases k with rfl|rfl|rfl|rfl
  · exact pos _ (by simp [four])
  · exact (h.symm V3 Y).trans (pos (Y,V3) (by simp [four]))
  · exact pos _ (by simp [four])
  · exact pos _ (by simp [four])

theorem seedSpans (g : Q.V → Bool) (lin : ∀ a b, g (add a b) = (g a ^^ g b))
    (z : ∀ p ∈ seed, g p.1 = false) : ∀ a, g a = false := by
  have y : g Y = false := z (Y,V3) (by simp [seed])
  have x : g X = false := by
    have h : g (add X Y) = false := z (V3,Y) (by simp [seed])
    simpa [lin X Y,y] using h
  have t : g Z = false := by
    have h : g (add Y Z) = false := z (V6,V7) (by simp [seed])
    rw [lin,y] at h
    simpa using h
  have w : g W = false := by
    have h : g (add X W) = false := z (V9,V11) (by simp [seed])
    rw [lin,x] at h
    simpa using h
  apply Q.spans g lin
  intro a e
  change a ∈ [X,Y,Z,W] at e
  simp only [List.mem_cons,List.not_mem_nil,or_false] at e
  rcases e with rfl|rfl|rfl|rfl <;> assumption

def mix (D : Space) (p : Q.V × Q.V) (w : D.V) : (sum Q D).V × (sum Q D).V :=
  (L Q D p.1, (p.2,w))
def cross (D : Space) : Tests (sum Q D) :=
  seed.flatMap (fun p => D.axes.map (mix D p))
theorem crossIntro (D : Space) (B : Pairing (sum Q D))
    (h : ∀ p ∈ seed, ∀ w ∈ D.axes, B (L Q D p.1) (p.2,w) = true) :
    Pos (S:=sum Q D) B (cross D) := by
  intro t ht
  obtain ⟨p,hp,r⟩ := List.mem_flatMap.mp ht
  obtain ⟨w,hw,rfl⟩ := List.mem_map.mp r
  exact h p hp w hw

theorem crossZero (D : Space) {B : Pairing (sum Q D)}
    (h : Alt (sum Q D) B) (u : Pos (S:=Q) (pullL Q D B) four)
    (v : Pos (S:=sum Q D) B (cross D)) :
    ∀ a d, B (L Q D a) (R Q D d) = false := by
  have base := seedPos (restriction Q D h).1 u
  intro a d
  apply seedSpans (fun x => B (L Q D x) (R Q D d)) _ _ a
  · intro x y
    simpa [L, D.lz, sum] using h.lin (L Q D x) (L Q D y) (R Q D d)
  intro p hp
  apply D.spans (fun y => B (L Q D p.1) (R Q D y)) _ _ d
  · intro x y
    simpa [R, Q.lz, sum] using h.right (R Q D x) (R Q D y) (L Q D p.1)
  intro w hw
  have b := v (mix D p w) (List.mem_flatMap.mpr ⟨p,hp,List.mem_map_of_mem hw⟩)
  change B (L Q D p.1) (p.2,w) = true at b
  have e : (sum Q D).plus (L Q D p.2) (R Q D w) = (p.2,w) := by simp [sum,L,R,D.lz]
  have c : B (L Q D p.1) (L Q D p.2) = true := base p hp
  rw [← e,h.right,c] at b
  simpa using b

structure Certified where
  S : Space
  form : Pairing S
  alt : Alt S form
  nondeg : Ndeg S form
  tests : Tests S
  sound : Pos (S:=S) form tests
  determines : ∀ B, Alt S B → Ndeg S B → Pos (S:=S) B tests → B = form

def injectTests {A D : Space} (i : A.V → D.V) (q : Tests A) : Tests D :=
  q.map (fun p => (i p.1,i p.2))

theorem injectPos {A D : Space} (i : A.V → D.V) (q : Tests A) (B : Pairing D) :
    Pos (S:=D) B (injectTests (A:=A) (D:=D) i q) ↔
    Pos (S:=A) (fun a b => B (i a) (i b)) q := by
  constructor
  · intro h p hp
    exact h _ (List.mem_map_of_mem hp)
  · intro h p hp
    obtain ⟨w,hw,rfl⟩ := List.mem_map.mp hp
    exact h w hw

theorem appendPos {A : Space} (B : Pairing A) (q p : Tests A) :
    Pos (S:=A) B (q ++ p) ↔ Pos (S:=A) B q ∧ Pos (S:=A) B p := by
  constructor
  · intro h
    exact ⟨fun _ ht => h _ (List.mem_append_left _ ht),fun _ ht => h _ (List.mem_append_right _ ht)⟩
  · rintro ⟨h,k⟩ t ht
    exact (List.mem_append.mp ht).elim (h t) (k t)

def extend (c : Certified) : Certified where
  S := sum Q c.S
  form := diagSum (A:=Q) (D:=c.S) stdQ c.form
  alt := sumAlt qa c.alt
  nondeg := sumNdeg qa c.alt qn c.nondeg
  tests := injectTests (A:=Q) (D:=sum Q c.S) (L Q c.S) four ++
    injectTests (A:=c.S) (D:=sum Q c.S) (R Q c.S) c.tests ++ cross c.S
  sound := by
    rw [appendPos,appendPos,injectPos,injectPos]
    refine ⟨⟨?_,?_⟩,crossIntro _ _ ?_⟩
    · intro p h
      simpa [diagSum,L,c.alt.diag] using qp p h
    · intro p h
      simpa [diagSum,R,qa.diag] using c.sound p h
    · intro p h w _
      simpa [diagSum,L,c.alt.zl] using seedPos qa qp p h
  determines := by
    intro B h n pos
    rw [appendPos,appendPos,injectPos,injectPos] at pos
    obtain ⟨⟨lh,rh⟩,crossh⟩ := pos
    have b := split Q c.S h (crossZero c.S h lh crossh)
    obtain ⟨a,d⟩ := restriction Q c.S h
    rw [b] at n
    obtain ⟨j,k⟩ := pieces a d n
    rw [b,qcert _ a j lh,c.determines _ d k rh]


def empty : Certified where
  S := { V := Unit, z := (), plus := fun _ _ => (), lz := by simp, rz := by simp, axes := [],
         spans := by
           intro g h _ x
           have j := h () ()
           simpa using j }
  form := fun _ _ => false
  alt := by constructor <;> simp
  nondeg := fun _ _ => rfl
  tests := []
  sound := by intro _ h; cases h
  determines := by
    intro B h _ _
    funext x y
    exact h.diag x

def single : Certified where
  S := plane
  form := J
  alt := planeAlt
  nondeg := planeN
  tests := []
  sound := by intro _ h; cases h
  determines := fun B h n _ => planeCert B h n

def canonical : Nat → Certified
  | 0 => empty
  | 1 => single
  | t+2 => extend (canonical t)

theorem lengths (c : Certified) :
    (extend c).S.axes.length = 4 + c.S.axes.length ∧
    (extend c).tests.length = 4 + c.tests.length + 4 * c.S.axes.length := by
  constructor
  · change (Q.axes.map (L Q c.S) ++ c.S.axes.map (R Q c.S)).length = _
    rw [List.length_append,List.length_map,List.length_map]
    rfl
  · simp only [extend,injectTests,List.length_append,List.length_map]
    have h : (cross c.S).length = 4 * c.S.axes.length := by
      simp [cross,seed]
      omega
    rw [h]
    rfl

theorem size : ∀ t : Nat, (canonical t).S.axes.length = 2*t ∧
    (canonical t).tests.length = 2*t*(t-1)
  | 0 => by decide
  | 1 => by decide
  | t+2 => by
    obtain ⟨a,b⟩ := size t
    obtain ⟨x,y⟩ := lengths (canonical t)
    rw [canonical, x,y,a,b]
    constructor
    · omega
    · cases t <;> simp [Nat.mul_add,Nat.add_mul] <;> omega

structure Iso (A D : Space) where
  map : A.V → D.V
  add : ∀ x y, map (A.plus x y) = D.plus (map x) (map y)
  onto : ∀ y, ∃ x, map x = y
  inj : ∀ x y, map x = map y → x = y

theorem Iso.zero {A D : Space} (i : Iso A D) : i.map A.z = D.z := by
  obtain ⟨x,h⟩ := i.onto D.z
  have e := i.add A.z x
  rw [A.lz,h,D.rz] at e
  exact e.symm

def Iso.pull {A D : Space} (i : Iso A D) (B : Pairing D) : Pairing A :=
  fun x y => B (i.map x) (i.map y)
theorem Iso.reindex {A D : Space} (i : Iso A D) {B : Pairing D}
    (h : Alt D B) (n : Ndeg D B) : Alt A (i.pull B) ∧ Ndeg A (i.pull B) := by
  refine ⟨⟨?_,fun x y => h.symm _ _,fun x => h.diag _⟩,?_⟩
  · intro x y z; simp [pull,i.add,h.lin]
  · intro x e
    apply i.inj
    rw [i.zero]
    apply n
    intro y
    obtain ⟨v,rfl⟩ := i.onto y
    exact e v

theorem Iso.detect {A D : Space} (i : Iso A D) {B F : Pairing D}
    (h : i.pull B = i.pull F) : B = F := by
  funext x y
  obtain ⟨u,rfl⟩ := i.onto x
  obtain ⟨v,rfl⟩ := i.onto y
  exact congrFun (congrFun h u) v

def Certificate (S : Space) (B : Pairing S) (m : Nat) : Prop :=
  ∃ qs : Tests S, qs.length = m ∧ Pos (S:=S) B qs ∧
    ∀ F, Alt S F → Ndeg S F → Pos (S:=S) F qs → F = B

theorem transport (t : Nat) (S : Space) (B : Pairing S)
    (i : Iso (canonical t).S S) (matchLaw : i.pull B = (canonical t).form) :
    Certificate S B (2*t*(t-1)) := by
  refine ⟨injectTests (A:=(canonical t).S) (D:=S) i.map (canonical t).tests,?_,?_,?_⟩
  · exact (List.length_map _).trans (size t).2
  · rw [injectPos]
    change Pos (S:=(canonical t).S) (i.pull B) _
    rw [matchLaw]
    exact (canonical t).sound
  · intro F h n p
    rw [injectPos] at p
    obtain ⟨a,b⟩ := i.reindex h n
    exact i.detect (((canonical t).determines _ a b p).trans matchLaw.symm)


#print axioms qcert
#print axioms crossZero
#print axioms extend
#print axioms size
#print axioms transport

end Receipt
