import Obelisk
import Cut
import ClosedLoop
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

namespace EncounterOrigin
open Obelisk.Readings.MixedWrites.Persistent
open Encounter Encounter.Weave Encounter.Export Encounter.Composition
open Pulse AgainQ
open BoundaryFoundation
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 10000

structure Seed where
  p : Trial
  i : State
  aux : H
  f : Frame
  ready : Ready p f
  k : Kit
  free : Blank k
  flag : H
  cold : flag.1=0
  bank : Bank

def zeroH : H := (0,0)
def exampleSeed : Seed :=
  ⟨⟨(1,2),by decide⟩,(0,0,0,0),zeroH,(zeroH,zeroH),by unfold Ready; decide +kernel,
    ⟨zeroH,zeroH,zeroH,zeroH,zeroH,zeroH,⟨zeroH,zeroH,zeroH,zeroH⟩⟩,
    by repeat' constructor,
    zeroH,rfl,(zeroH,zeroH)⟩
def pair (d : Seed) := get d.p d.i d.aux d.f
theorem lit (d : Seed) : Lit (pair d).1.1 (pair d).2.1 :=
  (made d.p d.i d.aux d.f d.ready).1
def second (d : Seed) : Trial :=
  ⟨((pair d).1.1,(pair d).2.1),(lit d).1,(lit d).2.1⟩
def mirror (d : Seed) : Trial :=
  ⟨(d.p.val.2,d.p.val.1),d.p.property.2,d.p.property.1⟩
def contrast (p : Trial) := xor p.val.1 p.val.2
theorem unequal (p : Trial) : contrast p ≠ 0 ↔ p.val.1 ≠ p.val.2 :=
  (by decide +kernel : ∀ a b : V, xor a b ≠ 0 ↔ a ≠ b) _ _
theorem madeApart (d : Seed) : Apart d.p (second d) := by
  refine ⟨(unequal d.p).mpr d.ready.1,(unequal (second d)).mpr (lit d).2.2,?_⟩
  have v := (made d.p d.i d.aux d.f d.ready).2
  change F (second d).val.1 (second d).val.2=d.p.val.2 at v
  have c : contrast (second d)=d.p.val.2 := by
    rw [F,ite_eq_right (not_or.mpr (second d).property),ite_eq_right (show (second d).val.1≠(second d).val.2 from (lit d).2.2)] at v
    exact v
  change contrast d.p ≠ contrast (second d)
  rw [c];exact (by decide +kernel : ∀ x y : V, x ≠ 0 → xor x y ≠ y) _ _ d.p.property.1
theorem mirrored (d : Seed) :
    mirror d ≠ d.p ∧ (mirror d).val.1≠(mirror d).val.2 ∧ contrast (mirror d)=contrast d.p := by
  refine ⟨fun u => d.ready.1 (congrArg (fun p : Trial => p.val.1) u.symm),d.ready.1.symm,?_⟩
  exact (by decide +kernel : ∀ x y : V, xor x y=xor y x) _ _

def act (p : Trial) := block p.val.1 p.val.2
theorem sq (p : Trial) (h : p.val.1≠p.val.2) (s : Bank) : act p (act p s) = sign s :=
  square _ _ h s
theorem parallel (p r : Trial) (h : contrast p=contrast r) (s : Bank) :
    act r (act p s) = act p (act r s) := by
  have b : ∀ x y z : V, xor (xor x y) z=xor (xor x z) y := by decide +kernel
  have a : ∀ x y z t : V, xor (xor (xor x y) t) z=xor (xor (xor x z) t) y := by decide +kernel
  unfold contrast at h
  simp only [act,block,shift,Obelisk.Readings.MixedWrites.BoundaryTransport.join,h]
  exact Prod.ext (Prod.ext rfl (b _ _ _)) (Prod.ext rfl (congrArg (fun x : V => xor x _) (a _ _ _ _)))
theorem alternating (p r : Trial) (hp : p.val.1≠p.val.2) (hr : r.val.1≠r.val.2)
    (s : Bank) : act r (act p (act r (act p s))) =
    if contrast p=contrast r then s else sign s := by
  split
  next h =>
    rw [parallel p r h s,sq _ hp]
    change block _ _ (sign (act r s))=_
    rw [silent]
    change sign (act r (act r s))=_
    rw [sq _ hr,(Composition.live s).2]
  next h =>
    have sw : act r (act p s)=sign (act p (act r s)) :=
      exchange _ _ _ _ ((unequal p).mpr hp) ((unequal r).mpr hr) h s
    have central (t : Trial) (z : Bank) : act t (sign z)=sign (act t z) := silent _ _ _
    rw [sw,central,central,sq _ hp,central,sq _ hr,(Composition.live s).2]

def letters (d : Seed) (r : Trial) (w : W) : Compile.Word :=
  w.map fun c => if c then r else d.p
def run (d : Seed) (r : Trial) (w : W) := Compile.walk (letters d r w) d.bank
def state (d : Seed) (r : Trial) (w : W) :=
  Track.play (pair d).1 (pair d).2 d.i d.aux (letters d r w) (d.bank,d.k,d.flag)
def signal (d : Seed) (r : Trial) (w : W) := (state d r w).2.2.1
theorem stateEq (d : Seed) (r : Trial) (w : W) :
    state d r w=(run d r w,d.k,Track.code (pair d).1 (pair d).2
      (Track.offsetBit (pair d).1 (pair d).2 d.bank) d.flag.2 (run d r w)) :=
  Track.cold _ _ _ (lit d) d.free _ d.cold _ _ _ _
theorem same (d : Seed) (r : Trial) {u v : W} (h : run d r u=run d r v) :
    Future (signal d r) u=Future (signal d r) v := by
  funext w
  have e : run d r (u++w)=run d r (v++w) := by
    unfold run letters at *
    rw [List.map_append,List.map_append,Compile.cat,Compile.cat,h]
  simp only [Future,signal,stateEq,e]
theorem bump (d : Seed) (r : Trial) (w : W) :
    run d r (w++[false,false])=sign (run d r w) := by
  unfold run letters
  rw [List.map_append,Compile.cat]
  exact sq d.p d.ready.1 _
theorem visible (d : Seed) (r : Trial) :
    signal d r [] ≠ signal d r [false,false] := by
  have b := bump d r []
  change run d r [false,false]=sign d.bank at b
  have v := reports (pair d).1 (pair d).2 d.bank [] (letters d r [false,false]) b
  have a : report (pair d).1 (pair d).2 d.bank []=false := by
    simp [AgainQ.report,Compile.walk]
  rw [a] at v
  have iden (w : W) : signal d r w =
      color (pair d).1.1 (report (pair d).1 (pair d).2 d.bank (letters d r w)) := by
    unfold signal; rw [stateEq];rfl
  rw [iden,iden,v,show letters d r []=[] from rfl,a]
  exact (lit d).1.symm
end EncounterOrigin
#print axioms EncounterOrigin.lit
#print axioms EncounterOrigin.unequal
#print axioms EncounterOrigin.madeApart
#print axioms EncounterOrigin.mirrored
#print axioms EncounterOrigin.sq
#print axioms EncounterOrigin.parallel
#print axioms EncounterOrigin.alternating
#print axioms EncounterOrigin.stateEq
#print axioms EncounterOrigin.same
#print axioms EncounterOrigin.bump
#print axioms EncounterOrigin.visible

namespace EncounterOrigin
open Obelisk.Readings.MixedWrites.Persistent
open Encounter Encounter.Weave Encounter.Export Encounter.Composition
open Pulse AgainQ BoundaryFoundation
set_option autoImplicit false
set_option maxHeartbeats 1200000
set_option maxRecDepth 8000

theorem fourth (d : Seed) (r : Trial) (w : W) :
    state d r ([false,false,false,false]++w)=state d r w := by
  rw [stateEq,stateEq]
  have e : run d r ([false,false,false,false]++w)=run d r w := by
    unfold run letters
    rw [List.map_append,Compile.cat]
    change Compile.walk _ (Compile.walk [d.p,d.p,d.p,d.p] d.bank)=_
    rw [Compile.four]
  rw [e]
theorem reset (d : Seed) (r : Trial) : BoundaryFoundation.Return (signal d r) := by
  refine ⟨[false,false],?_⟩
  funext w
  exact congrArg (fun z : Track.TraceState => z.2.2.1) (fourth d r w)

theorem comparison (d : Seed) (r : Trial) (hr : r.val.1≠r.val.2) :
    Doubles (signal d r) ↔ contrast d.p ≠ contrast r := by
  constructor
  · intro k e
    have a := (k []).2
    have b : run d r [false,true,false,true] = d.bank :=
      (alternating _ _ d.ready.1 hr d.bank).trans (ite_eq_left e)
    have c : Future (signal d r) [false,true,false,true]=Future (signal d r) [] :=
      same d r b
    exact visible d r (now (a.trans c)).symm
  · intro h w
    constructor
    · apply same
      rw [bump]
      unfold run letters
      rw [List.map_append,Compile.cat]
      exact (sq r hr _).symm
    · apply same
      rw [bump]
      unfold run letters
      rw [List.map_append,Compile.cat]
      exact ((alternating d.p r d.ready.1 hr _).trans (ite_eq_right h)).symm

theorem derived (d : Seed) : Exact (signal d (second d)) := by
  apply triangle.mpr
  exact ⟨(comparison _ _ (lit d).2.2).mpr (madeApart d).2.2,reset _ _,
    fun h => visible d _ (now h)⟩
theorem reversed (d : Seed) : ¬ Doubles (signal d (mirror d)) := by
  intro h
  exact (comparison _ _ (mirrored d).2.1).mp h (mirrored d).2.2.symm

