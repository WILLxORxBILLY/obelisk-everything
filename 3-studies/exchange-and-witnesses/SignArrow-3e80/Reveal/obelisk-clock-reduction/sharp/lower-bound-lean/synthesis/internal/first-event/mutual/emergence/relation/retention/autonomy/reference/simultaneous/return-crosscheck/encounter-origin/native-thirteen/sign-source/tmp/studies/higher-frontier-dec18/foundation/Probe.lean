import Obelisk
open ObeliskV6.Bridges.QuaternionClass

namespace BoundaryFoundation
abbrev W := List Bool
variable {X : Type} {f : W → X}
def Future (d : W → X) (w : W) := fun t : W => d (w ++ t)
def Wrap (d : W → X) : Prop := ∀ p : W, ∀ a : Bool, ∀ q : W,
  Future d (p ++ [a,!a,a] ++ q) = Future d (p ++ [!a] ++ q)
def Idle (d : W → X) := d [] = d [false,false,false,false]
def Live (d : W → X) := Future d [] ≠ Future d [false,false]

def gen (a : Bool) : Q := if a then 2 else 1
def code : W → Q
| [] => 0
| a::w => mul (gen a) (code w)
def rep (i : Q) : W :=
  match i.val with
  | 0 => [false,false,false,false]
  | 1 => [false]
  | 2 => [true]
  | 3 => [false,true]
  | 4 => [false,false]
  | 5 => [false,false,false]
  | 6 => [false,false,true]
  | _ => [true,false]

def Exact (d : W → X) := ∀ u v, Future d u = Future d v ↔ code u = code v

theorem reps : ∀ g : Q, code (rep g) = g := by decide +kernel

theorem join (u v : W) : code (u ++ v) = mul (code u) (code v) := by
  induction u with
  | nil => exact (one_mul _).1.symm
  | cons a w ih => simp only [List.cons_append,code,ih,mul_assoc]

theorem now {u v : W} (h : Future f u = Future f v) : f u = f v := by
  simpa [Future] using congrFun h []

theorem right {u v : W} (h : Future f u = Future f v) (s : W) :
    Future f (u ++ s) = Future f (v ++ s) := by
  funext t
  simpa only [Future,List.append_assoc] using congrFun h (s ++ t)

theorem localSteps (h : Wrap f) (i : Q) (a : Bool) :
    Future f (rep i ++ [a]) = Future f (rep (mul i (gen a))) := by
  have split : ∀ x : Q, x = 0 ∨ x = 1 ∨ x = 2 ∨ x = 3 ∨ x = 4 ∨ x = 5 ∨ x = 6 ∨ x = 7 := by decide
  rcases split i with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> cases a
  · exact ((((((h [] true [false, false, false, false] ).symm.trans (h [true] false [false, false, false] )).trans (h [true, true, false] true [false] ).symm).trans (h [true] true [false, true, false] )).trans (h [true, false] false [] )).trans (h [] true [] ))
  · exact ((((h [false] true [false, false, true] ).symm.trans (h [false, true] false [false, true] )).trans (h [false, true] true [] )).trans (h [] false [] ))
  · exact rfl
  · exact rfl
  · exact rfl
  · exact ((h [] false [true] ).symm.trans (h [false] true [] ))
  · exact (h [] false [] )
  · exact ((h [false] false [true] ).symm.trans (h [false, false] true [] ))
  · exact rfl
  · exact rfl
  · exact rfl
  · exact (((h [] true [false, false, true] ).symm.trans (h [true] false [false, true] )).trans (h [true] true [] ))
  · exact (h [false] false [] )
  · exact ((h [false, false] false [true] ).symm.trans (h [false, false, false] true [] ))
  · exact ((h [true, false] true [] ).symm.trans (h [] true [false, true] ))
  · exact (h [] true [] )

theorem seed (h : Wrap f) (a : Bool) : Future f (rep 0 ++ [a]) = Future f [a] := by
  cases a
  · exact ((((((h [] true [false, false, false, false] ).symm.trans (h [true] false [false, false, false] )).trans (h [true, true, false] true [false] ).symm).trans (h [true] true [false, true, false] )).trans (h [true, false] false [] )).trans (h [] true [] ))
  · exact ((((h [false] true [false, false, true] ).symm.trans (h [false, true] false [false, true] )).trans (h [false, true] true [] )).trans (h [] false [] ))
theorem reduce (h : Wrap f) (i : Q) (w : W) :
    Future f (rep i ++ w) = Future f (rep (mul i (code w))) := by
  induction w generalizing i with
  | nil => rw [List.append_nil,code,(one_mul i).2]
  | cons a w ih =>
    have r := (right (localSteps h i a) w).trans (ih (mul i (gen a)))
    rw [mul_assoc] at r
    simpa only [List.append_assoc,List.cons_append,List.nil_append,code] using r

