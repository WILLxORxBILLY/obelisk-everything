import Probe
namespace Directions
set_option maxHeartbeats 2000000
variable {V I : Type} [DecidableEq I] {s : Space V} (f : Frame s I)
def A (i j : I) := s.B (f.e i) (f.e j)
def D (i j : I) := s.B (f.d i) (f.d j)
def blind := ∀ i, s.Q (f.d i) = true
def win := ∃ i, Recover (read f i) Subtype.val
def support := ∀ i j, A f i j = true → D f i j = true

theorem blind_iff : blind f ↔ ¬ win f := by
  simp [blind,win,recover_iff,safe]
theorem neq_of_A {i j : I} (h : A f i j = true) : i ≠ j := by
  rintro rfl
  simp [A,s.alt] at h

def shift (v : I → V) (i j k : I) := if k = i then s.add (v i) (v j) else v k
theorem shifted {i j : I} (a : A f i j = true) :
    Full s (shift (s:=s) f.e i j) := by
  intro S cl m
  have k := neq_of_A f a
  have w : S (f.e j) := by simpa [shift,k.symm] using m j
  have v : S (s.add (f.e i) (f.e j)) := by simpa [shift] using m i
  apply f.full S cl
  intro t
  by_cases g : t = i
  · subst t
    have u := cl _ _ v w (by simp [s.bil,s.alt,show s.B (f.e i) (f.e j) = true from a])
    rwa [s.cancel] at u
  · simpa [shift,g] using m t

def edit (i j : I) (a : A f i j = true) : Frame s I where
  e := shift (s:=s) f.e i j
  d := shift (s:=s) f.d j i
  unit := by
    intro t
    by_cases e : t = i
    · simp [shift,e,s.pol,f.unit,show s.B (f.e i) (f.e j) = true from a]
    · simp [shift,e,f.unit]
  dual := by
    intro k l
    have n := neq_of_A f a
    by_cases u : k = j <;> by_cases v : l = i <;>
      simp [shift,u,v,s.bil,bilR,f.dual,delta,n,n.symm]
    simp [Ne.symm v]
  sep := by
    intro x y m
    apply f.sep
    intro t
    have n := neq_of_A f a
    by_cases h : t = i
    · subst t
      have b : s.B x (f.e j) = s.B y (f.e j) := by simpa [shift,n.symm] using m j
      have k := m i
      simp [shift,bilR,b] at k
      exact k
    · simpa [shift,h] using m t
  full := shifted f a

theorem new_bit (h : blind f) {i j : I} (a : A f i j = true) :
    s.Q ((edit f i j a).d j) = D f i j := by
  simp [edit,shift,s.pol,h j,h i,D,s.sym (f.d j)]

theorem edit_blind (h : blind f) {i j : I} (a : A f i j = true) :
    blind (edit f i j a) ↔ D f i j = true := by
  constructor
  · intro b
    exact (new_bit f h a).symm.trans (b j)
  · intro w k
    by_cases n : k = j
    · subst k; exact (new_bit f h a).trans w
    · simp [edit,shift,n,h k]

def one := ∃ i j, ∃ a : A f i j = true, win (edit f i j a)
def two := ∃ i j, ∃ a : A f i j = true, one (edit f i j a)
theorem one_iff (h : blind f) : ¬ one f ↔ support f := by
  unfold one support
  simp only [not_exists, ← blind_iff,edit_blind f h]

theorem use_edge (h : blind f) {i j : I} (a : A f i j = true) (d : D f i j = false) :
    one f := by
  apply Classical.byContradiction
  intro p
  have k := (one_iff f h).mp p i j a
  rw [k] at d
  contradiction

theorem two_sharp (h : blind f) (p : support f)
    {i j k : I} (a : A f i j = true) (b : A f j k = true) (n : i ≠ k) :
    ¬ win f ∧ ¬ one f ∧ two f := by
  have u := neq_of_A f a
  have v := neq_of_A f b
  have m := (edit_blind f h a).mpr (p _ _ a)
  refine ⟨(blind_iff f).mp h,(one_iff f h).mpr p,i,j,a,?_⟩
  cases e : D f i k
  · have t : A f i k = false := by
      cases g : A f i k
      · rfl
      · exact (Bool.false_ne_true (e.symm.trans (p _ _ g))).elim
    apply use_edge (edit f i j a) m (i:=i) (j:=k)
    · change s.B (f.e j) (f.e k) = true at b
      change s.B (f.e i) (f.e k) = false at t
      simp [A,edit,shift,n.symm,s.bil,b,t]
    · simpa [D,edit,shift,u,v.symm] using e
  · apply use_edge (edit f i j a) m (i:=j) (j:=k)
    · simpa [A,edit,shift,u.symm,n.symm] using b
    · have t := p _ _ b
      unfold D at t e
      simp [D,edit,shift,v.symm,s.bil,t,e]

theorem within_two {i j k : I} (a : A f i j = true) (b : A f j k = true) (n : i ≠ k) :
    win f ∨ one f ∨ two f := by
  by_cases x : win f
  · exact .inl x
  have h := (blind_iff f).mpr x
  by_cases y : one f
  · exact .inr (.inl y)
  exact .inr (.inr (two_sharp f h ((one_iff f h).mp y) a b n).2.2)

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms blind_iff
#print axioms neq_of_A
#print axioms shifted
#print axioms new_bit
#print axioms edit_blind
#print axioms one_iff
#print axioms use_edge
#print axioms two_sharp
#print axioms within_two
end Directions
