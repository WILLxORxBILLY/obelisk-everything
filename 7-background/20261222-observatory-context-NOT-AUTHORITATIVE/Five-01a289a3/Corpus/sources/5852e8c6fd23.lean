import Pentagon

/-! A triple move reuses the earlier two-write order comparison.
Changing its pair convention only changes the resulting four-bit
discrepancy by a coboundary, even for different left and right actions. -/
open ObeliskV6.Bridges ObeliskV6.Cited.PointedMorita
open ObeliskV6.Bridges.QuaternionFourClass
open ObeliskV6.Bridges.QuaternionClass (Q mul c3)
namespace TwistStudy.Context
open Circuit Circuit.Routes
set_option maxHeartbeats 30000000
set_option maxRecDepth 8000

def sensor (i : I) (p : G) : Bool := probe i (pq p) == 1
def move (i j k : I) : Triple := fun p q r => sensor i p && sensor j q && sensor k r
def standard := move 1 1 0
def empty : Triple := fun _ _ _ => false

theorem sensor_hom : ∀ i p q, sensor i (gmul p q) = (sensor i p ^^ sensor i q) := by
  decide +kernel

theorem move_closed (i j k : I) : Closed (move i j k) := by
  intro a b c d
  simp only [move,sensor_hom]
  exact (by decide : ∀ p q r s t u : Bool,
    ((q && s && u) ^^ ((p ^^ q) && s && u) ^^ (p && (r ^^ s) && u) ^^
      (p && r && (t ^^ u)) ^^ (p && r && t)) = false) _ _ _ _ _ _

theorem value (i j k : I) (p q r : G) :
    (move i j k p q r).toNat = triple i j k (pq p) (pq q) (pq r) := by
  exact (by decide +kernel : ∀ i j k p q r,
    ((probe i p == 1) && (probe j q == 1) && (probe k r == 1)).toNat = triple i j k p q r)
    i j k (pq p) (pq q) (pq r)

theorem deposited (i j k : I) (p q r : G) (u v d s : V) :
    execute (readBit i p) (readBit j q) (readBit k r) s (u,v,d) inner =
      (u,xor v (if move i j k p q r then 1 else 0),d) := by
  have h := bitF _ _ (probes i p).2 (probes j q).2
  have h' := bitF _ _ h.2 (probes k r).2
  have e : F (F (readBit i p) (readBit j q)) (readBit k r) =
      (if move i j k p q r then (1 : V) else 0) := by
    apply Fin.ext
    rw [h'.1,h.1,(probes i p).1,(probes j q).1,(probes k r).1]
    change triple _ _ _ _ _ _ = _
    rw [← value]
    cases move i j k p q r <;> rfl
  rw [inner_action,e]

abbrev Pair := G → G → Bool
def bd (E : Pair) : Triple := fun a b c =>
  E b c ^^ E (gmul a b) c ^^ E a (gmul b c) ^^ E a b

def adjusted (L R : Side) (E : Pair) : Triple := fun a b c =>
  (code L a && E b c) ^^ (E a b && code R c)

theorem adjust (L R : Side) (E : Pair) (a b c d : G) :
    delta (adjusted L R E) a b c d = gap L R (bd E) a b c d := by
  have e : ∀ u v w x y s t m n k : Bool,
      ((u ^^ s) ^^ (v ^^ t) ^^ (w ^^ m) ^^ (x ^^ n) ^^ (y ^^ k)) =
        ((u ^^ v ^^ w ^^ x ^^ y) ^^ (s ^^ t ^^ m ^^ n ^^ k)) := by decide +kernel
  have l : ∀ a b p q r s : Bool, ((b && p) ^^ ((a ^^ b) && p) ^^
      (a && q) ^^ (a && r) ^^ (a && s)) = (a && (p ^^ q ^^ r ^^ s)) := by decide
  have rr : ∀ c d p q r s : Bool, ((p && d) ^^ (q && d) ^^ (r && d) ^^
      (s && (c ^^ d)) ^^ (s && c)) = ((p ^^ q ^^ r ^^ s) && d) := by decide
  simp only [delta,adjusted,character]
  rw [e,l,rr]
  rfl

theorem change_pair (L R : Side) (T W : Triple) (E : Pair)
    (h : ∀ a b c, (T a b c ^^ W a b c) = bd E a b c) :
    Matches (halves (gap L R T)) (halves (gap L R W)) := by
  apply lift_sum _ _ (adjusted L R E)
  intro a b c d
  rw [adjust]
  simp only [gap,← h]
  exact (by decide : ∀ l r p q u v : Bool,
    (((l && p) ^^ (q && r)) ^^ ((l && u) ^^ (v && r))) =
    ((l && (p ^^ u)) ^^ ((q ^^ v) && r))) _ _ _ _ _ _

def patch (i j k : I) : Pair := fun a b => Circuit.Routes.bit (maskAt i j k) (pq a) (pq b) == 1

theorem reduce_move (i j k : I) (a b c : G) :
    (move i j k a b c ^^ (if two i j k then standard else empty) a b c) =
      bd (patch i j k) a b c := by
  have h : ∀ i j k : I, ∀ p q r : Q,
      let m := maskAt i j k
      ((triple i j k p q r == 1) ^^ (reference i j k p q r == 1)) =
       ((Circuit.Routes.bit m q r == 1) ^^ (Circuit.Routes.bit m (mul p q) r == 1) ^^ (Circuit.Routes.bit m p (mul q r) == 1) ^^
         (Circuit.Routes.bit m p q == 1)) := by decide +kernel
  have v (i j k : I) : (triple i j k (pq a) (pq b) (pq c) == 1) = move i j k a b c := by
    rw [← value]; cases move i j k a b c <;> rfl
  have e : (reference i j k (pq a) (pq b) (pq c) == 1) =
      (if two i j k then standard else empty) a b c := by
    unfold reference
    split
    · exact v 1 1 0
    · rfl
  simp only [bd,patch,pq_hom]
  simpa only [v,e] using h i j k (pq a) (pq b) (pq c)

theorem reduce_gap (L R : Side) (i j k : I) :
    Matches (halves (gap L R (move i j k)))
      (halves (gap L R (if two i j k then standard else empty))) :=
  change_pair L R _ _ _ (reduce_move i j k)

#print axioms move_closed
#print axioms deposited
#print axioms change_pair
#print axioms reduce_gap
end TwistStudy.Context
