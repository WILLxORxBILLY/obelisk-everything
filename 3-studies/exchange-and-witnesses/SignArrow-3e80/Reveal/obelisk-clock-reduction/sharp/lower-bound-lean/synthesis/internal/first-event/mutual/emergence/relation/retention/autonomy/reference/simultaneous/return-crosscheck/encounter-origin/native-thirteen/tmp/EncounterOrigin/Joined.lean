import Obelisk
import Cut
namespace CommonOnly
set_option maxHeartbeats 2000000
abbrev W := List Bool
abbrev I := Fin 17
abbrev aa : W := [false,false]
abbrev bb : W := [true,true]
abbrev abab : W := [false,true,false,true]
abbrev e : W := [false,false,false,false]
variable {X : Type}
def F (d : W → X) (p : W) := fun t => d (p ++ t)
def D (d : W → X) := ∀ p, F d (p ++ aa) = F d (p ++ bb) ∧
    F d (p ++ aa) = F d (p ++ abab)
def R (d : W → X) := ∃ w, F d (w ++ aa) = F d []
variable {f : W → X}
theorem right {u v : W} (h : F f u = F f v) (s : W) : F f (u ++ s) = F f (v ++ s) := by
  funext z
  simpa only [F,List.append_assoc] using congrFun h (s ++ z)
theorem now {u v : W} (h : F f u = F f v) : f u = f v := by
  simpa only [F,List.append_nil] using congrFun h []

def rep (i : I) : W := match i.val with
  | 0 => []
  | 1 => [false]
  | 2 => [true]
  | 3 => [false, true]
  | 4 => [true, false]
  | 5 => [false, true, false]
  | 6 => [true, false, true]
  | 7 => [true, false, true, false]
  | 8 => [false, false]
  | 9 => [false, false, false, false]
  | 10 => [false, false, false, false, false]
  | 11 => [false, false, false, false, true]
  | 12 => [false, false, false, true]
  | 13 => [false, false, false, false, false, false]
  | 14 => [false, false, false]
  | 15 => [false, false, true]
  | _ => [false, false, true, false]

def step (i : I) (a : Bool) : I := match i.val with
  | 0 => if a then 2 else 1
  | 1 => if a then 3 else 8
  | 2 => if a then 8 else 4
  | 3 => if a then 14 else 5
  | 4 => if a then 6 else 15
  | 5 => if a then 8 else 12
  | 6 => if a then 16 else 7
  | 7 => if a then 15 else 14
  | 8 => if a then 15 else 14
  | 9 => if a then 11 else 10
  | 10 => if a then 16 else 13
  | 11 => if a then 13 else 12
  | 12 => if a then 10 else 15
  | 13 => if a then 15 else 14
  | 14 => if a then 12 else 9
  | 15 => if a then 9 else 16
  | _ => if a then 14 else 11

def run (i : I) (w : W) := w.foldl step i
def idx (w : W) := run 0 w
def core (i : I) := run i e
theorem localSteps (h : D f) (i : I) (a : Bool) :
    F f (rep i ++ [a]) = F f (rep (step i a)) := by
  have split : ∀ x : I, x = 0 ∨ x = 1 ∨ x = 2 ∨ x = 3 ∨ x = 4 ∨ x = 5 ∨ x = 6 ∨ x = 7 ∨ x = 8 ∨ x = 9 ∨ x = 10 ∨ x = 11 ∨ x = 12 ∨ x = 13 ∨ x = 14 ∨ x = 15 ∨ x = 16 := by decide
  rcases split i with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> cases a
  · exact rfl
  · exact rfl
  · exact rfl
  · exact rfl
  · exact rfl
  · exact (right (h []).1 []).symm
  · exact rfl
  · exact (right (h [false]).1 []).symm
  · exact ((right (h [true]).1 []).trans (right (h []).1 [true]).symm)
  · exact rfl
  · exact ((right (h [false, true]).1 []).trans (right (h [false]).1 [true]).symm)
  · exact (right (h []).2 []).symm
  · exact rfl
  · exact (((right (h [true, false]).1 []).symm.trans (right (h [true]).1 [false])).trans (right (h []).1 [true, false]).symm)
  · exact (((((right (h [true, false, true]).1 []).trans (right (h [true, false]).1 [true]).symm).trans (right (h [true]).1 [false, true])).trans (right (h []).1 [true, false, true]).symm).trans (right (h [false]).2 []).symm)
  · exact (((right (h [true]).2 []).symm.trans (right (h [true]).1 [])).trans (right (h []).1 [true]).symm)
  · exact rfl
  · exact rfl
  · exact rfl
  · exact rfl
  · exact rfl
  · exact ((((((right (h []).1 [false, false, false, true]).trans (right (h [true, true]).1 [false, true])).trans (right (h [true]).1 [true, false, true]).symm).trans (right (h [true, false]).2 []).symm).trans (right (h [true]).1 [false])).trans (right (h []).1 [true, false]).symm)
  · exact ((((right (h [false]).2 [false, true, false]).trans (right (h [false, false, true]).2 [false]).symm).trans (right (h [false, false, true, false]).1 [])).trans (right (h [false]).2 [true]).symm)
  · exact (right (h [false, false, false, false]).1 []).symm
  · exact ((((right (h []).2 [false, true, false]).trans (right (h [false, true]).2 [false]).symm).trans (right (h [false, true, false]).1 [])).trans (right (h []).2 [true]).symm)
  · exact (right (h [false, false, false]).1 []).symm
  · exact ((((((((right (h []).1 [false, false, false, false, false]).trans (right (h [true, true]).1 [false, false, false])).trans (right (h [true]).1 [true, false, false, false]).symm).trans (right (h [true, false, false, true, false]).1 [])).trans (right (h [true, false]).2 [true]).symm).trans (right (h [true]).1 [false, true])).trans (right (h []).1 [true, false, true]).symm).trans (right (h [false]).2 []).symm)
  · exact ((((((right (h []).2 [false, false, false, false, true]).trans (right (h [false, true, false, true, false]).1 [false, true])).trans (right (h [false, true]).2 [true, false, true]).symm).trans (right (h [false, true, false]).2 []).symm).trans (right (h [false, true, false]).1 [])).trans (right (h []).2 [true]).symm)
  · exact rfl
  · exact rfl
  · exact rfl
  · exact (right (h [false, false]).1 []).symm
  · exact ((right (h [false, false, true]).1 []).trans (right (h [false, false]).1 [true]).symm)
  · exact (right (h [false]).2 []).symm

