import Chronology
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry Chronology
namespace Precedence
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {M : P n → Prop} {w v p s r : List (P n)} {a b x y : P n}
local notation "B" => pairD D
local notation "T" => turnProfile D
local infixl:65 " +ₒ " => otherProfile
local notation "N" => net D

-- A single original probe hits just one member of the pool.
def Dual (M : P n → Prop) (a x : P n) :=
  B a x = true ∧ ∀ b, M b → b ≠ a → B b x = false

-- "Some a strictly before some b", with no adjacency requirement.
def Before (a b : P n) (w : List (P n)) :=
  ∃ p s r, w = p ++ a :: (s ++ b :: r)

-- Each comparison is computed on a fixed probe, before and after the net.
def bit (U : P n → P n) (x y : P n) := B y (delta U x)

theorem duals (read : Readable D M) (m : M a) : ∃ x, Dual D M a x := by
  classical
  obtain ⟨z,h⟩ := read (fun b => decide (b = a))
  exact ⟨z,by simpa using h a m,fun b i ne => by simpa [ne] using h b i⟩

theorem silence (f : Dual D M a x) (u : Uses M w) (e : a ∉ w) : ∀ b ∈ w, B b x = false :=
  fun b m => f.2 b (u b m) (fun eq => e (eq ▸ m))

theorem avoid {a b : P n} (l t : List (P n)) (h : a ∉ l) (g : b ∉ t) :
    ¬ Before a b (l ++ t) := by
  induction l with
  | nil =>
    rintro ⟨p,s,r,e⟩
    rw [List.nil_append] at e
    exact g (by rw [e];simp)
  | cons c l ih =>
    rintro ⟨p,s,r,e⟩
    cases p with
    | nil =>
      have eq := (List.cons.inj e).1
      exact h (List.mem_cons.mpr (.inl eq.symm))
    | cons d p =>
      exact ih (fun m => h (List.mem_cons_of_mem _ m)) ⟨p,s,r,(List.cons.inj e).2⟩

theorem cut (ne : a ≠ b) (h : ¬ Before a b w) :
    ∃ l t, w = l ++ t ∧ a ∉ l ∧ b ∉ t := by
  induction w with
  | nil => exact ⟨[],[],rfl,by simp,by simp⟩
  | cons c w ih =>
    by_cases e : a = c
    · subst c
      refine ⟨[],a :: w,rfl,by simp,fun m => ?_⟩
      obtain ⟨l,t,rfl⟩ := List.append_of_mem ((List.mem_cons.mp m).resolve_left (Ne.symm ne))
      exact h ⟨[],l,t,rfl⟩
    · have tail : ¬ Before a b w := by
        rintro ⟨p,s,r,eq⟩
        exact h ⟨c :: p,s,r,by rw [eq];rfl⟩
      obtain ⟨l,t,eq,g,j⟩ := ih tail
      exact ⟨c :: l,t,by rw [eq];rfl,by simp [e,g],j⟩

include sym
-- This implication holds for all words, even when both actors repeat.
theorem unavoidable (ne : a ≠ b) (dx : Dual D M a x) (dy : Dual D M b y)
    (u : Uses M v) (hit : bit D (N v) x y = true) : Before a b v := by
  apply Classical.byContradiction
  intro no
  obtain ⟨l,t,rfl,h,g⟩ := cut ne no
  have k := silence D dx (w:=l) (fun z i => u _ (List.mem_append.mpr (.inl i))) h
  have j := silence D dy (w:=t) (fun z i => u _ (List.mem_append.mpr (.inr i))) g
  rw [bit,delta,Routing.addR,app,no_hits D k,invariant D y x j (pairD_symm D sym y),
    Bool.xor_self] at hit
  contradiction

include diag
theorem slide (l : List (P n)) (a x : P n) : N l (T a x) = T (N l a) (N l x) := by
  induction l generalizing a x with
  | nil => rfl
  | cons b l ih =>
    rw [cons,cons,cons,Oriented.cross D sym diag b a,ih]

theorem invert (l : List (P n)) (x : P n) : N l.reverse (N l x) = x := by
  induction l generalizing x with
  | nil => rfl
  | cons c l ih =>
    rw [List.reverse_cons,cons,app,ih]
    exact Consequences.cancellation D sym diag c x

-- Here the interval s may repeat all other actors. Only a and b
-- must be absent from the interval and from each other's outer flank.
theorem gap (ne : a ≠ b) (dx : Dual D M a x) (dy : Dual D M b y)
    (use : Uses M (p ++ a :: (s ++ b :: r))) (pa : a ∉ p) (sa : a ∉ s) (sb : b ∉ s) (rb : b ∉ r) :
    bit D (N (p ++ a :: (s ++ b :: r))) x y = B b (N s a) := by
  have pre : Uses M p := fun c i => use c (by simp [i])
  have mid : Uses M s := fun c i => use c (by simp [i])
  have post : Uses M r := fun c i => use c (by simp [i])
  have first := no_hits D (silence D dx pre pa)
  have m := no_hits D (silence D dx mid sa)
  have n := invariant D y a (silence D dy mid sb) (pairD_symm D sym y)
  have z (u) := invariant D y u (silence D dy post rb) (pairD_symm D sym y)
  have h : B (N s a) x = true := by
    have t : Keeps D (N s) := Consequences.every_word D sym diag _
    have e := t a x
    rw [m] at e
    exact e.trans dx.1
  have bx : B b x = false := dx.2 b (use b (by simp)) (Ne.symm ne)
  have ya : B y (N s a) = false := n.trans
    ((pairD_symm D sym y a).trans (dy.2 a (use a (by simp)) ne))
  have yb : B y b = true := (pairD_symm D sym y b).trans dy.1
  rw [bit,delta,Routing.addR,app,first,cons,app,slide D sym diag,m,
      turnProfile,ite_eq_left h,cons,z,turnProfile,Routing.addR,bx]
  cases i : B b (N s a) <;> simp [Routing.addR,ya,yb]

