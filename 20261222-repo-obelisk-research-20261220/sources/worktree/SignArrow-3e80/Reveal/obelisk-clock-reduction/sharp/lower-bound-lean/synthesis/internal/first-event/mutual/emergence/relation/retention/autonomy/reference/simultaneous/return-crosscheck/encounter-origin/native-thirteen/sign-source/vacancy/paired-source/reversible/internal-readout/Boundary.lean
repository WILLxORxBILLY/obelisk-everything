import Crossing
namespace Boundary
open CommonOnly Crossing
set_option autoImplicit false
set_option maxHeartbeats 14000000
set_option maxRecDepth 19000
abbrev K := Fin 7
def last (k : K) : I := ⟨k.val+1,(by decide : ∀ v : K, v.val+1<17) k⟩
def ink (k : K) (i : I) := !((rep i).isPrefixOf (rep (last k)))
def pol (i : I) := decide ((rep i).length%2=1)
def signal (k : K) (c : Bool) (i : I) := xor (ink k i) (xor c (pol i))
def safe (r : I → Bool) :=
  ∀ i : I, ∀ a b : Bool, r i=r (step i a) → r (step i a)≠r (step (step i a) b)
def model (r : I → Bool) : Sensor := fun w => r (idx w)
theorem consistent (r : I → Bool) : D (model r) := by
  intro p
  exact ⟨funext fun t => congrArg r (congrFun (valid p).1 t),
    funext fun t => congrArg r (congrFun (valid p).2 t)⟩
theorem locality {r : I → Bool} (k : safe r) : Local (model r) := by
  intro w a b
  simp only [model,splits]
  exact k (idx w) a b

theorem allSeven (k : K) (c : Bool) :
    D (model (signal k c)) ∧ Local (model (signal k c)) ∧ Split (model (signal k c)) :=
  ⟨consistent _,locality ((by unfold safe; decide +kernel :
    ∀ a : K, ∀ b : Bool, safe (signal a b)) k c),
    (by unfold Split; decide +kernel : ∀ a : K, ∀ b : Bool, Split (model (signal a b))) k c⟩

def bits (a b c d e f g : Bool) (i : I) :=
  match i.val with
  | 0 => false | 1 => a | 2 => b | 3 => c | 4 => d | 5 => e | 6 => f | 7 => g | _ => true

theorem seven {s : Sensor} (h : D s) (a : Split s) (l : Local s) :
    ∃ k : K, s=model (signal k (s [])) := by
  have d := equations h
  let r := row (mark s)
  have j := table d ((localIff s).mp l)
  have r0 : r 0=false := zero s
  have ne : r 1 ≠ r 2 := (by decide : ∀ i v k : Bool, i≠v →
    xor (i != k) true≠xor (v != k) true) _ _ _ a
  have top := filled j r0 ne
  have e : r=bits (r 1) (r 2) (r 3) (r 4) (r 5) (r 6) (r 7) := by
    funext i
    have c : ∀ n : I, n=0 ∨ n=1 ∨ n=2 ∨ n=3 ∨ n=4 ∨ n=5 ∨ n=6 ∨ n=7 ∨ 8 ≤ n.val := by decide
    rcases c i with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|p
    · exact r0
    all_goals try rfl
    have high : ∀ q : I, 8 ≤ q.val → ∀ x y z u v b t : Bool, bits x y z u v b t q=true := by decide +kernel
    exact (top i p).trans (high i p _ _ _ _ _ _ _).symm
  have f : ∀ x y z u v b t : Bool, x≠y → Calm (bits x y z u v b t) →
      ∃ k : K, ∀ i : I, bits x y z u v b t i=ink k i := by unfold Calm; decide +kernel
  have j' : Calm r := j
  rw [e] at j'
  obtain ⟨k,q⟩ := f _ _ _ _ _ _ _ ne j'
  refine ⟨k,?_⟩
  funext w
  have i := (congrFun e (idx w)).trans (q (idx w))
  have g := now (normal h w)
  rw [model,signal,← i]
  change s w = xor (mark s (rep (idx w))) (xor (s []) (pol (idx w)))
  apply g.trans
  exact (by decide : ∀ x y z : Bool, x=xor (xor (x != y) z) (xor y z)) _ _ _

def allowed (k : K) (i : I) : Prop := match k.val with
  | 0 => i=0 ∨ i=2 ∨ i=3 ∨ i=6
  | 1 => i=0 ∨ i=1 ∨ i=2 ∨ i=4 ∨ i=5
  | 2 => i=0 ∨ i=2 ∨ i=3
  | 3 => i=0 ∨ i=1 ∨ i=4
  | 4 => i=0 ∨ i=2
  | _ => i=0
instance (k : K) (i : I) : Decidable (allowed k i) := by unfold allowed;split <;> infer_instance

def parent (k : K) (c : Bool) (i j : I) : Bool :=
  let v := run i (rep (last k))
  let z := if v=8 then decide (j=4 ∨ j=6 ∨ j=7 ∨ 9 ≤ j.val)
           else !((rep j).isPrefixOf (rep v))
  xor z (xor (xor c (pol i)) (pol j))

def Earlier (s : Sensor) (u : W) := ∃ g : Sensor, D g ∧ ∀ w, g (u++w)=s w
def Legal (s : Sensor) (u : W) := ∃ g : Sensor, D g ∧ Local g ∧ ∀ w, g (u++w)=s w
theorem past (k : K) (c : Bool) (u : W) :
    (Earlier (model (signal k c)) u ↔ allowed k (idx u)) ∧
    (Legal (model (signal k c)) u ↔ allowed k (idx u)) := by
  have forbid : ∀ v : K, ∀ i : I, ¬allowed v i →
      ∃ j : I, run i (rep (last v))=run i (rep j) ∧
        ∀ b : Bool, signal v b (last v)≠signal v b j := by decide +kernel
  have necessity : Earlier (model (signal k c)) u → allowed k (idx u) := by
    rintro ⟨g,d,r⟩
    by_contra b
    obtain ⟨j,p,q⟩ := forbid _ _ b
    have z := now (same d (u:=u++rep (last k)) (v:=u++rep j) (by rw [splits,splits,p]))
    rw [r,r,model,model,reps,reps] at z
    exact q c z
  have witness : ∀ v : K, ∀ b : Bool, ∀ i : I, allowed v i →
      safe (parent v b i) ∧
      ∀ j : I, parent v b i (run i (rep j))=signal v b j := by unfold safe; decide +kernel
  have suff : allowed k (idx u) → Legal (model (signal k c)) u := by
    intro b
    obtain ⟨l,r⟩ := witness k c (idx u) b
    refine ⟨_,consistent _,locality l,fun w => ?_⟩
    have p : idx (u++w)=idx (u++rep (idx w)) := by
      have z : D (fun t => idx (u++t)) := by
        intro v
        constructor
        · funext t
          simpa only [F,List.append_assoc] using congrFun (valid (u++v)).1 t
        · funext t
          simpa only [F,List.append_assoc] using congrFun (valid (u++v)).2 t
      have zz := now (normal z w)
      exact zz
    rw [model,p,splits]
    exact r (idx w)
  have weak : Legal (model (signal k c)) u → Earlier (model (signal k c)) u :=
    fun ⟨f,d,_,r⟩ => ⟨f,d,r⟩
  exact ⟨⟨necessity,fun b => weak (suff b)⟩,⟨fun b => necessity (weak b),suff⟩⟩
end Boundary
#print axioms Boundary.consistent
#print axioms Boundary.locality
#print axioms Boundary.allSeven
#print axioms Boundary.seven
#print axioms Boundary.past