theorem join (i : I) (w t : W) : run i (w ++ t) = run (run i w) t := List.foldl_append
theorem splits (u v : W) : idx (u ++ v) = run (idx u) v := join 0 u v
theorem reps : ∀ i, idx (rep i) = i := by decide +kernel
theorem valid : D idx := by
  have h : ∀ i, run i aa = run i bb ∧ run i aa = run i abab := by decide +kernel
  intro p
  constructor
  · funext t
    simp only [F,splits,(h _).1]
  · funext t
    simp only [F,splits,(h _).2]

theorem reduce (h : D f) (i : I) (w : W) :
    F f (rep i ++ w) = F f (rep (run i w)) := by
  induction w generalizing i with
  | nil => simp [run]
  | cons b w ih =>
    have r := (right (localSteps h i b) w).trans (ih (step i b))
    simpa only [List.append_assoc,List.cons_append,List.nil_append,run,List.foldl_cons] using r
theorem normal (h : D f) (w : W) : F f w = F f (rep (idx w)) := reduce h 0 w
theorem same (h : D f) {u v : W} (r : idx u = idx v) : F f u = F f v := by
  rw [normal h u,normal h v,r]
theorem universal (u v : W) : (∀ d : W → I, D d → F d u = F d v) ↔ idx u = idx v :=
  ⟨fun h => now (h idx valid),fun h _d hd => same hd h⟩
theorem binarySeparation (u v : W) :
    (∀ d : W → Bool, D d → d u = d v) ↔ idx u = idx v := by
  constructor
  · intro h
    let g := fun w => decide (idx u = idx w)
    have ok : D g := by
      intro p
      exact ⟨funext (fun t => congrArg (fun i => decide (idx u = i)) (congrFun (valid p).1 t)),
        funext (fun t => congrArg (fun i => decide (idx u = i)) (congrFun (valid p).2 t))⟩
    simpa [g] using (h g ok).symm
  · exact fun h d hd => now (same hd h)

theorem fixed : ∀ i : I, core i = i ↔ 9 ≤ i.val := by decide +kernel
theorem commuteStep : ∀ i : I, ∀ a, step (core i) a = core (step i a) := by decide +kernel
theorem commute (i : I) (w : W) : run (core i) w = core (run i w) := by
  induction w generalizing i with
  | nil => rfl
  | cons a w ih =>
    change run (step (core i) a) w = core (run (step i a) w)
    rw [commuteStep,ih]
theorem initial (w : W) : idx (e ++ w) = core (idx w) := (splits e w).trans (commute 0 w)
theorem rightCore (w : W) : idx (w ++ e) = core (idx w) := splits w e
theorem byFive : ∀ a b c d j, core (idx [a,b,c,d,j]) = idx [a,b,c,d,j] := by decide +kernel
theorem alwaysAfterFive (h : D f) (a b c d j : Bool) (s : W) :
    F f (([a,b,c,d,j] ++ s) ++ e) = F f ([a,b,c,d,j] ++ s) := by
  apply same h
  rw [rightCore,splits,← commute,byFive]