theorem positive (h : Wrap f) (a : Bool) (w : W) :
    Future f (a :: w) = Future f (rep (code (a :: w))) := by
  have v := reduce h 0 (a::w)
  rw [(one_mul _).1] at v
  have t := right (seed h a) w
  rw [List.append_assoc] at t
  exact t.symm.trans v

theorem idle_case (h : Wrap f) (e : Idle f) :
    Future f [] = Future f (rep 0) := by
  funext w
  cases w with
  | nil => exact e
  | cons a w =>
    have t := congrFun (seed h a) w
    simp only [Future,List.append_assoc,List.cons_append,List.nil_append] at t
    exact t.symm

theorem normal (h : Wrap f) (e : Idle f) (w : W) :
    Future f w = Future f (rep (code w)) := by
  cases w with
  | nil => exact idle_case h e
  | cons a w => exact positive h a w

theorem same (h : Wrap f) (e : Idle f) {u v : W} (eq : code u = code v) :
    Future f u = Future f v := by rw [normal h e u,normal h e v,eq]

theorem bridge : ∀ i j : Q, i ≠ j →
    ∃ k : Q, mul i k = 0 ∧ (mul j k = 4 ∨ ∃ l : Q, mul i l = mul j k ∧ mul j l = 4) := by
  decide +kernel

theorem rigid (h : Wrap f) (e : Idle f) (d : Live f) : Exact f := by
  intro u v
  refine ⟨fun eq => ?_,same h e⟩
  by_cases t : code u = code v
  · exact t
  obtain ⟨k,hk,jk⟩ := bridge _ _ t
  have step (r : Q) :
      Future f (rep (mul (code u) r)) = Future f (rep (mul (code v) r)) := by
    have hr := right eq (rep r)
    rw [normal h e (u ++ rep r),normal h e (v ++ rep r),join,join,reps] at hr
    exact hr
  have first := step k
  rw [hk] at first
  apply False.elim
  apply d
  refine (idle_case h e).trans ?_
  change Future f (rep 0) = Future f (rep 4)
  rcases jk with j4 | ⟨l,il,jl⟩
  · rw [j4] at first
    exact first
  · have second := step l
    rw [il,jl] at second
    exact first.trans second

theorem characterization : Exact f ↔ Wrap f ∧ Idle f ∧ Live f := by
  constructor
  · intro t
    refine ⟨?_,now ((t _ _).mpr (by decide +kernel)),?_⟩
    · intro p a q
      apply (t _ _).mpr
      have k : code [a,!a,a] = code [!a] := by cases a <;> decide +kernel
      simp only [join,k]
    · intro k
      exact (by decide +kernel : code [] ≠ code [false,false]) ((t _ _).mp k)
  · rintro ⟨h,e,d⟩
    exact rigid h e d

theorem persist (h : Exact f) (u v s : W) :
    Future f (u ++ s) = Future f (v ++ s) ↔ Future f u = Future f v := by
  rw [h,h,join,join]
  constructor
  · intro eq
    obtain ⟨b,hb⟩ := has_inv (code s)
    have t := congrArg (fun x => mul x b) eq
    rw [mul_assoc,mul_assoc,hb,(one_mul _).2,(one_mul _).2] at t
    exact t
  · exact fun eq => congrArg (fun x => mul x (code s)) eq

theorem shared (h : Exact f) {u v : W} (eq : Future f u = Future f v) (p s : W) :
    Future f (p ++ u ++ s) = Future f (p ++ v ++ s) := by
  rw [persist h,h,join,join,(h _ _).mp eq]