def Reads {X Y Z : Type} (read : X → Y) (want : X → Z) :=
  ∃ dec : {y // ∃ x, read x=y} → Z, ∀ x, dec ⟨read x,x,rfl⟩ = want x
def two (d : Seed) (b : Bool) := if b then second d else mirror d
def trialD (d : Seed) (b : Bool) := Doubles (signal d (two d b))
theorem alternative (d : Seed) (b : Bool) : trialD d b ↔ b=true := by
  cases b
  · exact iff_of_false (reversed d) (by decide)
  · exact iff_of_true (triangle.mp (derived d)).1 rfl
theorem routeCost (d : Seed) {Y : Type} (tag : Bool → Y) :
    Reads (fun b => (d, tag b)) (trialD d) ↔ tag false ≠ tag true := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro k eq
    have q := k false true (Prod.ext rfl eq)
    exact (reversed d) (Eq.mpr q ((alternative d true).mpr rfl))
  · intro u b c eq
    have j := (Prod.mk.inj eq).2
    have v : b=c := by
      cases b <;> cases c
      · rfl
      · exact (u j).elim
      · exact (u j.symm).elim
      · rfl
    rw [v]
end EncounterOrigin
#print axioms EncounterOrigin.fourth
#print axioms EncounterOrigin.reset
#print axioms EncounterOrigin.comparison
#print axioms EncounterOrigin.derived
#print axioms EncounterOrigin.reversed
#print axioms EncounterOrigin.alternative
#print axioms EncounterOrigin.routeCost

namespace Workshop
open EncounterOrigin BoundaryFoundation
open Obelisk.Readings.MixedWrites.Persistent
open Encounter Encounter.Weave AgainQ
set_option autoImplicit false
set_option maxHeartbeats 2000000
set_option maxRecDepth 10000

-- Each command has one choice when the visible frame is vacant and
-- one when it is populated. True leaves the frame on the borrowed sites.
structure Rule where
  a0 : Bool
  a1 : Bool
  b0 : Bool
  b1 : Bool

def policy (r : Rule) (old command : Bool) : Bool :=
  if command then if old then r.b1 else r.b0 else if old then r.a1 else r.a0
def status (r : Rule) (w : W) := w.foldl (policy r) false
def held (d : Seed) (b : Bool) : Frame := if b then pair d else d.f
def occupied (z : Frame) : Bool := decide (z.1.1≠0)
theorem readHeld (d : Seed) (b : Bool) : occupied (held d b)=b := by
  cases b
  · simp [held,occupied,d.ready.2.1]
  · simp [held,occupied,(lit d).1]

def load (d : Seed) (t : Frame) := if occupied t then t else get d.p d.i d.aux t
theorem reload (d : Seed) (b : Bool) : load d (held d b)=pair d := by
  rw [load,readHeld];cases b <;> rfl
def emit (d : Seed) (t : Frame) : Trial :=
  if h : t.1.1≠0 ∧ t.2.1≠0 then ⟨(t.1.1,t.2.1),h⟩ else d.p
theorem fromSites (d : Seed) : emit d (pair d) = second d := by
  simp only [emit,dite_eq_left (show (pair d).1.1≠0 ∧ (pair d).2.1≠0 from
    ⟨(lit d).1,(lit d).2.1⟩)];rfl

abbrev Machine := Frame × Track.TraceState
def advance (d : Seed) (r : Rule) (z : Machine) (c : Bool) : Machine :=
  let t := load d z.1
  let p := if c then emit d t else d.p
  let output := Track.step t.1 t.2 d.i d.aux z.2 p
  (if policy r (occupied z.1) c then t else drop d.p d.i d.aux t,output)
def initial (d : Seed) : Machine := (d.f,d.bank,d.k,d.flag)
def physical (d : Seed) (r : Rule) (w : W) := w.foldl (advance d r) (initial d)
def read (d : Seed) (r : Rule) (w : W) :=
  (occupied (physical d r w).1,(physical d r w).2.2.2.1)

theorem realization (d : Seed) (r : Rule) (w : W) :
    physical d r w=(held d (status r w),state d (second d) w) := by
  induction w using List.reverseRecOn with
  | nil => rfl
  | append_singleton u c h =>
    have k : physical d r (u++[c])=advance d r (physical d r u) c := by
      simp only [physical,List.foldl_append,List.foldl_cons,List.foldl_nil]
    have j : drop d.p d.i d.aux (pair d)=d.f := giveBack _ _ _ _
    rw [k,h]
    simp only [advance,readHeld,reload,fromSites,j]
    apply Prod.ext
    · simp only [status,List.foldl_append,List.foldl_cons,List.foldl_nil,held];rfl
    · simp only [state,Track.play,letters,List.map_append,List.foldl_append,
        List.map_cons,List.map_nil,List.foldl_cons,List.foldl_nil]
theorem observed (d : Seed) (r : Rule) (w : W) :
    read d r w=(status r w,signal d (second d) w) := by
  simp only [read,realization,readHeld,signal]

theorem split (d : Seed) (r : Rule) (u v : W) :
    Future (read d r) u=Future (read d r) v ↔ status r u=status r v ∧ code u=code v := by
  constructor
  · intro h
    have j := now h
    rw [observed,observed] at j
    refine ⟨(Prod.mk.inj j).1,(derived d _ _).mp ?_⟩
    funext t
    have x := congrFun h t
    simp only [Future,observed] at x
    exact (Prod.mk.inj x).2
  · rintro ⟨h,w⟩
    funext t
    have z : status r (u++t)=status r (v++t) := by
      unfold status at *
      rw [List.foldl_append,List.foldl_append,h]
    exact (observed _ _ _).trans ((Prod.ext z (congrFun ((derived d _ _).mpr w) t)).trans
      (observed _ _ _).symm)
end Workshop
#print axioms Workshop.readHeld
#print axioms Workshop.reload
#print axioms Workshop.fromSites
#print axioms Workshop.realization
#print axioms Workshop.observed
#print axioms Workshop.split

namespace Workshop
open EncounterOrigin BoundaryFoundation
open CommonOnly (aa bb abab e)
set_option autoImplicit false
set_option maxHeartbeats 2000000

def retain : Rule := ⟨true,true,true,true⟩
def release : Rule := ⟨false,false,false,false⟩
def Stable (r : Rule) : Prop :=
  (r.a0=false ∧ r.b0=false) ∨ (r.a0≠r.a1 ∧ r.b0≠r.b1)
def test (r : Rule) (b : Bool) : Prop :=
  aa.foldl (policy r) b = bb.foldl (policy r) b ∧
  aa.foldl (policy r) b = abab.foldl (policy r) b
def Escapes {X : Type} (f : W → X) : Prop :=
  ∀ w : W, 0 < w.length → Future f w ≠ Future f []
def Goal (d : Seed) (r : Rule) := Doubles (read d r) ∧ Escapes (read d r)

theorem atPrefix (d : Seed) (r : Rule) (w : W) :
    (Future (read d r) (w++aa)=Future (read d r) (w++bb) ∧
     Future (read d r) (w++aa)=Future (read d r) (w++abab)) ↔ test r (status r w) := by
  have h := (triangle.mp (derived d)).1 w
  have hb : code (w++aa)=code (w++bb) := (derived d _ _).mp h.1
  have ht : code (w++aa)=code (w++abab) := (derived d _ _).mp h.2
  rw [Workshop.split,Workshop.split,←hb,←ht]
  simp only [and_true,status,List.foldl_append]
  rfl

theorem vacant (r : Rule) (h : r.a0=false ∧ r.b0=false) (w : W) :
    status r w=false := by
  induction w with
  | nil => rfl
  | cons c w ih =>
    have k : policy r false c=false := by cases c <;> simp [policy,h]
    exact (congrArg (w.foldl (policy r)) k).trans ih

theorem switches (r : Rule) :
    (test r false ∧ test r (policy r false false) ∧ test r (policy r false true)) ↔
      Stable r ∨ r=retain := by
  rcases r with ⟨a,b,c,f⟩
  cases a <;> cases b <;> cases c <;> cases f <;>
    simp [test,aa,bb,abab,policy,Stable,retain]
theorem criteria (d : Seed) (r : Rule) :
    Doubles (read d r) ↔ Stable r ∨ r=retain := by
  constructor
  · intro h
    exact (switches r).mp ⟨(atPrefix d r []).mp (h []),
      (atPrefix d r [false]).mp (h _),(atPrefix d r [true]).mp (h _)⟩
  · intro h w
    apply (atPrefix d r w).mpr
    have q := (switches r).mpr h
    cases k : status r w
    · exact q.1
    · by_cases a : r.a0=true
      · simpa only [policy, Bool.false_eq_true,ite_false,a] using q.2.1
      by_cases b : r.b0=true
      · simpa only [policy, Bool.false_eq_true,ite_false,ite_true,b] using q.2.2
      have n := vacant r ⟨Bool.eq_false_iff.mpr a,Bool.eq_false_iff.mpr b⟩ w
      exact (Bool.false_ne_true (n.symm.trans k)).elim

theorem restored (r : Rule) (h : Stable r) : status r e=false := by
  rcases h with h|h
  · exact vacant r h e
  · rcases r with ⟨a,b,c,f⟩
    cases a <;> cases b <;> simp [e,status,policy] at h ⊢

theorem cyclic (d : Seed) (r : Rule) (h : Stable r) : Exact (read d r) := by
  apply triangle.mpr
  refine ⟨(criteria _ _).mpr (.inl h),⟨aa,?_⟩,fun eq => ?_⟩
  · exact (Workshop.split _ _ _ _).mpr ⟨restored _ h, by decide +kernel⟩
  · exact (by decide +kernel : code []≠code aa) ((Workshop.split _ _ _ _).mp eq).2

theorem stays (r : Rule) (ha : r.a1=true) (hb : r.b1=true) (w : W) :
    w.foldl (policy r) true=true := by
  induction w with
  | nil => rfl
  | cons c w ih =>
    have y : policy r true c=true := by cases c <;> simp [policy,ha,hb]
    exact (congrArg (w.foldl (policy r)) y).trans ih
theorem full (c : Bool) (w : W) : status retain (c::w)=true := by
  cases c <;> exact stays retain rfl rfl w
theorem origin (d : Seed) (r : Rule) : Goal d r ↔ r=retain := by
  constructor
  · rintro ⟨h,k⟩
    rcases (criteria _ _).mp h with v|v
    · exact (k e (by decide) ((cyclic d r v e []).mpr (by decide +kernel))).elim
    · exact v
  · rintro rfl
    refine ⟨(criteria _ _).mpr (.inr rfl),?_⟩
    rintro (_|⟨c,w⟩) n eq
    · exact (Nat.lt_irrefl 0 n).elim
    · exact (by decide : true ≠ false) ((full c w).symm.trans ((Workshop.split _ _ _ _).mp eq).1)

theorem twoDoubles (d : Seed) (r : Rule) :
    Goal d r ↔ status r aa=true ∧ status r bb=true := by
  rw [origin]
  rcases r with ⟨a,b,c,f⟩
  cases a <;> cases b <;> cases c <;> cases f <;>
    simp [status,aa,bb,policy,retain]
end Workshop

namespace Workshop
open EncounterOrigin BoundaryFoundation
open CommonOnly (aa bb e)
set_option autoImplicit false
theorem escapeAlone (d : Seed) (r : Rule) :
    Escapes (read d r) ↔ r=retain := by
  refine ⟨fun k => (origin d r).mp ((twoDoubles d r).mpr ⟨?_,?_⟩),
    fun q => ((origin d r).mpr q).2⟩
  · by_contra n
    have h := Bool.eq_false_iff.mpr n
    apply k e (by decide)
    apply (Workshop.split _ _ _ _).mpr
    refine ⟨?_,by decide +kernel⟩
    change status r (aa++aa)=false
    unfold status at *
    rw [List.foldl_append,h];exact h
  · by_contra n
    have h := Bool.eq_false_iff.mpr n
    apply k (bb++bb) (by decide)
    apply (Workshop.split _ _ _ _).mpr
    refine ⟨?_,by decide +kernel⟩
    change status r (bb++bb)=false
    unfold status at *
    rw [List.foldl_append,h];exact h

theorem cleanReturn (d : Seed) (w : W) :
    physical d release (e++w)=physical d release w := by
  have h : release.a0=false ∧ release.b0=false := ⟨rfl,rfl⟩
  rw [realization,realization,vacant release h,vacant release h,fourth]
theorem sameWork (d : Seed) (r s : Rule) (w : W) :
    (physical d r w).2=(physical d s w).2 := by rw [realization,realization]
end Workshop
#print axioms Workshop.atPrefix
#print axioms Workshop.vacant
#print axioms Workshop.switches
#print axioms Workshop.criteria
#print axioms Workshop.restored
#print axioms Workshop.cyclic
#print axioms Workshop.stays
#print axioms Workshop.full
#print axioms Workshop.origin
#print axioms Workshop.twoDoubles
#print axioms Workshop.escapeAlone
#print axioms Workshop.cleanReturn
#print axioms Workshop.sameWork

namespace Workshop
open EncounterOrigin BoundaryFoundation
open CommonOnly (aa bb e)
open ObeliskV6.Bridges.QuaternionClass (Q)
set_option autoImplicit false
set_option maxHeartbeats 260000

-- One opening, including every possible subsequent experiment.
def shadow (c : Bool) : Rule := if c then ⟨false,true,true,true⟩ else ⟨true,true,false,true⟩
def branch (d : Seed) (c : Bool) (r : Rule) :=
  (physical d r [],fun w : W => physical d r (c::w))
theorem shadowEq (d : Seed) (c : Bool) : branch d c retain=branch d c (shadow c) := by
  apply Prod.ext
  · rfl
  · funext t
    change physical d retain (c::t) = physical d (shadow c) (c::t)
    have h : status (shadow c) (c::t)=true := by
      cases c
      · exact stays (shadow false) rfl rfl t
      · exact stays (shadow true) rfl rfl t
    rw [realization,realization,full,h]
theorem oneOpening (d : Seed) (c : Bool) :
    ¬ Reads (branch d c) (Goal d) := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have k := h retain (shadow c) (shadowEq d c)
  have hr : Goal d retain := (origin _ _).mpr rfl
  rw [k,origin] at hr
  cases c <;> simp [shadow,retain] at hr

def stops (d : Seed) (r : Rule) := ((read d r aa).1,(read d r bb).1)
theorem twoOpenings (d : Seed) : Reads (stops d) (Goal d) := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  intro r s eq
  simp only [stops,observed] at eq
  apply propext
  rw [twoDoubles,twoDoubles,(Prod.mk.inj eq).1,(Prod.mk.inj eq).2]

-- Forgetting the opening is an actual collision of the whole routed state.
theorem coalesce (d : Seed) (c : Bool) (w : W) :
    physical d retain (e++(c::w)) = physical d retain (c::w) := by
  rw [realization,realization,fourth,full]
  exact Prod.ext (congrArg (held d) (full false (false::false::false::c::w))) rfl

def past (b : Bool) : W := if b then e else []
theorem repair (d : Seed) (c : Bool) {Y : Type} (tag : Bool → Y) :
    Reads (fun b => ((fun t : W => physical d retain (past b ++ (c::t))),tag b))
      (fun b => Future (read d retain) (past b)) ↔ tag false ≠ tag true := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h k
    have q := h false true
    simp only [past,Bool.false_eq_true,ite_false,ite_true,List.nil_append,coalesce,k] at q
    exact ((origin d retain).mpr rfl).2 e (by decide) (q trivial).symm
  · intro h u v eq
    have j := (Prod.mk.inj eq).2
    have z : u=v := by
      cases u <;> cases v
      · rfl
      · exact (h j).elim
      · exact (h j.symm).elim
      · rfl
    rw [z]

def idx9 : W → Option Q
| [] => none
| c::w => some (code (c::w))
def sample : Option Q → W
| none => []
| some i => rep i
theorem onto (i : Option Q) : idx9 (sample i)=i := by
  cases i with
  | none => rfl
  | some i => exact (by decide +kernel : ∀ j : Q, idx9 (rep j)=some j) i

theorem nine (d : Seed) (u v : W) :
    Future (read d retain) u=Future (read d retain) v ↔ idx9 u=idx9 v := by
  rw [Workshop.split]
  have h : status retain []=false := rfl
  cases u <;> cases v <;> simp [idx9,h,full]
theorem nineCost (d : Seed) {Y : Type} (tag : W → Y) :
    Reads tag (Future (read d retain)) ↔ ∀ u v, tag u=tag v → idx9 u=idx9 v := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  simp only [nine]
theorem nineEnough (d : Seed) : Reads idx9 (Future (read d retain)) := by
  rw [nineCost];exact fun _ _ h => h
theorem nineNeeded (d : Seed) {Y : Type} (tag : W → Y)
    (h : Reads tag (Future (read d retain))) : Function.Injective (tag ∘ sample) := by
  intro i j eq
  simpa only [onto] using (nineCost d tag).mp h _ _ (show tag (sample i)=tag (sample j) from eq)
end Workshop
#print axioms Workshop.shadowEq
#print axioms Workshop.oneOpening
#print axioms Workshop.twoOpenings
#print axioms Workshop.coalesce
#print axioms Workshop.repair
#print axioms Workshop.onto
#print axioms Workshop.nine
#print axioms Workshop.nineCost
#print axioms Workshop.nineEnough
#print axioms Workshop.nineNeeded

namespace OriginInterval
open EncounterOrigin BoundaryFoundation Workshop
open CommonOnly (aa bb abab e idx)
set_option autoImplicit false
set_option maxHeartbeats 1800000
variable {X : Type} {f : W → X}

def afterE (f : W → X) (w : W) := f (e++w)
def Pulse (f : W → X) := Future f e ≠ Future f (e++aa)
def Regime (f : W → X) := Doubles f ∧ Escapes f ∧ Pulse f

theorem reassociate (w : W) :
    Future (afterE f) w=Future f (e++w) := by
  funext t
  simp only [afterE,Future,List.append_assoc]

theorem project (h : Doubles f) (u : W) :
    Future (afterE f) u=Future f (u++e) := by
  rw [reassociate]
  exact CommonOnly.same h ((CommonOnly.initial u).trans (CommonOnly.rightCore u).symm)

theorem closed (h : Doubles f) : Pulse f ↔ Exact (afterE f) := by
  have v : Live (afterE f) ↔ Pulse f := by
    unfold Live Pulse
    rw [reassociate,reassociate,List.append_nil]
  constructor
  · intro p
    apply triangle.mpr
    refine ⟨?_,⟨aa,?_⟩,v.mpr p⟩
    · intro w
      simp only [reassociate,← List.append_assoc]
      exact h (e++w)
    · rw [reassociate,reassociate]
      exact CommonOnly.same h (by decide +kernel)
  · intro k
    exact v.mp (triangle.mp k).2.2

theorem early (h : Doubles f) : Reads idx (Future f) :=
  (Obelisk.recovery_iff_constant_on_fibres _ _).mpr (fun _ _ eq => CommonOnly.same h eq)

theorem late (h : Regime f) : Reads (Future f) idx9 := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  intro u v eq
  have cc : code u=code v := by
    apply ((closed h.1).mp h.2.2 _ _).mp
    rw [project h.1,project h.1]
    exact BoundaryFoundation.right eq e
  cases u <;> cases v
  · rfl
  · rename_i c w
    exact (h.2.1 (c::w) (Nat.succ_pos _) eq.symm).elim
  · rename_i c w
    exact (h.2.1 (c::w) (Nat.succ_pos _) eq).elim
  · exact congrArg some cc

theorem interval : Regime f ↔ Reads idx (Future f) ∧ Reads (Future f) idx9 := by
  constructor
  · exact fun h => ⟨early h.1,late h⟩
  · simp only [Reads,Obelisk.recovery_iff_constant_on_fibres]
    rintro ⟨a,b⟩
    refine ⟨?_,?_,fun eq => (by decide +kernel : idx9 e≠idx9 (e++aa)) (b _ _ eq)⟩
    · intro w
      have q := CommonOnly.valid w
      exact ⟨a _ _ (CommonOnly.now q.1),a _ _ (CommonOnly.now q.2)⟩
    · rintro (_|⟨c,w⟩) n eq
      · exact (Nat.lt_irrefl 0 n).elim
      · exact (by simp [idx9] : idx9 (c::w) ≠ idx9 []) (b _ _ eq)

theorem unavoidable (h : Regime f) {Y : Type} (tag : W → Y)
    (k : Reads tag (Future f)) : Function.Injective (tag ∘ sample) := by
  have a := late h
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at k a
  intro i j eq
  simpa only [onto] using a _ _ (k (sample i) (sample j) eq)

theorem mature (h : Regime f) (u v : W) (a : 5 ≤ u.length) (b : 5 ≤ v.length) :
    Future f u=Future f v ↔ code u=code v := by
  have j := (closed h.1).mp h.2.2 u v
  rw [project h.1,project h.1] at j
  rw [show Future f (u++e)=Future f u from CommonOnly.afterLength h.1 _ a,
    show Future f (v++e)=Future f v from CommonOnly.afterLength h.1 _ b] at j
  exact j

theorem realizes (d : Seed) : Regime (read d retain) := by
  have g := (origin d retain).mpr rfl
  exact ⟨g.1,g.2,fun eq => (by decide +kernel : idx9 e ≠ idx9 (e++aa))
    ((nine d _ _).mp eq)⟩
end OriginInterval
#print axioms OriginInterval.reassociate
#print axioms OriginInterval.project
#print axioms OriginInterval.closed
#print axioms OriginInterval.early
#print axioms OriginInterval.late
#print axioms OriginInterval.interval
#print axioms OriginInterval.unavoidable
#print axioms OriginInterval.mature
#print axioms OriginInterval.realizes

namespace Catalog
open EncounterOrigin BoundaryFoundation Workshop OriginInterval
open CommonOnly (I idx step)
set_option autoImplicit false
set_option maxHeartbeats 2000000
variable {X Y : Type} {f : W → X}
abbrev word := CommonOnly.rep
def level (i : I) := idx9 (word i)
def row (f : W → X) (i : I) := Future f (word i)
def RightStable (p : I → Y) :=
  ∀ i j, p i=p j → ∀ c, p (step i c)=p (step j c)
def Refines (p : I → Y) := ∀ i j, p i=p j → level i=level j
def tableRead (p : I → Y) (u : W) := p (idx u)
theorem norm (h : Doubles f) (w : W) : Future f w = row f (idx w) :=
  CommonOnly.normal h w
theorem compatible (h : Regime f) : RightStable (row f) ∧ Refines (row f) := by
  refine ⟨?_,?_⟩
  · intro i j eq c
    have e := BoundaryFoundation.right (show Future f (word i)=Future f (word j) from eq) [c]
    rw [norm h.1,norm h.1,CommonOnly.splits,CommonOnly.splits,CommonOnly.reps,CommonOnly.reps] at e
    exact e
  · have k := late h
    rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at k
    exact fun i j h => k (word i) (word j) h

theorem stepwise {p : I → Y} (h : RightStable p) (s : W) {i j : I} (eq : p i=p j) :
    p (CommonOnly.run i s)=p (CommonOnly.run j s) := by
  induction s generalizing i j with
  | nil => exact eq
  | cons c w ih => exact ih (h _ _ eq c)

theorem kernel {p : I → Y} (h : RightStable p) (u v : W) :
    Future (tableRead p) u=Future (tableRead p) v ↔ p (idx u)=p (idx v) := by
  refine ⟨fun e => BoundaryFoundation.now e, fun eq => ?_⟩
  funext t
  simp only [Future,tableRead,CommonOnly.splits]
  exact stepwise h t eq

theorem smaller (w : W) : idx9 w=level (idx w) := by
  have k := late (realizes exampleSeed)
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at k
  exact k w (word (idx w)) (norm (realizes exampleSeed).1 w)

theorem allowed {p : I → Y} (h : RightStable p) (k : Refines p) : Regime (tableRead p) := by
  rw [interval]
  simp only [Reads,Obelisk.recovery_iff_constant_on_fibres,kernel h]
  refine ⟨fun _ _ eq => congrArg p eq,?_⟩
  intro u v e
  exact (smaller u).trans ((k _ _ e).trans (smaller v).symm)
end Catalog
#print axioms Catalog.norm
#print axioms Catalog.compatible
#print axioms Catalog.stepwise
#print axioms Catalog.kernel
#print axioms Catalog.smaller
#print axioms Catalog.allowed

namespace Catalog
open EncounterOrigin BoundaryFoundation Workshop OriginInterval
open CommonOnly (I idx step)
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 24000
set_option synthInstance.maxSize 2000
variable {X Y : Type} {f : W → X}

-- This finite certificate is generated from the partition list.
-- The kernel checks admissibility, completeness and uniqueness.
def canon (n : Fin 28) (i : I) : I := match n.val with
  | 0 => i
  | 1 => (match i.val with | 8 => 7 | _ => i)
  | 2 => (match i.val with | 13 => 7 | _ => i)
  | 3 => (match i.val with | 13 => 8 | _ => i)
  | 4 => (match i.val with | 8 => 7 | 13 => 7 | _ => i)
  | 5 => (match i.val with | 11 => 5 | 13 => 8 | _ => i)
  | 6 => (match i.val with | 11 => 5 | 13 => 8 | 16 => 3 | _ => i)
  | 7 => (match i.val with | 8 => 7 | 11 => 5 | 13 => 7 | _ => i)
  | 8 => (match i.val with | 8 => 7 | 11 => 5 | 13 => 7 | 16 => 3 | _ => i)
  | 9 => (match i.val with | 6 => 1 | 8 => 7 | 11 => 5 | 13 => 7 | 16 => 3 | _ => i)
  | 10 => (match i.val with | 10 => 1 | 11 => 5 | 13 => 8 | 16 => 3 | _ => i)
  | 11 => (match i.val with | 8 => 7 | 10 => 1 | 11 => 5 | 13 => 7 | 16 => 3 | _ => i)
  | 12 => (match i.val with | 10 => 6 | 13 => 7 | _ => i)
  | 13 => (match i.val with | 8 => 7 | 10 => 6 | 13 => 7 | _ => i)
  | 14 => (match i.val with | 10 => 6 | 12 => 4 | 13 => 7 | _ => i)
  | 15 => (match i.val with | 8 => 7 | 10 => 6 | 12 => 4 | 13 => 7 | _ => i)
  | 16 => (match i.val with | 5 => 2 | 10 => 6 | 12 => 4 | 13 => 7 | _ => i)
  | 17 => (match i.val with | 5 => 2 | 8 => 7 | 10 => 6 | 12 => 4 | 13 => 7 | _ => i)
  | 18 => (match i.val with | 8 => 7 | 10 => 6 | 11 => 2 | 12 => 4 | 13 => 7 | _ => i)
  | 19 => (match i.val with | 8 => 7 | 10 => 6 | 11 => 5 | 13 => 7 | _ => i)
  | 20 => (match i.val with | 8 => 7 | 10 => 6 | 11 => 5 | 13 => 7 | 16 => 3 | _ => i)
  | 21 => (match i.val with | 8 => 7 | 10 => 6 | 11 => 5 | 12 => 4 | 13 => 7 | _ => i)
  | 22 => (match i.val with | 8 => 7 | 10 => 6 | 11 => 5 | 12 => 4 | 13 => 7 | 16 => 3 | _ => i)
  | 23 => (match i.val with | 5 => 2 | 8 => 7 | 10 => 6 | 11 => 2 | 12 => 4 | 13 => 7 | _ => i)
  | 24 => (match i.val with | 5 => 2 | 8 => 7 | 10 => 6 | 11 => 2 | 12 => 4 | 13 => 7 | 16 => 3 | _ => i)
  | 25 => (match i.val with | 6 => 1 | 8 => 7 | 10 => 1 | 11 => 5 | 13 => 7 | 16 => 3 | _ => i)
  | 26 => (match i.val with | 6 => 1 | 8 => 7 | 10 => 1 | 11 => 5 | 12 => 4 | 13 => 7 | 16 => 3 | _ => i)
  | _ => (match i.val with | 5 => 2 | 6 => 1 | 8 => 7 | 10 => 1 | 11 => 2 | 12 => 4 | 13 => 7 | 16 => 3 | _ => i)

theorem projections : ∀ n : Fin 28, ∀ i : I,
    level (canon n i)=level i ∧
    ∀ a, canon n (step (canon n i) a) = canon n (step i a) := by decide +kernel
theorem legitimate (n : Fin 28) : RightStable (canon n) ∧ Refines (canon n) := by
  constructor
  · intro i j eq c
    exact ((projections n i).2 c).symm.trans
      ((congrArg (fun x => canon n (step x c)) eq).trans ((projections n j).2 c))
  · intro i j eq
    exact (projections n i).1.symm.trans ((congrArg level eq).trans (projections n j).1)

def edges : List (I × I) := [(1,6), (1,10), (6,10), (2,5), (2,11), (5,11), (3,16), (4,12), (7,8), (7,13), (8,13)]
theorem coverPairs : ∀ i j : I, i=j ∨ level i≠level j ∨ (i,j) ∈ edges ∨ (j,i) ∈ edges :=
  by decide +kernel
def bits [DecidableEq Y] (p : I → Y) := edges.map fun z => decide (p z.1 = p z.2)
theorem separate : ∀ i j : Fin 28, bits (canon i)=bits (canon j) → i=j := by decide +kernel
abbrev tests (a b c d e f g h i j k : Bool) : Prop :=
  (a=true → i=true) ∧
  (a=true → g=true) ∧
  (b=true → k=true) ∧
  (b=true → g=true) ∧
  (c=true → j=true) ∧
  (d=true → h=true) ∧
  (e=true → h=true) ∧
  (e=true → k=true) ∧
  (f=true → k=true) ∧
  (g=true → f=true) ∧
  (h=true → c=true) ∧
  (a=true → b=true → c=true) ∧
  (a=true → c=true → b=true) ∧
  (b=true → c=true → a=true) ∧
  (d=true → e=true → f=true) ∧
  (d=true → f=true → e=true) ∧
  (e=true → f=true → d=true) ∧
  (i=true → j=true → k=true) ∧
  (i=true → k=true → j=true) ∧
  (j=true → k=true → i=true)
theorem listComplete : ∀ a b c d e f g h i j k : Bool, tests a b c d e f g h i j k →
    ∃ n : Fin 28, [a,b,c,d,e,f,g,h,i,j,k]=bits (canon n) := by unfold tests; decide +kernel

theorem classified [DecidableEq Y] {p : I → Y} (h : RightStable p) :
    ∃ n : Fin 28, bits p = bits (canon n) := by
  apply listComplete (decide (p 1=p 6)) (decide (p 1=p 10)) (decide (p 6=p 10)) (decide (p 2=p 5)) (decide (p 2=p 11)) (decide (p 5=p 11)) (decide (p 3=p 16)) (decide (p 4=p 12)) (decide (p 7=p 8)) (decide (p 7=p 13)) (decide (p 8=p 13))
  simp only [tests,decide_eq_true_eq]
  exact ⟨fun eq => (h 1 6 eq false).symm,
    fun eq => h 1 6 eq true,
    fun eq => h 1 10 eq false,
    fun eq => h 1 10 eq true,
    fun eq => h 6 10 eq false,
    fun eq => h 2 5 eq false,
    fun eq => h 2 11 eq false,
    fun eq => h 2 11 eq true,
    fun eq => h 5 11 eq true,
    fun eq => h 3 16 eq false,
    fun eq => h 4 12 eq true,
    fun u v => u.symm.trans v,
    fun u v => u.trans v,
    fun u v => u.trans v.symm,
    fun u v => u.symm.trans v,
    fun u v => u.trans v,
    fun u v => u.trans v.symm,
    fun u v => u.symm.trans v,
    fun u v => u.trans v,
    fun u v => u.trans v.symm⟩

theorem sameKernel [DecidableEq Y] {p : I → Y} (k : Refines p) (n : Fin 28)
    (h : bits p=bits (canon n)) (i j : I) : p i=p j ↔ canon n i=canon n j := by
  unfold bits at h
  rw [List.map_inj_left] at h
  have t (x y : I) (m : (x,y) ∈ edges) : p x=p y ↔ canon n x=canon n y := by
    have e : decide (p x=p y)=decide (canon n x=canon n y) := h _ m
    simpa only [decide_eq_true_eq] using (show decide (p x=p y)=true ↔ decide (canon n x=canon n y)=true by rw [e])
  rcases coverPairs i j with e|e|e|e
  · rw [e]
    simp
  · exact iff_of_false (fun a => e (k _ _ a)) (fun a => e ((legitimate n).2 _ _ a))
  · exact t _ _ e
  · rw [eq_comm,eq_comm (a := canon n i)]
    exact t _ _ e

def Fits (f : W → X) (n : Fin 28) : Prop :=
  ∀ u v, Future f u=Future f v ↔ canon n (idx u)=canon n (idx v)
theorem uniquePattern {m n : Fin 28} (h : Fits f m) (k : Fits f n) : m=n := by
  apply separate m n
  apply List.map_inj_left.mpr
  rintro ⟨x,y⟩ _
  have r := (h (word x) (word y)).symm.trans (k _ _)
  simp only [word,CommonOnly.reps] at r
  change decide (canon m x=canon m y)=decide (canon n x=canon n y)
  by_cases b : canon m x=canon m y
  · simp [b,r.mp b]
  · simp [b,mt r.mpr b]

theorem twentyEight : Regime f ↔ ∃! n, Fits f n := by
  classical
  constructor
  · intro h
    have v := compatible h
    obtain ⟨n,hn⟩ := classified v.1
    have t : Fits f n := by
      intro u w
      rw [norm h.1,norm h.1]
      exact sameKernel v.2 n hn _ _
    exact ⟨n,t,fun _ b => uniquePattern b t⟩
  · rintro ⟨n,t,_⟩
    have z := allowed (legitimate n).1 (legitimate n).2
    have j : ∀ u v, Future f u=Future f v ↔
        Future (tableRead (canon n)) u=Future (tableRead (canon n)) v :=
      fun u v => (t u v).trans (kernel (legitimate n).1 u v).symm
    simp only [Regime,Doubles,Escapes,OriginInterval.Pulse,Ne,j]
    exact z
theorem attained (n : Fin 28) : Regime (tableRead (canon n)) ∧ Fits (tableRead (canon n)) n :=
  ⟨allowed (legitimate n).1 (legitimate n).2,kernel (legitimate n).1⟩
end Catalog
#print axioms Catalog.projections
#print axioms Catalog.legitimate
#print axioms Catalog.coverPairs
#print axioms Catalog.separate
#print axioms Catalog.listComplete
#print axioms Catalog.classified
#print axioms Catalog.sameKernel
#print axioms Catalog.uniquePattern
#print axioms Catalog.twentyEight
#print axioms Catalog.attained

namespace Relational
open EncounterOrigin BoundaryFoundation Workshop OriginInterval
open CommonOnly (aa abab e I idx)
set_option autoImplicit false
set_option maxHeartbeats 3000000
variable {X : Type} {f : W → X}
abbrev baba : W := [true,false,true,false]
abbrev aaab : W := [false,false,false,true]
abbrev aaba : W := [false,false,true,false]
def Break (f : W → X) := Future f abab ≠ Future f baba
def Turn (f : W → X) := Future f aaab ≠ Future f aaba

theorem lost (h : Doubles f) {u v : W} (q : code u=code v)
    (j : Future f u ≠ Future f v) : Escapes f := by
  intro w k eq
  have r : BoundaryFoundation.Return f := (CommonOnly.positiveReturn h).mpr ⟨w,k,eq⟩
  have t := doubleWrap h r
  exact j (BoundaryFoundation.same t (returnIdle t r) q)
theorem afterOrder (h : Doubles f) : Turn f ↔ OriginInterval.Pulse f := by
  constructor
  · intro m eq
    have j := BoundaryFoundation.right eq [false,true]
    apply m
    exact (show Future f aaab=Future f ((e++aa)++[false,true]) from
        CommonOnly.same h (by decide +kernel)).trans
      (j.symm.trans (CommonOnly.same h (by decide +kernel)))
  · intro p eq
    have a : Future (afterE f) aaab=Future f aaab :=
      (reassociate _).trans (CommonOnly.same h (by decide +kernel))
    have b : Future (afterE f) aaba=Future f aaba :=
      (reassociate _).trans (CommonOnly.same h (by decide +kernel))
    exact (by decide +kernel : code aaab ≠ code aaba)
      (((closed h).mp p _ _).mp (a.trans (eq.trans b.symm)))

theorem twoTurns (h : Doubles f) (x : Break f) (y : Turn f) : Regime f :=
  ⟨h,lost h (u:=abab) (v:=baba) (by decide +kernel) x,(afterOrder h).mp y⟩
theorem simple (paint : I → Bool) : Doubles (paint ∘ idx) := by
  intro w
  have k := CommonOnly.valid w
  exact ⟨congrArg (fun u => paint ∘ u) k.1,congrArg (fun u => paint ∘ u) k.2⟩

def witness (w : W) := decide (idx w=7 ∨ idx w=12)
theorem exampleFour : Doubles witness ∧ witness abab≠witness baba ∧ witness aaab≠witness aaba :=
  ⟨simple (fun i => decide (i=7 ∨ i=12)),by decide +kernel,by decide +kernel⟩
theorem exampleWorks : Regime witness :=
  twoTurns exampleFour.1 (fun e => exampleFour.2.1 (BoundaryFoundation.now e))
    (fun e => exampleFour.2.2 (BoundaryFoundation.now e))

def mark (i : I) (w : W) := decide (idx w=i)
theorem shortLived (i : I) (k : i.val < 9) : ¬ OriginInterval.Pulse (mark i) := by
  have off (t : W) : mark i (e++t)=false := by
    apply decide_eq_false
    intro eq
    rw [CommonOnly.initial] at eq
    have z := CommonOnly.getCore (idx t)
    rw [eq] at z
    exact Nat.not_lt_of_ge z k
  intro h
  apply h
  funext s
  simp only [Future,List.append_assoc,off]

-- The adversarial bit differs immediately, even when the stated
-- distinction on the original device requires a later suffix.
theorem oneFails (h : Doubles f) (u v : W) (j : Future f u ≠ Future f v) :
    ∃ g : W → Bool, Doubles g ∧ g u≠g v ∧ ¬ Regime g := by
  by_cases q : code u=code v
  · have ij : idx u ≠ idx v := fun eq => j (CommonOnly.same h eq)
    have cc : CommonOnly.core (idx u) = CommonOnly.core (idx v) := by
      have t : OriginInterval.Pulse idx :=
        fun eq => (by decide +kernel : idx e ≠ idx (e++aa)) (CommonOnly.now eq)
      have a := ((closed CommonOnly.valid).mp t u v).mpr q
      have b := BoundaryFoundation.now a
      simpa only [afterE,CommonOnly.initial] using b
    by_cases m : (idx u).val<9
    · exact ⟨mark (idx u),simple (fun i => decide (i=idx u)),by simp [mark,Ne.symm ij],
        fun x => shortLived _ m x.2.2⟩
    · have l : (idx v).val < 9 := by
        by_contra z
        rw [(CommonOnly.fixed _).mpr (Nat.le_of_not_lt m),
            (CommonOnly.fixed _).mpr (Nat.le_of_not_lt z)] at cc
        exact ij cc
      exact ⟨mark (idx v),simple (fun i => decide (i=idx v)),by simp [mark,ij],
        fun x => shortLived _ l x.2.2⟩
  · let paint := fun i => decide (i=code u)
    refine ⟨paint ∘ code,?_,by simp [paint,Ne.symm q],?_⟩
    · intro p
      have z := (triangle.mp instance8).1 p
      exact ⟨congrArg (fun t => paint ∘ t) z.1,congrArg (fun t => paint ∘ t) z.2⟩
    · intro bad
      apply bad.2.1 e (by decide)
      exact congrArg (fun t => paint ∘ t) ((instance8 e []).mpr (by decide +kernel))

-- For a given length at most four, ignoring BABA, the quaternion code
-- already determines the universal row.
def key (n : Nat) (q : ObeliskV6.Bridges.QuaternionClass.Q) : I :=
  match n with
  | 0 => 0
  | 1 => if q=1 then 1 else 2
  | 2 => if q=4 then 8 else if q=3 then 3 else 4
  | 3 => if q=1 then 6 else if q=2 then 5 else if q=5 then 14 else 15
  | _ => if q=0 then 9 else if q=4 then 8 else if q=3 then 16 else 12
theorem low (u : W) (n : u.length≤4) :
    idx u = if u=baba then 7 else key u.length (code u) := by
  match u with
  | [] => rfl
  | [a] => cases a <;> decide +kernel
  | [a,b] => cases a <;> cases b <;> decide +kernel
  | [a,b,c] => cases a <;> cases b <;> cases c <;> decide +kernel
  | [a,b,c,d] => cases a <;> cases b <;> cases c <;> cases d <;> decide +kernel
  | _::_::_::_::_::_ => simp at n
theorem onlyFour (h : Doubles f) (u v : W) (n : u.length≤4) (m : u.length=v.length)
    (q : code u=code v) (j : Future f u ≠ Future f v) :
    (u=baba ∧ v=abab) ∨ (u=abab ∧ v=baba) := by
  have z : idx u ≠ idx v := fun e => j (CommonOnly.same h e)
  rw [low _ n,low _ (m ▸ n),m,q] at z
  have uniq (w : W) (h₄ : w.length=4) (t : code w=code baba) :
      w=baba ∨ w=abab := by
    match w with
    | [a,b,c,d] =>
      revert t
      cases a <;> cases b <;> cases c <;> cases d <;> decide +kernel
    | [] | [_] | [_,_] | [_,_,_] | _::_::_::_::_::_ => simp at h₄
  by_cases a : u=baba
  · subst u
    rcases uniq v m.symm q.symm with t|t
    · exact (j (by rw [t])).elim
    · exact .inl ⟨rfl,t⟩
  · by_cases b : v=baba
    · subst v
      exact .inr ⟨(uniq u m q).resolve_left a,rfl⟩
    · simp [a,b] at z

theorem absent (d : Seed) (r : Rule) (h : Doubles (read d r)) : ¬ Break (read d r) := by
  intro b
  have k := lost h (u := abab) (v := baba) (by decide +kernel) b
  have z := (escapeAlone d r).mp k
  subst r
  exact b ((nine d _ _).mpr (by decide +kernel))
end Relational
#print axioms Relational.lost
#print axioms Relational.afterOrder
#print axioms Relational.twoTurns
#print axioms Relational.simple
#print axioms Relational.exampleFour
#print axioms Relational.exampleWorks
#print axioms Relational.shortLived
#print axioms Relational.oneFails
#print axioms Relational.low
#print axioms Relational.onlyFour
#print axioms Relational.absent

namespace TestLaw
open EncounterOrigin BoundaryFoundation Workshop OriginInterval Catalog Relational
open CommonOnly (I aa e idx step run)
set_option autoImplicit false
set_option maxHeartbeats 3600000
variable {X : Type} {f : W → X}

-- Opposite mature signs are the only extra identifications in this rival.
def unsigned (i : I) : I := if 9≤i.val then min i (run i aa) else i
theorem stable : RightStable unsigned := by unfold RightStable; decide +kernel
theorem partners : ∀ i j, unsigned i=unsigned j →
    i=j ∨ ∃ k : I, run 9 (word k)=i ∧ run 13 (word k)=j := by decide +kernel

theorem unsignedMax (h : Doubles f) (dead : ¬ OriginInterval.Pulse f)
    (u v : W) (eq : unsigned (idx u)=unsigned (idx v)) :
    Future f u=Future f v := by
  have pulseOff : Future f e=Future f (e++aa) := Classical.byContradiction dead
  rcases partners _ _ eq with a|⟨k,a,b⟩
  · exact CommonOnly.same h a
  have c : idx (e++word k)=idx u := (CommonOnly.splits _ _).trans a
  have d : idx ((e++aa)++word k)=idx v := (CommonOnly.splits _ _).trans b
  exact (show Future f u=Future f (e++word k) from CommonOnly.same h c.symm).trans
    ((BoundaryFoundation.right pulseOff _).trans (CommonOnly.same h d))

abbrev Queries := W → W → Prop
def Answers (p : Queries) (f : W → X) := ∀ u v, p u v → Future f u ≠ Future f v
def Forces (p : Queries) :=
  ∀ {Z : Type} (g : W → Z), Doubles g → Answers p g → Regime g
theorem exactLaw (p : Queries) : Forces p ↔
    (∃ u v, p u v ∧ code u=code v) ∧
    (∃ u v, p u v ∧ unsigned (idx u)=unsigned (idx v)) := by
  constructor
  · intro h
    constructor
    · by_contra n
      have r := h code (triangle.mp instance8).1
        (fun u v t eq => n ⟨u,v,t,(instance8 u v).mp eq⟩)
      exact r.2.1 e (by decide) ((instance8 e []).mpr (by decide +kernel))
    · by_contra n
      have k : Doubles (tableRead unsigned) := by
        intro w
        have z := CommonOnly.valid w
        exact ⟨congrArg (fun t => unsigned ∘ t) z.1,congrArg (fun t => unsigned ∘ t) z.2⟩
      have r := h (tableRead unsigned) k
        (fun u v t eq => n ⟨u,v,t,(kernel stable u v).mp eq⟩)
      exact r.2.2 ((kernel stable _ _).mpr (by decide +kernel))
  · rintro ⟨⟨u,v,a,b⟩,⟨s,t,c,d⟩⟩ Z g h j
    refine ⟨h,lost h b (j _ _ a),?_⟩
    exact Classical.byContradiction (fun n => j _ _ c (unsignedMax h n s t d))

theorem consistent (p : Queries) :
    (∃ g : W → I, Doubles g ∧ Answers p g) ↔ ∀ u v, p u v → idx u≠idx v := by
  constructor
  · rintro ⟨_,h,j⟩ u v k eq
    exact j _ _ k (CommonOnly.same h eq)
  · exact fun h => ⟨idx,CommonOnly.valid,fun u v k eq => h _ _ k (CommonOnly.now eq)⟩

-- Every possible positive distinction survives in the word register.
theorem beforeLaw (p : Queries) (h : Answers p f) :
    ∃ g : W → W, Answers p g ∧ ¬ Doubles g := by
  refine ⟨id,?_,?_⟩
  · intro u v q e
    have k : u=v := BoundaryFoundation.now e
    exact h u v q (by rw [k])
  · intro t
    exact (by decide : aa≠CommonOnly.bb) (BoundaryFoundation.now (t []).1)

-- For each of the nine orientations that retain the early asymmetry
-- one of two fixed lists supplies thirteen different futures.
def select (n : Fin 28) (a : Fin 13) : I :=
  if n.val≤10 then
    match a.val with
    | 10 => 12 | 11 => 14 | 12 => 15 | _ => a.castLE (by decide)
  else
    match a.val with
    | 5 => 6 | 6 => 7 | 7 => 8 | 8 => 9 | 9 => 11 | 10 => 14 | 11 => 15 | 12 => 16
    | _ => a.castLE (by decide)
theorem many : ∀ n : Fin 28, canon n 8≠canon n 7 →
    ∀ a b, canon n (select n a)=canon n (select n b) → a=b := by decide +kernel

theorem thirteen (h : Doubles f) (x : Break f) (y : Turn f)
    {Y : Type} (tag : W → Y) (k : Reads tag (Future f)) :
    ∃ inject : Fin 13 → W, Function.Injective (tag ∘ inject) := by
  obtain ⟨n,r,_⟩ := twentyEight.mp (twoTurns h x y)
  have z : canon n 8 ≠ canon n 7 := fun a => x ((r _ _).mpr a)
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at k
  refine ⟨fun a => word (select n a),?_⟩
  intro a b eq
  apply many n z
  have t := (r _ _).mp (k (word (select n a)) (word (select n b)) eq)
  simpa only [word,CommonOnly.reps] using t

def small (w : W) := decide (canon 10 (idx w)=3 ∨ canon 10 (idx w)=7)
def slot (i : I) : Fin 13 := match i.val with
  | 12 => 10 | 14 => 11 | 15 => 12 | _ => ⟨i.val%13,Nat.mod_lt _ (by decide)⟩
theorem tight : Doubles small ∧ small CommonOnly.abab ≠ small baba ∧
    small aaab ≠ small aaba ∧ Reads (fun w => slot (canon 10 (idx w))) (Future small) := by
  refine ⟨simple (fun i => decide (canon 10 i=3 ∨ canon 10 i=7)),
    by decide +kernel,by decide +kernel,?_⟩
  have back : ∀ i j : I, slot (canon 10 i)=slot (canon 10 j) → canon 10 i=canon 10 j :=
    by decide +kernel
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  intro u v q
  have t := (kernel (legitimate 10).1 _ _).mpr (back (idx u) (idx v) q)
  funext w
  have a : canon 10 (idx (u++w))=canon 10 (idx (v++w)) := congrFun t w
  simp only [Future,small,a]
end TestLaw

namespace TestLaw
open EncounterOrigin BoundaryFoundation Workshop OriginInterval Catalog Relational
open CommonOnly (I aa e idx)
set_option autoImplicit false
-- The last contact alone, alongside the universal row, suffices to
-- sabotage D without violating any D-consistent positive comparison.
def recent (w : W) : I × Bool := (idx w,w.foldl (fun _ a => a) false)
theorem finiteRival {X : Type} {f : W → X} (p : Queries) (k : Doubles f) (h : Answers p f) :
    Answers p recent ∧ ¬ Doubles recent := by
  constructor
  · intro u v a eq
    have b : idx u=idx v := congrArg Prod.fst (BoundaryFoundation.now eq)
    exact h _ _ a (CommonOnly.same k b)
  · intro t
    exact (by decide +kernel : recent aa≠recent CommonOnly.bb) (BoundaryFoundation.now (t []).1)

-- Read off all 17 universal rows plus one bit. A complete set of
-- positive comparisons cannot decide D, even among finite systems.
def rival (b : Bool) (w : W) : I × Bool := if b then recent w else (idx w,false)
def distinguish (b : Bool) := fun u v : W => idx u ≠ idx v ∧ Future (rival b) u≠Future (rival b) v
theorem comparisonCost {Y : Type} (tag : Bool → Y) :
    Reads (fun b => (distinguish b,tag b)) (fun b => Doubles (rival b)) ↔ tag false ≠ tag true := by
  have q : distinguish false = distinguish true := by
    funext u v
    apply propext
    constructor
    · intro t
      exact ⟨t.1,fun e => t.1 (congrArg Prod.fst (BoundaryFoundation.now e))⟩
    · intro t
      exact ⟨t.1,fun e => t.1 (congrArg Prod.fst (BoundaryFoundation.now e))⟩
  have y : Doubles (rival false) := by
    intro w
    have z := CommonOnly.valid w
    let pad := fun i : I => (i,false)
    exact ⟨congrArg (fun t => pad ∘ t) z.1,congrArg (fun t => pad ∘ t) z.2⟩
  have n : ¬ Doubles (rival true) :=
    fun t => (by decide +kernel : recent aa≠recent CommonOnly.bb) (BoundaryFoundation.now (t []).1)
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h k
    exact n (Eq.mp (h false true (Prod.ext q k)) y)
  · intro h u v eq
    have a := (Prod.mk.inj eq).2
    have s : u=v := by
      cases u <;> cases v
      · rfl
      · exact (h a).elim
      · exact (h a.symm).elim
      · rfl
    rw [s]
end TestLaw

namespace TestLaw
open EncounterOrigin BoundaryFoundation Workshop OriginInterval Catalog Relational
open CommonOnly (I aa abab e idx)
set_option autoImplicit false
set_option maxHeartbeats 1600000
variable {X : Type} {f : W → X}

def EqualDuration (f : W → X) := ∃ u v : W,
  u.length=v.length ∧ code u=code v ∧ Future f u ≠ Future f v

theorem onlyPair (h : Doubles f) (u v : W) (m : u.length=v.length) (q : code u=code v)
    (j : Future f u ≠ Future f v) : (u=baba ∧ v=abab) ∨ (u=abab ∧ v=baba) := by
  by_cases n : u.length≤4
  · exact onlyFour h u v n m q j
  · have k : 5≤u.length := Nat.lt_of_not_ge n
    have z : OriginInterval.Pulse idx :=
      fun eq => (by decide +kernel : idx e ≠ idx (e++aa)) (CommonOnly.now eq)
    have b := ((closed CommonOnly.valid).mp z u v).mpr q
    rw [project CommonOnly.valid,project CommonOnly.valid] at b
    have a : Future idx (u++e)=Future idx u := CommonOnly.afterLength CommonOnly.valid _ k
    have c : Future idx (v++e)=Future idx v := CommonOnly.afterLength CommonOnly.valid _ (m ▸ k)
    exact (j (CommonOnly.same h (BoundaryFoundation.now (a.symm.trans (b.trans c))))).elim

theorem equalDuration (h : Doubles f) : EqualDuration f ↔ Break f := by
  constructor
  · rintro ⟨u,v,m,q,j⟩
    rcases onlyPair h u v m q j with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
    · exact Ne.symm j
    · exact j
  · exact fun t => ⟨abab,baba,rfl,by decide +kernel,t⟩

theorem arbitraryLengthCost (h : Regime f) (t : EqualDuration f)
    {Y : Type} (tag : W → Y) (k : Reads tag (Future f)) :
    ∃ inject : Fin 13 → W, Function.Injective (tag ∘ inject) :=
  thirteen h.1 ((equalDuration h.1).mp t) ((afterOrder h.1).mpr h.2.2) tag k
end TestLaw
#print axioms TestLaw.stable
#print axioms TestLaw.partners
#print axioms TestLaw.unsignedMax
#print axioms TestLaw.exactLaw
#print axioms TestLaw.consistent
#print axioms TestLaw.beforeLaw
#print axioms TestLaw.many
#print axioms TestLaw.thirteen
#print axioms TestLaw.tight
#print axioms TestLaw.finiteRival
#print axioms TestLaw.comparisonCost
#print axioms TestLaw.onlyPair
#print axioms TestLaw.equalDuration
#print axioms TestLaw.arbitraryLengthCost

-- Receiver

namespace Receiver
open BoundaryFoundation EncounterOrigin OriginInterval Relational Catalog
open CommonOnly (aa bb abab I)
open ObeliskV6.Bridges.QuaternionClass (Q mul)
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 18000
set_option synthInstance.maxSize 1900

-- The two bits of each entry give the responses to A and B, respectively.
abbrev D := Fin 4
structure Rule where
  e : D
  o : D
  s : D
  E : D
  O : D
  S : D
  deriving DecidableEq
def first : Rule := ⟨1,2,3,3,3,3⟩
def second : Rule := ⟨2,3,0,0,2,0⟩
abbrev Point := Q × Bool
def home : Point := (0,false)
def odd (q : Q) : Bool := q==1 || q==2 || q==5 || q==6
def pair (r : Rule) (m p s : Bool) : D :=
  if m then (if p then r.O else if s then r.S else r.E)
  else (if p then r.o else if s then r.s else r.e)
def send (d : D) (c : Bool) : Bool := if c then d.val.testBit 1 else d.val.testBit 0
def response (r : Rule) (z : Point) (c : Bool) := send (pair r z.2 (odd z.1) (z.1==4)) c
def shift (q : Q) (c : Bool) : Q := match q.val with
  | 0 => if c then 2 else 1
  | 1 => if c then 3 else 4
  | 2 => if c then 4 else 7
  | 3 => if c then 5 else 2
  | 4 => if c then 6 else 5
  | 5 => if c then 7 else 0
  | 6 => if c then 0 else 3
  | _ => if c then 1 else 6
theorem multiplication : ∀ q c, shift q c=mul q (gen c) := by decide +kernel
def move (r : Rule) (z : Point) (c : Bool) : Point := (shift z.1 c,response r z c)
def atWord (r : Rule) (w : W) := w.foldl (move r) home
theorem snoc (r : Rule) (w : W) (c : Bool) : atWord r (w++[c])=move r (atWord r w) c := by
  simp only [atWord,List.foldl_append,List.foldl_cons,List.foldl_nil]
theorem product (r : Rule) (w : W) : (atWord r w).1=code w := by
  induction w using List.reverseRecOn with
  | nil => rfl
  | append_singleton w c ih =>
    rw [snoc,BoundaryFoundation.join]
    simp only [move,multiplication,ih,BoundaryFoundation.code,(ObeliskV6.Bridges.QuaternionClass.one_mul _).2]

theorem predicts (r : Rule) (u v : W) :
    Future (atWord r) u=Future (atWord r) v ↔ atWord r u=atWord r v := by
  refine ⟨BoundaryFoundation.now,fun e => ?_⟩
  funext t
  simp only [Future,atWord,List.foldl_append,show u.foldl (move r) home=v.foldl (move r) home from e]

def Square (r : Rule) := ∀ w, atWord r (w++aa)=atWord r (w++bb)
def Active (r : Rule) := ∃ b : Bool, (∃ u, atWord r u=(0,b)) ∧ (∃ v, atWord r v=(4,b)) ∧
  response r (0,b) true ≠ response r (4,b) true
def Class (r : Rule) := r=first ∨ r=second
def probes : List W := [[],[false],[true],aa,[false,true],[true,false],
  [false,false,false],[false,false,true],[false,true,false],[true,false,true]]
def tests (r : Rule) := probes.all fun w =>
  let z := atWord r w
  response r (move r z false) false == response r (move r z true) true
theorem tested (r : Rule) (h : Square r) : tests r=true := by
  apply List.all_eq_true.mpr
  intro w _
  have eq := congrArg Prod.snd (h w)
  simp only [aa,bb,atWord,List.foldl_append,List.foldl_cons,List.foldl_nil] at eq
  exact beq_iff_eq.mpr eq
def sensitive (r : Rule) (m : Bool) := response r (0,m) true != response r (4,m) true
def member (k : Nat) (z : Point) := k.testBit (2*z.1.val + z.2.toNat)
def Safe (r : Rule) (k : Nat) := member k home=true ∧
  (∀ q : Q, ∀ b : Bool, member k (q,b)=true → ∀ c, member k (move r (q,b) c)=true) ∧
  (∀ b : Bool, member k (0,b)=true → member k (4,b)=true → sensitive r b=false)
theorem guard {r : Rule} {k : Nat} (safe : Safe r k) : ¬ Active r := by
  have mem (w : W) : member k (atWord r w)=true := by
    induction w using List.reverseRecOn with
    | nil => exact safe.1
    | append_singleton w c ih =>
      rw [snoc]
      exact safe.2.1 _ _ ih c
  rintro ⟨b,⟨u,hu⟩,⟨v,hv⟩,neq⟩
  have mu:=mem u
  have mv:=mem v
  rw [hu] at mu
  rw [hv] at mv
  exact (by decide : true ≠ false) (
    (show sensitive r b=true from bne_iff_ne.mpr neq).symm.trans     (safe.2.2 b mu mv))
end Receiver
#print axioms Receiver.multiplication
#print axioms Receiver.snoc
#print axioms Receiver.product
#print axioms Receiver.predicts
#print axioms Receiver.tested
#print axioms Receiver.guard

-- Sieve
namespace Receiver
set_option autoImplicit false
set_option maxHeartbeats 24000000
set_option maxRecDepth 28000
set_option synthInstance.maxSize 4000
def number (r : Rule) := r.e.val+4*(r.o.val+4*(r.s.val+4*(r.E.val+4*(r.O.val+4*r.S.val))))
-- A proposed closed set of reachable points for each surviving rival.
def barrier (r : Rule) : Nat := match number r with
  | 44 => 38551
  | 60 => 38551
  | 128 => 21845
  | 179 => 26985
  | 183 => 26985
  | 187 => 26985
  | 191 => 26985
  | 192 => 21845
  | 243 => 26985
  | 247 => 26985
  | 251 => 26985
  | 255 => 26985
  | 300 => 38551
  | 316 => 38551
  | 384 => 21845
  | 448 => 21845
  | 526 => 55231
  | 556 => 38551
  | 572 => 38551
  | 640 => 21845
  | 661 => 39321
  | 704 => 21845
  | 782 => 38583
  | 783 => 38591
  | 798 => 38583
  | 799 => 38591
  | 812 => 38551
  | 813 => 38559
  | 828 => 38551
  | 829 => 38559
  | 896 => 21845
  | 960 => 21845
  | 1152 => 21845
  | 1203 => 26985
  | 1207 => 26985
  | 1211 => 26985
  | 1215 => 26985
  | 1216 => 21845
  | 1267 => 26985
  | 1271 => 26985
  | 1275 => 26985
  | 1279 => 26985
  | 1408 => 21845
  | 1472 => 21845
  | 1664 => 21845
  | 1685 => 39321
  | 1728 => 21845
  | 1920 => 21845
  | 1984 => 21845
  | 2048 => 21845
  | 2099 => 26985
  | 2103 => 26985
  | 2107 => 26985
  | 2111 => 26985
  | 2112 => 21845
  | 2163 => 26985
  | 2167 => 26985
  | 2171 => 26985
  | 2175 => 26985
  | 2304 => 21845
  | 2368 => 21845
  | 2410 => 42405
  | 2560 => 21845
  | 2624 => 21845
  | 2816 => 21845
  | 2880 => 21845
  | 3072 => 21845
  | 3123 => 26985
  | 3127 => 26985
  | 3131 => 26985
  | 3135 => 26985
  | 3136 => 21845
  | 3187 => 26985
  | 3191 => 26985
  | 3195 => 26985
  | 3199 => 26985
  | 3328 => 21845
  | 3392 => 21845
  | 3434 => 42405
  | 3584 => 21845
  | 3648 => 21845
  | 3840 => 21845
  | 3904 => 21845
  | 4035 => 43691
  | 4039 => 43691
  | 4043 => 43691
  | 4046 => 43695
  | 4047 => 43691
  | 4051 => 43691
  | 4055 => 43691
  | 4059 => 43691
  | 4062 => 43695
  | 4063 => 43691
  | 4076 => 43711
  | 4077 => 43707
  | 4089 => 60351
  | 4092 => 43711
  | 4093 => 43707
  | _ => 0

theorem sieve : ∀ a b c d e f : D,
    let r : Rule := ⟨a,b,c,d,e,f⟩
    (sensitive r false || sensitive r true)=true → tests r=true →
    Class r ∨ Safe r (barrier r) := by
  unfold Safe Class
  decide +kernel

theorem rigidity (r : Rule) (h : tests r=true) (a : Active r) : Class r := by
  have j : (sensitive r false || sensitive r true)=true := by
    obtain ⟨b,_,_,e⟩ := a
    have k : sensitive r b=true := bne_iff_ne.mpr e
    cases b <;> simp [k]
  exact (sieve r.e r.o r.s r.E r.O r.S j h).resolve_right (fun s => guard s a)

end Receiver
#print axioms Receiver.sieve
#print axioms Receiver.rigidity

-- Law

namespace Receiver
open BoundaryFoundation EncounterOrigin OriginInterval Relational Catalog
open CommonOnly (aa bb abab e I idx)
open ObeliskV6.Bridges.QuaternionClass (Q)
set_option autoImplicit false
set_option maxHeartbeats 4500000
set_option maxRecDepth 20000

def unit (i : I) : Point := atWord first (word i)
def twist (z : Point) : Point := (z.1,z.2 ^^ odd z.1)
theorem edges : ∀ i : I, ∀ c, move first (unit i) c=unit (CommonOnly.step i c) := by decide +kernel
theorem gauge : ∀ q b c, move second (twist (q,b)) c=twist (move first (q,b) c) :=
  by decide +kernel
theorem invert (p : Point) : twist (twist p)=p := by
  cases p with
  | mk q b => cases b <;> cases a : odd q <;> simp [twist,a]
theorem gaugeWords (w : W) : atWord second w=twist (atWord first w) := by
  induction w using List.reverseRecOn with
  | nil => rfl
  | append_singleton w c ih => rw [snoc,ih,snoc];exact gauge _ _ _

theorem trace (w : W) : atWord first w=unit (idx w) := by
  induction w using List.reverseRecOn with
  | nil => rfl
  | append_singleton w c ih => rw [snoc,ih,edges,CommonOnly.splits];rfl

theorem partition : ∀ i j, unit i=unit j ↔ canon 10 i=canon 10 j := by decide +kernel
theorem rel {r : Rule} (h : Class r) (u v : W) :
    atWord r u=atWord r v ↔ canon 10 (idx u)=canon 10 (idx v) := by
  have a : atWord first u=atWord first v ↔ canon 10 (idx u)=canon 10 (idx v) := by
    rw [trace,trace,partition]
  rcases h with rfl|rfl
  · exact a
  · rw [gaugeWords,gaugeWords,← a]
    refine ⟨fun t => ?_,congrArg twist⟩
    simpa only [invert] using congrArg twist t
theorem fits {r : Rule} (h : Class r) : Fits (atWord r) 10 :=
  fun u v => (predicts _ _ _).trans (rel h u v)
theorem regime {r : Rule} (h : Class r) : Regime (atWord r) := by
  have k:=fits h
  exact twentyEight.mpr ⟨10,k,fun _ z => uniquePattern z k⟩
theorem breaks {r : Rule} (h : Class r) : Break (atWord r) :=
  fun t => (by decide +kernel : canon 10 (idx abab) ≠ canon 10 (idx baba))
    ((fits h _ _).mp t)

theorem active {r : Rule} (h : Class r) : Active r := by
  rcases h with rfl|rfl <;>
    exact ⟨false,⟨[],rfl⟩,⟨baba,by decide +kernel⟩,by decide +kernel⟩
theorem square {r : Rule} (h : Class r) : Square r :=
  fun w => BoundaryFoundation.now (((regime h).1 w).1)
theorem characterize (r : Rule) :
    (Square r ∧ Active r) ↔ Class r :=
  ⟨fun x => rigidity r (tested r x.1) x.2,fun x => ⟨square x,active x⟩⟩

-- No unbounded hypothesis about squares is needed.
theorem finiteTest (r : Rule) :
    (tests r=true ∧ Active r) ↔ Class r :=
  ⟨fun x => rigidity r x.1 x.2,fun x => ⟨tested _ (square x),active x⟩⟩
theorem forced (r : Rule) (s : Square r) (a : Active r) :
    Regime (atWord r) ∧ Break (atWord r) ∧ Fits (atWord r) 10 :=
  let h := (characterize r).mp ⟨s,a⟩
  ⟨regime h,breaks h,fits h⟩

def inv13 (i : I) := TestLaw.slot (canon 10 i)
theorem decode13 : ∀ i j : I, inv13 i=inv13 j ↔ canon 10 i=canon 10 j := by decide +kernel
theorem minimum {X : Type} (f : W → X) (h : Fits f 10) :
    Reads (fun w => inv13 (idx w)) (Future f) ∧
    ∀ {Y : Type} (tag : W → Y), Reads tag (Future f) →
      ∃ samples : Fin 13 → W, Function.Injective (tag ∘ samples) := by
  constructor
  · rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
    exact fun _ _ t => (h _ _).mpr ((decode13 _ _).mp t)
  · intro Y tag k
    rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at k
    refine ⟨fun n => word (TestLaw.select 10 n),?_⟩
    intro a b eq
    apply TestLaw.many 10 (by decide +kernel)
    have t := (h _ _).mp (k (word (TestLaw.select 10 a)) (word (TestLaw.select 10 b)) eq)
    simpa only [word,CommonOnly.reps] using t

def plain : Rule := ⟨0,0,0,0,0,0⟩
def off : Rule := ⟨0,1,2,2,0,0⟩
theorem plainAt (w : W) : atWord plain w=(BoundaryFoundation.code w,false) := by
  refine Prod.ext (product plain _) ?_
  induction w using List.reverseRecOn with
  | nil => rfl
  | append_singleton w c ih =>
    rw [snoc]
    exact (by decide +kernel : ∀ q m b, response plain (q,m) b=false) _ _ _
theorem stripped :
    (Doubles (atWord plain) ∧ ¬Break (atWord plain)) ∧
    (Active off ∧ ¬Square off ∧ ¬Break (atWord off)) := by
  refine ⟨⟨?_,?_⟩,⟨false,⟨[],rfl⟩,⟨baba,by decide +kernel⟩,by decide +kernel⟩,
    fun k => (by decide +kernel : atWord off ([]++aa) ≠ atWord off ([]++bb)) (k []),
    fun b => b ((predicts _ _ _).mpr (by decide +kernel))⟩
  · intro w
    have y := (triangle.mp instance8).1 w
    constructor <;> rw [predicts,plainAt,plainAt]
    · exact Prod.ext (BoundaryFoundation.now y.1) rfl
    · exact Prod.ext (BoundaryFoundation.now y.2) rfl
  · exact fun b => b ((predicts _ _ _).mpr (by decide +kernel))

-- The two orientations must coalesce under either next encounter, regardless
-- of any classification or receiver-size assumption.
theorem collapse {X : Type} (f : W → X) (d : Doubles f) (c : Bool) :
    Future f (abab++[c])=Future f (baba++[c]) := by
  apply CommonOnly.same d
  cases c <;> decide +kernel
theorem repair {X Y : Type} (f : W → X) (d : Doubles f) (b : Break f)
    (c : Bool) (tag : Bool → Y) :
    let branch := fun e : Bool => if e then baba else abab
    Reads (fun e => (Future f (branch e++[c]),tag e)) (fun e => Future f (branch e))
      ↔ tag false ≠ tag true := by
  dsimp only
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro k j
    exact b (k false true (Prod.ext (collapse f d c) j))
  · intro sep i j t
    have a := (Prod.mk.inj t).2
    cases i <;> cases j
    · rfl
    · exact (sep a).elim
    · exact (sep a.symm).elim
    · rfl
end Receiver
#print axioms Receiver.edges
#print axioms Receiver.gauge
#print axioms Receiver.invert
#print axioms Receiver.gaugeWords
#print axioms Receiver.trace
#print axioms Receiver.partition
#print axioms Receiver.rel
#print axioms Receiver.fits
#print axioms Receiver.regime
#print axioms Receiver.breaks
#print axioms Receiver.active
#print axioms Receiver.square
#print axioms Receiver.characterize
#print axioms Receiver.finiteTest
#print axioms Receiver.forced
#print axioms Receiver.decode13
#print axioms Receiver.minimum
#print axioms Receiver.plainAt
#print axioms Receiver.stripped
#print axioms Receiver.collapse
#print axioms Receiver.repair

-- Wiring

namespace Native
open Obelisk.Readings.MixedWrites.Persistent
open Encounter Encounter.OrderSensor Pulse SelfRoute
set_option autoImplicit false
set_option maxHeartbeats 240000
set_option maxRecDepth 13000

-- Nothing in this section refers to a word, a group element, or a clock.
-- A request is an optional intervention at a vacant interface.
-- Without intervention the next source is selected by the fields.
def gate (b : Bool) : Gate := if b then .C else .A
def logic (request : Option Bool) (r d u v e flag : V)
    (ry dx ux vx : Bool) : Bool × Bool :=
  if r != 0 then (!ry,false)
  else if d != 0 then (!dx,false)
  else if u != 0 then (ux,false)
  else
    let minus := (v == 0 && flag != 0)
    let natural := if e == 0 then !vx else vx
    let c := request.getD natural
    (c, e == 0 && (minus || c == vx))

def probes (x y : H) (request : Option Bool) (z : Box) : Kit × (Bool × Bool) :=
  let k := z.2.1
  let c := put k.c x y
  let xr := put k.p c y
  let r := checkL z.1.r y k.work
  let d := checkR z.1.d x r.1
  let u := checkL z.1.u xr d.1
  let v := checkL z.1.v xr u.1
  ({k with c:=undo c x y,p:=undo xr c y,work:=v.1},
    logic request z.1.r.1 z.1.d.1 z.1.u.1 z.1.v.1 z.1.e.1 z.2.2.1 r.2 d.2 u.2 v.2)

def stamp (x y : H) (b : Bool) (p : Ports) : Ports :=
  if b then {p with e:=put p.e x y} else p
def contact (x y : H) (z : Box) (b : Bool) : Box :=
  let m := drive x y z.2.1 (gate b)
  let t := Track.tick x y (attach m.1.1 m.1.2 z.1,m.2,z.2.2)
  (detach t.1,t.2)

def tick (x y : H) (request : Option Bool) (z : Box) : Box :=
  let g := probes x y request z
  contact x y (stamp x y g.2.2 z.1,g.1,z.2.2) g.2.1

def autonomous (x y : H) := tick x y none
def panel (z : Box) := (z.1.v.1,z.2.2.1,z.1.e.1)

-- The rest is proof-only.
def control (x y : V) (req : Option Bool) (p : Ports) : Bool × Bool :=
  logic req p.r.1 p.d.1 p.u.1 p.v.1 p.e.1 (color x (sense x y p.v.2))
    (mask p.r.1 y != 0) (mask p.d.1 x != 0)
    (mask p.u.1 x != 0) (mask p.v.1 x != 0)
def fixed (x y : V) (b : Bool) (p : Ports) :=
  let g := SelfRoute.pair x y (gate b)
  SelfRoute.advance g.1 g.2 p
def ink (x y : V) (b : Bool) (p : Ports) :=
  if b then {p with e:=push p.e (F x y)} else p
def model (x y : V) (req : Option Bool) (p : Ports) :=
  let g := control x y req p
  fixed x y g.1 (ink x y g.2 p)

theorem probeLaw (x y : H) (k : Kit) (lit : Lit x.1 y.1) (hk : Blank k)
    (j : V) (h : Dirt) (req : Option Bool) (p : Ports) :
    probes x y req (pack x y k j h p)=(k,control x.1 y.1 req p) := by
  have f := hk.2.2.2.2.2.2
  have id : F (F x.1 y.1) y.1=x.1 :=
    (by decide +kernel : ∀ i j : V, i≠0 → j≠0 → F (F i j) j=i) _ _ lit.1 lit.2.1
  simp only [probes,pack,revoke,leftOK _ _ _ f,rightOK _ _ _ f]
  simp only [put,push,hk.1,hk.2.2.1,Pulse.zero,id]
  rfl

theorem printLaw (x y : H) (h : Dirt) (b : Bool) (p : Ports) :
    stamp x y b (tint h p)=tint h (ink x.1 y.1 b p) := by
  have j : ∀ i t u : V, xor (xor i t) u=xor (xor i u) t := by decide +kernel
  have t (z : H) (c m : V) : push (shift c z) m=shift c (push z m) :=
    Prod.ext rfl (j z.2 c (delta z.1 m))
  cases b
  · rfl
  · simp only [stamp,ink,tint,put,t,ite_true]

-- Lift the unchanged eight-tick engine for either actual source choice.
theorem fired (x y : H) (k : Kit) (lit : Lit x.1 y.1) (hk : Blank k)
    (j : V) (h : Dirt) (b : Bool) (p : Ports) :
    contact x y (pack x y k j h p) b=pack x y k j h (fixed x.1 y.1 b p) := by
  let m := drive x y k (gate b)
  let z := attach m.1.1 m.1.2 (tint h p)
  let off := sense x.1 y.1 h.2.2.2.2
  have q (w : Ports) : Track.code x y off j ((tint h w).u,(tint h w).v)=
      (color x.1 (sense x.1 y.1 w.v.2),j) := by
    have e : ∀ i t : Bool, (i ^^ (t ^^ i))=t := by decide
    simp only [Track.code,tint,shift,linear,off,e]
  have a : (Export.advance z).2=((tint h (fixed x.1 y.1 b p)).u,(tint h (fixed x.1 y.1 b p)).v) ∧
      detach (Export.advance z)=tint h (fixed x.1 y.1 b p) := by
    have e : detach (Export.advance z)=tint h (fixed x.1 y.1 b p) := by
      have fields : (m.1.1.1,m.1.2.1)=SelfRoute.pair x.1 y.1 (gate b) := (driveOK _ _ _ lit hk _).2
      change detach (Export.advance (attach m.1.1 m.1.2 (tint h p)))=_
      rw [SelfRoute.same,tinted]
      exact congrArg (fun w : V × V => tint h (SelfRoute.advance w.1 w.2 p)) fields
    exact ⟨congrArg (fun t => (t.u,t.v)) e,e⟩
  have mk : m.2=k := (driveOK _ _ _ lit hk _).1
  have eq := Track.tickOK x y k lit hk off j z
  have init : Track.code x y off j z.2=(color x.1 (sense x.1 y.1 p.v.2),j) := q p
  rw [init,a.1,q] at eq
  change (let t := Track.tick x y (z,m.2,(color x.1 (sense x.1 y.1 p.v.2),j))
          (detach t.1,t.2))=_
  rw [mk,eq]
  exact Prod.ext a.2 rfl

theorem tickLaw (x y : H) (k : Kit) (lit : Lit x.1 y.1) (hk : Blank k)
    (j : V) (h : Dirt) (req : Option Bool) (p : Ports) :
    tick x y req (pack x y k j h p)=pack x y k j h (model x.1 y.1 req p) := by
  simp only [tick,probeLaw _ _ _ lit hk]
  change contact x y (stamp x y (control x.1 y.1 req p).2 (tint h p),k,(color x.1 (sense x.1 y.1 p.v.2),j)) (control x.1 y.1 req p).1=_
  rw [printLaw]
  have h₁ (b : Bool) : (ink x.1 y.1 b p).v=p.v := by cases b <;> rfl
  have t := fired x y k lit hk j h (control x.1 y.1 req p).1 (ink x.1 y.1 (control x.1 y.1 req p).2 p)
  simp only [pack,h₁] at t
  exact t
end Native
#print axioms Native.probeLaw
#print axioms Native.printLaw
#print axioms Native.fired
#print axioms Native.tickLaw

-- Transitions
namespace Native
open Obelisk.Readings.MixedWrites.Persistent
open SelfRoute Pulse Receiver
open ObeliskV6.Bridges.QuaternionClass (Q)
set_option autoImplicit false
set_option maxHeartbeats 48000000
set_option maxRecDepth 35000
set_option synthInstance.maxSize 4000
-- An offline certificate. The physical circuit does not import this module.
def micro (x y : V) (n : Nat) : Ports :=
  let c := cell x y
  match n with
  | 0 => ⟨c 0 0,c 0 0,c 0 0,c 0 0,c 0 0⟩
  | 1 => ⟨c 3 0,c 3 0,c 3 0,c 0 0,c 0 0⟩
  | 2 => ⟨c 0 2,c 2 3,c 1 1,c 3 0,c 2 0⟩
  | 3 => ⟨c 3 2,c 1 0,c 2 0,c 3 0,c 3 1⟩
  | 4 => ⟨c 0 0,c 0 2,c 3 1,c 1 1,c 2 2⟩
  | 5 => ⟨c 3 0,c 3 2,c 3 1,c 1 1,c 2 2⟩
  | 6 => ⟨c 0 2,c 2 1,c 1 0,c 2 0,c 0 0⟩
  | 7 => ⟨c 3 2,c 1 2,c 2 1,c 2 0,c 2 0⟩
  | 8 => ⟨c 0 0,c 0 0,c 0 0,c 0 0,c 0 0⟩
  | 9 => ⟨c 2 0,c 2 0,c 0 0,c 0 0,c 0 0⟩
  | 10 => ⟨c 0 2,c 1 3,c 1 0,c 2 0,c 1 0⟩
  | 11 => ⟨c 2 2,c 3 0,c 3 3,c 2 0,c 2 1⟩
  | 12 => ⟨c 0 0,c 0 2,c 0 1,c 3 1,c 1 2⟩
  | 13 => ⟨c 2 0,c 2 2,c 0 1,c 3 1,c 1 2⟩
  | 14 => ⟨c 0 2,c 1 1,c 1 1,c 1 0,c 0 0⟩
  | 15 => ⟨c 2 2,c 3 2,c 3 2,c 1 0,c 1 0⟩
  | 16 => ⟨c 0 0,c 0 0,c 3 0,c 0 0,c 0 0⟩
  | 17 => ⟨c 3 0,c 3 0,c 3 0,c 0 0,c 0 0⟩
  | 18 => ⟨c 0 2,c 2 3,c 1 1,c 3 0,c 2 0⟩
  | 19 => ⟨c 3 2,c 1 0,c 2 0,c 3 0,c 3 1⟩
  | 20 => ⟨c 0 0,c 0 2,c 3 1,c 1 1,c 2 2⟩
  | 21 => ⟨c 3 0,c 3 2,c 3 1,c 1 1,c 2 2⟩
  | 22 => ⟨c 0 2,c 2 1,c 1 0,c 2 0,c 0 0⟩
  | 23 => ⟨c 3 2,c 1 2,c 2 1,c 2 0,c 2 0⟩
  | 24 => ⟨c 0 0,c 0 0,c 3 0,c 0 0,c 0 0⟩
  | 25 => ⟨c 2 0,c 2 0,c 3 0,c 0 0,c 0 0⟩
  | 26 => ⟨c 0 2,c 1 3,c 2 3,c 2 0,c 1 0⟩
  | 27 => ⟨c 2 2,c 3 0,c 0 1,c 2 0,c 2 1⟩
  | 28 => ⟨c 0 0,c 0 2,c 3 1,c 3 1,c 1 2⟩
  | 29 => ⟨c 2 0,c 2 2,c 3 1,c 3 1,c 1 2⟩
  | 30 => ⟨c 0 2,c 1 1,c 2 2,c 1 0,c 0 0⟩
  | 31 => ⟨c 2 2,c 3 2,c 0 0,c 1 0,c 1 0⟩
  | 32 => ⟨c 0 0,c 0 0,c 0 0,c 0 2,c 3 1⟩
  | 33 => ⟨c 3 0,c 3 0,c 0 0,c 0 2,c 3 1⟩
  | 34 => ⟨c 0 2,c 2 3,c 2 0,c 3 2,c 1 0⟩
  | 35 => ⟨c 3 2,c 1 0,c 1 3,c 3 2,c 0 2⟩
  | 36 => ⟨c 0 0,c 0 2,c 0 1,c 1 3,c 1 2⟩
  | 37 => ⟨c 3 0,c 3 2,c 0 1,c 1 3,c 1 2⟩
  | 38 => ⟨c 0 2,c 2 1,c 2 1,c 2 2,c 3 1⟩
  | 39 => ⟨c 3 2,c 1 2,c 1 2,c 2 2,c 1 0⟩
  | 40 => ⟨c 0 0,c 0 0,c 0 0,c 0 2,c 3 1⟩
  | 41 => ⟨c 2 0,c 2 0,c 3 0,c 0 2,c 3 1⟩
  | 42 => ⟨c 0 2,c 1 3,c 2 3,c 2 2,c 2 2⟩
  | 43 => ⟨c 2 2,c 3 0,c 0 1,c 2 2,c 1 1⟩
  | 44 => ⟨c 0 0,c 0 2,c 3 1,c 3 3,c 2 0⟩
  | 45 => ⟨c 2 0,c 2 2,c 3 1,c 3 3,c 2 0⟩
  | 46 => ⟨c 0 2,c 1 1,c 2 2,c 1 2,c 3 1⟩
  | 47 => ⟨c 2 2,c 3 2,c 0 0,c 1 2,c 2 2⟩
  | 48 => ⟨c 0 0,c 0 0,c 3 0,c 0 2,c 3 1⟩
  | 49 => ⟨c 3 0,c 3 0,c 3 0,c 0 2,c 3 1⟩
  | 50 => ⟨c 0 2,c 2 3,c 1 1,c 3 2,c 1 0⟩
  | 51 => ⟨c 3 2,c 1 0,c 2 0,c 3 2,c 0 2⟩
  | 52 => ⟨c 0 0,c 0 2,c 3 1,c 1 3,c 1 2⟩
  | 53 => ⟨c 3 0,c 3 2,c 3 1,c 1 3,c 1 2⟩
  | 54 => ⟨c 0 2,c 2 1,c 1 0,c 2 2,c 3 1⟩
  | 55 => ⟨c 3 2,c 1 2,c 2 1,c 2 2,c 1 0⟩
  | 56 => ⟨c 0 0,c 0 0,c 3 0,c 0 2,c 3 1⟩
  | 57 => ⟨c 2 0,c 2 0,c 3 0,c 0 2,c 3 1⟩
  | 58 => ⟨c 0 2,c 1 3,c 2 3,c 2 2,c 2 2⟩
  | 59 => ⟨c 2 2,c 3 0,c 0 1,c 2 2,c 1 1⟩
  | 60 => ⟨c 0 0,c 0 2,c 3 1,c 3 3,c 2 0⟩
  | 61 => ⟨c 2 0,c 2 2,c 3 1,c 3 3,c 2 0⟩
  | 62 => ⟨c 0 2,c 1 1,c 2 2,c 1 2,c 3 1⟩
  | 63 => ⟨c 2 2,c 3 2,c 0 0,c 1 2,c 2 2⟩
  | 64 => ⟨c 0 0,c 0 0,c 0 0,c 0 2,c 2 1⟩
  | 65 => ⟨c 3 0,c 3 0,c 0 0,c 0 2,c 2 1⟩
  | 66 => ⟨c 0 2,c 2 3,c 2 0,c 3 2,c 0 3⟩
  | 67 => ⟨c 3 2,c 1 0,c 1 3,c 3 2,c 1 3⟩
  | 68 => ⟨c 0 0,c 0 2,c 0 1,c 1 3,c 0 1⟩
  | 69 => ⟨c 3 0,c 3 2,c 0 1,c 1 3,c 0 1⟩
  | 70 => ⟨c 0 2,c 2 1,c 2 1,c 2 2,c 2 1⟩
  | 71 => ⟨c 3 2,c 1 2,c 1 2,c 2 2,c 0 3⟩
  | 72 => ⟨c 0 0,c 0 0,c 0 0,c 0 2,c 2 1⟩
  | 73 => ⟨c 2 0,c 2 0,c 3 0,c 0 2,c 2 1⟩
  | 74 => ⟨c 0 2,c 1 3,c 2 3,c 2 2,c 3 0⟩
  | 75 => ⟨c 2 2,c 3 0,c 0 1,c 2 2,c 0 2⟩
  | 76 => ⟨c 0 0,c 0 2,c 3 1,c 3 3,c 3 2⟩
  | 77 => ⟨c 2 0,c 2 2,c 3 1,c 3 3,c 3 2⟩
  | 78 => ⟨c 0 2,c 1 1,c 2 2,c 1 2,c 2 1⟩
  | 79 => ⟨c 2 2,c 3 2,c 0 0,c 1 2,c 3 0⟩
  | 80 => ⟨c 0 0,c 0 0,c 3 0,c 0 2,c 2 1⟩
  | 81 => ⟨c 3 0,c 3 0,c 3 0,c 0 2,c 2 1⟩
  | 82 => ⟨c 0 2,c 2 3,c 1 1,c 3 2,c 0 3⟩
  | 83 => ⟨c 3 2,c 1 0,c 2 0,c 3 2,c 1 3⟩
  | 84 => ⟨c 0 0,c 0 2,c 3 1,c 1 3,c 0 1⟩
  | 85 => ⟨c 3 0,c 3 2,c 3 1,c 1 3,c 0 1⟩
  | 86 => ⟨c 0 2,c 2 1,c 1 0,c 2 2,c 2 1⟩
  | 87 => ⟨c 3 2,c 1 2,c 2 1,c 2 2,c 0 3⟩
  | 88 => ⟨c 0 0,c 0 0,c 3 0,c 0 2,c 2 1⟩
  | 89 => ⟨c 2 0,c 2 0,c 3 0,c 0 2,c 2 1⟩
  | 90 => ⟨c 0 2,c 1 3,c 2 3,c 2 2,c 3 0⟩
  | 91 => ⟨c 2 2,c 3 0,c 0 1,c 2 2,c 0 2⟩
  | 92 => ⟨c 0 0,c 0 2,c 3 1,c 3 3,c 3 2⟩
  | 93 => ⟨c 2 0,c 2 2,c 3 1,c 3 3,c 3 2⟩
  | 94 => ⟨c 0 2,c 1 1,c 2 2,c 1 2,c 2 1⟩
  | 95 => ⟨c 2 2,c 3 2,c 0 0,c 1 2,c 3 0⟩
  | 96 => ⟨c 0 0,c 0 0,c 0 0,c 0 0,c 1 1⟩
  | 97 => ⟨c 3 0,c 3 0,c 3 0,c 0 0,c 1 1⟩
  | 98 => ⟨c 0 2,c 2 3,c 1 1,c 3 0,c 3 2⟩
  | 99 => ⟨c 3 2,c 1 0,c 2 0,c 3 0,c 2 1⟩
  | 100 => ⟨c 0 0,c 0 2,c 3 1,c 1 1,c 3 0⟩
  | 101 => ⟨c 3 0,c 3 2,c 3 1,c 1 1,c 3 0⟩
  | 102 => ⟨c 0 2,c 2 1,c 1 0,c 2 0,c 1 1⟩
  | 103 => ⟨c 3 2,c 1 2,c 2 1,c 2 0,c 3 2⟩
  | 104 => ⟨c 0 0,c 0 0,c 0 0,c 0 0,c 1 1⟩
  | 105 => ⟨c 2 0,c 2 0,c 0 0,c 0 0,c 1 1⟩
  | 106 => ⟨c 0 2,c 1 3,c 1 0,c 2 0,c 0 3⟩
  | 107 => ⟨c 2 2,c 3 0,c 3 3,c 2 0,c 3 3⟩
  | 108 => ⟨c 0 0,c 0 2,c 0 1,c 3 1,c 0 1⟩
  | 109 => ⟨c 2 0,c 2 2,c 0 1,c 3 1,c 0 1⟩
  | 110 => ⟨c 0 2,c 1 1,c 1 1,c 1 0,c 1 1⟩
  | 111 => ⟨c 2 2,c 3 2,c 3 2,c 1 0,c 0 3⟩
  | 112 => ⟨c 0 0,c 0 0,c 3 0,c 0 0,c 1 1⟩
  | 113 => ⟨c 3 0,c 3 0,c 3 0,c 0 0,c 1 1⟩
  | 114 => ⟨c 0 2,c 2 3,c 1 1,c 3 0,c 3 2⟩
  | 115 => ⟨c 3 2,c 1 0,c 2 0,c 3 0,c 2 1⟩
  | 116 => ⟨c 0 0,c 0 2,c 3 1,c 1 1,c 3 0⟩
  | 117 => ⟨c 3 0,c 3 2,c 3 1,c 1 1,c 3 0⟩
  | 118 => ⟨c 0 2,c 2 1,c 1 0,c 2 0,c 1 1⟩
  | 119 => ⟨c 3 2,c 1 2,c 2 1,c 2 0,c 3 2⟩
  | 120 => ⟨c 0 0,c 0 0,c 3 0,c 0 0,c 1 1⟩
  | 121 => ⟨c 2 0,c 2 0,c 3 0,c 0 0,c 1 1⟩
  | 122 => ⟨c 0 2,c 1 3,c 2 3,c 2 0,c 0 3⟩
  | 123 => ⟨c 2 2,c 3 0,c 0 1,c 2 0,c 3 3⟩
  | 124 => ⟨c 0 0,c 0 2,c 3 1,c 3 1,c 0 1⟩
  | 125 => ⟨c 2 0,c 2 2,c 3 1,c 3 1,c 0 1⟩
  | 126 => ⟨c 0 2,c 1 1,c 2 2,c 1 0,c 1 1⟩
  | 127 => ⟨c 2 2,c 3 2,c 0 0,c 1 0,c 0 3⟩
  | 128 => ⟨c 0 0,c 0 0,c 0 0,c 0 0,c 0 2⟩
  | 129 => ⟨c 3 0,c 3 0,c 3 0,c 0 0,c 0 2⟩
  | 130 => ⟨c 0 2,c 2 3,c 1 1,c 3 0,c 2 2⟩
  | 131 => ⟨c 3 2,c 1 0,c 2 0,c 3 0,c 3 3⟩
  | 132 => ⟨c 0 0,c 0 2,c 3 1,c 1 1,c 2 0⟩
  | 133 => ⟨c 3 0,c 3 2,c 3 1,c 1 1,c 2 0⟩
  | 134 => ⟨c 0 2,c 2 1,c 1 0,c 2 0,c 0 2⟩
  | 135 => ⟨c 3 2,c 1 2,c 2 1,c 2 0,c 2 2⟩
  | 136 => ⟨c 0 0,c 0 0,c 0 0,c 0 0,c 0 2⟩
  | 137 => ⟨c 2 0,c 2 0,c 3 0,c 0 0,c 0 2⟩
  | 138 => ⟨c 0 2,c 1 3,c 2 3,c 2 0,c 1 2⟩
  | 139 => ⟨c 2 2,c 3 0,c 0 1,c 2 0,c 2 3⟩
  | 140 => ⟨c 0 0,c 0 2,c 3 1,c 3 1,c 1 0⟩
  | 141 => ⟨c 2 0,c 2 2,c 3 1,c 3 1,c 1 0⟩
  | 142 => ⟨c 0 2,c 1 1,c 2 2,c 1 0,c 0 2⟩
  | 143 => ⟨c 2 2,c 3 2,c 0 0,c 1 0,c 1 2⟩
  | 144 => ⟨c 0 0,c 0 0,c 3 0,c 0 0,c 0 2⟩
  | 145 => ⟨c 3 0,c 3 0,c 3 0,c 0 0,c 0 2⟩
  | 146 => ⟨c 0 2,c 2 3,c 1 1,c 3 0,c 2 2⟩
  | 147 => ⟨c 3 2,c 1 0,c 2 0,c 3 0,c 3 3⟩
  | 148 => ⟨c 0 0,c 0 2,c 3 1,c 1 1,c 2 0⟩
  | 149 => ⟨c 3 0,c 3 2,c 3 1,c 1 1,c 2 0⟩
  | 150 => ⟨c 0 2,c 2 1,c 1 0,c 2 0,c 0 2⟩
  | 151 => ⟨c 3 2,c 1 2,c 2 1,c 2 0,c 2 2⟩
  | 152 => ⟨c 0 0,c 0 0,c 3 0,c 0 0,c 0 2⟩
  | 153 => ⟨c 2 0,c 2 0,c 3 0,c 0 0,c 0 2⟩
  | 154 => ⟨c 0 2,c 1 3,c 2 3,c 2 0,c 1 2⟩
  | 155 => ⟨c 2 2,c 3 0,c 0 1,c 2 0,c 2 3⟩
  | 156 => ⟨c 0 0,c 0 2,c 3 1,c 3 1,c 1 0⟩
  | 157 => ⟨c 2 0,c 2 2,c 3 1,c 3 1,c 1 0⟩
  | 158 => ⟨c 0 2,c 1 1,c 2 2,c 1 0,c 0 2⟩
  | 159 => ⟨c 2 2,c 3 2,c 0 0,c 1 0,c 1 2⟩
  | 160 => ⟨c 0 0,c 0 0,c 0 0,c 0 2,c 3 3⟩
  | 161 => ⟨c 3 0,c 3 0,c 0 0,c 0 2,c 3 3⟩
  | 162 => ⟨c 0 2,c 2 3,c 2 0,c 3 2,c 1 2⟩
  | 163 => ⟨c 3 2,c 1 0,c 1 3,c 3 2,c 0 0⟩
  | 164 => ⟨c 0 0,c 0 2,c 0 1,c 1 3,c 1 0⟩
  | 165 => ⟨c 3 0,c 3 2,c 0 1,c 1 3,c 1 0⟩
  | 166 => ⟨c 0 2,c 2 1,c 2 1,c 2 2,c 3 3⟩
  | 167 => ⟨c 3 2,c 1 2,c 1 2,c 2 2,c 1 2⟩
  | 168 => ⟨c 0 0,c 0 0,c 0 0,c 0 2,c 3 3⟩
  | 169 => ⟨c 2 0,c 2 0,c 3 0,c 0 2,c 3 3⟩
  | 170 => ⟨c 0 2,c 1 3,c 2 3,c 2 2,c 2 0⟩
  | 171 => ⟨c 2 2,c 3 0,c 0 1,c 2 2,c 1 3⟩
  | 172 => ⟨c 0 0,c 0 2,c 3 1,c 3 3,c 2 2⟩
  | 173 => ⟨c 2 0,c 2 2,c 3 1,c 3 3,c 2 2⟩
  | 174 => ⟨c 0 2,c 1 1,c 2 2,c 1 2,c 3 3⟩
  | 175 => ⟨c 2 2,c 3 2,c 0 0,c 1 2,c 2 0⟩
  | 176 => ⟨c 0 0,c 0 0,c 3 0,c 0 2,c 3 3⟩
  | 177 => ⟨c 3 0,c 3 0,c 3 0,c 0 2,c 3 3⟩
  | 178 => ⟨c 0 2,c 2 3,c 1 1,c 3 2,c 1 2⟩
  | 179 => ⟨c 3 2,c 1 0,c 2 0,c 3 2,c 0 0⟩
  | 180 => ⟨c 0 0,c 0 2,c 3 1,c 1 3,c 1 0⟩
  | 181 => ⟨c 3 0,c 3 2,c 3 1,c 1 3,c 1 0⟩
  | 182 => ⟨c 0 2,c 2 1,c 1 0,c 2 2,c 3 3⟩
  | 183 => ⟨c 3 2,c 1 2,c 2 1,c 2 2,c 1 2⟩
  | 184 => ⟨c 0 0,c 0 0,c 3 0,c 0 2,c 3 3⟩
  | 185 => ⟨c 2 0,c 2 0,c 3 0,c 0 2,c 3 3⟩
  | 186 => ⟨c 0 2,c 1 3,c 2 3,c 2 2,c 2 0⟩
  | 187 => ⟨c 2 2,c 3 0,c 0 1,c 2 2,c 1 3⟩
  | 188 => ⟨c 0 0,c 0 2,c 3 1,c 3 3,c 2 2⟩
  | 189 => ⟨c 2 0,c 2 2,c 3 1,c 3 3,c 2 2⟩
  | 190 => ⟨c 0 2,c 1 1,c 2 2,c 1 2,c 3 3⟩
  | 191 => ⟨c 2 2,c 3 2,c 0 0,c 1 2,c 2 0⟩
  | 192 => ⟨c 0 0,c 0 0,c 0 0,c 0 2,c 2 3⟩
  | 193 => ⟨c 3 0,c 3 0,c 0 0,c 0 2,c 2 3⟩
  | 194 => ⟨c 0 2,c 2 3,c 2 0,c 3 2,c 0 1⟩
  | 195 => ⟨c 3 2,c 1 0,c 1 3,c 3 2,c 1 1⟩
  | 196 => ⟨c 0 0,c 0 2,c 0 1,c 1 3,c 0 3⟩
  | 197 => ⟨c 3 0,c 3 2,c 0 1,c 1 3,c 0 3⟩
  | 198 => ⟨c 0 2,c 2 1,c 2 1,c 2 2,c 2 3⟩
  | 199 => ⟨c 3 2,c 1 2,c 1 2,c 2 2,c 0 1⟩
  | 200 => ⟨c 0 0,c 0 0,c 0 0,c 0 2,c 2 3⟩
  | 201 => ⟨c 2 0,c 2 0,c 3 0,c 0 2,c 2 3⟩
  | 202 => ⟨c 0 2,c 1 3,c 2 3,c 2 2,c 3 2⟩
  | 203 => ⟨c 2 2,c 3 0,c 0 1,c 2 2,c 0 0⟩
  | 204 => ⟨c 0 0,c 0 2,c 3 1,c 3 3,c 3 0⟩
  | 205 => ⟨c 2 0,c 2 2,c 3 1,c 3 3,c 3 0⟩
  | 206 => ⟨c 0 2,c 1 1,c 2 2,c 1 2,c 2 3⟩
  | 207 => ⟨c 2 2,c 3 2,c 0 0,c 1 2,c 3 2⟩
  | 208 => ⟨c 0 0,c 0 0,c 3 0,c 0 2,c 2 3⟩
  | 209 => ⟨c 3 0,c 3 0,c 3 0,c 0 2,c 2 3⟩
  | 210 => ⟨c 0 2,c 2 3,c 1 1,c 3 2,c 0 1⟩
  | 211 => ⟨c 3 2,c 1 0,c 2 0,c 3 2,c 1 1⟩
  | 212 => ⟨c 0 0,c 0 2,c 3 1,c 1 3,c 0 3⟩
  | 213 => ⟨c 3 0,c 3 2,c 3 1,c 1 3,c 0 3⟩
  | 214 => ⟨c 0 2,c 2 1,c 1 0,c 2 2,c 2 3⟩
  | 215 => ⟨c 3 2,c 1 2,c 2 1,c 2 2,c 0 1⟩
  | 216 => ⟨c 0 0,c 0 0,c 3 0,c 0 2,c 2 3⟩
  | 217 => ⟨c 2 0,c 2 0,c 3 0,c 0 2,c 2 3⟩
  | 218 => ⟨c 0 2,c 1 3,c 2 3,c 2 2,c 3 2⟩
  | 219 => ⟨c 2 2,c 3 0,c 0 1,c 2 2,c 0 0⟩
  | 220 => ⟨c 0 0,c 0 2,c 3 1,c 3 3,c 3 0⟩
  | 221 => ⟨c 2 0,c 2 2,c 3 1,c 3 3,c 3 0⟩
  | 222 => ⟨c 0 2,c 1 1,c 2 2,c 1 2,c 2 3⟩
  | 223 => ⟨c 2 2,c 3 2,c 0 0,c 1 2,c 3 2⟩
  | 224 => ⟨c 0 0,c 0 0,c 0 0,c 0 0,c 1 3⟩
  | 225 => ⟨c 3 0,c 3 0,c 3 0,c 0 0,c 1 3⟩
  | 226 => ⟨c 0 2,c 2 3,c 1 1,c 3 0,c 3 0⟩
  | 227 => ⟨c 3 2,c 1 0,c 2 0,c 3 0,c 2 3⟩
  | 228 => ⟨c 0 0,c 0 2,c 3 1,c 1 1,c 3 2⟩
  | 229 => ⟨c 3 0,c 3 2,c 3 1,c 1 1,c 3 2⟩
  | 230 => ⟨c 0 2,c 2 1,c 1 0,c 2 0,c 1 3⟩
  | 231 => ⟨c 3 2,c 1 2,c 2 1,c 2 0,c 3 0⟩
  | 232 => ⟨c 0 0,c 0 0,c 0 0,c 0 0,c 1 3⟩
  | 233 => ⟨c 2 0,c 2 0,c 0 0,c 0 0,c 1 3⟩
  | 234 => ⟨c 0 2,c 1 3,c 1 0,c 2 0,c 0 1⟩
  | 235 => ⟨c 2 2,c 3 0,c 3 3,c 2 0,c 3 1⟩
  | 236 => ⟨c 0 0,c 0 2,c 0 1,c 3 1,c 0 3⟩
  | 237 => ⟨c 2 0,c 2 2,c 0 1,c 3 1,c 0 3⟩
  | 238 => ⟨c 0 2,c 1 1,c 1 1,c 1 0,c 1 3⟩
  | 239 => ⟨c 2 2,c 3 2,c 3 2,c 1 0,c 0 1⟩
  | 240 => ⟨c 0 0,c 0 0,c 3 0,c 0 0,c 1 3⟩
  | 241 => ⟨c 3 0,c 3 0,c 3 0,c 0 0,c 1 3⟩
  | 242 => ⟨c 0 2,c 2 3,c 1 1,c 3 0,c 3 0⟩
  | 243 => ⟨c 3 2,c 1 0,c 2 0,c 3 0,c 2 3⟩
  | 244 => ⟨c 0 0,c 0 2,c 3 1,c 1 1,c 3 2⟩
  | 245 => ⟨c 3 0,c 3 2,c 3 1,c 1 1,c 3 2⟩
  | 246 => ⟨c 0 2,c 2 1,c 1 0,c 2 0,c 1 3⟩
  | 247 => ⟨c 3 2,c 1 2,c 2 1,c 2 0,c 3 0⟩
  | 248 => ⟨c 0 0,c 0 0,c 3 0,c 0 0,c 1 3⟩
  | 249 => ⟨c 2 0,c 2 0,c 3 0,c 0 0,c 1 3⟩
  | 250 => ⟨c 0 2,c 1 3,c 2 3,c 2 0,c 0 1⟩
  | 251 => ⟨c 2 2,c 3 0,c 0 1,c 2 0,c 3 1⟩
  | 252 => ⟨c 0 0,c 0 2,c 3 1,c 3 1,c 0 3⟩
  | 253 => ⟨c 2 0,c 2 2,c 3 1,c 3 1,c 0 3⟩
  | 254 => ⟨c 0 2,c 1 1,c 2 2,c 1 0,c 1 3⟩
  | _ => ⟨c 2 2,c 3 2,c 0 0,c 1 0,c 0 1⟩

def picture (x y : V) (z : Point) : Ports :=
  let c := cell x y
  let v : H := match z.1.val with
    | 0 => c 0 0 | 1 => c 3 1 | 2 => c 2 1 | 3 => c 1 1
    | 4 => c 0 2 | 5 => c 3 3 | 6 => c 2 3 | _ => c 1 3
  ⟨c 0 0,c 0 0,c (if z.2 then 3 else 0) 0,c 0 (if odd z.1 then 2 else 0),v⟩
def tracePoint (x y : V) (z : Point) (b : Bool) (i : Fin 8) :=
  micro x y (32*z.1.val+16*z.2.toNat+8*b.toNat+i.val)
def next (z : Point) := if z.2 then odd z.1 else !odd z.1
theorem opening : ∀ x y : V, x≠0 → y≠0 → x≠y → ∀ q : Q, ∀ m b : Bool,
    let z : Point := (q,m)
    tracePoint x y z b 0=picture x y z ∧
    control x y none (picture x y z)=control x y (some (next z)) (picture x y z) :=
  by decide +kernel
theorem edges : ∀ x y : V, x≠0 → y≠0 → x≠y → ∀ q : Q, ∀ m b : Bool, ∀ i : Fin 8,
    let z : Point := (q,m)
    let req := if i=0 then some b else none
    let p := tracePoint x y z b i
    (control x y req p).1=b ∧
    model x y req p =
      (if i=7 then picture x y (move first z b) else tracePoint x y z b (i+1)) :=
  by decide +kernel
end Native
#print axioms Native.opening
#print axioms Native.edges

-- Crossing
namespace Native
open Obelisk.Readings.MixedWrites.Persistent
open Encounter Pulse SelfRoute Receiver BoundaryFoundation
open ObeliskV6.Bridges.QuaternionClass (Q)
set_option autoImplicit false
set_option maxHeartbeats 1300000
set_option maxRecDepth 18000

structure Seed where
  x : H
  y : H
  lit : Lit x.1 y.1
  k : Kit
  free : Blank k
  j : V
  dirt : Dirt
def seed : Seed :=
  ⟨(1,2),(2,3),by unfold Lit; decide,EncounterOrigin.exampleSeed.k,
    EncounterOrigin.exampleSeed.free,0,(2,1,3,2,1)⟩
def startBox (s : Seed) := SelfRoute.empty s.dirt s.k s.j
def packAt (s : Seed) (p : Ports) := pack s.x s.y s.k s.j s.dirt p
def embed (s : Seed) (z : Point) := packAt s (picture s.x.1 s.y.1 z)
def freeStep (s : Seed) := autonomous s.x s.y
def one (s : Seed) (req : Option Bool) (z : Box) :=
  run (freeStep s) 7 (Native.tick s.x s.y req z)
def dispatch (s : Seed) (z : Box) (b : Bool) := one s (some b) z
def device (s : Seed) (w : W) := w.foldl (dispatch s) (startBox s)
def light (z : Box) := z.1.e.1 != 0 && z.2.2.1 != 0
def lamp (s : Seed) (w : W) := light (device s w)
def flash (z : Point) := z.2 && decide (4≤z.1.val)

theorem blank (s : Seed) : startBox s=embed s home := by
  have a : ∀ x y, picture x y home=cert x y 0 := by decide +kernel
  rw [embed,a]
  exact (SelfRoute.initial _ _ _ _ _).symm

theorem oriented (s : Seed) (z : Point) (b : Bool) :
    tracePoint s.x.1 s.y.1 z b 0=picture s.x.1 s.y.1 z ∧
    control s.x.1 s.y.1 none (picture s.x.1 s.y.1 z) =
      control s.x.1 s.y.1 (some (Native.next z)) (picture s.x.1 s.y.1 z) :=
  opening _ _ s.lit.1 s.lit.2.1 s.lit.2.2 z.1 z.2 b

theorem commutes (s : Seed) (req : Option Bool) (p : Ports) :
    Native.tick s.x s.y req (packAt s p)=packAt s (model s.x.1 s.y.1 req p) :=
  tickLaw _ _ _ s.lit s.free _ _ _ _

theorem stage (s : Seed) (z : Point) (b : Bool) (i : Fin 8) :
    Native.tick s.x s.y (if i=0 then some b else none)
        (packAt s (tracePoint s.x.1 s.y.1 z b i)) =
      if i=7 then embed s (move first z b)
      else packAt s (tracePoint s.x.1 s.y.1 z b (i+1)) := by
  have t := (edges _ _ s.lit.1 s.lit.2.1 s.lit.2.2 z.1 z.2 b i).2
  rw [commutes]
  exact (congrArg (packAt s) t).trans (by split <;> rfl)

theorem eight {X : Type} (f : X → X) (i : X → X) (s : Fin 8 → X) (t : X)
    (edge : ∀ j : Fin 8, (if j=0 then i else f) (s j) = if j=7 then t else s (j+1)) :
    run f 7 (i (s 0))=t := by
  have a : i (s 0)=s 1 := edge 0
  have b : f (s 1)=s 2 := edge 1
  have c : f (s 2)=s 3 := edge 2
  have d : f (s 3)=s 4 := edge 3
  have e : f (s 4)=s 5 := edge 4
  have g : f (s 5)=s 6 := edge 5
  have h : f (s 6)=s 7 := edge 6
  have k : f (s 7)=t := edge 7
  change f (f (f (f (f (f (f (i (s 0))))))))=t
  rw [a,b,c,d,e,g,h,k]

theorem dispatchEq (s : Seed) (z : Point) (b : Bool) :
    dispatch s (embed s z) b=embed s (move first z b) := by
  let t := fun i => packAt s (tracePoint s.x.1 s.y.1 z b i)
  have h : embed s z=t 0 := congrArg (packAt s) (oriented s z b).1.symm
  rw [h]
  apply eight (freeStep s) (Native.tick s.x s.y (some b)) t
  intro i
  have k := stage s z b i
  by_cases hi : i=0
  · rw [ite_eq_left hi] at k ⊢;exact k
  · rw [ite_eq_right hi] at k ⊢;exact k

theorem autoEq (s : Seed) (z : Point) :
    run (freeStep s) 8 (embed s z)=embed s (move first z (Native.next z)) := by
  have k : freeStep s (embed s z) = Native.tick s.x s.y (some (Native.next z)) (embed s z) := by
    change Native.tick s.x s.y none (embed s z)=_
    rw [embed,commutes,commutes]
    simp only [model,(oriented s z false).2]
  rw [show 8=1+7 by decide,Encounter.add]
  change run (freeStep s) 7 (freeStep s (embed s z))=_
  rw [k]
  exact dispatchEq s z _

theorem interaction (s : Seed) (w : W) : device s w=embed s (atWord first w) := by
  induction w using List.reverseRecOn with
  | nil => exact blank s
  | append_singleton w c ih =>
    have h : device s (w++[c])=dispatch s (device s w) c := by
      simp only [device,List.foldl_append,List.foldl_cons,List.foldl_nil]
    rw [h,ih,dispatchEq,snoc]

def face (x y : V) (z : Point) :=
  let p := picture x y z
  (p.v.1,color x (sense x y p.v.2),p.e.1)
theorem display : ∀ x y : V, x≠0 → y≠0 → x≠y → ∀ q : Q, ∀ b : Bool,
    let z : Point := (q,b)
    let p := face x y z
    (p.2.2 != 0 && p.2.1 != 0)=flash z ∧
    (∀ r : Q, ∀ m : Bool, p=face x y (r,m) → z=(r,m)) := by decide +kernel

theorem visible (s : Seed) (z : Point) : light (embed s z)=flash z :=
  (display _ _ s.lit.1 s.lit.2.1 s.lit.2.2 z.1 z.2).1
theorem faithful (s : Seed) : Function.Injective (embed s) := by
  intro p q e
  exact (display _ _ s.lit.1 s.lit.2.1 s.lit.2.2 p.1 p.2).2 q.1 q.2 (congrArg panel e)
theorem bit (s : Seed) (w : W) : lamp s w=flash (atWord first w) := by
  rw [lamp,interaction,visible]
end Native
#print axioms Native.blank
#print axioms Native.oriented
#print axioms Native.commutes
#print axioms Native.stage
#print axioms Native.eight
#print axioms Native.dispatchEq
#print axioms Native.autoEq
#print axioms Native.interaction
#print axioms Native.display
#print axioms Native.visible
#print axioms Native.faithful
#print axioms Native.bit

-- Autonomy
namespace Native
open Obelisk.Readings.MixedWrites.Persistent
open Encounter Encounter.OrderSensor Pulse SelfRoute Receiver BoundaryFoundation
open ObeliskV6.Bridges.QuaternionClass (Q)
open EncounterOrigin (Reads)
set_option autoImplicit false
set_option maxHeartbeats 9000000
set_option maxRecDepth 30000

def observe (marked sign side : Bool) :=
  if marked then !sign else sign || side
def readBox (s : Seed) (z : Box) :=
  observe (z.1.e.1 != 0) (z.2.2.1 != 0) (checkL z.1.v (put z.2.1.c s.x s.y) z.2.1.work).2
def output (z : Point) := observe z.2 (decide (4≤z.1.val)) (z.1.val.testBit 1)
theorem readable (s : Seed) (z : Point) : readBox s (embed s z)=output z := by
  have f : ∀ x y : V, x≠0 → y≠0 → x≠y → ∀ q : Q, ∀ m : Bool,
      let p := face x y (q,m)
      observe (p.2.2 != 0) (p.2.1 != 0) (mask p.1 (F x y) != 0)=output (q,m) := by
    decide +kernel
  simp only [readBox,embed,packAt,pack,leftOK _ _ _ s.free.2.2.2.2.2.2]
  simp only [put,push,s.free.1,Pulse.zero]
  exact f _ _ s.lit.1 s.lit.2.1 s.lit.2.2 z.1 z.2

abbrev N := Fin 13
def node (i : N) : Point := match i.val with
  | 0 => (0,false) | 1 => (2,false) | 2 => (7,false) | 3 => (1,false)
  | 4 => (4,false) | 5 => (6,true) | 6 => (0,true) | 7 => (1,true)
  | 8 => (3,true) | 9 => (2,true) | 10 => (4,true) | 11 => (5,true)
  | _ => (7,true)
def tick13 (i : N) : N := if i=12 then 5 else i+1
def age (n : Nat) : N := run tick13 n 0
def closed (s : Seed) (n : Nat) := run (freeStep s) (n*8) (startBox s)
def stream (s : Seed) (n t : Nat) := readBox s (closed s (n+t))
def window (i : N) (t : Fin 4) := output (node (run tick13 t.val i))
theorem link : ∀ i : N, move first (node i) (Native.next (node i))=node (tick13 i) :=
  by decide +kernel
theorem ages : ∀ i : N, age i.val=i := by decide +kernel
theorem period : (∀ i : N, tick13 i ≠ 0) ∧ (∀ i : N, (run tick13 8 i=i ↔ 5≤i.val)) ∧
    (∀ i : N, ∀ t : Fin 8, 0 < t.val → run tick13 t.val i ≠ i) ∧
    age 13=5 := by decide +kernel
theorem orbit (s : Seed) (n : Nat) : closed s n=embed s (node (age n)) := by
  induction n with
  | zero => exact blank s
  | succ n ih =>
    unfold closed at ih ⊢
    rw [Nat.succ_mul,Encounter.add,ih,autoEq,link]
    rfl
theorem sample (s : Seed) (n t : Nat) :
    stream s n t=output (node (run tick13 t (age n))) := by
  rw [stream,orbit,readable,age,Encounter.add]
  rfl
theorem four : ∀ i j : N, (∀ t : Fin 4, window i t=window j t) → i=j := by decide +kernel
def packet (s : Seed) (n : Nat) (t : Fin 4) := stream s n t.val
theorem parse (s : Seed) (u v : Nat) : packet s u=packet s v ↔ age u=age v := by
  constructor
  · intro eq
    apply four
    intro t
    have j:=congrFun eq t
    simp only [packet,sample] at j
    exact j
  · intro eq
    funext t
    rw [packet,packet,sample,sample,eq]
theorem streams (s : Seed) (u v : Nat) : stream s u=stream s v ↔ age u=age v := by
  constructor
  · intro h
    exact (parse s u v).mp (funext fun t => congrFun h t.val)
  · intro k
    funext t
    rw [sample,sample,k]
theorem distinct (s : Seed) (u v : Nat) : closed s u=closed s v ↔ age u=age v := by
  rw [orbit,orbit]
  exact ⟨fun e => (by decide +kernel : ∀ i j : N, node i=node j → i=j) _ _
    (faithful s e),congrArg (fun i => embed s (node i))⟩
theorem precision (s : Seed) :
    Reads (packet s) (stream s) ∧
    ∀ {Y : Type} (tag : Nat → Y), Reads tag (stream s) →
      Function.Injective (fun i : N => tag i.val) := by
  constructor
  · rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
    exact fun u v e => (streams s u v).mpr ((parse s u v).mp e)
  · intro Y tag k
    rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at k
    intro i j eq
    exact (ages i).symm.trans (((streams s _ _).mp (k i.val j.val eq)).trans (ages j))
end Native
#print axioms Native.readable
#print axioms Native.link
#print axioms Native.ages
#print axioms Native.period
#print axioms Native.orbit
#print axioms Native.sample
#print axioms Native.four
#print axioms Native.parse
#print axioms Native.streams
#print axioms Native.distinct
#print axioms Native.precision

-- Witness
namespace Native
open Obelisk.Readings.MixedWrites.Persistent
open Encounter Pulse SelfRoute Receiver BoundaryFoundation Relational Catalog OriginInterval
open EncounterOrigin (Reads)
open CommonOnly (aa bb abab idx I)
set_option autoImplicit false
set_option maxHeartbeats 9000000
set_option maxRecDepth 30000

def answer (s : Seed) (w : W) := readBox s (device s w)
theorem outputs (s : Seed) (w : W) : answer s w=output (atWord first w) := by
  rw [answer,interaction,readable]
theorem examples (s : Seed) :
    answer s aa=false ∧ answer s bb=false ∧ answer s abab=false ∧ answer s baba=true ∧
    answer s aaab=false ∧ answer s aaba=true := by
  simp only [outputs]
  decide +kernel

def test (i : Fin 5) : W := match i.val with
  | 0 => [] | 1 => [false] | 2 => aa | 3 => [false,true] | _ => [true,false]
theorem separates : ∀ i j : I,
    (∀ k : Fin 5, output (Receiver.unit (CommonOnly.run i (test k))) =
      output (Receiver.unit (CommonOnly.run j (test k)))) → canon 10 i=canon 10 j :=
  by decide +kernel
theorem rich (s : Seed) : Fits (answer s) 10 := by
  intro u v
  constructor
  · intro h
    apply separates
    intro k
    have a := congrFun h (test k)
    simp only [Future,outputs,Receiver.trace,CommonOnly.splits] at a
    exact a
  · intro h
    have e := (rel (Or.inl rfl : Class first) u v).mpr h
    funext w
    simp only [Future,outputs,atWord,List.foldl_append,
      show u.foldl (move first) home=v.foldl (move first) home from e]

theorem observer (s : Seed) :
    Regime (answer s) ∧ Break (answer s) ∧ Turn (answer s) ∧
    Reads (fun w => inv13 (idx w)) (Future (answer s)) ∧
    ∀ {Y : Type} (tag : W → Y), Reads tag (Future (answer s)) →
      ∃ samples : Fin 13 → W, Function.Injective (tag ∘ samples) := by
  have k := rich s
  exact ⟨twentyEight.mpr ⟨10,k,fun _ z => uniquePattern z k⟩,
    fun h => (by decide +kernel : canon 10 (idx abab) ≠ canon 10 (idx baba)) ((k _ _).mp h),
    fun h => (by decide +kernel : canon 10 (idx aaab) ≠ canon 10 (idx aaba)) ((k _ _).mp h),
    Receiver.minimum _ k⟩
theorem full (s : Seed) (u v : W) :
    Future (answer s) u=Future (answer s) v ↔ device s u=device s v := by
  rw [rich,interaction,interaction,← rel (Or.inl rfl : Class first)]
  exact ⟨congrArg (embed s),fun e => faithful s e⟩
theorem physicalLoss (s : Seed) (c : Bool) :
    device s abab ≠ device s baba ∧ device s (abab++[c])=device s (baba++[c]) :=
  ⟨fun h => (observer s).2.1 ((full s _ _).mpr h),
    (full s _ _).mp (collapse _ (observer s).1.1 c)⟩

theorem visited : ∀ i : I, ∃ j : N, Receiver.unit i=node j := by decide +kernel
theorem covered (s : Seed) (u : W) : ∃ i : N, device s u=closed s i.val := by
  obtain ⟨i,h⟩ := visited (idx u)
  exact ⟨i,by rw [interaction,Receiver.trace,h,orbit,ages]⟩
def watch (s : Seed) (z : Box) (t : Fin 4) :=
  readBox s (run (freeStep s) (t.val*8) z)
theorem watches (s : Seed) (n : Nat) : watch s (closed s n)=packet s n := by
  funext t
  rw [watch,packet,stream,closed,closed,Nat.add_mul,Encounter.add]
theorem freedom (s : Seed) (u v : W) :
    watch s (device s u)=watch s (device s v) ↔ Future (answer s) u=Future (answer s) v := by
  obtain ⟨i,hi⟩ := covered s u
  obtain ⟨j,hj⟩ := covered s v
  rw [full,hi,hj,watches,watches,parse,distinct]
theorem sharp (s : Seed) :
    Reads (fun w => watch s (device s w)) (Future (answer s)) ∧
    (∀ (b : W → Fin 3 → Bool), ¬ Reads b (Future (answer s))) ∧
    (∀ (b : Nat → Fin 3 → Bool), ¬ Reads b (stream s)) := by
  refine ⟨?_,?_,?_⟩
  · rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
    exact fun u v h => (freedom s u v).mp h
  · intro b k
    obtain ⟨f,h⟩ := (observer s).2.2.2.2 b k
    have a := Fintype.card_le_of_injective _ h
    simp only [Fintype.card_fun,Fintype.card_bool,Fintype.card_fin] at a
    exact (by decide : ¬13≤2^3) a
  · intro b k
    have a := Fintype.card_le_of_injective _ ((precision s).2 b k)
    simp only [Fintype.card_fun,Fintype.card_bool,Fintype.card_fin] at a
    exact (by decide : ¬13≤2^3) a
end Native
#print axioms Native.outputs
#print axioms Native.examples
#print axioms Native.separates
#print axioms Native.rich
#print axioms Native.observer
#print axioms Native.full
#print axioms Native.physicalLoss
#print axioms Native.visited
#print axioms Native.covered
#print axioms Native.watches
#print axioms Native.freedom
#print axioms Native.sharp

-- Neutral
namespace Native
open Obelisk.Readings.MixedWrites.Persistent
open SelfRoute Pulse Receiver
open ObeliskV6.Bridges.QuaternionClass (Q)
set_option autoImplicit false
set_option maxHeartbeats 48000000
set_option maxRecDepth 35000
set_option synthInstance.maxSize 4000
-- An offline certificate. The physical circuit does not import this module.
def grey (x y : V) (n : Nat) : Ports :=
  let c := cell x y
  match n with
  | 0 => ⟨c 0 0,c 0 0,c 0 0,c 0 0,c 0 0⟩
  | 1 => ⟨c 3 0,c 3 0,c 0 0,c 0 0,c 0 0⟩
  | 2 => ⟨c 0 2,c 2 3,c 2 0,c 3 0,c 2 0⟩
  | 3 => ⟨c 3 2,c 1 0,c 1 3,c 3 0,c 3 1⟩
  | 4 => ⟨c 0 0,c 0 2,c 0 1,c 1 1,c 2 2⟩
  | 5 => ⟨c 3 0,c 3 2,c 0 1,c 1 1,c 2 2⟩
  | 6 => ⟨c 0 2,c 2 1,c 2 1,c 2 0,c 0 0⟩
  | 7 => ⟨c 3 2,c 1 2,c 1 2,c 2 0,c 2 0⟩
  | 8 => ⟨c 0 0,c 0 0,c 0 0,c 0 0,c 0 0⟩
  | 9 => ⟨c 2 0,c 2 0,c 0 0,c 0 0,c 0 0⟩
  | 10 => ⟨c 0 2,c 1 3,c 1 0,c 2 0,c 1 0⟩
  | 11 => ⟨c 2 2,c 3 0,c 3 3,c 2 0,c 2 1⟩
  | 12 => ⟨c 0 0,c 0 2,c 0 1,c 3 1,c 1 2⟩
  | 13 => ⟨c 2 0,c 2 2,c 0 1,c 3 1,c 1 2⟩
  | 14 => ⟨c 0 2,c 1 1,c 1 1,c 1 0,c 0 0⟩
  | 15 => ⟨c 2 2,c 3 2,c 3 2,c 1 0,c 1 0⟩
  | 16 => ⟨c 0 0,c 0 0,c 0 0,c 0 2,c 3 1⟩
  | 17 => ⟨c 3 0,c 3 0,c 0 0,c 0 2,c 3 1⟩
  | 18 => ⟨c 0 2,c 2 3,c 2 0,c 3 2,c 1 0⟩
  | 19 => ⟨c 3 2,c 1 0,c 1 3,c 3 2,c 0 2⟩
  | 20 => ⟨c 0 0,c 0 2,c 0 1,c 1 3,c 1 2⟩
  | 21 => ⟨c 3 0,c 3 2,c 0 1,c 1 3,c 1 2⟩
  | 22 => ⟨c 0 2,c 2 1,c 2 1,c 2 2,c 3 1⟩
  | 23 => ⟨c 3 2,c 1 2,c 1 2,c 2 2,c 1 0⟩
  | 24 => ⟨c 0 0,c 0 0,c 0 0,c 0 2,c 3 1⟩
  | 25 => ⟨c 2 0,c 2 0,c 0 0,c 0 2,c 3 1⟩
  | 26 => ⟨c 0 2,c 1 3,c 1 0,c 2 2,c 2 2⟩
  | 27 => ⟨c 2 2,c 3 0,c 3 3,c 2 2,c 1 1⟩
  | 28 => ⟨c 0 0,c 0 2,c 0 1,c 3 3,c 2 0⟩
  | 29 => ⟨c 2 0,c 2 2,c 0 1,c 3 3,c 2 0⟩
  | 30 => ⟨c 0 2,c 1 1,c 1 1,c 1 2,c 3 1⟩
  | 31 => ⟨c 2 2,c 3 2,c 3 2,c 1 2,c 2 2⟩
  | 32 => ⟨c 0 0,c 0 0,c 0 0,c 0 2,c 2 1⟩
  | 33 => ⟨c 3 0,c 3 0,c 0 0,c 0 2,c 2 1⟩
  | 34 => ⟨c 0 2,c 2 3,c 2 0,c 3 2,c 0 3⟩
  | 35 => ⟨c 3 2,c 1 0,c 1 3,c 3 2,c 1 3⟩
  | 36 => ⟨c 0 0,c 0 2,c 0 1,c 1 3,c 0 1⟩
  | 37 => ⟨c 3 0,c 3 2,c 0 1,c 1 3,c 0 1⟩
  | 38 => ⟨c 0 2,c 2 1,c 2 1,c 2 2,c 2 1⟩
  | 39 => ⟨c 3 2,c 1 2,c 1 2,c 2 2,c 0 3⟩
  | 40 => ⟨c 0 0,c 0 0,c 0 0,c 0 2,c 2 1⟩
  | 41 => ⟨c 2 0,c 2 0,c 0 0,c 0 2,c 2 1⟩
  | 42 => ⟨c 0 2,c 1 3,c 1 0,c 2 2,c 3 0⟩
  | 43 => ⟨c 2 2,c 3 0,c 3 3,c 2 2,c 0 2⟩
  | 44 => ⟨c 0 0,c 0 2,c 0 1,c 3 3,c 3 2⟩
  | 45 => ⟨c 2 0,c 2 2,c 0 1,c 3 3,c 3 2⟩
  | 46 => ⟨c 0 2,c 1 1,c 1 1,c 1 2,c 2 1⟩
  | 47 => ⟨c 2 2,c 3 2,c 3 2,c 1 2,c 3 0⟩
  | 48 => ⟨c 0 0,c 0 0,c 0 0,c 0 0,c 1 1⟩
  | 49 => ⟨c 3 0,c 3 0,c 0 0,c 0 0,c 1 1⟩
  | 50 => ⟨c 0 2,c 2 3,c 2 0,c 3 0,c 3 2⟩
  | 51 => ⟨c 3 2,c 1 0,c 1 3,c 3 0,c 2 1⟩
  | 52 => ⟨c 0 0,c 0 2,c 0 1,c 1 1,c 3 0⟩
  | 53 => ⟨c 3 0,c 3 2,c 0 1,c 1 1,c 3 0⟩
  | 54 => ⟨c 0 2,c 2 1,c 2 1,c 2 0,c 1 1⟩
  | 55 => ⟨c 3 2,c 1 2,c 1 2,c 2 0,c 3 2⟩
  | 56 => ⟨c 0 0,c 0 0,c 0 0,c 0 0,c 1 1⟩
  | 57 => ⟨c 2 0,c 2 0,c 0 0,c 0 0,c 1 1⟩
  | 58 => ⟨c 0 2,c 1 3,c 1 0,c 2 0,c 0 3⟩
  | 59 => ⟨c 2 2,c 3 0,c 3 3,c 2 0,c 3 3⟩
  | 60 => ⟨c 0 0,c 0 2,c 0 1,c 3 1,c 0 1⟩
  | 61 => ⟨c 2 0,c 2 2,c 0 1,c 3 1,c 0 1⟩
  | 62 => ⟨c 0 2,c 1 1,c 1 1,c 1 0,c 1 1⟩
  | 63 => ⟨c 2 2,c 3 2,c 3 2,c 1 0,c 0 3⟩
  | 64 => ⟨c 0 0,c 0 0,c 0 0,c 0 0,c 0 2⟩
  | 65 => ⟨c 3 0,c 3 0,c 0 0,c 0 0,c 0 2⟩
  | 66 => ⟨c 0 2,c 2 3,c 2 0,c 3 0,c 2 2⟩
  | 67 => ⟨c 3 2,c 1 0,c 1 3,c 3 0,c 3 3⟩
  | 68 => ⟨c 0 0,c 0 2,c 0 1,c 1 1,c 2 0⟩
  | 69 => ⟨c 3 0,c 3 2,c 0 1,c 1 1,c 2 0⟩
  | 70 => ⟨c 0 2,c 2 1,c 2 1,c 2 0,c 0 2⟩
  | 71 => ⟨c 3 2,c 1 2,c 1 2,c 2 0,c 2 2⟩
  | 72 => ⟨c 0 0,c 0 0,c 0 0,c 0 0,c 0 2⟩
  | 73 => ⟨c 2 0,c 2 0,c 0 0,c 0 0,c 0 2⟩
  | 74 => ⟨c 0 2,c 1 3,c 1 0,c 2 0,c 1 2⟩
  | 75 => ⟨c 2 2,c 3 0,c 3 3,c 2 0,c 2 3⟩
  | 76 => ⟨c 0 0,c 0 2,c 0 1,c 3 1,c 1 0⟩
  | 77 => ⟨c 2 0,c 2 2,c 0 1,c 3 1,c 1 0⟩
  | 78 => ⟨c 0 2,c 1 1,c 1 1,c 1 0,c 0 2⟩
  | 79 => ⟨c 2 2,c 3 2,c 3 2,c 1 0,c 1 2⟩
  | 80 => ⟨c 0 0,c 0 0,c 0 0,c 0 2,c 3 3⟩
  | 81 => ⟨c 3 0,c 3 0,c 0 0,c 0 2,c 3 3⟩
  | 82 => ⟨c 0 2,c 2 3,c 2 0,c 3 2,c 1 2⟩
  | 83 => ⟨c 3 2,c 1 0,c 1 3,c 3 2,c 0 0⟩
  | 84 => ⟨c 0 0,c 0 2,c 0 1,c 1 3,c 1 0⟩
  | 85 => ⟨c 3 0,c 3 2,c 0 1,c 1 3,c 1 0⟩
  | 86 => ⟨c 0 2,c 2 1,c 2 1,c 2 2,c 3 3⟩
  | 87 => ⟨c 3 2,c 1 2,c 1 2,c 2 2,c 1 2⟩
  | 88 => ⟨c 0 0,c 0 0,c 0 0,c 0 2,c 3 3⟩
  | 89 => ⟨c 2 0,c 2 0,c 0 0,c 0 2,c 3 3⟩
  | 90 => ⟨c 0 2,c 1 3,c 1 0,c 2 2,c 2 0⟩
  | 91 => ⟨c 2 2,c 3 0,c 3 3,c 2 2,c 1 3⟩
  | 92 => ⟨c 0 0,c 0 2,c 0 1,c 3 3,c 2 2⟩
  | 93 => ⟨c 2 0,c 2 2,c 0 1,c 3 3,c 2 2⟩
  | 94 => ⟨c 0 2,c 1 1,c 1 1,c 1 2,c 3 3⟩
  | 95 => ⟨c 2 2,c 3 2,c 3 2,c 1 2,c 2 0⟩
  | 96 => ⟨c 0 0,c 0 0,c 0 0,c 0 2,c 2 3⟩
  | 97 => ⟨c 3 0,c 3 0,c 0 0,c 0 2,c 2 3⟩
  | 98 => ⟨c 0 2,c 2 3,c 2 0,c 3 2,c 0 1⟩
  | 99 => ⟨c 3 2,c 1 0,c 1 3,c 3 2,c 1 1⟩
  | 100 => ⟨c 0 0,c 0 2,c 0 1,c 1 3,c 0 3⟩
  | 101 => ⟨c 3 0,c 3 2,c 0 1,c 1 3,c 0 3⟩
  | 102 => ⟨c 0 2,c 2 1,c 2 1,c 2 2,c 2 3⟩
  | 103 => ⟨c 3 2,c 1 2,c 1 2,c 2 2,c 0 1⟩
  | 104 => ⟨c 0 0,c 0 0,c 0 0,c 0 2,c 2 3⟩
  | 105 => ⟨c 2 0,c 2 0,c 0 0,c 0 2,c 2 3⟩
  | 106 => ⟨c 0 2,c 1 3,c 1 0,c 2 2,c 3 2⟩
  | 107 => ⟨c 2 2,c 3 0,c 3 3,c 2 2,c 0 0⟩
  | 108 => ⟨c 0 0,c 0 2,c 0 1,c 3 3,c 3 0⟩
  | 109 => ⟨c 2 0,c 2 2,c 0 1,c 3 3,c 3 0⟩
  | 110 => ⟨c 0 2,c 1 1,c 1 1,c 1 2,c 2 3⟩
  | 111 => ⟨c 2 2,c 3 2,c 3 2,c 1 2,c 3 2⟩
  | 112 => ⟨c 0 0,c 0 0,c 0 0,c 0 0,c 1 3⟩
  | 113 => ⟨c 3 0,c 3 0,c 0 0,c 0 0,c 1 3⟩
  | 114 => ⟨c 0 2,c 2 3,c 2 0,c 3 0,c 3 0⟩
  | 115 => ⟨c 3 2,c 1 0,c 1 3,c 3 0,c 2 3⟩
  | 116 => ⟨c 0 0,c 0 2,c 0 1,c 1 1,c 3 2⟩
  | 117 => ⟨c 3 0,c 3 2,c 0 1,c 1 1,c 3 2⟩
  | 118 => ⟨c 0 2,c 2 1,c 2 1,c 2 0,c 1 3⟩
  | 119 => ⟨c 3 2,c 1 2,c 1 2,c 2 0,c 3 0⟩
  | 120 => ⟨c 0 0,c 0 0,c 0 0,c 0 0,c 1 3⟩
  | 121 => ⟨c 2 0,c 2 0,c 0 0,c 0 0,c 1 3⟩
  | 122 => ⟨c 0 2,c 1 3,c 1 0,c 2 0,c 0 1⟩
  | 123 => ⟨c 2 2,c 3 0,c 3 3,c 2 0,c 3 1⟩
  | 124 => ⟨c 0 0,c 0 2,c 0 1,c 3 1,c 0 3⟩
  | 125 => ⟨c 2 0,c 2 2,c 0 1,c 3 1,c 0 3⟩
  | 126 => ⟨c 0 2,c 1 1,c 1 1,c 1 0,c 1 3⟩
  | _ => ⟨c 2 2,c 3 2,c 3 2,c 1 0,c 0 1⟩

def shadow (x y : V) (q : Q) (c : Bool) (i : Fin 8) :=
  grey x y (16*q.val+8*c.toNat+i.val)
def pause (p : Ports) : Bool := p.r.1==0 && p.d.1==0 && p.u.1==0
theorem greyOpen : ∀ x y : V, x≠0 → y≠0 → x≠y → ∀ q : Q, ∀ b : Bool,
    shadow x y q b 0=picture x y (q,false) := by decide +kernel
theorem greyEdges : ∀ x y : V, x≠0 → y≠0 → x≠y → ∀ q : Q, ∀ b : Bool, ∀ i : Fin 8,
    let req := if i=0 then some b else none
    let p := shadow x y q b i
    (control x y req p).1=b ∧
    fixed x y b p =
      (if i=7 then picture x y (Receiver.shift q b,false) else shadow x y q b (i+1)) :=
  by decide +kernel
theorem boundary : ∀ x y : V, x≠0 → y≠0 → x≠y → ∀ q : Q, ∀ m b : Bool, ∀ i : Fin 8,
    pause (tracePoint x y (q,m) b i) = (i==0) := by decide +kernel
end Native
#print axioms Native.greyOpen
#print axioms Native.greyEdges
#print axioms Native.boundary

-- Control
namespace Native
open Obelisk.Readings.MixedWrites.Persistent
open Encounter Pulse SelfRoute Receiver BoundaryFoundation Relational OriginInterval
open EncounterOrigin (Reads)
open CommonOnly (aa bb abab)
open ObeliskV6.Bridges.QuaternionClass (Q)
set_option autoImplicit false
set_option maxHeartbeats 600000
set_option maxRecDepth 28000

-- Deleting precisely the guarded write, with no changes to probes, selector or contact.
def muted (s : Seed) (req : Option Bool) (z : Box) :=
  let g := Native.probes s.x s.y req z
  contact s.x s.y (z.1,g.1,z.2.2) g.2.1
def quiet (s : Seed) := muted s none
def ask (s : Seed) (z : Box) (b : Bool) := run (quiet s) 7 (muted s (some b) z)
def controlBox (s : Seed) (w : W) := w.foldl (ask s) (startBox s)
def controlBit (s : Seed) (w : W) := readBox s (controlBox s w)
theorem muting (s : Seed) (req : Option Bool) (p : Ports) :
    muted s req (packAt s p)=
      packAt s (fixed s.x.1 s.y.1 (control s.x.1 s.y.1 req p).1 p) := by
  rw [muted,packAt,probeLaw _ _ _ s.lit s.free]
  exact fired _ _ _ s.lit s.free _ _ _ _
theorem greyCycle (s : Seed) (q : Q) (b : Bool) :
    ask s (embed s (q,false)) b=embed s (Receiver.shift q b,false) := by
  let t := fun i => packAt s (shadow s.x.1 s.y.1 q b i)
  have h : embed s (q,false)=t 0 :=
    congrArg (packAt s) (greyOpen _ _ s.lit.1 s.lit.2.1 s.lit.2.2 q b).symm
  rw [h]
  apply eight (quiet s) (muted s (some b)) t
  intro i
  have g := greyEdges _ _ s.lit.1 s.lit.2.1 s.lit.2.2 q b i
  have step : muted s (if i=0 then some b else none) (t i) =
      if i=7 then embed s (Receiver.shift q b,false) else t (i+1) := by
    unfold t
    rw [muting,g.1,g.2]
    split <;> rfl
  by_cases hi : i=0
  · rw [ite_eq_left hi] at step ⊢;exact step
  · rw [ite_eq_right hi] at step ⊢;exact step
theorem greyWord (s : Seed) (w : W) :
    controlBox s w=embed s (code w,false) := by
  induction w using List.reverseRecOn with
  | nil => exact blank s
  | append_singleton w c ih =>
    have h : controlBox s (w++[c])=ask s (controlBox s w) c := by
      simp only [controlBox,List.foldl_append,List.foldl_cons,List.foldl_nil]
    rw [h,ih,greyCycle,Receiver.multiplication,BoundaryFoundation.join]
    simp only [BoundaryFoundation.code,(ObeliskV6.Bridges.QuaternionClass.one_mul _).2]
theorem greyEight (s : Seed) (q : Q) :
    run (quiet s) 8 (embed s (q,false)) =
    embed s (Receiver.shift q (Native.next (q,false)),false) := by
  have k : quiet s (embed s (q,false))=muted s (some (Native.next (q,false))) (embed s (q,false)) := by
    unfold quiet embed
    rw [muting,muting,(oriented s (q,false) false).2]
  rw [show 8=1+7 by decide,Encounter.add]
  change run (quiet s) 7 (quiet s (embed s (q,false)))=_
  rw [k]
  exact greyCycle s q _
theorem returns (s : Seed) : run (quiet s) 64 (startBox s)=startBox s := by
  let f := fun q : Q => Receiver.shift q (Native.next (q,false))
  have a (n : Nat) : run (quiet s) (n*8) (startBox s)=embed s (run f n 0,false) := by
    induction n with
    | zero => exact blank s
    | succ n ih => rw [Nat.succ_mul,Encounter.add,ih,greyEight];rfl
  have ret : run f 8 0=0 := by unfold f; decide +kernel
  have e := a 8
  rw [ret] at e
  exact e.trans (blank s).symm

theorem bareExact (s : Seed) : Exact (controlBit s) := by
  intro u v
  constructor
  · intro h
    have test : ∀ i j : Q, (∀ t : Q,
        output (ObeliskV6.Bridges.QuaternionClass.mul i t,false) =
        output (ObeliskV6.Bridges.QuaternionClass.mul j t,false)) → i=j := by decide +kernel
    apply test
    intro t
    have a := congrFun h (BoundaryFoundation.rep t)
    simp only [Future,controlBit,greyWord,readable,BoundaryFoundation.join,BoundaryFoundation.reps] at a
    exact a
  · intro e
    funext t
    simp only [Future,controlBit,greyWord,BoundaryFoundation.join,e]

theorem contrast (s : Seed) :
    Doubles (controlBit s) ∧ ¬ Break (controlBit s) ∧
    (∀ t, controlBox s (abab++t)=controlBox s (baba++t)) ∧
    run (quiet s) 64 (startBox s)=startBox s ∧
    Regime (answer s) ∧ Break (answer s) :=
  ⟨(triangle.mp (bareExact s)).1,fun b => b ((bareExact s _ _).mpr (by decide +kernel)),
    fun t => by rw [greyWord,greyWord,BoundaryFoundation.join,BoundaryFoundation.join,
      show code abab=code baba by decide +kernel],returns s,(observer s).1,(observer s).2.1⟩

def which (b : Bool) : W := if b then baba else abab
theorem cost (s : Seed) {Y : Type} (tag : Bool → Y) :
    Reads (fun b => (controlBox s (which b),tag b)) (fun b => Future (answer s) (which b))
      ↔ tag false ≠ tag true := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro k e
    have t : controlBox s (which false)=controlBox s (which true) := by
      rw [greyWord,greyWord,show code (which false)=code (which true) by decide +kernel]
    exact (observer s).2.1 (k false true (Prod.ext t e))
  · intro sep i j t
    have a := (Prod.mk.inj t).2
    cases i <;> cases j
    · rfl
    · exact (sep a).elim
    · exact (sep a.symm).elim
    · rfl
end Native
#print axioms Native.muting
#print axioms Native.greyCycle
#print axioms Native.greyWord
#print axioms Native.greyEight
#print axioms Native.returns
#print axioms Native.bareExact
#print axioms Native.contrast
#print axioms Native.cost

-- Reach
namespace Internal
open BoundaryFoundation Receiver Native Relational
open EncounterOrigin (Reads)
open CommonOnly (aa abab)
open ObeliskV6.Bridges.QuaternionClass (Q)
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 54000000
set_option synthInstance.maxSize 4000

def advance (r : Rule) (p : Point) := move r p (Native.next p)
def live (r : Rule) (n : Nat) := Encounter.run (advance r) n home
def tri (r : Rule) (p : Point) :=
  (Native.next p,Native.next (advance r p),Native.next (advance r (advance r p)))
def abb (r : Rule) (p : Point) := tri r p=(false,true,true)
def turn4 (r : Rule) (p : Point) :=
  let a := tri r p
  a.1≠a.2.1 ∧ a.2.1≠a.2.2 ∧ a.2.2=(tri r (advance r p)).2.2
def hit (r : Rule) := ∃ n, abb r (live r n)
def longer (r : Rule) := ∃ n, turn4 r (live r n)
def tie (r : Rule) := atWord r aa=atWord r abab
def fence (r : Rule) : Nat := match number r with
  | 0 => 21845
  | 12 => 37009
  | 28 => 37009
  | 44 => 37009
  | 51 => 8481
  | 55 => 8481
  | 59 => 8481
  | 60 => 37009
  | 63 => 8481
  | 64 => 21845
  | 115 => 8481
  | 119 => 8481
  | 123 => 8481
  | 127 => 8481
  | 128 => 21845
  | 179 => 8481
  | 183 => 8481
  | 187 => 8481
  | 191 => 8481
  | 192 => 21845
  | 243 => 8481
  | 247 => 8481
  | 251 => 8481
  | 255 => 8481
  | 256 => 21845
  | 268 => 37009
  | 269 => 37009
  | 284 => 37009
  | 285 => 37009
  | 300 => 37009
  | 316 => 37009
  | 320 => 21845
  | 362 => 8481
  | 384 => 21845
  | 448 => 21845
  | 512 => 21845
  | 524 => 37009
  | 526 => 1575
  | 540 => 37009
  | 556 => 37009
  | 558 => 1575
  | 572 => 37009
  | 576 => 21845
  | 640 => 21845
  | 661 => 37009
  | 704 => 21845
  | 768 => 21845
  | 780 => 37009
  | 781 => 37009
  | 782 => 1575
  | 783 => 1575
  | 796 => 37009
  | 797 => 37009
  | 798 => 1575
  | 799 => 1575
  | 812 => 37009
  | 813 => 37009
  | 814 => 1575
  | 815 => 1575
  | 819 => 1569
  | 828 => 37009
  | 829 => 37009
  | 830 => 1575
  | 831 => 1575
  | 832 => 21845
  | 896 => 21845
  | 960 => 21845
  | 1024 => 21845
  | 1075 => 8481
  | 1079 => 8481
  | 1083 => 8481
  | 1087 => 8481
  | 1088 => 21845
  | 1139 => 8481
  | 1143 => 8481
  | 1147 => 8481
  | 1151 => 8481
  | 1152 => 21845
  | 1203 => 8481
  | 1207 => 8481
  | 1211 => 8481
  | 1215 => 8481
  | 1216 => 21845
  | 1267 => 8481
  | 1271 => 8481
  | 1275 => 8481
  | 1279 => 8481
  | 1280 => 21845
  | 1344 => 21845
  | 1386 => 8481
  | 1408 => 21845
  | 1472 => 21845
  | 1536 => 21845
  | 1600 => 21845
  | 1638 => 43691
  | 1664 => 21845
  | 1685 => 37009
  | 1728 => 21845
  | 1792 => 21845
  | 1856 => 21845
  | 1920 => 21845
  | 1984 => 21845
  | 2048 => 21845
  | 2099 => 8481
  | 2103 => 8481
  | 2107 => 8481
  | 2111 => 8481
  | 2112 => 21845
  | 2163 => 8481
  | 2167 => 8481
  | 2171 => 8481
  | 2175 => 8481
  | 2176 => 21845
  | 2227 => 8481
  | 2231 => 8481
  | 2235 => 8481
  | 2239 => 8481
  | 2240 => 21845
  | 2291 => 8481
  | 2295 => 8481
  | 2299 => 8481
  | 2303 => 8481
  | 2304 => 21845
  | 2368 => 21845
  | 2410 => 8481
  | 2432 => 21845
  | 2457 => 21845
  | 2496 => 21845
  | 2560 => 21845
  | 2624 => 21845
  | 2688 => 21845
  | 2709 => 37009
  | 2752 => 21845
  | 2816 => 21845
  | 2880 => 21845
  | 2944 => 21845
  | 3008 => 21845
  | 3072 => 21845
  | 3123 => 8481
  | 3127 => 8481
  | 3131 => 8481
  | 3135 => 8481
  | 3136 => 21845
  | 3187 => 8481
  | 3191 => 8481
  | 3195 => 8481
  | 3199 => 8481
  | 3200 => 21845
  | 3251 => 8481
  | 3255 => 8481
  | 3259 => 8481
  | 3263 => 8481
  | 3264 => 21845
  | 3276 => 40977
  | 3315 => 8481
  | 3319 => 8481
  | 3323 => 8481
  | 3327 => 8481
  | 3328 => 21845
  | 3392 => 21845
  | 3434 => 8481
  | 3456 => 21845
  | 3520 => 21845
  | 3584 => 21845
  | 3648 => 21845
  | 3712 => 21845
  | 3733 => 37009
  | 3776 => 21845
  | 3840 => 21845
  | 3904 => 21845
  | 3968 => 21845
  | 4032 => 21845
  | 4035 => 43691
  | 4039 => 43691
  | 4043 => 43691
  | 4044 => 43707
  | 4045 => 43707
  | 4046 => 43691
  | 4047 => 43691
  | 4051 => 43691
  | 4055 => 43691
  | 4057 => 21845
  | 4059 => 43691
  | 4060 => 43707
  | 4061 => 43707
  | 4062 => 43691
  | 4063 => 43691
  | 4067 => 43691
  | 4070 => 43691
  | 4071 => 43691
  | 4075 => 43691
  | 4076 => 43707
  | 4077 => 43707
  | 4078 => 43691
  | 4079 => 43691
  | 4083 => 43691
  | 4086 => 43691
  | 4087 => 43691
  | 4089 => 60351
  | 4091 => 43691
  | 4092 => 43707
  | 4093 => 43707
  | 4094 => 43691
  | 4095 => 43691

  | _ => 0
def Enclosed (r : Rule) (k : Nat) :=
  member k home=true ∧ ∀ q : Q, ∀ b : Bool, member k (q,b)=true →
    member k (advance r (q,b))=true ∧
    (turn4 r (q,b) → r=first) ∧ (abb r (q,b) → tie r → r=first)
theorem chart : ∀ a b c d e f : D,
    let r : Rule := ⟨a,b,c,d,e,f⟩
    tests r=true → Enclosed r (fence r) := by
  unfold Enclosed turn4 abb tie
  decide +kernel
end Internal
#print axioms Internal.chart

-- Motif
namespace Internal
open BoundaryFoundation Receiver Native Relational
open EncounterOrigin (Reads)
open CommonOnly (aa bb abab)
open ObeliskV6.Bridges.QuaternionClass (Q)
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 30000000
set_option synthInstance.maxSize 4000

theorem liveBound (r : Rule) (h : Square r) (n : Nat) :
    (turn4 r (live r n) → r=first) ∧ (abb r (live r n) → tie r → r=first) := by
  have k := chart r.e r.o r.s r.E r.O r.S (tested r h)
  have a (m : Nat) : member (fence r) (live r m)=true := by
    induction m with
    | zero => exact k.1
    | succ m ih => exact (k.2 _ _ ih).1
  exact (k.2 _ _ (a n)).2
theorem anonymity (r : Rule) (h : Square r) : longer r ↔ r=first := by
  constructor
  · rintro ⟨n,e⟩
    exact (liveBound r h n).1 e
  · rintro rfl
    exact ⟨2,by unfold turn4; decide +kernel⟩
theorem generated (r : Rule) (h : Square r) (a : tie r) : hit r ↔ r=first := by
  constructor
  · rintro ⟨n,e⟩
    exact (liveBound r h n).2 e a
  · rintro rfl
    exact ⟨3,by unfold abb; decide +kernel⟩
theorem positions (n : Nat) : live first n=node (age n) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change advance first (live first n)=_
    rw [ih,advance,link]
    rfl
theorem uniqueOccurrence (n : Nat) :
    (turn4 first (live first n) ↔ n=2) ∧ (abb first (live first n) ↔ n=3) := by
  have bound (k : Nat) : 5≤(age (5+k)).val := by
    induction k with
    | zero => decide +kernel
    | succ k ih =>
      exact (by decide +kernel : ∀ i : N, 5≤i.val → 5≤(tick13 i).val) _ ih
  have a : (turn4 first (node (age n)) ↔ age n=2) ∧ (abb first (node (age n)) ↔ age n=3) :=
    (by unfold turn4 abb; decide +kernel :
      ∀ i : N, (turn4 first (node i) ↔ i=2) ∧ (abb first (node i) ↔ i=3)) (age n)
  have d := (by decide +kernel : ∀ i : N, (i=2 ↔ i.val=2) ∧ (i=3 ↔ i.val=3)) (age n)
  rw [positions,a.1,a.2,d.1,d.2]
  by_cases h : n<5
  · have x := ages (⟨n,by omega⟩ : N)
    change age n=_ at x
    rw [x]
    exact ⟨Iff.rfl,Iff.rfl⟩
  · have x := bound (n-5)
    rw [show 5+(n-5)=n by omega] at x
    omega

def tied (r : Rule) (u : W) := atWord r (u++aa)=atWord r (u++abab)
theorem reverseTest : ∀ a b c d e f : D,
    let r : Rule := ⟨a,b,c,d,e,f⟩
    tests r=true → tied r [] → tied r [false] → tied r [true] →
    atWord r abab ≠ atWord r baba → Class r := by
  unfold tied Class
  decide +kernel
theorem exactBreak (r : Rule) (h : Doubles (atWord r)) :
    (Break (atWord r) ↔ Active r) ∧ (Break (atWord r) ↔ Class r) := by
  have sq : Square r := fun w => BoundaryFoundation.now ((h w).1)
  have k : Break (atWord r) ↔ Class r := by
    refine ⟨fun g => ?_,breaks⟩
    have a (u) : tied r u := BoundaryFoundation.now ((h u).2)
    exact reverseTest r.e r.o r.s r.E r.O r.S (tested r sq) (a []) (a [false]) (a [true])
      (fun t => g ((predicts _ _ _).mpr t))
  exact ⟨k.trans ⟨active,fun ac => (characterize r).mp ⟨sq,ac⟩⟩,k⟩

def blocks : Rule := ⟨0,3,0,3,0,3⟩
def constantB : Rule := ⟨2,2,2,1,1,1⟩
theorem flat (r : Rule) (h : ∀ q : Q, ∀ b : Bool,
    aa.foldl (move r) (q,b)=bb.foldl (move r) (q,b)) : Square r := by
  intro w
  simp only [atWord,List.foldl_append]
  exact h _ _
theorem rivals :
    (Square blocks ∧ ¬Break (atWord blocks) ∧ hit blocks ∧ ¬tie blocks) ∧
    (Doubles (atWord constantB) ∧ ¬Break (atWord constantB)) := by
  refine ⟨⟨flat _ (by decide +kernel),fun x => x ((predicts _ _ _).mpr (by decide +kernel)),
    ⟨2,by unfold abb; decide +kernel⟩,by unfold tie; decide +kernel⟩,
    ?_,fun x => x ((predicts _ _ _).mpr (by decide +kernel))⟩
  intro w
  constructor
  · exact (predicts _ _ _).mpr (flat constantB (by decide +kernel) w)
  · rw [predicts]
    simp only [atWord,List.foldl_append]
    exact (by decide +kernel : ∀ q : Q, ∀ b : Bool, aa.foldl (move constantB) (q,b)=
      abab.foldl (move constantB) (q,b)) _ _
theorem shorter (n : Nat) :
    (∃ r, Square r ∧ ¬Break (atWord r) ∧ ∃ k, tri first (live first n)=tri r (live r k)) ∧
    (∃ r, Doubles (atWord r) ∧ ¬Break (atWord r) ∧ ∃ k,
      (Native.next (live first n),Native.next (advance first (live first n)))=
      (Native.next (live r k),Native.next (advance r (live r k)))) := by
  have j : ∀ i : N, ∃ k : Fin 5, (tri first (node i)=tri plain (live plain k.val) ∨
      tri first (node i)=tri blocks (live blocks k.val)) := by decide +kernel
  let p := fun (r : Rule) (z : Point) => (Native.next z,Native.next (advance r z))
  have v : ∀ i : N, ∃ k : Fin 2, (p first (node i)=p plain (live plain k.val) ∨
      p first (node i)=p constantB (live constantB k.val)) := by
    unfold p
    decide +kernel
  rw [positions]
  constructor
  · obtain ⟨k,z|z⟩ := j (age n)
    · exact ⟨plain,fun u => BoundaryFoundation.now ((stripped.1.1 u).1),stripped.1.2,k.val,z⟩
    · exact ⟨blocks,rivals.1.1,rivals.1.2.1,k.val,z⟩
  · obtain ⟨k,z|z⟩ := v (age n)
    · exact ⟨plain,stripped.1.1,stripped.1.2,k.val,z⟩
    · exact ⟨constantB,rivals.2.1,rivals.2.2,k.val,z⟩
end Internal
#print axioms Internal.liveBound
#print axioms Internal.anonymity
#print axioms Internal.generated
#print axioms Internal.positions
#print axioms Internal.uniqueOccurrence
#print axioms Internal.reverseTest
#print axioms Internal.exactBreak
#print axioms Internal.flat
#print axioms Internal.rivals
#print axioms Internal.shorter

-- End
namespace Native
open Obelisk.Readings.MixedWrites.Persistent
open Encounter Pulse SelfRoute Receiver BoundaryFoundation Relational OriginInterval
open EncounterOrigin (Reads)
open CommonOnly (aa bb abab)
open Internal (live advance)
set_option autoImplicit false
set_option maxHeartbeats 1400000
set_option maxRecDepth 22000

theorem eightInside {X : Type} (f : X → X) (t : Fin 8 → X)
    (h : ∀ i : Fin 8, i≠7 → f (t i)=t (i+1)) (i : Fin 8) :
    run f i.val (t 0)=t i := by
  have h0 : f (t 0)=t 1 := h 0 (by decide)
  have h1 : f (t 1)=t 2 := h 1 (by decide)
  have h2 : f (t 2)=t 3 := h 2 (by decide)
  have h3 : f (t 3)=t 4 := h 3 (by decide)
  have h4 : f (t 4)=t 5 := h 4 (by decide)
  have h5 : f (t 5)=t 6 := h 5 (by decide)
  have h6 : f (t 6)=t 7 := h 6 (by decide)
  have a : ∀ j : Fin 8, j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 ∨ j=6 ∨ j=7 := by decide
  rcases a i with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;>
    simp only [Encounter.run,h0,h1,h2,h3,h4,h5,h6]

def actual (s : Seed) (z : Box) := (Native.probes s.x s.y none z).2.1
def routed (s : Seed) (n : Nat) := actual s (closed s n)
theorem phase (s : Seed) (n : Nat) (i : Fin 8) :
    let z := run (freeStep s) (n*8+i.val) (startBox s)
    pause z.1=(i==0) ∧ actual s z=Native.next (live first n) := by
  let p := live first n
  let b := Native.next p
  let t := tracePoint s.x.1 s.y.1 p b
  let a := fun j => packAt s (t j)
  have g (j : Fin 8) : control s.x.1 s.y.1 none (t j) =
      control s.x.1 s.y.1 (if j=0 then some b else none) (t j) := by
    by_cases h : j=0
    · subst j
      unfold t
      rw [(oriented s p b).1,ite_eq_left rfl]
      exact (oriented s p b).2
    · rw [ite_eq_right h]
  have h : ∀ j : Fin 8, j≠7 → freeStep s (a j)=a (j+1) := by
    intro j ne
    have k : freeStep s (a j)=Native.tick s.x s.y (if j=0 then some b else none) (a j) := by
      change Native.tick s.x s.y none (packAt s (t j))=_
      unfold a
      rw [commutes,commutes]
      simp only [model,g j]
    rw [k]
    have d := stage s p b j
    rw [ite_eq_right ne] at d
    exact d
  have st : closed s n=a 0 := by
    rw [orbit,← Internal.positions]
    exact congrArg (packAt s) (oriented s p b).1.symm
  have ready : run (freeStep s) (n*8+i.val) (startBox s)=a i := by
    rw [Encounter.add]
    change run (freeStep s) i.val (closed s n)=_
    rw [st,eightInside _ _ h]
  dsimp only
  rw [ready]
  constructor
  · exact boundary _ _ s.lit.1 s.lit.2.1 s.lit.2.2 p.1 p.2 b i
  · unfold actual a packAt
    rw [probeLaw _ _ _ s.lit s.free]
    change (control s.x.1 s.y.1 none (t i)).1=_
    rw [g]
    exact (Native.edges _ _ s.lit.1 s.lit.2.1 s.lit.2.2 p.1 p.2 b i).1

theorem selection (s : Seed) (n : Nat) :
    routed s n=Native.next (live first n) := (phase s n 0).2
theorem event (s : Seed) (n : Nat) :
    (routed s n≠routed s (n+1) ∧ routed s (n+1)≠routed s (n+2) ∧
      routed s (n+2)=routed s (n+3) ↔ n=2) ∧
    (routed s n=false ∧ routed s (n+1)=true ∧ routed s (n+2)=true ↔ n=3) := by
  simp only [selection]
  constructor
  · exact (Internal.uniqueOccurrence n).1
  · have h : ∀ a b c : Bool, (a=false ∧ b=true ∧ c=true) ↔
        (a,b,c)=(false,true,true) := by decide
    rw [h]
    exact (Internal.uniqueOccurrence n).2

def mark (s : Seed) (w : W) := (device s w).1.e.1 != 0
theorem marks (s : Seed) (w : W) : mark s w=(atWord first w).2 := by
  have h : ∀ x y : V, x≠0 → y≠0 → x≠y →
    ∀ q b, ((picture x y (q,b)).e.1 != 0)=b := by decide +kernel
  rw [mark,interaction]
  exact h _ _ s.lit.1 s.lit.2.1 s.lit.2.2 _ _
theorem repairAll (s : Seed) :
    Reads (fun w => (controlBox s w,mark s w)) (Future (answer s)) ∧
    ∀ {Y : Type} (tag : W → Y), Reads (fun w => (controlBox s w,tag w)) (Future (answer s)) →
    tag abab ≠ tag baba := by
  constructor
  · rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
    intro u v h
    simp only [greyWord,marks,Prod.mk.injEq] at h
    rw [full,interaction,interaction]
    apply congrArg (embed s)
    exact Prod.ext (by rw [product,product]; exact (Prod.mk.inj (faithful s h.1)).1) h.2
  · intro Y tag t
    rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at t
    intro e
    have k : controlBox s abab=controlBox s baba := by
      rw [greyWord,greyWord,show BoundaryFoundation.code abab=BoundaryFoundation.code baba by decide +kernel]
    exact (observer s).2.1 (t abab baba (Prod.ext k e))

theorem classification (r : Rule) (s : Seed) (sq : Square r) (j : Internal.longer r) :
    (∀ w, device s w=embed s (atWord r w)) ∧
    (∀ n, closed s n=embed s (live r n)) ∧
    Regime (answer s) ∧ Break (answer s) ∧ Turn (answer s) ∧
    Reads (fun w => watch s (device s w)) (Future (answer s)) ∧
    ∀ (b : W → Fin 3 → Bool), ¬ Reads b (Future (answer s)) := by
  obtain rfl := (Internal.anonymity _ sq).mp j
  exact ⟨interaction s,fun n => by rw [orbit,Internal.positions],
    (observer s).1,(observer s).2.1,(observer s).2.2.1,(sharp s).1,(sharp s).2.1⟩
end Native
#print axioms Native.eightInside
#print axioms Native.phase
#print axioms Native.selection
#print axioms Native.event
#print axioms Native.marks
#print axioms Native.repairAll
#print axioms Native.classification

-- First
namespace FirstVisit
open BoundaryFoundation Relational Receiver
open CommonOnly (aa bb abab)
open ObeliskV6.Bridges.QuaternionClass (Q)
set_option autoImplicit false
set_option maxHeartbeats 2000000
set_option maxRecDepth 20000

abbrev M := W → Bool
abbrev A : W := [false]
abbrev B : W := [true]
abbrev AB : W := [false,true]
abbrev BA : W := [true,false]
abbrev ABA : W := [false,true,false]
abbrev BAB : W := [true,false,true]
abbrev BBA : W := [true,true,false]
abbrev BAA : W := [true,false,false]
abbrev BABAB : W := [true,false,true,false,true]
abbrev C := BoundaryFoundation.code

-- Only unsigned incidence appears in the first-visit law.
def place (w : W) := (C w).val % 4
def NewAt (w : W) : Prop := ∀ j : Fin w.length, place (w.take j.val) ≠ place w
def apart (w : W) (c : Bool) := c == (place w == 1 || place w == 2)
def openAt (m : M) (w : W) := m w=false ∧ NewAt w
def Blind (m : M) := ∀ u v : W, openAt m u → openAt m v →
  ∀ a b : Bool, apart u a=apart v b → m (u++[a])=m (v++[b])
def Moves (m : M) := ∃ u v : W, openAt m u ∧ openAt m v ∧
  ∃ a b : Bool, m (u++[a]) ≠ m (v++[b])
def FreshLaw (m : M) := ∀ u : W, openAt m u → ∀ a, m (u++[a])=apart u a
def SquarePatch (m : M) :=
  m aa=m abab ∧ m bb=m abab ∧ m BAA=m BABAB
def Source (m : M) := m []=false ∧ Blind m ∧ Moves m
def State (m : M) (u : W) : Point := (C u,m u)
def Reusable (m : M) := ∀ u v, State m u=State m v → ∀ b, m (u++[b])=m (v++[b])
def Real (m : M) := Source m ∧ Doubles m ∧ Reusable m
def SeenSign (m : M) := State m []=(0,false) ∧ State m baba=(4,false) ∧
  m B=false ∧ m BABAB=true
theorem sites : NewAt [] ∧ NewAt A ∧ NewAt AB ∧ NewAt ABA ∧ NewAt B ∧
    NewAt BA ∧ NewAt BAB ∧ NewAt BBA ∧ ¬ NewAt baba := by
  unfold NewAt
  decide +kernel
theorem patch {m : M} (h : Doubles m) : SquarePatch m :=
  ⟨BoundaryFoundation.now (h []).2,
    (BoundaryFoundation.now (h []).1).symm.trans (BoundaryFoundation.now (h []).2),
    BoundaryFoundation.now (h B).2⟩

theorem orientation {m : M} (s : Source m) (eq : m aa=m abab) : FreshLaw m := by
  have start : openAt m [] := ⟨s.1,sites.1⟩
  have act (u) (h : openAt m u) (c : Bool) :
      m (u++[c])=if apart u c then m A else m B := by
    cases e : apart u c
    · exact s.2.1 u [] h start c true e
    · exact s.2.1 u [] h start c false e
  have diff : m A ≠ m B := by
    obtain ⟨u,v,hu,hv,a,b,k⟩ := s.2.2
    intro z
    apply k
    rw [act u hu,act v hv,z]
    simp
  have a : m A=true := by
    cases z : m A with
    | true => rfl
    | false =>
      have atA : openAt m A := ⟨z,sites.2.1⟩
      have atAB : openAt m AB := ⟨act A atA true |>.trans z,sites.2.2.1⟩
      have atABA : openAt m ABA := ⟨act AB atAB false |>.trans z,sites.2.2.2.1⟩
      have d : m aa=m B := act A atA false
      have e : m abab=m A := act ABA atABA true
      exact (diff (e.symm.trans (eq.symm.trans d))).elim
  have b : m B=false := by
    cases z : m B
    · rfl
    · exact (diff (a.trans z.symm)).elim
  intro u h c
  rw [act _ h,a,b]
  cases apart u c <;> rfl

theorem sign {m : M} (s : Source m) (eq : SquarePatch m) :
    FreshLaw m ∧ m B=false ∧ m BA=false ∧ m BAB=false ∧ m baba=false ∧
    m aa=true ∧ m abab=true ∧ m BABAB=true ∧ SeenSign m ∧ Break m := by
  have f := orientation s eq.1
  have a : m B=false := f [] ⟨s.1,sites.1⟩ true
  have t : openAt m B := ⟨a,sites.2.2.2.2.1⟩
  have b : m BA=false := f B t false
  have u : openAt m BA := ⟨b,sites.2.2.2.2.2.1⟩
  have c : m BAB=false := f BA u true
  have v : openAt m BAB := ⟨c,sites.2.2.2.2.2.2.1⟩
  have d : m baba=false := f BAB v false
  have p : m abab=true := eq.2.1.symm.trans (f B t true)
  have e : m BABAB=true := eq.2.2.symm.trans (f BA u false)
  exact ⟨f,a,b,c,d,eq.1.trans p,p,e,⟨Prod.ext rfl s.1,Prod.ext rfl d,a,e⟩,
    fun j => Bool.noConfusion (p.symm.trans ((BoundaryFoundation.now j).trans d))⟩

def path (m : M) : Nat → W
  | 0 => []
  | n+1 => let w := path m n
           w++[Native.next (State m w)]
def contact (m : M) (n : Nat) := Native.next (State m (path m n))
def Turn4 (m : M) (n : Nat) :=
  contact m n ≠ contact m (n+1) ∧ contact m (n+1) ≠ contact m (n+2) ∧
  contact m (n+2)=contact m (n+3)
theorem four {m : M} (s : Source m) (eq : SquarePatch m) :
    path m 6=[true,false,true,false,true,true] ∧ Turn4 m 2 := by
  obtain ⟨_,a,b,c,d,_,_,e,_⟩ := sign s eq
  have p0 : contact m 0=true := by change Native.next (C [],m [])=_; rw [s.1];rfl
  have p1 : path m 1=B := by change path m 0++[contact m 0]=_;rw [p0];rfl
  have t1 : contact m 1=false := by rw [contact,p1,State,a];rfl
  have p2 : path m 2=BA := by change path m 1++[contact m 1]=_;rw [p1,t1];rfl
  have t2 : contact m 2=true := by rw [contact,p2,State,b];rfl
  have p3 : path m 3=BAB := by change path m 2++[contact m 2]=_;rw [p2,t2];rfl
  have t3 : contact m 3=false := by rw [contact,p3,State,c];rfl
  have p4 : path m 4=baba := by change path m 3++[contact m 3]=_;rw [p3,t3];rfl
  have t4 : contact m 4=true := by rw [contact,p4,State,d];rfl
  have p5 : path m 5=BABAB := by change path m 4++[contact m 4]=_;rw [p4,t4];rfl
  have t5 : contact m 5=true := by rw [contact,p5,State,e];rfl
  constructor
  · change path m 5++[contact m 5]=_
    rw [p5,t5];rfl
  · unfold Turn4
    rw [t2,t3,t4,t5];decide
end FirstVisit
#print axioms FirstVisit.sites
#print axioms FirstVisit.patch
#print axioms FirstVisit.orientation
#print axioms FirstVisit.sign
#print axioms FirstVisit.four

-- Closure
namespace FirstVisit
open BoundaryFoundation Relational Receiver Catalog OriginInterval
open CommonOnly (aa bb abab I idx)
open EncounterOrigin (Reads)
set_option autoImplicit false
set_option maxHeartbeats 2500000
set_option maxRecDepth 20000
def rowM (m : M) (i : I) := m (CommonOnly.rep i)
theorem normal {m : M} (h : Doubles m) (w : W) : m w=rowM m (idx w) :=
  BoundaryFoundation.now (CommonOnly.normal h w)
theorem closeStep {m : M} (k : Real m) (i j : I) (b : Bool)
    (q : C (CommonOnly.rep i)=C (CommonOnly.rep j)) (eq : rowM m i=rowM m j) :
    rowM m (CommonOnly.step i b)=rowM m (CommonOnly.step j b) := by
  have e := k.2.2 _ _ (Prod.ext q eq) b
  rw [normal k.2.1,normal k.2.1 (CommonOnly.rep j++[b]),CommonOnly.splits,CommonOnly.splits,
    CommonOnly.reps,CommonOnly.reps] at e
  exact e
theorem notOff {b : Bool} (h : b=false → False) : b=true := by
  cases b
  · exact (h rfl).elim
  · rfl
theorem clash {b : Bool} (o : b=true) (z : b=false) : False :=
  Bool.noConfusion (o.symm.trans z)
theorem allRows {m : M} (k : Real m) : ∀ i : I, rowM m i=(Receiver.unit i).2 := by
  obtain ⟨f,b,ba,bab,ba4,sq,_⟩ := sign k.1 (patch k.2.1)
  have h (i j : I) (c : Bool) (q : C (CommonOnly.rep i)=C (CommonOnly.rep j)) :=
    closeStep k i j c q
  have r0 : rowM m 0=false := k.1.1
  have r1 : rowM m 1=true := f [] ⟨r0,sites.1⟩ false
  have r2 : rowM m 2=false := b
  have r4 : rowM m 4=false := ba
  have r6 : rowM m 6=false := bab
  have r7 : rowM m 7=false := ba4
  have r8 : rowM m 8=true := sq
  have r15 : rowM m 15=true :=
    (BoundaryFoundation.now (CommonOnly.same k.2.1 (u:=CommonOnly.rep 15) (v:=BAA)
       (by decide +kernel))).trans (f BA ⟨ba,sites.2.2.2.2.2.1⟩ false)
  have r16 : rowM m 16=true :=
    (BoundaryFoundation.now (CommonOnly.same k.2.1 (u:=CommonOnly.rep 16) (v:=BAB++B)
       (by decide +kernel))).trans (f BAB ⟨bab,sites.2.2.2.2.2.2.1⟩ true)
  have r12to10 (e : rowM m 12=false) : rowM m 10=false :=
    (h 12 4 true (by decide +kernel) (e.trans r4.symm)).trans r6
  have r11to12 (e : rowM m 11=false) : rowM m 12=false :=
    (h 11 2 false (by decide +kernel) (e.trans r2.symm)).trans r4
  have r9 : rowM m 9=true := by
    apply notOff
    intro a
    have e := a.trans r0.symm
    have p : rowM m 10=true := (h 9 0 false (by decide +kernel) e).trans r1
    have t : rowM m 11=false := (h 9 0 true (by decide +kernel) e).trans r2
    exact clash p (r12to10 (r11to12 t))
  have r14 : rowM m 14=true := by
    apply notOff
    intro a
    have e (w : W) (i : I) (q : idx w=i) : m w=rowM m i := (normal k.2.1 w).trans (congrArg _ q)
    have o : openAt m BBA := ⟨(e BBA 14 (by decide +kernel)).trans a,sites.2.2.2.2.2.2.2.1⟩
    exact clash r9 ((e (BBA++A) 9 (by decide +kernel)).symm.trans (f BBA o false))
  have r3 : rowM m 3=true := by
    apply notOff
    intro a
    have t : m (AB++B)=false := f AB ⟨a,sites.2.2.1⟩ true
    exact clash r14 ((BoundaryFoundation.now (CommonOnly.same k.2.1
      (u:=CommonOnly.rep 14) (v:=AB++B) (by decide +kernel))).trans t)
  have join : rowM m 11=rowM m 5 := h 16 3 false (by decide +kernel) (r16.trans r3.symm)
  have r13 : rowM m 13=true := (h 11 5 true (by decide +kernel) join).trans r8
  have r10 : rowM m 10=true := notOff fun a =>
    clash r13 ((h 10 6 false (by decide +kernel) (a.trans r6.symm)).trans r7)
  have r12 := notOff fun a => clash r10 (r12to10 a)
  have r11 := notOff fun a => clash r12 (r11to12 a)
  have r5 := join.symm.trans r11
  have cases17 : ∀ i : I, i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 ∨ i=7 ∨ i=8 ∨
      i=9 ∨ i=10 ∨ i=11 ∨ i=12 ∨ i=13 ∨ i=14 ∨ i=15 ∨ i=16 := by decide
  intro i
  rcases cases17 i with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact r0
  · exact r1
  · exact r2
  · exact r3
  · exact r4
  · exact r5
  · exact r6
  · exact r7
  · exact r8
  · exact r9
  · exact r10
  · exact r11
  · exact r12
  · exact r13
  · exact r14
  · exact r15
  · exact r16

def expected (w : W) := (atWord first w).2
theorem unique {m : M} (k : Real m) : m=expected := by
  funext w
  rw [normal k.2.1,allRows k,expected,Receiver.trace]
theorem point (w : W) : State expected w=atWord first w :=
  Prod.ext (Receiver.product _ _).symm rfl
theorem lawful : Real expected := by
  have h : FreshLaw expected := by
    intro u o b
    have neg : C u ≠ 4 := by
      intro bad
      cases u with
      | nil => exact (by decide +kernel : C [] ≠ 4) bad
      | cons a t =>
        apply o.2 ⟨0,Nat.zero_lt_succ _⟩
        unfold place
        rw [bad]
        change place []=(4 : ObeliskV6.Bridges.QuaternionClass.Q).val%4
        decide +kernel
    have law : ∀ q : ObeliskV6.Bridges.QuaternionClass.Q, q≠4 → ∀ c,
        response first (q,false) c = (c == (q.val%4 == 1 || q.val%4 == 2)) := by decide +kernel
    rw [expected,snoc,← point,State,o.1]
    exact law _ neg b
  refine ⟨⟨rfl,?_,?L⟩,?D,?R⟩
  · intro u v p q a b t
    rw [h u p,h v q,t]
  case L => exact ⟨[],[],⟨rfl,sites.1⟩,⟨rfl,sites.1⟩,false,true,by decide +kernel⟩
  case D =>
    have k := (regime (Or.inl rfl : Class first)).1
    intro p
    constructor
    · exact congrArg (fun f : W → Point => fun w => (f w).2) (k p).1
    · exact congrArg (fun f : W → Point => fun w => (f w).2) (k p).2
  case R =>
    intro u v eq c
    rw [point,point] at eq
    rw [expected,expected,snoc,snoc,eq]
theorem completion (m : M) : Real m ↔ m=expected :=
  ⟨unique,fun e => e.symm ▸ lawful⟩
theorem dynamics {m : M} (h : Real m) (n : Nat) :
    State m (path m n)=Internal.live first n := by
  rw [unique h,point]
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [path,snoc,point,ih]
    rfl
theorem observer {m : M} (h : Real m) (s : Native.Seed) :
    (∀ w, Native.device s w=Native.embed s (State m w)) ∧
    (∀ n, contact m n=Native.routed s n) ∧
    (∀ n, Turn4 m n ↔ n=2) ∧ Fits (State m) 10 ∧ Regime (State m) ∧
    (∀ w, Native.mark s w=m w) := by
  have eq : State m=atWord first := by rw [unique h];exact funext point
  have route (n : Nat) : contact m n=Native.routed s n := by
    rw [contact,dynamics h,Native.selection]
  refine ⟨fun w => by rw [eq,Native.interaction],route,?_,?_,?_,?_⟩
  · intro n
    simp only [Turn4,route]
    exact (Native.event s n).1
  · rw [eq]; exact fits (Or.inl rfl)
  · rw [eq]; exact regime (Or.inl rfl)
  · rw [unique h]; exact Native.marks s
end FirstVisit
#print axioms FirstVisit.normal
#print axioms FirstVisit.closeStep
#print axioms FirstVisit.notOff
#print axioms FirstVisit.clash
#print axioms FirstVisit.allRows
#print axioms FirstVisit.unique
#print axioms FirstVisit.point
#print axioms FirstVisit.lawful
#print axioms FirstVisit.completion
#print axioms FirstVisit.dynamics
#print axioms FirstVisit.observer

-- Choice
namespace FirstVisit
open BoundaryFoundation Relational Receiver Catalog
open CommonOnly (aa bb abab I idx)
open EncounterOrigin (Reads)
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 20000

-- A comparison that never changes on a fresh fork cannot hide its first output later.
theorem constant {m : M} (d : Doubles m) (o : m []=false)
    (z : ∀ w, openAt m w → ∀ c, m (w++[c])=false) : ∀ w, m w=false := by
  have edge (w : W) (i : I) (j : I) (c : Bool) (h : rowM m i=false)
      (g : (idx w=i ∧ idx (w++[c])=j) ∧ NewAt w) : rowM m j=false := by
    have a : m w=false := (normal d _).trans ((congrArg _ g.1.1).trans h)
    exact ((normal d _).trans (congrArg (rowM m) g.1.2)).symm.trans (z _ ⟨a,g.2⟩ c)
  have r0 : rowM m 0=false := o
  have r1 := edge [] 0 1 false r0 (by unfold NewAt; decide +kernel)
  have r2 := edge [] 0 2 true r0 (by unfold NewAt; decide +kernel)
  have r8 := edge A 1 8 false r1 (by unfold NewAt; decide +kernel)
  have r3 := edge A 1 3 true r1 (by unfold NewAt; decide +kernel)
  have r4 := edge B 2 4 false r2 (by unfold NewAt; decide +kernel)
  have r5 := edge AB 3 5 false r3 (by unfold NewAt; decide +kernel)
  have r14 := edge AB 3 14 true r3 (by unfold NewAt; decide +kernel)
  have r15 := edge BA 4 15 false r4 (by unfold NewAt; decide +kernel)
  have r6 := edge BA 4 6 true r4 (by unfold NewAt; decide +kernel)
  have r12 := edge ABA 5 12 false r5 (by unfold NewAt; decide +kernel)
  have r9 := edge BBA 14 9 false r14 (by unfold NewAt; decide +kernel)
  have r16 := edge (aa++B) 15 16 false r15 (by unfold NewAt; decide +kernel)
  have r7 := edge BAB 6 7 false r6 (by unfold NewAt; decide +kernel)
  have r10 := edge aaab 12 10 true r12 (by unfold NewAt; decide +kernel)
  have r11 := edge aaba 16 11 false r16 (by unfold NewAt; decide +kernel)
  have r13 := edge (BAA++BA) 10 13 false r10 (by unfold NewAt; decide +kernel)
  have cases17 : ∀ i : I, i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 ∨ i=7 ∨ i=8 ∨
      i=9 ∨ i=10 ∨ i=11 ∨ i=12 ∨ i=13 ∨ i=14 ∨ i=15 ∨ i=16 := by decide
  intro w
  rw [normal d]
  rcases cases17 (idx w) with h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h <;> rw [h] <;> assumption

abbrev Policy := Bool → Bool → Bool
def phase (w : W) := place w == 1 || place w == 2
def emits (p : Policy) (m : M) (w : W) := p (m w) (phase w)
def equality : Policy := fun b t => b == t
def Fair (p : Policy) := ∀ b, p b false ≠ p b true
def Feedback (m : M) (p : Policy) := ∃ u v, phase u=phase v ∧ emits p m u ≠ emits p m v
def Starts (m : M) (p : Policy) := m [emits p m []]=false
def Base (m : M) := m []=false ∧ Blind m ∧ Doubles m
def Loop (m : M) (p : Policy) :=
  Base m ∧ Fair p ∧ Feedback m p ∧ Starts m p
def go (m : M) (p : Policy) : Nat → W
  | 0 => []
  | n+1 => let w := go m p n
           w++[emits p m w]
def sent (m : M) (p : Policy) (n : Nat) := emits p m (go m p n)
theorem wakes {m : M} {p : Policy} (h : Loop m p) : Source m := by
  refine ⟨h.1.1,h.1.2.1,?_⟩
  by_contra silent
  have alloff := constant h.1.2.2 h.1.1 (by
    intro w a c
    have e : m (w++[c])=m [emits p m []] := by
      by_contra z
      exact silent ⟨w,[],a,⟨h.1.1,sites.1⟩,c,emits p m [],z⟩
    exact e.trans h.2.2.2)
  obtain ⟨u,v,g,k⟩ := h.2.2.1
  apply k
  rw [emits,emits,alloff,alloff,g]
theorem selector {m : M} {p : Policy} (h : Loop m p) : p=equality := by
  have s := wakes h
  have a : m A=true := orientation s (patch h.1.2.2).1 [] ⟨s.1,sites.1⟩ false
  have c : p false false=true := by
    have g := h.2.2.2
    unfold Starts emits at g
    rw [s.1,show phase []=false by rfl] at g
    cases b : p false false
    · rw [b] at g
      exact (clash a g).elim
    · rfl
  have j : p false false≠p true false ∨ p false true≠p true true := by
    obtain ⟨u,v,g,k⟩ := h.2.2.1
    unfold emits at k
    rw [g] at k
    by_contra t
    have l : p false false=p true false := Classical.byContradiction fun a => t (Or.inl a)
    have r : p false true=p true true := Classical.byContradiction fun a => t (Or.inr a)
    apply k
    cases m u <;> cases m v <;> cases phase v <;> simp only [l,r]
  have test : ∀ a b c d : Bool, a≠b → c≠d → a=true → (a≠c ∨ b≠d) →
      a=true ∧ b=false ∧ c=false ∧ d=true := by decide
  obtain ⟨l,r,k,t⟩ := test _ _ _ _ (h.2.1 false) (h.2.1 true) c j
  funext m b
  cases m <;> cases b
  · exact l
  · exact r
  · exact k
  · exact t

theorem guided (m : M) (w : W) :
    emits equality m w=Native.next (State m w) := by
  have a : ∀ b : Bool, ∀ q : ObeliskV6.Bridges.QuaternionClass.Q,
      equality b (q.val%4==1 || q.val%4==2)=Native.next (q,b) := by decide +kernel
  exact a _ _
theorem follows (m : M) (n : Nat) : go m equality n=path m n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [go,path,ih,guided]
theorem unavoidable {m : M} {p : Policy} (h : Loop m p) :
    SeenSign m ∧ Break m ∧ p=equality ∧
    go m p 6=[true,false,true,false,true,true] ∧
    sent m p 2≠sent m p 3 ∧ sent m p 3≠sent m p 4 ∧ sent m p 4=sent m p 5 := by
  have a := wakes h
  have e := patch h.1.2.2
  obtain ⟨_,_,_,_,_,_,_,_,k,j⟩ := sign a e
  refine ⟨k,j,selector h,?_⟩
  rw [selector h]
  simp only [sent,follows,guided]
  exact four a e

theorem witness : Loop expected equality := by
  refine ⟨⟨lawful.1.1,lawful.1.2.1,lawful.2.1⟩,?_,?_,?_⟩
  · unfold Fair equality;decide
  · exact ⟨[],aa,by decide +kernel,by decide +kernel⟩
  · rfl
theorem iff (m : M) (p : Policy) :
    (Loop m p ∧ Reusable m) ↔ (m=expected ∧ p=equality) := by
  constructor
  · rintro ⟨h,r⟩
    exact ⟨unique ⟨wakes h,h.1.2.2,r⟩,selector h⟩
  · rintro ⟨rfl,rfl⟩
    exact ⟨witness,lawful.2.2⟩
end FirstVisit
#print axioms FirstVisit.constant
#print axioms FirstVisit.wakes
#print axioms FirstVisit.selector
#print axioms FirstVisit.guided
#print axioms FirstVisit.follows
#print axioms FirstVisit.unavoidable
#print axioms FirstVisit.witness
#print axioms FirstVisit.iff

-- Charge
namespace Charge
open Obelisk.Readings.MixedWrites.Persistent
open Encounter Encounter.OrderSensor Pulse SelfRoute Receiver
open Native (Seed packAt embed picture)
open ObeliskV6.Bridges.QuaternionClass (Q)
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 21000

-- Inputs x,v,f on the left, y on the right. One borrowed register on each side.
-- Return the borrowed registers to the same hidden and visible values.
def compare (x y v f l r a : H) (s : Space) : H × H × Space × Bool :=
  let r₁ := put r x y
  let l₁ := put l v y
  let l₂ := put l₁ v r₁
  let l₃ := put l₂ f y
  let r₂ := put r₁ l₃ y
  let l₄ := put l₃ v r₂
  let l₅ := put l₄ f r₂
  let r₃ := put r₂ l₅ y
  let t := checkL a r₃ s
  let rb := undo r₃ l₅ y
  let lb := undo (undo l₅ f rb) v rb
  let rc := undo rb lb y
  (undo (undo (undo lb f y) v rc) v y,undo rc x y,t)

def ref (x y v f : V) :=
  let a := F x y
  let b := xor (xor (F v y) (F v a)) (F f y)
  let c := xor a (F b y)
  let d := xor (xor b (F v c)) (F f c)
  xor c (F d y)

theorem restore (x y v f l r a : H) (s : Space) (hl : l.1=0) (hr : r.1=0) (hs : Free s) :
    compare x y v f l r a s=(l,r,s,mask a.1 (ref x.1 y.1 v.1 f.1) != 0) := by
  simp only [compare,leftOK _ _ _ hs,revoke]
  simp only [put,push,hl,hr,Pulse.zero,ref]

def sensePair (s : Seed) (z : Box) (b : Bool) : Kit × Bool :=
  let g := drive s.x s.y z.2.1 (Native.gate b)
  let k := g.2
  let t := compare s.x s.y z.1.v z.2.2 k.c k.ar g.1.1 k.work
  ({k with c:=t.1,ar:=t.2.1,work:=t.2.2.1},t.2.2.2)
def raw (x y : V) (q : Q) (m b : Bool) :=
  let p := picture x y (q,m)
  let a := (SelfRoute.pair x y (Native.gate b)).1
  mask a (ref x y p.v.1 (color x (sense x y p.v.2))) != 0

theorem compareLaw (s : Seed) (z : Point) (b : Bool) :
    sensePair s (embed s z) b=(s.k,raw s.x.1 s.y.1 z.1 z.2 b) := by
  have d := driveOK s.x s.y s.k s.lit s.free (Native.gate b)
  have a := (Prod.mk.inj d.2).1
  simp only [sensePair,embed,packAt,pack,d.1,
    restore _ _ _ _ _ _ _ _ s.free.1 s.free.2.1 s.free.2.2.2.2.2.2,a]
  rfl

def allowed (z : Point) := z.2=true ∨ z.1=0 ∨ z.1=1 ∨ z.1=2 ∨ z.1=4 ∨ z.1=7
theorem relation : ∀ x y : V, x≠0 → y≠0 → x≠y →
    ∀ q : Q, allowed (q,false) → ∀ b : Bool,
        raw x y q false b=response first (q,false) b := by
  unfold allowed
  decide +kernel
theorem central : ∀ x y : V, x≠0 → y≠0 → x≠y →
    ref x y 0 0=F x y ∧ ref x y 0 x=y ∧
    raw x y 0 false true=false ∧ raw x y 4 false true=true := by decide +kernel

-- With the same B wiring an extra permission on A can prevent the meeting.
def early : Rule := ⟨1,3,3,3,3,3⟩
def rule (alt : Bool) := if alt then early else first
theorem table : ∀ alt : Bool, ∀ q : Q, ∀ m c : Bool,
    response (rule alt) (q,m) c=
      (m || (alt && !c) || response first (q,m) c) := by decide +kernel
theorem single : ∀ q : Q, ∀ m c : Bool,
    (response first (q,m) c ≠ response early (q,m) c ↔
      m=false ∧ c=false ∧ odd q=true) := by decide +kernel

-- The selector and the choice of whether to retain the comparison use no sign test.
def choose (s : Seed) (z : Box) : Kit × Bool :=
  let k := z.2.1
  let a := put k.c s.x s.y
  let xr := put k.p a s.y
  let t := checkL z.1.v xr k.work
  ({k with c:=undo a s.x s.y,p:=undo xr a s.y,work:=t.1},(z.1.e.1 != 0)==t.2)
theorem chooseLaw (s : Seed) (z : Point) :
    choose s (embed s z)=(s.k,Native.next z) := by
  have j : ∀ x y : V, x≠0 → y≠0 → x≠y → ∀ q : Q, ∀ m : Bool,
      let p := picture x y (q,m)
      ((p.e.1 != 0)==(mask p.v.1 (F (F x y) y) != 0))=Native.next (q,m) := by decide +kernel
  simp only [choose,embed,packAt,pack,revoke,leftOK _ _ _ s.free.2.2.2.2.2.2]
  simp only [put,push,s.free.1,s.free.2.2.1,Pulse.zero]
  exact Prod.ext rfl (j _ _ s.lit.1 s.lit.2.1 s.lit.2.2 z.1 z.2)
end Charge
#print axioms Charge.restore
#print axioms Charge.compareLaw
#print axioms Charge.relation
#print axioms Charge.central
#print axioms Charge.table
#print axioms Charge.single
#print axioms Charge.chooseLaw

-- Wound
namespace Charge
open Obelisk.Readings.MixedWrites.Persistent
open Encounter Pulse SelfRoute Receiver BoundaryFoundation
open Native (Seed packAt embed picture tracePoint)
open ObeliskV6.Bridges.QuaternionClass (Q)
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 30000

def load (s : Seed) (alt b : Bool) (z : Box) : Box :=
  let r := sensePair s z b
  let hit := z.1.e.1==0 && ((alt && !b) || r.2)
  (Native.stamp s.x s.y hit z.1,r.1,z.2.2)

-- Same tick for every phase. The other seven ticks only need the old routing pins.
def pulse (s : Seed) (alt : Bool) (req : Option Bool) (z : Box) :=
  if Native.pause z.1 then
    let g := choose s z
    let c := req.getD g.2
    Native.contact s.x s.y (load s alt c (z.1,g.1,z.2.2)) c
  else Native.muted s none z
def hold (s : Seed) (alt : Bool) := pulse s alt none
def sendOne (s : Seed) (alt : Bool) (z : Box) (b : Bool) :=
  run (hold s alt) 7 (pulse s alt (some b) z)
def walk (s : Seed) (alt : Bool) (w : W) :=
  w.foldl (sendOne s alt) (Native.startBox s)
def raised (alt : Bool) (z : Point) (b : Bool) : Point := (z.1,response (rule alt) z b)
def hit (x y : V) (q : Q) (m alt b : Bool) : Bool :=
  (picture x y (q,m)).e.1==0 && ((alt && !b) || raw x y q m b)

theorem frame : ∀ x y : V, x≠0 → y≠0 → x≠y → ∀ q : Q, ∀ m : Bool, allowed (q,m) →
    ∀ alt b : Bool, let z : Point := (q,m)
    let z' := raised alt z b
    let p := picture x y z'
    Native.ink x y (hit x y q m alt b) (picture x y z)=p ∧
    Native.control x y (some b) p=(b,false) ∧
    move first z' b=move (rule alt) z b ∧ allowed (move (rule alt) z b) ∧
    Native.pause (picture x y z)=true := by
  unfold allowed
  decide +kernel
theorem loadLaw (s : Seed) (alt b : Bool) (z : Point) (h : allowed z) :
    load s alt b (embed s z)=embed s (raised alt z b) := by
  let e := hit s.x.1 s.y.1 z.1 z.2 alt b
  let p := picture s.x.1 s.y.1 z
  rw [load,compareLaw]
  change (Native.stamp s.x s.y e (tint s.dirt p),s.k,
    (color s.x.1 (sense s.x.1 s.y.1 p.v.2),s.j))=_
  rw [Native.printLaw]
  have eq : Native.ink s.x.1 s.y.1 e p=picture s.x.1 s.y.1 (raised alt z b) :=
    (frame _ _ s.lit.1 s.lit.2.1 s.lit.2.2 z.1 z.2 h alt b).1
  rw [eq]
  rfl
theorem launch (s : Seed) (alt b : Bool) (z : Point) (h : allowed z) :
    pulse s alt (some b) (embed s z)=
      Native.tick s.x s.y (some b) (embed s (raised alt z b)) := by
  have f := frame _ _ s.lit.1 s.lit.2.1 s.lit.2.2 z.1 z.2 h alt b
  have a : Native.pause (embed s z).1=true := f.2.2.2.2
  simp only [pulse,a,ite_true,chooseLaw,Option.getD_some]
  change Native.contact s.x s.y (load s alt b (embed s z)) b=_
  rw [loadLaw _ _ _ _ h]
  have e := Native.probeLaw s.x s.y s.k s.lit s.free s.j s.dirt
    (some b) (picture s.x.1 s.y.1 (raised alt z b))
  rw [f.2.1] at e
  change Native.probes s.x s.y (some b) (embed s (raised alt z b))=(s.k,b,false) at e
  rw [Native.tick,e]
  rfl
theorem inside (s : Seed) (alt : Bool) (p : Ports) (h : Native.pause p=false) :
    hold s alt (packAt s p)=Native.tick s.x s.y none (packAt s p) := by
  have a : Native.pause (packAt s p).1=false := h
  have nodraw : (Native.control s.x.1 s.y.1 none p).2=false := by
    simp only [Native.pause] at h
    simp only [Native.control,Native.logic]
    split
    · rfl
    split
    · rfl
    split
    · rfl
    rename_i r d u
    simp only [bne_iff_ne,not_not] at r d u
    simp [r,d,u] at h
  simp only [hold,pulse,a,Bool.false_eq_true,ite_false]
  rw [Native.muting,Native.commutes]
  simp only [Native.model,nodraw,Native.ink,Bool.false_eq_true,ite_false]

theorem routing (s : Seed) (alt : Bool) (z : Point) (h : allowed z) (b : Bool) :
    sendOne s alt (embed s z) b=embed s (move (rule alt) z b) := by
  let t := raised alt z b
  have f := (frame _ _ s.lit.1 s.lit.2.1 s.lit.2.2 z.1 z.2 h alt b).2.2.1
  let p := tracePoint s.x.1 s.y.1 t b
  have e : embed s t=packAt s (p 0) := congrArg (packAt s) (Native.oriented s t b).1.symm
  rw [sendOne,launch _ _ _ _ h,← f]
  change run (hold s alt) 7 (Native.tick s.x s.y (some b) (embed s t))=_
  rw [e]
  apply Native.eight (hold s alt) (Native.tick s.x s.y (some b)) (fun i => packAt s (p i))
  intro i
  have k := Native.stage s t b i
  by_cases hi : i=0
  · rw [ite_eq_left hi] at k ⊢
    exact k
  · rw [ite_eq_right hi] at k ⊢
    have d : Native.pause (p i)=false := (Native.boundary _ _ s.lit.1 s.lit.2.1
      s.lit.2.2 t.1 t.2 b i).trans (by simp [hi])
    rw [inside _ _ _ d]
    exact k
theorem valid (alt : Bool) (w : W) : allowed (atWord (rule alt) w) := by
  induction w using List.reverseRecOn with
  | nil => exact Or.inr (Or.inl rfl)
  | append_singleton w c ih =>
    rw [snoc]
    exact (frame 1 2 (by decide) (by decide) (by decide) _ _ ih alt c).2.2.2.1
theorem allWords (s : Seed) (alt : Bool) (w : W) :
    walk s alt w=embed s (atWord (rule alt) w) := by
  induction w using List.reverseRecOn with
  | nil => exact Native.blank s
  | append_singleton w b ih =>
    have eq : walk s alt (w++[b])=sendOne s alt (walk s alt w) b := by
      simp only [walk,List.foldl_append,List.foldl_nil,List.foldl_cons]
    rw [eq,ih,routing _ _ _ (valid _ _),snoc]
theorem autonomous (s : Seed) (alt : Bool) (z : Point) (h : allowed z) :
    run (hold s alt) 8 (embed s z) =
      embed s (move (rule alt) z (Native.next z)) := by
  have a : hold s alt (embed s z)=pulse s alt (some (Native.next z)) (embed s z) := by
    simp only [hold,pulse,chooseLaw,Option.getD_some,Option.getD_none]
  rw [show 8=1+7 by decide,Encounter.add]
  change run (hold s alt) 7 (hold s alt (embed s z))=_
  rw [a]
  exact routing s _ _ h _
end Charge
#print axioms Charge.frame
#print axioms Charge.loadLaw
#print axioms Charge.launch
#print axioms Charge.inside
#print axioms Charge.routing
#print axioms Charge.valid
#print axioms Charge.allWords
#print axioms Charge.autonomous

-- Rival
namespace Charge
open Receiver BoundaryFoundation Relational FirstVisit
open EncounterOrigin (Reads)
open CommonOnly (aa bb abab)
open ObeliskV6.Bridges.QuaternionClass (Q)
open Native (Seed embed)
set_option autoImplicit false
set_option maxHeartbeats 650000
set_option maxRecDepth 16000

def mark (w : W) := (atWord early w).2
theorem pair (w : W) : State mark w=atWord early w := Prod.ext (Receiver.product _ _).symm rfl
theorem saturated : ∀ q : Q, ∀ m c b : Bool, (move early (move early (q,m) c) b).2=true :=
  by decide +kernel
theorem filled (p : W) (c b : Bool) : mark (p++[c,b])=true := by
  have h : atWord early (p++[c,b])=move early (move early (atWord early p) c) b := by
    simp only [atWord,List.foldl_append,List.foldl_nil,List.foldl_cons]
  rw [mark,h]
  exact saturated _ _ _ _
theorem remains (w : W) (h : mark w=true) (t : W) : mark (w++t)=true := by
  induction t using List.reverseRecOn with
  | nil => simpa only [List.append_nil] using h
  | append_singleton t b ih =>
    rw [← List.append_assoc,mark,snoc,← pair,State,ih]
    exact (by decide +kernel : ∀ q : Q, ∀ c, response early (q,true) c=true) _ _
theorem law : Doubles mark := by
  have all (p : W) (c b : Bool) : Future mark (p++[c,b])=fun _ => true :=
    funext (remains _ (filled p c b))
  intro p
  constructor
  · exact (all p false false).trans (all p true true).symm
  · have e : p++abab=(p++AB)++AB := by rw [List.append_assoc];rfl
    change Future mark (p++aa)=Future mark (p++abab)
    rw [e]
    exact (all p false false).trans (all (p++AB) false true).symm
theorem doubled {m : M} (h : Doubles m) : Doubles (State m) := by
  have q := (triangle.mp instance8).1
  intro p
  constructor
  · funext t
    exact Prod.ext (congrFun (q p).1 t) (congrFun (h p).1 t)
  · funext t
    exact Prod.ext (congrFun (q p).2 t) (congrFun (h p).2 t)

theorem other : ¬ Blind mark := by
  intro t
  have e := t [] B ⟨rfl,sites.1⟩ ⟨rfl,sites.2.2.2.2.1⟩ true false (by decide +kernel)
  exact (by decide +kernel : mark B ≠ mark BA) e

theorem noMeeting (w : W) : State mark w ≠ (4,false) := by
  induction w using List.reverseRecOn with
  | nil => decide +kernel
  | append_singleton w c ih =>
    cases w using List.reverseRecOn with
    | nil => cases c <;> decide +kernel
    | append_singleton p b =>
      intro k
      have a : mark ((p++[b])++[c])=false := (Prod.mk.inj k).2
      rw [List.append_assoc] at a
      exact clash (filled p b c) a

theorem stepMark (u : W) (b : Bool) :
    mark (u++[b])=response early (State mark u) b := by rw [pair,mark,snoc];rfl
theorem reusable : Reusable mark := by
  intro u v e b
  rw [stepMark,stepMark,e]
theorem linked :
    mark []=false ∧ Doubles mark ∧ Reusable mark ∧ Fair equality ∧
    Feedback mark equality ∧ Starts mark equality ∧ ¬ Blind mark ∧
    ¬ SeenSign mark ∧ ¬ Break (State mark) ∧
    (∀ q m, move first (q,m) true=move early (q,m) true) := by
  refine ⟨rfl,law,reusable,witness.2.1,
    ⟨[],aa,by decide +kernel,by decide +kernel⟩,rfl,other,fun h => noMeeting _ h.2.1,?_,?_⟩
  · intro b
    apply b
    rw [show State mark=atWord early from funext pair]
    exact (predicts _ _ _).mpr (by decide +kernel)
  · decide +kernel

theorem pairEq (u : W) (b : Bool) : FirstVisit.phase (u++[b])= !FirstVisit.phase u := by
  have a : ∀ q : Q, ∀ c : Bool,
      ((Receiver.shift q c).val%4==1 || (Receiver.shift q c).val%4==2) =
      !((q.val%4==1) || (q.val%4==2)) := by decide +kernel
  unfold FirstVisit.phase place C
  rw [BoundaryFoundation.join]
  simp only [BoundaryFoundation.code,(ObeliskV6.Bridges.QuaternionClass.one_mul _).2,
    ← Receiver.multiplication]
  exact a _ _

theorem never (n : Nat) : ¬Turn4 mark n := by
  let u := path mark n
  have l : path mark (n+2)=u++[contact mark n,contact mark (n+1)] := by
    change (u++[contact mark n])++[contact mark (n+1)]=_
    rw [List.append_assoc];rfl
  have k : mark (path mark (n+2))=true := by rw [l];exact filled _ _ _
  have j : path mark (n+3)=path mark (n+2)++[contact mark (n+2)] := rfl
  intro h
  have b := h.2.2
  change Native.next (State mark (path mark (n+2)))=Native.next (State mark (path mark (n+3))) at b
  rw [← guided,← guided,emits,emits,j,remains _ k,k,pairEq] at b
  exact (by decide : ∀ v, equality true v ≠ equality true (!v)) _ b

def traceMark (alt : Bool) := if alt then mark else expected
theorem matching (alt : Bool) (w : W) : State (traceMark alt) w=atWord (rule alt) w := by
  cases alt
  · exact point w
  · exact pair w
theorem physical (s : Seed) (alt : Bool) (n : Nat) :
    Encounter.run (hold s alt) (n*8) (Native.startBox s)=
      embed s (State (traceMark alt) (path (traceMark alt) n)) := by
  induction n with
  | zero => rw [matching];exact Native.blank s
  | succ n ih =>
    rw [Nat.succ_mul,Encounter.add,ih,matching,autonomous _ _ _ (valid _ _),
      matching,path,snoc,matching]
theorem meeting (s : Seed) :
    (∀ w, walk s false w=Native.device s w) ∧
    (∀ z, pulse s false (some true) z=pulse s true (some true) z) ∧
    (∀ t, walk s true (abab++t)=walk s true (baba++t)) ∧
    (∀ n, ¬Turn4 (traceMark true) n) ∧
    Turn4 (traceMark false) 2 := by
  refine ⟨fun w => by rw [allWords,Native.interaction];rfl,?_,?_,never,(four lawful.1 (patch lawful.2.1)).2⟩
  · intro z
    simp only [pulse,Option.getD_some,load,Bool.not_true,Bool.false_and,Bool.true_and]
  · intro t
    rw [allWords,allWords]
    exact congrArg (embed s) (congrFun ((predicts early abab baba).mpr (by decide +kernel)) t)

def branch (b : Bool) := if b then baba else abab
theorem tagPrice {Y X Z : Type} (g : Bool → X) (f : Bool → Z)
    (e : g false=g true) (k : f false≠f true) (tag : Bool → Y) :
    Reads (fun i => (g i,tag i)) f ↔ tag false≠tag true := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro a h
    exact k (a false true (Prod.ext e h))
  · intro h i j e
    have p := (Prod.mk.inj e).2
    cases i <;> cases j
    · rfl
    · exact (h p).elim
    · exact (h p.symm).elim
    · rfl
theorem repair (s : Seed) {Y : Type} (tag : Bool → Y) :
    Reads (fun i => (walk s true (branch i),tag i))
      (fun i => Future (Native.answer s) (branch i)) ↔ tag false≠tag true := by
  have e := (meeting s).2.2.1 []
  simp only [List.append_nil] at e
  exact tagPrice (fun i => walk s true (branch i))
    (fun i => Future (Native.answer s) (branch i)) e (Native.observer s).2.1 tag
end Charge
#print axioms Charge.pair
#print axioms Charge.saturated
#print axioms Charge.filled
#print axioms Charge.remains
#print axioms Charge.law
#print axioms Charge.doubled
#print axioms Charge.other
#print axioms Charge.noMeeting
#print axioms Charge.stepMark
#print axioms Charge.reusable
#print axioms Charge.linked
#print axioms Charge.pairEq
#print axioms Charge.never
#print axioms Charge.matching
#print axioms Charge.physical
#print axioms Charge.meeting
#print axioms Charge.tagPrice
#print axioms Charge.repair

-- Costs
namespace PriceOfReturn
open BoundaryFoundation Relational Receiver FirstVisit
open EncounterOrigin (Reads)
open ObeliskV6.Bridges.QuaternionClass (Q)
set_option autoImplicit false
set_option maxHeartbeats 3600000
set_option maxRecDepth 24000

def input (w : W) := (expected w,phase w)
def side (w : W) := decide (C w=4)
def nextPair (w : W) := (expected (w++A),expected (w++B))
theorem responseAt (w : W) (c : Bool) :
    expected (w++[c]) = (expected w || side w || (c==phase w)) := by
  have x : ∀ q : Q, ∀ b a : Bool, response first (q,b) a =
    (b || decide (q=4) || (a==(q.val%4==1 || q.val%4==2))) := by decide +kernel
  rw [expected,snoc,← point]
  exact x _ _ _
theorem instant :
    Reads (fun w => (input w,side w)) nextPair ∧
    ∀ {Y : Type} (tag : W → Y), Reads (fun w => (input w,tag w)) nextPair → tag []≠tag baba := by
  constructor
  · rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
    intro u v eq
    rcases Prod.mk.inj eq with ⟨h,k⟩
    obtain ⟨b,q⟩ := Prod.mk.inj h
    simp only [nextPair,A,B,responseAt,b,q,k]
  · intro Y tag h
    rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at h
    exact fun t => (by decide +kernel : nextPair [] ≠ nextPair baba)
      (h [] baba (Prod.ext (by decide +kernel : input []=input baba) t))

def tri (q : Q) : Fin 3 :=
  if q=0 ∨ q=2 then 0 else if q=4 then 2 else 1
def extra (w : W) := tri (C w)
def three (i : Fin 3) : W := if i=0 then [] else if i=1 then BA else baba
def six (i : Fin 6) : W :=
  match i.val with
  | 0 => [] | 1 => B | 2 => BA | 3 => BAB | 4 => baba | _ => A
theorem constOn (u : W) (k : expected u=true) (w : W) : expected (u++w)=true := by
  induction w using List.reverseRecOn with
  | nil => simpa only [List.append_nil] using k
  | append_singleton w c ih => rw [← List.append_assoc,responseAt,ih];rfl
theorem predictsMark (u v : W) (h : expected u=expected v)
    (d : expected u=false → C u=C v) : Future expected u=Future expected v := by
  cases k : expected u
  · have e : atWord first u=atWord first v := by rw [← point,← point];exact Prod.ext (d k) h
    exact congrArg (fun f : W → Point => fun w => (f w).2) ((predicts _ _ _).mpr e)
  · funext w
    exact (constOn u k w).trans (constOn v (h.symm.trans k) w).symm
theorem covered (u : W) (k : expected u=false) :
    C u=0 ∨ C u=1 ∨ C u=2 ∨ C u=4 ∨ C u=7 := by
  have a : ∀ i : CommonOnly.I, (Receiver.unit i).2=false →
      (Receiver.unit i).1=0 ∨ (Receiver.unit i).1=1 ∨ (Receiver.unit i).1=2 ∨
      (Receiver.unit i).1=4 ∨ (Receiver.unit i).1=7 := by decide +kernel
  have e := Receiver.trace u
  rw [← point] at e
  have h := a (CommonOnly.idx u)
  rw [← e] at h
  exact h k
theorem distinctThree : ∀ i j : Fin 3, input (three i)=input (three j) ∧
    ((expected (three i++B)=expected (three j++B) ∧
    expected (three i++BAB)=expected (three j++BAB)) → i=j) := by decide +kernel
theorem reusableCost :
    Reads (fun w => (input w,extra w)) (Future expected) ∧
    ∀ {Y : Type} (tag : W → Y), Reads (fun w => (input w,tag w)) (Future expected) →
      Function.Injective (tag ∘ three) := by
  constructor
  · rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
    intro u v h
    obtain ⟨e,t⟩ := Prod.mk.inj h
    obtain ⟨a,b⟩ := Prod.mk.inj e
    apply predictsMark _ _ a
    intro k
    have d : ∀ q r : Q, (q=0 ∨ q=1 ∨ q=2 ∨ q=4 ∨ q=7) →
        (r=0 ∨ r=1 ∨ r=2 ∨ r=4 ∨ r=7) →
        (q.val%4==1 || q.val%4==2)=(r.val%4==1 || r.val%4==2) →
        tri q=tri r → q=r := by decide +kernel
    exact d _ _ (covered u k) (covered v (a.symm.trans k)) b t
  · intro Y t h
    rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at h
    intro i j e
    have k := distinctThree i j
    have d := h (three i) (three j) (Prod.ext k.1 e)
    exact k.2 ⟨congrFun d B,congrFun d BAB⟩

def record6 (w : W) : Fin 6 :=
  if expected w then 5 else
    match (C w).val with
    | 0 => 0 | 2 => 1 | 7 => 2 | 1 => 3 | _ => 4
theorem sixCost :
    Reads record6 (Future expected) ∧
    ∀ {Y : Type} (tag : W → Y), Reads tag (Future expected) →
      Function.Injective (tag ∘ six) := by
  have dk : ∀ i j : CommonOnly.I,
      record6 (CommonOnly.rep i)=record6 (CommonOnly.rep j) →
      expected (CommonOnly.rep i)=expected (CommonOnly.rep j) ∧
      (expected (CommonOnly.rep i)=false → C (CommonOnly.rep i)=C (CommonOnly.rep j)) :=
    by decide +kernel
  have repr (u : W) : C u=C (CommonOnly.rep (CommonOnly.idx u)) ∧
      expected u=expected (CommonOnly.rep (CommonOnly.idx u)) :=
    ⟨BoundaryFoundation.now (CommonOnly.normal (triangle.mp instance8).1 u),
      FirstVisit.normal lawful.2.1 u⟩
  constructor
  · rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
    intro u v h
    have a := repr u
    have b := repr v
    unfold record6 at h
    rw [a.1,a.2,b.1,b.2] at h
    have k := dk (CommonOnly.idx u) (CommonOnly.idx v) h
    exact predictsMark _ _ (a.2.trans (k.1.trans b.2.symm))
      (fun e => a.1.trans ((k.2 (a.2.symm.trans e)).trans b.1.symm))
  · intro Y t h
    rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at h
    have sep : ∀ i j : Fin 6, (∀ k : CommonOnly.I, expected (six i++CommonOnly.rep k)=expected (six j++CommonOnly.rep k)) →
        i=j := by decide +kernel
    intro i j e
    exact sep i j (fun k => congrFun (h _ _ e) (CommonOnly.rep k))
end PriceOfReturn
#print axioms PriceOfReturn.responseAt
#print axioms PriceOfReturn.instant
#print axioms PriceOfReturn.constOn
#print axioms PriceOfReturn.predictsMark
#print axioms PriceOfReturn.covered
#print axioms PriceOfReturn.distinctThree
#print axioms PriceOfReturn.reusableCost
#print axioms PriceOfReturn.sixCost

-- Pivot
namespace Pivot
open FirstVisit BoundaryFoundation Relational Receiver
open CommonOnly (aa bb abab)
open EncounterOrigin (Reads)
open Obelisk.Readings.MixedWrites.Persistent (V)
set_option autoImplicit false
set_option maxHeartbeats 1800000
set_option maxRecDepth 18000

-- Only a simultaneous change of both binary inputs.
def Exchange (m : M) := ∀ u v, openAt m u → openAt m v → phase u ≠ phase v →
    ∀ c, m (u++[c])=m (v++[!c])
def Frame (m : M) (p : Policy) := m []=false ∧ Doubles m ∧
    Fair p ∧ Feedback m p ∧ Starts m p
theorem physicalPhase (s : Native.Seed) (w : W) :
    (Pulse.mask (Native.device s w).1.v.1 s.x.1 != 0)=phase w := by
  have z : ∀ x y : V, x≠0 → y≠0 → x≠y →
      ∀ q : ObeliskV6.Bridges.QuaternionClass.Q, ∀ b : Bool,
        (Pulse.mask (Native.picture x y (q,b)).v.1 x != 0)=
          (q.val%4==1 || q.val%4==2) := by decide +kernel
  rw [Native.interaction,← point]
  exact z s.x.1 s.y.1 s.lit.1 s.lit.2.1 s.lit.2.2 (C w) (expected w)
theorem rename (m : M) (p : Policy) (h : Frame m p) : Exchange m ↔ Blind m := by
  have flip : ∀ a b x y : Bool, x≠y → (a==x)=(b==y) → b=(!a) := by decide
  constructor
  · intro e u v hu hv a b ab
    change (a==phase u)=(b==phase v) at ab
    by_cases k : phase u=phase v
    · have tie : a=b :=
        (by decide : ∀ a b x y : Bool, x=y → (a==x)=(b==y) → a=b) _ _ _ _ k ab
      subst b
      have d : ∃ w, openAt m w ∧ phase u ≠ phase w := by
        cases j : phase u
        · let c := emits p m []
          refine ⟨[c],⟨h.2.2.2.2,?_⟩,?_⟩
          · exact (by unfold NewAt; decide +kernel : ∀ b, NewAt [b]) c
          · exact (by decide +kernel : ∀ b, false ≠ phase [b]) c
        · exact ⟨[],⟨h.1,sites.1⟩,by decide +kernel⟩
      obtain ⟨w,hw,r⟩ := d
      rw [e u w hu hw r a,e v w hv hw (k ▸ r) a]
    · rw [flip _ _ _ _ k ab]
      exact e u v hu hv k a
  · intro e u v hu hv d c
    exact e u v hu hv _ _ ((by decide : ∀ c x y : Bool, x≠y →
      (c==x)=((!c)==y)) c _ _ d)

theorem source {m : M} {p : Policy} (h : Frame m p) (e : Exchange m) :
    SeenSign m ∧ Break m ∧ p=equality ∧ go m p 6=[true,false,true,false,true,true] ∧
    sent m p 2≠sent m p 3 ∧ sent m p 3≠sent m p 4 ∧ sent m p 4=sent m p 5 :=
  unavoidable ⟨⟨h.1,(rename m p h).mp e,h.2.1⟩,h.2.2⟩
theorem criterion (m : M) (p : Policy) :
    (Frame m p ∧ Exchange m ∧ Reusable m) ↔ (m=expected ∧ p=equality) := by
  rw [← FirstVisit.iff]
  constructor
  · rintro ⟨h,e,r⟩
    exact ⟨⟨⟨h.1,(rename m p h).mp e,h.2.1⟩,h.2.2⟩,r⟩
  · rintro ⟨h,r⟩
    have k : Frame m p := ⟨h.1.1,h.1.2.2,h.2⟩
    exact ⟨k,(rename m p k).mpr h.1.2.1,r⟩

theorem exception (w : W) (c : Bool) (h : expected w=false) :
    expected (w++[c])≠apart w c ↔ C w=4 ∧ c=true := by
  rw [PriceOfReturn.responseAt,h]
  have k : ∀ q : ObeliskV6.Bridges.QuaternionClass.Q, ∀ a : Bool,
      let t := (a==(q.val%4==1 || q.val%4==2))
      ((false || decide (q=4) || t)≠t ↔ q=4 ∧ a=true) := by decide +kernel
  exact k (C w) c

theorem connected :
    Frame Charge.mark equality ∧ Reusable Charge.mark ∧ ¬ Exchange Charge.mark ∧
    ¬SeenSign Charge.mark ∧ (∀ n, ¬Turn4 Charge.mark n) ∧
    (∀ q m, move first (q,m) true=move Charge.early (q,m) true) := by
  obtain ⟨b,d,r,f,g,s,c,t,_,eq⟩ := Charge.linked
  have k : Frame Charge.mark equality := ⟨b,d,f,g,s⟩
  exact ⟨k,r,fun j => c ((rename _ _ k).mp j),t,Charge.never,eq⟩
theorem innocent (s : Native.Seed) :
    (∀ z, Charge.pulse s false (some true) z=Charge.pulse s true (some true) z) ∧
    (∀ w, Charge.walk s false w=Native.device s w) ∧
    (∀ t, Charge.walk s true (abab++t)=Charge.walk s true (baba++t)) ∧
    expected BA=false ∧ Charge.mark BA=true :=
  ⟨(Charge.meeting s).2.1,(Charge.meeting s).1,(Charge.meeting s).2.2.1,
   by decide +kernel,by decide +kernel⟩

def weak : Policy := fun b _ => !b
def switched : Policy := fun b t => b ^^ t
def indifferent : Policy := fun _ t => !t
def pattern (m : M) (p : Policy) :=
  sent m p 2≠sent m p 3 ∧ sent m p 3≠sent m p 4 ∧ sent m p 4=sent m p 5

theorem controls :
    (¬ Fair weak ∧ Feedback expected weak ∧ Starts expected weak ∧ ¬pattern expected weak) ∧
    (Fair switched ∧ Feedback expected switched ∧ ¬Starts expected switched ∧ ¬pattern expected switched) ∧
    (Fair indifferent ∧ ¬ Feedback expected indifferent ∧ Starts expected indifferent ∧
      ¬pattern expected indifferent) ∧
    (Frame expected equality ∧ Exchange expected) := by
  have k := (criterion _ _).mpr (And.intro (Eq.refl expected) (Eq.refl equality))
  refine ⟨⟨fun h => h false rfl,⟨[],aa,by decide +kernel,by decide +kernel⟩,
    rfl,?_⟩,⟨?_,⟨[],aa,by decide +kernel,by decide +kernel⟩,?_,?_⟩,
    ⟨?_,?_,rfl,?_⟩,k.1,k.2.1⟩
  · unfold pattern;decide +kernel
  · unfold Fair;decide +kernel
  · unfold Starts;decide +kernel
  · unfold pattern;decide +kernel
  · unfold Fair;decide +kernel
  · rintro ⟨u,v,h,e⟩
    apply e
    simp only [emits,indifferent,h]
  · unfold pattern;decide +kernel

def literal : M := fun w => w.foldl (fun z c => (z.1+1, z.2 || (c==(z.1%2==1)))) (0,false) |>.2
theorem literalEdge (u : W) (c : Bool) : literal (u++[c])=(literal u || apart u c) := by
  let f := fun (z : Nat × Bool) (b : Bool) => (z.1+1, z.2 || (b==(z.1%2==1)))
  have a (w : W) : ((w.foldl f (0,false)).1%2==1)=phase w := by
    induction w using List.reverseRecOn with
    | nil => rfl
    | append_singleton w b ih =>
      have d : ∀ n : Nat, ((n+1)%2==1)= !(n%2==1) := by
        intro n
        by_cases t : n%2=1
        · rw [show (n+1)%2=0 by omega,t];decide
        · rw [show (n+1)%2=1 by omega,show n%2=0 by omega];decide
      rw [List.foldl_append,Charge.pairEq,← ih]
      exact d _
  simp only [literal,List.foldl_append,List.foldl_cons,List.foldl_nil]
  exact congrArg (fun v => literal u || (c==v)) (a u)
theorem noSquare :
    literal []=false ∧ Exchange literal ∧ Reusable literal ∧
    Fair equality ∧ Feedback literal equality ∧ Starts literal equality ∧
    ¬Doubles literal ∧ ¬SeenSign literal ∧ ¬pattern literal equality := by
  refine ⟨rfl,?_,?_,witness.2.1,⟨[],aa,by decide +kernel,by decide +kernel⟩,rfl,?_,?_,?_⟩
  · intro u v x y h c
    rw [literalEdge,literalEdge,x.1,y.1]
    exact (by decide : ∀ a b t : Bool, a≠b →
       (false || (t==a))=(false || ((!t)==b))) _ _ _ h
  · intro u v h c
    obtain ⟨a,b⟩ := Prod.mk.inj h
    simp only [literalEdge,apart,place,a,b]
  · intro d
    exact (by decide +kernel : literal BAA ≠ literal BABAB) (patch d).2.2
  · intro s
    exact (by decide +kernel : literal BABAB≠true) s.2.2.2
  · unfold pattern;decide +kernel
end Pivot
#print axioms Pivot.physicalPhase
#print axioms Pivot.rename
#print axioms Pivot.source
#print axioms Pivot.criterion
#print axioms Pivot.exception
#print axioms Pivot.connected
#print axioms Pivot.innocent
#print axioms Pivot.controls
#print axioms Pivot.literalEdge
#print axioms Pivot.noSquare

-- Fork
namespace Fork
open Receiver FirstVisit BoundaryFoundation Relational Internal
open CommonOnly (bb)
open EncounterOrigin (Reads)
open ObeliskV6.Bridges.QuaternionClass (Q)
set_option autoImplicit false
set_option maxHeartbeats 20000000
set_option maxRecDepth 24000
set_option synthInstance.maxSize 4000

def mark (r : Rule) (w : W) := (atWord r w).2
def fork (r : Rule) := mark r BA=false ∧ mark r bb=true
def sameB (r : Rule) := ∀ q : Q, ∀ b, move r (q,b) true=move first (q,b) true
theorem screen : ∀ a b c d e f : D,
    let r : Rule := ⟨a,b,c,d,e,f⟩
    fork r → tests r=true → tied r B → Class r := by
  unfold fork tied Class
  decide +kernel
theorem localLaw (r : Rule) (s : Square r) (h : tied r B) :
    fork r ↔ Class r := by
  constructor
  · intro k
    exact screen r.e r.o r.s r.E r.O r.S k (tested r s) h
  · rintro (rfl|rfl) <;> unfold fork <;> decide +kernel
theorem two (r : Rule) (d : Doubles (atWord r)) :
    (fork r ↔ Active r) ∧ (fork r ↔ Break (atWord r)) ∧
    (longer r ↔ fork r ∧ mark r B=false) := by
  have sq : Square r := fun u => BoundaryFoundation.now ((d u).1)
  have j := localLaw r sq (BoundaryFoundation.now (d B).2)
  have b := j.trans (exactBreak r d).2.symm
  refine ⟨b.trans (exactBreak r d).1,b,?_⟩
  rw [anonymity _ sq,j]
  constructor
  · rintro rfl
    exact ⟨Or.inl rfl,rfl⟩
  · rintro ⟨e|e,h⟩
    · exact e
    · subst r
      exact (clash (by decide +kernel : mark second B=true) h).elim
theorem frozen (r : Rule) (d : Doubles (atWord r)) (k : sameB r) :
    (mark r BA=false ↔ Active r) ∧ (mark r BA=false ↔ longer r) := by
  have b : atWord r B=atWord first B := k 0 false
  have c : atWord r bb=atWord first bb := by
    change move r (atWord r B) true=move first (atWord first B) true
    rw [b]
    exact k _ _
  have n : mark r bb=true := by rw [mark,c];decide +kernel
  have m : mark r B=false := by rw [mark,b];rfl
  have t := two r d
  simp only [fork,n,m,and_true] at t
  exact ⟨t.1,t.2.2.symm⟩

def Family := {r : Rule // Doubles (atWord r) ∧ sameB r}
def actual : Family := ⟨first,(regime (Or.inl rfl : Class first)).1,fun _ _ => rfl⟩
def rival : Family := by
  refine ⟨Charge.early,?_,fun q m => (Pivot.connected.2.2.2.2.2 q m).symm⟩
  rw [← show State Charge.mark=atWord Charge.early from funext Charge.pair]
  exact Charge.doubled Charge.law
def record (r : Family) := fun q : Q => fun m => move r.val (q,m) true
def want (r : Family) := longer r.val
def probe (r : Family) := mark r.val BA
theorem price :
    Reads (fun r => (record r,probe r)) want ∧
    ∀ {Y : Type} (tag : Family → Y), Reads (fun r => (record r,tag r)) want →
      tag actual ≠ tag rival := by
  have h (r : Family) : probe r=false ↔ want r := (frozen _ r.property.1 r.property.2).2
  constructor
  · rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
    intro u v eq
    apply propext
    rw [← h,← h,(Prod.mk.inj eq).2]
  · intro Y tag k
    rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at k
    intro e
    have r : record actual=record rival := by
      funext q b
      exact (rival.property.2 q b).symm
    have p := (h rival).mpr ((k actual rival (Prod.ext r e)) ▸ (h actual).mp rfl)
    exact (by decide +kernel : probe rival≠false) p
end Fork
#print axioms Fork.screen
#print axioms Fork.localLaw
#print axioms Fork.two
#print axioms Fork.frozen
#print axioms Fork.price
