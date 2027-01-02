import Obelisk
import Packing
namespace Crossing
open CommonOnly
set_option autoImplicit false
set_option maxHeartbeats 6500000
set_option maxRecDepth 24000

abbrev Sensor := W → Bool
def Split (s : Sensor) := s [false] ≠ s [true]
def Local (s : Sensor) :=
  ∀ w : W, ∀ a b : Bool, s w=s (w++[a]) → s (w++[a])≠s (w++[a,b])
def mark (s : Sensor) (w : W) : Bool := xor (s w != s []) (decide (w.length%2=1))
def Stop (m : Sensor) :=
  ∀ w : W, ∀ a b : Bool, m w≠m (w++[a]) → m (w++[a])=m (w++[a,b])
def Once (s : Sensor) :=
  (∀ w t, mark s w=true → mark s (w++t)=true) ∧
  (∀ w : W, 5 ≤ w.length → mark s w=true)
theorem zero (s : Sensor) : mark s []=false := by simp [mark]
theorem edge (s : Sensor) (w : W) (b : Bool) :
    mark s w≠mark s (w++[b]) ↔ s w=s (w++[b]) := by
  have p : decide ((w++[b]).length%2=1) = !decide (w.length%2=1) := by
    apply Bool.eq_iff_iff.mpr
    simp
    omega
  unfold mark
  rw [p]
  exact (by decide : ∀ i j k l : Bool, xor (i != k) l ≠ xor (j != k) (!l) ↔ i=j) _ _ _ _
theorem localIff (s : Sensor) : Local s ↔ Stop (mark s) := by
  have t (w : W) (a b : Bool) :
      mark s (w++[a])=mark s (w++[a,b]) ↔ s (w++[a])≠s (w++[a,b]) := by
    rw [← not_iff_not,not_not]
    simpa using edge s (w++[a]) b
  simp only [Local,Stop,t,edge]
theorem equations {s : Sensor} (h : D s) : D (mark s) := by
  intro u
  constructor
  · funext t
    simp only [F,mark,List.length_append]
    have e := congrFun (h u).1 t
    unfold F at e
    rw [e]; rfl
  · funext t
    have e := congrFun (h u).2 t
    unfold F at e
    have z : ((u++aa)++t).length%2=((u++abab)++t).length%2 := by
      simp [aa,abab];omega
    simp only [F,mark,e,z]

def row (m : Sensor) (i : I) := m (rep i)
def Calm (r : I → Bool) :=
  ∀ i : I, ∀ a b : Bool, r i≠r (step i a) → r (step i a)=r (step (step i a) b)
theorem table {m : Sensor} (h : D m) (k : Stop m) : Calm (row m) := by
  have g (w : W) : m w=row m (idx w) := now (normal h w)
  intro i a b
  have z := k (rep i) a b
  rw [g (rep i++[a]),g (rep i++[a,b]),splits,splits,reps] at z
  exact z

def colors (a b c d e f g h : Bool) (i : I) :=
  match i.val with
  | 9 => a | 10 => b | 11 => c | 12 => d | 13 => e | 14 => f | 15 => g | _ => h

theorem flat {r : I → Bool} (z : Calm r) (i : I) (g : 9 ≤ i.val) : r i=r 9 := by
  have fact : ∀ a b c d v f u h : Bool, let t := colors a b c d v f u h
      (∀ j : I, 9 ≤ j.val → ∀ x y : Bool, t j≠t (step j x) →
        t (step j x)=t (step (step j x) y)) →
       ∀ j : I, 9 ≤ j.val → t j=t 9 := by decide +kernel
  let t := colors (r 9) (r 10) (r 11) (r 12) (r 13) (r 14) (r 15) (r 16)
  have matchR (j : I) (l : 9 ≤ j.val) : t j=r j := by
    have e : ∀ n : I, 9≤n.val → n=9 ∨ n=10 ∨ n=11 ∨ n=12 ∨ n=13 ∨ n=14 ∨ n=15 ∨ n=16 := by decide
    rcases e j l with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> rfl
  have stay : ∀ j : I, 9 ≤ j.val → ∀ a : Bool, 9 ≤ (step j a).val := by decide +kernel
  have ct (j : I) (l : 9≤j.val) (x y : Bool) :
      t j≠t (step j x) → t (step j x)=t (step (step j x) y) := by
    rw [matchR _ l,matchR _ (stay _ l _),matchR _ (stay _ (stay _ l _) _)]
    exact z j x y
  rw [← matchR i g]
  exact fact (r 9) (r 10) (r 11) (r 12) (r 13) (r 14) (r 15) (r 16) ct i g