theorem cost (h : Exact f) {Y : Type} (read : W → Y) :
    (∃ d : {y // ∃ w, read w = y} → (W → X), ∀ w, d ⟨read w,w,rfl⟩ = Future f w) ↔
    (∀ u v, read u = read v → code u = code v) := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun e x y r => (h x y).mp (e x y r),fun e x y r => (h x y).mpr (e x y r)⟩

theorem lower (h : Exact f) {Y : Type} (read : W → Y)
    (ok : ∀ u v, read u = read v → Future f u = Future f v) :
    ∀ i j : Q, read (rep i) = read (rep j) → i = j := by
  intro i j e
  simpa only [reps] using (h _ _).mp (ok _ _ e)

theorem instance8 : Exact code :=
  fun _ _ => ⟨fun e => now e,fun e => by funext z; simp only [Future,join,e]⟩

-- Positive histories can be studied even when the empty trial is exceptional.
def Pulse (d : W → X) := Future d (rep 0) ≠ Future d (rep 4)
def OrderSeen (d : W → X) : Prop :=
  ∃ p : W, Future d (p ++ [false,true]) ≠ Future d (p ++ [true,false])
def NoLoss (d : W → X) := ∀ u v : W, ∀ a : Bool,
  Future d (u ++ [a]) = Future d (v ++ [a]) → Future d u = Future d v

theorem coreStep (h : Wrap f) {i j : Q}
    (e : Future f (rep i) = Future f (rep j)) (k : Q) :
    Future f (rep (mul i k)) = Future f (rep (mul j k)) := by
  have a := right e (rep k)
  rw [reduce h,reduce h,reps] at a
  exact a

theorem coreSep (h : Wrap f) (d : Pulse f) (i j : Q)
    (v : Future f (rep i) = Future f (rep j)) : i = j := by
  by_cases t : i = j
  · exact t
  obtain ⟨k,hk,jk⟩ := bridge _ _ t
  have first := coreStep h v k
  rw [hk] at first
  apply False.elim
  apply d
  rcases jk with j4 | ⟨l,il,jl⟩
  · rwa [j4] at first
  · have second := coreStep h v l
    rw [il,jl] at second
    exact first.trans second

theorem posWord (h : Wrap f) (p : W) (a b : Bool) :
    Future f (p ++ [a,b]) = Future f (rep (code (p ++ [a,b]))) := by
  cases p with
  | nil => exact positive h _ _
  | cons c w => exact positive h c (w ++ [a,b])

theorem order_iff (h : Wrap f) : OrderSeen f ↔ Pulse f := by
  constructor
  · rintro ⟨p,t⟩ eq
    apply t
    have r := coreStep h eq (code (p ++ [false,true]))
    have k : ∀ g : Q, mul 4 (mul g (code [false,true])) =
        mul g (code [true,false]) := by decide +kernel
    rw [(one_mul _).1,join,k] at r
    rw [posWord h p false true,posWord h p true false,join,join]
    exact r
  · intro d
    refine ⟨[],?_⟩
    intro e
    exact (by decide : (3:Q) ≠ 7) (coreSep h d 3 7 e)

theorem persistence_iff (h : Wrap f) : NoLoss f ↔ Idle f := by
  constructor
  · intro t
    exact now (t [] (rep 0) false (seed h false).symm)
  · intro e u v a eq
    have back (w : W) : Future f ((w ++ [a]) ++ [a,a,a]) = Future f w := by
      apply same h e
      rw [List.append_assoc,join]
      have k : code ([a] ++ [a,a,a]) = 0 := by cases a <;> decide +kernel
      rw [k,(one_mul _).2]
    rw [← back u,← back v]
    exact right eq _

theorem full_iff (h : Wrap f) : Exact f ↔ NoLoss f ∧ OrderSeen f := by
  rw [persistence_iff h,order_iff h,characterization]
  constructor
  · rintro ⟨_,e,t⟩
    refine ⟨e,fun bad => t ((idle_case h e).trans bad)⟩
  · rintro ⟨e,r⟩
    exact ⟨h,e,fun bad => r ((idle_case h e).symm.trans bad)⟩

theorem contextFails (h : Exact f) :
    Future f [false,false,false,false] = Future f [false,false,true,true] ∧
    Future f [false,false] ≠ Future f [false,true] := by
  rw [h,Ne,h]
  decide +kernel

-- A genuine one-bit output attaining the full eight-class result.
def home (w : W) := decide (code w = 0)
theorem home_exact : Exact home := by
  refine rigid ?_ rfl ?_
  · intro p a q
    have k : code [a,!a,a] = code [!a] := by cases a <;> decide +kernel
    funext s
    simp only [Future,home,join,k]
  · intro bad
    exact (by decide +kernel : home [] ≠ home [false,false]) (now bad)


-- A block can replace another one after any previous preparation.
def Uniform (d : W → X) : Prop :=
  ∀ u v, Future d u = Future d v → ∀ p, Future d (p ++ u) = Future d (p ++ v)

theorem conjugates : ∀ i j k : Q, ∃ t : Q,
    (mul i t = mul k i ∧ mul j t = mul k j) ∨
    (mul i t = mul k j ∧ mul j t = mul k i) := by decide +kernel

theorem coreLeft (h : Wrap f) {i j : Q}
    (e : Future f (rep i) = Future f (rep j)) (k : Q) :
    Future f (rep (mul k i)) = Future f (rep (mul k j)) := by
  obtain ⟨t,c⟩ := conjugates i j k
  have r := coreStep h e t
  rcases c with ⟨u,v⟩|⟨u,v⟩
  · rw [u,v] at r
    exact r
  · rw [u,v] at r
    exact r.symm

theorem afterFour (h : Wrap f) (p : W) :
    Future f (p ++ rep 0) = Future f (rep (code p)) := by
  have k : Future f (p ++ rep 0) = Future f (rep (code (p ++ rep 0))) := by
    cases p with
    | nil => exact positive h false [false,false,false]
    | cons a w => exact positive h a (w ++ rep 0)
  rw [join,reps,(one_mul _).2] at k
  exact k

theorem uniform (h : Wrap f) : Uniform f := by
  intro u v eq p
  cases p with
  | nil => exact eq
  | cons a w =>
    have e := right eq (rep 0)
    rw [afterFour h,afterFour h] at e
    have j (s : W) : Future f ((a :: w) ++ s) =
        Future f (rep (mul (code (a :: w)) (code s))) := by
      rw [← join]
      exact positive h a (w ++ s)
    rw [j u,j v]
    exact coreLeft h e _

abbrev Profile (d : W → X) := {y : W → X // ∃ w, Future d w = y}
def snapshot (d : W → X) (w : W) : Profile d := ⟨Future d w,w,rfl⟩
def Composable (d : W → X) := ∃ op : Profile d → Profile d → Profile d, ∀ u v,
    op (snapshot d u) (snapshot d v) = snapshot d (u ++ v)

theorem comp_iff : Composable f ↔ Uniform f := by
  constructor
  · rintro ⟨op,rule⟩ u v e p
    have j : snapshot f u = snapshot f v := Subtype.ext e
    have q := congrArg (op (snapshot f p)) j
    rw [rule,rule] at q
    exact congrArg Subtype.val q
  · intro c
    let pick (s : Profile f) := Classical.choose s.property
    have eq (u : W) : Future f (pick (snapshot f u)) = Future f u :=
      Classical.choose_spec (snapshot f u).property
    refine ⟨fun x y => snapshot f (pick x ++ pick y),?_⟩
    intro u v
    apply Subtype.ext
    exact (right (eq u) (pick (snapshot f v))).trans (c _ _ (eq v) u)

theorem productForced (h : Wrap f) : Composable f := comp_iff.mpr (uniform h)



-- The three doubles agree as effects. One history ending with a double can
-- reproduce the initial future. No inverse or permanent register is assumed.
def Doubles (d : W → X) : Prop := ∀ p : W,
    Future d (p ++ [false,false]) = Future d (p ++ [true,true]) ∧
    Future d (p ++ [false,false]) = Future d (p ++ [false,true,false,true])
def Return (d : W → X) : Prop := ∃ w : W, Future d (w ++ [false,false]) = Future d []

theorem moveDouble (h : Doubles f) (p : W) (a : Bool) :
    Future f ((p ++ [false,false]) ++ [a]) = Future f ((p ++ [a]) ++ [false,false]) := by
  cases a
  · simp only [List.append_assoc,List.cons_append,List.nil_append]
  · have t := (right (h p).1 [true])
    have v := (h (p ++ [true])).1
    simp only [List.append_assoc,List.cons_append,List.nil_append] at *
    exact t.trans v.symm

theorem slide (h : Doubles f) (p u : W) :
    Future f ((p ++ [false,false]) ++ u) = Future f ((p ++ u) ++ [false,false]) := by
  induction u generalizing p with
  | nil => simp
  | cons a u ih =>
    have e := (right (moveDouble h p a) u).trans (ih (p ++ [a]))
    simpa only [List.append_assoc,List.cons_append,List.nil_append] using e

theorem reaches (h : Doubles f) (r : Return f) (u : W) :
    ∃ w : W, Future f (w ++ [false,false]) = Future f u := by
  obtain ⟨p,hp⟩ := r
  exact ⟨p ++ u,(slide h p u).symm.trans (right hp u)⟩

theorem afterDouble (h : Doubles f) (w : W) (a : Bool) :
    Future f ((w ++ [false,false]) ++ [a,!a,a]) =
    Future f ((w ++ [false,false]) ++ [!a]) := by
  cases a
  · have l := right (h (w ++ [false])).1 [true,false]
    have m := right (h (w ++ [false,true])).1 [false]
    have n := (h (w ++ [false,true,false])).1
    have k := right (h w).2 [true]
    simp only [Bool.not_false,List.append_assoc,List.cons_append,List.nil_append] at *
    exact ((l.trans m.symm).trans n).trans k.symm
  · have t := (h (w ++ [false])).2
    simp only [Bool.not_true,List.append_assoc,List.cons_append,List.nil_append] at *
    exact t.symm

theorem doubleWrap (h : Doubles f) (r : Return f) : Wrap f := by
  intro p a q
  obtain ⟨w,hw⟩ := reaches h r p
  exact right (((right hw [a,!a,a]).symm.trans (afterDouble h w a)).trans (right hw [!a])) q

theorem returnIdle (h : Wrap f) (r : Return f) : Idle f := by
  obtain ⟨w,hw⟩ := r
  have e := afterFour h (w ++ [false,false])
  have z : Future f (w ++ [false,false]) = Future f (rep (code (w ++ [false,false]))) := by
    cases w with
    | nil => exact positive h false [false]
    | cons a s => exact positive h a (s ++ [false,false])
  exact now ((hw.symm.trans (z.trans e.symm)).trans (right hw (rep 0)))

theorem triangle : Exact f ↔ Doubles f ∧ Return f ∧ Live f := by
  constructor
  · intro h
    refine ⟨?_,⟨[false,false], (h _ _).mpr (by decide +kernel)⟩,(characterization.mp h).2.2⟩
    intro p
    constructor
    · apply (h _ _).mpr
      rw [join,join,show code [false,false] = code [true,true] by decide +kernel]
    · apply (h _ _).mpr
      rw [join,join,show code [false,false] = code [false,true,false,true] by decide +kernel]
  · rintro ⟨h,r,d⟩
    have k := doubleWrap h r
    exact rigid k (returnIdle k r) d

theorem doublePersistence (h : Doubles f) (r : Return f) : NoLoss f ∧ Composable f := by
  have k := doubleWrap h r
  exact ⟨(persistence_iff k).mpr (returnIdle k r),productForced k⟩

theorem return_iff (h : Doubles f) : Return f ↔ NoLoss f := by
  refine ⟨fun r => (doublePersistence h r).1, ?_⟩
  intro ok
  have k : Wrap f := by
    intro p a q
    have e := ((slide h p [a,!a,a]).symm.trans (afterDouble h p a)).trans (slide h p [!a])
    apply right
    apply ok _ _ false
    apply ok _ _ false
    simpa only [List.append_assoc,List.cons_append,List.nil_append] using e
  exact ⟨[false,false],(idle_case k ((persistence_iff k).mp ok)).symm⟩

end BoundaryFoundation
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms Obelisk.Readings.OddPersistence.Reuse.product_iff
#print axioms ObeliskV6.Bridges.QuaternionClass.mul_assoc
#print axioms BoundaryFoundation.reps
#print axioms BoundaryFoundation.join
#print axioms BoundaryFoundation.now
#print axioms BoundaryFoundation.right
#print axioms BoundaryFoundation.localSteps
#print axioms BoundaryFoundation.seed
#print axioms BoundaryFoundation.reduce
#print axioms BoundaryFoundation.positive
#print axioms BoundaryFoundation.idle_case
#print axioms BoundaryFoundation.normal
#print axioms BoundaryFoundation.same
#print axioms BoundaryFoundation.bridge
#print axioms BoundaryFoundation.rigid
#print axioms BoundaryFoundation.characterization
#print axioms BoundaryFoundation.persist
#print axioms BoundaryFoundation.shared
#print axioms BoundaryFoundation.cost
#print axioms BoundaryFoundation.lower
#print axioms BoundaryFoundation.instance8
#print axioms BoundaryFoundation.coreStep
#print axioms BoundaryFoundation.coreSep
#print axioms BoundaryFoundation.posWord
#print axioms BoundaryFoundation.order_iff
#print axioms BoundaryFoundation.persistence_iff
#print axioms BoundaryFoundation.full_iff
#print axioms BoundaryFoundation.contextFails
#print axioms BoundaryFoundation.home_exact
#print axioms BoundaryFoundation.conjugates
#print axioms BoundaryFoundation.coreLeft
#print axioms BoundaryFoundation.afterFour
#print axioms BoundaryFoundation.uniform
#print axioms BoundaryFoundation.comp_iff
#print axioms BoundaryFoundation.productForced
#print axioms BoundaryFoundation.moveDouble
#print axioms BoundaryFoundation.reaches
#print axioms BoundaryFoundation.afterDouble
#print axioms BoundaryFoundation.doubleWrap
#print axioms BoundaryFoundation.returnIdle
#print axioms BoundaryFoundation.triangle
#print axioms BoundaryFoundation.doublePersistence
#print axioms BoundaryFoundation.slide
#print axioms BoundaryFoundation.return_iff