-- Reverse just the middle interval to express the conjugate actor.
-- The competing program needs no actors outside the original pool.
theorem reroute (p s r : List (P n)) (silent : B b (N s a) = false) :
    N (p ++ a :: (s ++ b :: r)) = N ((p ++ s ++ [b]) ++ (s.reverse ++ a :: (s ++ r))) := by
  funext z
  simp only [app,cons,slide D sym diag s a]
  have commute (u) : T b (T (N s a) u) = T (N s a) (T b u) := by
    rw [Oriented.cross D sym diag b,show T b (N s a) = N s a by simp [turnProfile,silent]]
  have inv (u) : N s (N s.reverse u) = u := by simpa using invert D sym diag s.reverse u
  change N r (T b (T (N s a) (N s (N p z)))) =
    N r (T (N s a) (N s (N s.reverse (T b (N s (N p z))))))
  rw [commute,inv]


omit sym diag in
theorem simple_gap (nd : (p ++ a :: (s ++ b :: r)).Nodup) :
    a ∉ p ∧ a ∉ s ∧ b ∉ s ∧ b ∉ r := by
  have l := List.nodup_append.mp nd
  have m := List.nodup_cons.mp l.2.1
  have j := List.nodup_append.mp m.2
  exact ⟨fun i => l.2.2 _ i _ List.mem_cons_self rfl,
    fun i => m.1 (List.mem_append.mpr (.inl i)),
    fun i => j.2.2 _ i _ List.mem_cons_self rfl,
    (List.nodup_cons.mp j.2.1).1⟩

omit sym diag in
theorem uses_reroute (u : Uses M (p ++ a :: (s ++ b :: r))) :
    Uses M ((p ++ s ++ [b]) ++ (s.reverse ++ a :: (s ++ r))) := by
  intro t h
  apply u
  simp only [List.mem_append,List.mem_cons,List.mem_reverse,List.not_mem_nil,or_false] at h ⊢
  rcases h with ((m|m)|m)|m|m|m|m <;> simp [m]

-- A bit from the endpoint is enough to decide unavoidable precedence,
-- even when the alternative is allowed to be arbitrarily long.
theorem exact (ne : a ≠ b) (dx : Dual D M a x) (dy : Dual D M b y)
    (u : Uses M w) (nd : w.Nodup) :
    bit D (N w) x y = true ↔ ∀ v, Uses M v → Same D (N w) (N v) → Before a b v := by
  constructor
  · intro hit v use e
    apply unavoidable D sym ne dx dy use
    rw [bit,delta,Routing.addR,← e,← Routing.addR]
    exact hit
  · intro force
    obtain ⟨p,s,r,rfl⟩ := force w u (fun _ _ => rfl)
    obtain ⟨pa,sa,sb,rb⟩ := simple_gap nd
    rw [gap D sym diag ne dx dy u pa sa sb rb]
    cases e : B b (N s a) with
    | true => rfl
    | false =>
      have eq := reroute D sym diag p s r e
      have v := force _ (uses_reroute u) (fun _ _ => by rw [eq])
      exact False.elim ((avoid _ _ (by simp [pa,sa,ne]) (by simp [sb,rb,Ne.symm ne])) v)

-- No assumption of any fixed order on the alternative implementation.
theorem adjacent (read : Readable D M) (u : Uses M (p ++ a :: b :: r))
    (nd : (p ++ a :: b :: r).Nodup) (h : B b a = true) :
    ∀ v, Uses M v → Same D (N (p ++ a :: b :: r)) (N v) → Before a b v := by
  obtain ⟨x,dx⟩ := duals D read (u a (by simp))
  obtain ⟨y,dy⟩ := duals D read (u b (by simp))
  have ne : a ≠ b := by
    intro e
    rw [e,pairD_self D sym diag] at h
    contradiction
  apply (exact D sym diag ne dx dy u nd).mp
  obtain ⟨pa,sa,sb,rb⟩ := simple_gap (p:=p) (s:=[]) (r:=r) (a:=a) (b:=b) nd
  exact (gap D sym diag ne dx dy (p:=p) (s:=[]) (r:=r) u pa sa sb rb).trans h

-- When every consecutive pair in a three-actor word hits, two distinct
-- ordered pairs are forced. On a triangle the outer pair can be reversed.
theorem triangle (a b c : P n) (ab : B b a = true) (bc : B c b = true) (ac : B c a = true) :
    N [a,b,c] = N [b,c,b,a,b] := by
  have q : B c (N [b] a) = false := by
    change B c (T b a) = false
    rw [turnProfile,ite_eq_left ab,Routing.addR,ac,bc];rfl
  exact reroute D sym diag [] [b] [] q

end Precedence
#print axioms Precedence.duals
#print axioms Precedence.silence
#print axioms Precedence.avoid
#print axioms Precedence.cut
#print axioms Precedence.unavoidable
#print axioms Precedence.slide
#print axioms Precedence.invert
#print axioms Precedence.gap
#print axioms Precedence.reroute
#print axioms Precedence.simple_gap
#print axioms Precedence.uses_reroute
#print axioms Precedence.exact
#print axioms Precedence.adjacent
#print axioms Precedence.triangle
