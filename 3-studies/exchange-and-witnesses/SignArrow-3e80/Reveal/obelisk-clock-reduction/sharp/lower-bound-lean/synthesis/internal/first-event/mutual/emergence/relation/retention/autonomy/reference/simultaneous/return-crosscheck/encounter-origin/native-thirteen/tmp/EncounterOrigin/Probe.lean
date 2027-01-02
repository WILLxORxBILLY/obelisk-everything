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