theorem root (h : D f) : R f ↔ F f e = F f [] := by
  refine ⟨?_, fun t => ⟨aa,t⟩⟩
  rintro ⟨w,t⟩
  have dich : ∀ i, run i aa = 8 ∨ core (run i aa) = run i aa := by decide +kernel
  rcases dich (idx w) with s|s
  · have j : F f aa = F f [] := (same h (show idx aa = idx (w ++ aa) by rw [splits,s];rfl)).trans t
    exact (right j aa).trans j
  · have r : F f ((w ++ aa) ++ e) = F f (w ++ aa) := by
      apply same h
      rw [rightCore,splits,s]
    exact (right t e).symm.trans (r.trans t)

def Nine (d : W → X) := ∀ i : I, i.val < 9 → d (rep i) = d (rep (core i))
theorem nine_iff (h : D f) : R f ↔ Nine f := by
  rw [root h]
  constructor
  · intro v i _
    have r := congrFun v (rep i)
    have t := now (normal h (e ++ rep i))
    rw [initial,reps] at t
    exact r.symm.trans t
  · intro v
    funext t
    change f (e ++ t) = f t
    have a := now (normal h (e ++ t))
    rw [initial] at a
    refine a.trans (Eq.trans ?_ (now (normal h t)).symm)
    by_cases j : (idx t).val < 9
    · exact (v _ j).symm
    · rw [(fixed _).mpr (Nat.le_of_not_gt j)]
theorem sharp : ¬ R idx ∧ idx ([true,false,true,false] ++ e) ≠ idx [true,false,true,false] := by
  refine ⟨?_,by decide +kernel⟩
  intro h
  exact (by decide +kernel : idx e ≠ idx []) (now ((root valid).mp h))

theorem afterLength (h : D f) (w : W) (n : 5 ≤ w.length) :
    F f (w ++ e) = F f w := by
  match w with
  | a::b::c::d::j::s => exact alwaysAfterFive h a b c d j s
  | [] | [_] | [_,_] | [_,_,_] | [_,_,_,_] => simp at n

theorem positiveReturn (h : D f) : R f ↔ ∃ w : W, 0 < w.length ∧ F f w = F f [] := by
  constructor
  · intro r
    exact ⟨e,by decide,(root h).mp r⟩
  · rintro ⟨w,n,t⟩
    have twice : F f (w ++ w) = F f [] := (right t w).trans t
    have four : F f ((w ++ w) ++ (w ++ w)) = F f [] :=
      (right twice (w ++ w)).trans twice
    have five := (right t ((w ++ w) ++ (w ++ w))).trans four
    have fixedFive := afterLength h (w ++ ((w ++ w) ++ (w ++ w))) (by
      simp only [List.length_append]; omega)
    exact (root h).mpr ((right five e).symm.trans (fixedFive.trans five))

theorem getCore (i : I) : 9 ≤ (core i).val := by
  have all : ∀ j, 9 ≤ (core j).val := by decide +kernel
  exact all i
theorem sameTail (u v : I) (a : Bool) (hu : u = 7 ∨ u = 8 ∨ u = 13)
    (hv : v = 7 ∨ v = 8 ∨ v = 13) : step u a = step v a := by
  rcases hu with rfl|rfl|rfl <;> rcases hv with rfl|rfl|rfl <;> cases a <;> rfl

theorem merge (h : D f) (i j : I)
    (hi : i = 7 ∨ i = 8 ∨ i = 13) (hj : j = 7 ∨ j = 8 ∨ j = 13)
    (eq : f (rep i) = f (rep j)) : F f (rep i) = F f (rep j) := by
  funext t
  cases t with
  | nil => simpa only [F,List.append_nil] using eq
  | cons a t =>
    unfold F
    apply now
    apply same h
    rw [splits,splits,reps,reps]
    change run (step i a) t = run (step j a) t
    rw [sameTail i j a hi hj]

end CommonOnly
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms CommonOnly.right
#print axioms CommonOnly.now
#print axioms CommonOnly.localSteps
#print axioms CommonOnly.join
#print axioms CommonOnly.splits
#print axioms CommonOnly.reps
#print axioms CommonOnly.valid
#print axioms CommonOnly.reduce
#print axioms CommonOnly.normal
#print axioms CommonOnly.same
#print axioms CommonOnly.universal
#print axioms CommonOnly.binarySeparation
#print axioms CommonOnly.fixed
#print axioms CommonOnly.commuteStep
#print axioms CommonOnly.commute
#print axioms CommonOnly.initial
#print axioms CommonOnly.rightCore
#print axioms CommonOnly.byFive
#print axioms CommonOnly.alwaysAfterFive
#print axioms CommonOnly.root
#print axioms CommonOnly.nine_iff
#print axioms CommonOnly.sharp
#print axioms CommonOnly.afterLength
#print axioms CommonOnly.positiveReturn
#print axioms CommonOnly.getCore
#print axioms CommonOnly.sameTail
#print axioms CommonOnly.merge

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

#print axioms AgainQ.made
#print axioms Track.cold
#print axioms Obelisk.recovery_iff_constant_on_fibres