theorem filled {r : I → Bool} (z : Calm r) (a : r 0=false) (b : r 1≠r 2) :
    ∀ i : I, 8 ≤ i.val → r i=true := by
  have t : r 8=true ∧ r 14=true := by
    cases h : r 1 with
    | false =>
      have j : r 2=true := by cases l : r 2 <;> simp_all only [ne_eq,not_true_eq_false]
      have e : r 8=true := (z 0 true true (by change r 0≠r 2;rw [a,j];decide)).symm.trans j
      exact ⟨e,(z 1 false false (by change r 1≠r 8;rw [h,e];decide)).symm.trans e⟩
    | true =>
      have j : r 2=false := by cases l : r 2 <;> simp_all only [ne_eq,not_true_eq_false]
      have e : r 8=true := (z 0 false false (by change r 0≠r 1;rw [a,h];decide)).symm.trans h
      exact ⟨e,(z 2 true false (by change r 2≠r 8;rw [j,e];decide)).symm.trans e⟩
  intro i k
  by_cases e : i=8
  · rw [e];exact t.1
  · have l : 9 ≤ i.val := (by decide : ∀ v : I, 8 ≤ v.val → v≠8 → 9 ≤ v.val) i k e
    exact (flat z i l).trans ((flat z 14 (by decide)).symm.trans t.2)

theorem irreversible {s : Sensor} (h : D s) (a : Split s) :
    Local s ↔ Once s := by
  rw [localIff]
  let m := mark s
  have d : D m := equations h
  have g (w : W) : m w=row m (idx w) := now (normal d w)
  constructor
  · intro k
    have p : row m 1≠row m 2 := by
      change xor (s [false] != s []) true≠xor (s [true] != s []) true
      exact (by decide : ∀ i j l : Bool, i≠j → xor (i != l) true≠xor (j != l) true) _ _ _ a
    have c := table d k
    have u := filled c (zero s) p
    have monotone (i : I) (b : Bool) (z : row m i=true) : row m (step i b)=true := by
      by_cases j : row m (step i b)=true
      · exact j
      have cover : ∀ v : I, ∀ y : Bool, ∃ x : Bool, 8 ≤ (step (step v y) x).val := by decide +kernel
      obtain ⟨x,l⟩ := cover i b
      exact (c i b x (fun e => j (e.symm.trans z))).trans (u _ l)
    constructor
    · intro w t e
      change m (w++t)=true
      induction t using List.reverseRecOn with
      | nil => simpa using e
      | append_singleton t b ih =>
        rw [← List.append_assoc,g,splits]
        exact monotone _ b ((g _).symm.trans ih)
    · intro w l
      change m w=true
      rw [g]
      exact u _ (Nat.le_trans (by decide : 8 ≤ 9)
        ((fixed _).mp (by rw [← rightCore];exact now (afterLength valid w l))))
  · intro o w x y ne
    by_cases j : mark s w=true
    · exact (ne (j.trans (o.1 w [x] j).symm)).elim
    have l : mark s (w++[x])=true := by
      cases e : mark s (w++[x]) with
      | false => exact (ne ((Bool.eq_false_iff.mpr j).trans e.symm)).elim
      | true => rfl
    simpa using l.trans (o.1 (w++[x]) [y] l).symm
end Crossing
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Crossing.zero
#print axioms Crossing.edge
#print axioms Crossing.localIff
#print axioms Crossing.equations
#print axioms Crossing.table
#print axioms Crossing.flat
#print axioms Crossing.filled
#print axioms Crossing.irreversible
