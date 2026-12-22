import Residue

namespace Implementation
open Obelisk.One Residue
variable {P : Type} {H : Op P}

inductive Slot where
  | A | B | C | D | U | V
  deriving DecidableEq
open Slot
def pack (a b c d u v : P) : State Slot P
  | A => a | B => b | C => c | D => d | U => u | V => v

-- A gate reads the first two locations and exchanges the third in place.
def program : List (Gate Slot) :=
  [⟨A,C,B⟩,⟨B,D,A⟩,⟨B,D,U⟩,⟨C,D,A⟩,⟨A,U,C⟩,⟨U,V,C⟩,⟨U,V,D⟩]

noncomputable def start (H : Op P) (a b c : P) := pack a b c (s H a b c) a a
def finish (e g a : P) := pack e e e e g a

theorem identities (h : Axiom H) (a b c : P) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    let d := s H a b c
    let e := s H a c b
    let g := s H b c a
    s H e d a = g ∧ s H c d g = e ∧ s H e g c = d ∧ s H g a d = e ∧
    e ≠ g ∧ e ≠ a ∧ g ≠ a := by
  let d := s H a b c
  let e := s H a c b
  let g := s H b c a
  have L := (axiom_iff H).mp h
  have m := of_triple ab ac bc
  obtain ⟨da,db,dc,_,B1,A1,de⟩ := h.fourth a b c ab ac bc
  obtain ⟨ea,ec,eb,_⟩ := h.fourth a c b ac ab bc.symm
  obtain ⟨_,_,ga,_,B2,C2,_⟩ := h.fourth b c a bc ab.symm ac.symm
  have ged : s H a g d = e := by
    unfold d
    rw [L.carry, (ends h m a g).1]
    change s H a (s H a (s H b c a) b) (s H a (s H b c a) c) = e
    rw [B2,C2]
  have eda : s H e d a = g := by
    rw [L.sym e d]
    have r := (h.fourth a g d ga.symm da.symm (by
      intro eq
      have eq' : s H a g d = d := by rw [← eq]; exact (ends h m a g).2
      exact de (eq'.symm.trans ged))).2.2.2.2.1
    rwa [ged] at r
  have cdg : s H c d g = e := by
    unfold g
    rw [L.carry,(ends h m c d).1]
    unfold d
    rw [A1,B1]
  have eg : e ≠ g := by
    have neq := (h.fourth c d e dc.symm ec.symm de).2.2.1
    have cde : s H c d e = g := by rw [← cdg,L.twice]
    rw [cde] at neq
    exact neq.symm
  have egc : s H e g c = d := by
    have v := (h.fourth c d e dc.symm ec.symm de).2.2.2.2.1
    have cde : s H c d e = g := by rw [← cdg,L.twice]
    rwa [cde] at v
  exact ⟨eda,cdg,egc,(L.sym g a d).trans ged,eg,ea,ga⟩

theorem seven (h : Axiom H) (a b c : P) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    run H program (start H a b c) = finish (s H a c b) (s H b c a) a := by
  obtain ⟨p,q,r,t,_⟩ := identities h a b c ab ac bc
  funext i
  cases i <;> simp [program,run,fire,start,finish,pack,p,q,r,t]

theorem flat (H : Op P) (z : P) :
    run H program (start H z z z) = finish z z z := by
  funext i
  cases i <;> simp [program,run,fire,start,finish,pack]

-- Exact characterization of the surviving triple, without an assumed chart.
theorem onto (h : Axiom H) (e g a : P) (eg : e ≠ g) (ea : e ≠ a) (ga : g ≠ a) :
    ∃ b c, a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ run H program (start H a b c) = finish e g a := by
  let d := s H a g e
  let c := s H e g d
  let b := s H c d a
  have L := (axiom_iff H).mp h
  have m := of_triple eg ea ga
  obtain ⟨da,dg,de,_,ed,edg,_⟩ := h.fourth a g e ga.symm ea.symm eg.symm
  obtain ⟨ce,cg,cd,_,cde,cdg,ca'⟩ := h.fourth e g d eg de.symm dg.symm
  have ca : c ≠ a := by
    rw [edg] at ca'
    exact ca'
  obtain ⟨bc,bd,ba,_,abc,_,_⟩ := h.fourth c d a cd ca da
  have bb : b = s H g d e := by
    unfold b
    have edg' : s H e d g = a := edg
    have w : s H c d (s H e d g) = s H g d e := by
      rw [L.carry,(ends h m c d).2]
      have x : s H c d e = g := (L.sym c d e).trans cde
      have y : s H c d g = e := (L.sym c d g).trans cdg
      rw [x,y]
    rwa [edg'] at w
  have agc : s H a g c = b := by
    unfold c
    rw [L.carry,(ends h m a g).2,bb,L.sym g d]
    unfold d
    rw [L.twice]
  have agb : s H a g b = c := by rw [← agc,L.twice]
  have bca : s H b c a = g := by
    have v := (h.fourth a g b ga.symm ba.symm (by
      intro eq
      have r : s H a g b = b := by rw [← eq]; exact (ends h m a g).2
      exact bc (r.symm.trans agb))).2.2.2.2.1
    rwa [agb] at v
  have acb : s H a c b = e := by
    have v : s H a g (s H a b c) = s H a c b := by
      rw [L.carry,(ends h m a g).1,agb,agc]
    rw [← v,abc]
    exact L.twice _ _ _
  exact ⟨b,c,ba.symm,ca.symm,bc,by rw [seven h a b c ba.symm ca.symm bc,acb,bca]⟩

-- Change the last register, too. The extra gate uses only live anchors.
def allEight : List (Gate Slot) := program ++ [⟨A,U,V⟩]

theorem lastGate (H : Op P) (x : State Slot P) :
    run H allEight x = fire H ⟨A,U,V⟩ (run H program x) := rfl

theorem lastForm (H : Op P) (e g a : P) :
    fire H ⟨A,U,V⟩ (finish e g a) = finish e g (s H e g a) := by
  funext i
  cases i <;> simp [fire,finish,pack]

theorem eight (h : Axiom H) (a b c : P) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    let e := s H a c b
    let g := s H b c a
    run H allEight (start H a b c) = finish e g (s H e g a) ∧
    ∀ i, run H allEight (start H a b c) i ≠ start H a b c i := by
  obtain ⟨_,_,_,_,eg,ea,ga⟩ := identities h a b c ab ac bc
  obtain ⟨_,ec,eb,_⟩ := h.fourth a c b ac ab bc.symm
  have ed := (h.fourth a b c ab ac bc).2.2.2.2.2.2.symm
  have va := (h.fourth _ _ _ eg ea ga).2.2.1
  simp only [lastGate,seven h a b c ab ac bc,lastForm,true_and]
  intro i
  cases i
  · exact ea
  · exact eb
  · exact ec
  · exact ed
  · exact ga
  · exact va

-- No extra registers needed if the intention is just to attain the
-- sharp three-value lower bound on the original four slots.
theorem four (h : Axiom H) (a b c : P) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    let d := s H a b c
    let e := s H a c b
    let f := s H a c d
    s H c f a = e ∧ e ≠ c ∧ e ≠ f ∧ c ≠ f := by
  have L := (axiom_iff H).mp h
  have m := of_triple ab ac bc
  obtain ⟨da,db,dc,_,z,_⟩ := h.fourth a b c ab ac bc
  have transfer := congrArg (s H a c) z
  rw [L.carry,(ends h m a c).1,(ends h m a c).2] at transfer
  have distinct := (h.fourth a c _ ac da.symm dc.symm).2.1
  refine ⟨transfer,(h.fourth a c b ac ab bc.symm).2.1,?_,distinct.symm⟩
  intro eq
  have v := congrArg (s H a c) eq
  rw [L.twice,L.twice] at v
  exact db v.symm

-- Full labelled frame recovery. No fixed chart is supplied.
structure Frame (P : Type) where
  a : P
  b : P
  c : P
  ab : a ≠ b
  ac : a ≠ c
  bc : b ≠ c

noncomputable def before (H : Op P) (w : Frame P) := start H w.a w.b w.c
noncomputable def after (H : Op P) (w : Frame P) := run H allEight (before H w)
noncomputable def read (H : Op P) (slot : Slot) (w : Frame P) := (after H w A, after H w slot)

theorem form (h : Axiom H) (w : Frame P) :
    after H w = finish (s H w.a w.c w.b) (s H w.b w.c w.a)
      (s H (s H w.a w.c w.b) (s H w.b w.c w.a) w.a) :=
  (eight h w.a w.b w.c w.ab w.ac w.bc).1

theorem reach (h : Axiom H) (e g a : P) (eg : e ≠ g) (ea : e ≠ a) (ga : g ≠ a) :
    ∃ w : Frame P, after H w = finish e g a := by
  obtain ⟨ve,vg,_,va,_⟩ := h.fourth e g a eg ea ga
  obtain ⟨b,c,ab,ac,bc,r⟩ := onto h e g _ eg ve.symm vg.symm
  refine ⟨⟨s H e g a,b,c,ab,ac,bc⟩,?_⟩
  change run H allEight (start H (s H e g a) b c) = _
  rw [lastGate,r,lastForm,va]

theorem needBoth (h : Axiom H) (a b c : P) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    ¬ Rec (read H U) (before H) ∧ ¬ Rec (read H V) (before H) := by
  let d := s H a b c
  obtain ⟨da,db,dc,_⟩ := h.fourth a b c ab ac bc
  obtain ⟨x,hx⟩ := reach h a b c ab ac bc
  obtain ⟨y,hy⟩ := reach h a b d ab da.symm db.symm
  obtain ⟨z,hz⟩ := reach h a d c da.symm ac dc
  constructor
  · intro ok
    have eq := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok x y
      (by simp [read,hx,hy,finish,pack])
    have same : after H x = after H y := congrArg (run H allEight) eq
    rw [hx,hy] at same
    exact dc (congrFun same.symm V)
  · intro ok
    have eq := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok x z
      (by simp [read,hx,hz,finish,pack])
    have same : after H x = after H z := congrArg (run H allEight) eq
    rw [hx,hz] at same
    exact db (congrFun same.symm U)

theorem enough (h : Axiom H) (m : Room P) :
    Rec (fun w : Frame P => (after H w A,after H w U,after H w V)) (before H) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y eq
  apply run_injective h m allEight
  change after H x = after H y
  simp only [form h,finish,pack,Prod.mk.injEq] at eq
  rw [form h,form h,eq.2.2,eq.1,eq.2.1]

-- Two simultaneous raw writes on old cells. Without retaining the old
-- controls they merge a legal four-site input into an already fixed pair.
noncomputable def cross (H : Op P) (a b c d : P) :=
  (s H c d a,b,s H a b c,d)

theorem crossing (h : Axiom H) (a b c : P) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    let d := s H a b c
    cross H a b c d = (b,b,d,d) ∧ cross H b b d d = (b,b,d,d) ∧
    ¬ ∃ q, run H q (start H a b c) = pack b b d d b d := by
  obtain ⟨_,_,_,_,w,_⟩ := h.fourth a b c ab ac bc
  refine ⟨by simp [cross,w],by simp [cross],?_⟩
  rintro ⟨q,eq⟩
  have wide := three (start H a b c) A B C ab ac bc
  apply residue h (of_triple ab ac bc) wide q
  rw [eq]
  exact ⟨b,s H a b c,fun i => by cases i <;> simp [pack]⟩

-- On these two rivals the simultaneous assignment needs exactly one
-- extra binary comparison to recover which predecessor was present.
theorem crossBit (h : Axiom H) (a b c : P) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    let d := s H a b c
    let view := fun t : Bool => if t then cross H a b c d else cross H b b d d
    ¬ Rec view id ∧ Rec (fun t => (view t, t)) id := by
  obtain ⟨p,q,_⟩ := crossing h a b c ab ac bc
  constructor
  · intro ok
    have ne : false = true := (Obelisk.recovery_iff_constant_on_fibres _ id).mp ok
      false true (q.trans p.symm)
    contradiction
  · apply (Obelisk.recovery_iff_constant_on_fibres _ id).mpr
    exact fun _ _ eq => congrArg Prod.snd eq

-- In any population, all but one register agreeing would leave at most
-- two values in the entire machine. No hypothesis on the remaining register.
theorem oneOutside {I : Type} [DecidableEq I] (h : Axiom H) (m : Room P)
    (x : State I P) (wide : ¬ Thin x) (path : List (Gate I)) (i : I) (e : P) :
    ¬ (∀ j, j ≠ i → run H path x j = e) := by
  intro agree
  apply residue h m wide path
  refine ⟨e,run H path x i,?_⟩
  intro j
  by_cases t : j = i
  · exact .inr (congrArg (run H path x) t)
  · exact .inl (agree j t)

-- Specialized gap argument as in PortPairs.nowhere. A reciprocal pair
-- cannot share an exchanged pair with the exchange that produced it.
theorem avoid (h : Axiom H) (a b c : P) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    let e := s H a c b
    let g := s H b c a
    s H e g a ≠ b := by
  let d := s H a b c
  let e := s H a c b
  let g := s H b c a
  have m := of_triple ab ac bc
  have L := (axiom_iff H).mp h
  let X := L.exchange m
  obtain ⟨da,db,_⟩ := h.fourth a b c ab ac bc
  obtain ⟨_,_,t,_,eg,ea,ga⟩ := identities h a b c ab ac bc
  have eb := (h.fourth a c b ac ab bc.symm).2.2.1
  change s H e g a ≠ b
  intro eq
  have swap : s H a b e = g := X.reciprocal eg ab eq
  have hit : X.imageOf a b c d := by
    refine .inr ⟨e,ea,eb,?_⟩
    change s H e (s H a b e) c = d
    rw [swap]
    exact t
  have no := L.gap m a b c ab ac bc b d (.inl rfl) hit
  exact no (h.fourth b d a db.symm ab.symm da).2.2.2.2.1

-- Stronger than changing each address. The two ranges are disjoint.
theorem disjoint (h : Axiom H) (a b c : P) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    ∀ i j, run H allEight (start H a b c) i ≠ start H a b c j := by
  let d := s H a b c
  let e := s H a c b
  let g := s H b c a
  let v := s H e g a
  have L := (axiom_iff H).mp h
  obtain ⟨_,_,_,_,_,_,de⟩ := h.fourth a b c ab ac bc
  obtain ⟨ea,ec,eb,_⟩ := h.fourth a c b ac ab bc.symm
  obtain ⟨gb,gc,ga,_⟩ := h.fourth b c a bc ab.symm ac.symm
  obtain ⟨_,_,t,_,eg,_,_⟩ := identities h a b c ab ac bc
  have gd : g ≠ d := by
    have ne := (h.fourth b a c ab.symm bc ac).2.2.2.2.2.2
    rw [L.sym b a c] at ne
    exact ne.symm
  have va : v ≠ a := (h.fourth e g a eg ea ga).2.2.1
  have vb : v ≠ b := avoid h a b c ab ac bc
  have vc : v ≠ c := by
    intro w
    have z := congrArg (s H e g) w
    unfold v at z
    rw [L.twice] at z
    exact (h.fourth a b c ab ac bc).1 (t.symm.trans z.symm)
  have vd : v ≠ d := by
    intro w
    have z := congrArg (s H e g) (w.trans t.symm)
    unfold v at z
    rw [L.twice,L.twice] at z
    exact ac z
  intro i j
  rw [(eight h a b c ab ac bc).1]
  cases i <;> cases j <;>
    first | exact ea | exact eb | exact ec | exact de.symm | exact ga | exact gb |
      exact gc | exact gd | exact va | exact vb | exact vc | exact vd

#print axioms avoid
#print axioms disjoint
#print axioms crossBit
#print axioms oneOutside
#print axioms identities
#print axioms seven
#print axioms flat
#print axioms onto
#print axioms four
#print axioms eight
#print axioms lastGate
#print axioms lastForm
#print axioms form
#print axioms reach
#print axioms needBoth
#print axioms enough
#print axioms crossing
end Implementation
