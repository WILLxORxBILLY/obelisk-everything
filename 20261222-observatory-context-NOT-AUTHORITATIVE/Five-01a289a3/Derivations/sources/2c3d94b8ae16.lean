import LiveDecision

/-! If the initial orientation is not supplied, even the full label
word leaves both assignments. A relative query asks about the field
that initially held a given active label. The same field is followed
through the handoffs. No global choice of left and right is needed. -/
namespace TwistStudy.Memory.React.Formation.Handoff
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096

variable {g : Moves} {x y : Point} {i j k s : Label} {w : Word} {b c : Bool}

abbrev Trial (s : Label) := Bool × Hist s
def hidden (g : Moves) (x : Point) (u : Trial s) := observe g x u.2
def absolute (d : Bool) (u : Trial s) := reply (follow d) u.1 u.2
def relative (l : Label) (u : Trial s) := absolute (address s l u.1) u
def initialPair (u : Trial s) := pair s u.1
def roles (u : Trial s) := fun l => if l = s then none else some (relative l u)

theorem hidden_loss (h : Hist s) (d : Bool) :
    absolute d (false,h) ≠ absolute d (true,h) := by
  unfold absolute reply follow
  simp only [ne_eq,unique_color,color]
  cases parity h.path <;> decide

theorem full_word_fails (s : Label) (d : Bool) :
    ¬Recovers (fun u : Trial s => u.2.path) (absolute d) := by
  intro a
  exact hidden_loss (initial s) d (criterion.mp a (false,initial s) (true,initial s) rfl)

theorem relabel (l : Label) (a : l ≠ s) (h : Hist s) :
    relative l (!b,h) = relative l (b,h) := by
  change reply (follow (address s l (!b))) (!b) h = reply (follow (address s l b)) b h
  rw [(address_ok s l b a).2,(swapped b h).2,Bool.not_not]

theorem role_map (l : Label) (a : l ≠ s) (u : Trial s) :
    relative l u = reply (follow (address s l false)) false u.2 := by
  rcases u with ⟨b,h⟩
  cases b
  · rfl
  · exact relabel (b := false) l a h

theorem initial_role (l : Label) (a : l ≠ s) (b : Bool) :
    relative l (b,initial s) = l := by
  change answer s (color b [s]) (address s l b) = l
  rw [start_color]; exact (address_ok s l b a).1

theorem relative_iff (p : Base g x) (alt : Fixed g x ∨ Double g x) (s : Label) :
    Recovers (hidden g x (s := s)) roles ↔ Fixed g x := by
  constructor
  · intro r
    let l := pick s false
    have a : l ≠ s := (distinct s false).1
    apply (one_edge p alt s false (address s l false) x s).mp
    intro h k _ e
    have t := congrFun (criterion.mp r (false,h) (false,k) e) l
    simp only [roles,ite_eq_right a,Option.some.injEq] at t
    exact t
  · intro f
    apply criterion.mpr
    intro u v e
    funext l
    unfold roles
    split
    · rfl
    · rename_i h
      rw [role_map l h,role_map l h]
      exact congrArg some (criterion.mp ((policy_iff p alt s false
        (follow (address s l false))).mpr (.inl f)) _ _ e)

-- At a fixed ordered preparation, a local binary question of just one
-- participant can also separate the two lifts of an ambiguous write.
def witnessBit (u : Trial s) :=
  other (symbol (live u.1 u.2).1) (symbol (pick u.2.last false))

theorem bit_value (u : Trial s) : witnessBit u = color u.1 u.2.path := by
  exact (by decide : ∀ i b, other (symbol (pair i b).1) (symbol (pick i false)) = b) _ _

theorem repair (p : Base g x) (d : Bool) (s : Label) :
    Recovers (fun u : Trial s => (hidden g x u,witnessBit u)) (absolute d) ∧
    ∀ (Y : Type) (tag : Trial s → Y),
      Recovers (fun u => (hidden g x u,tag u)) (absolute d) →
      ∀ h, tag (false,h) ≠ tag (true,h) := by
  constructor
  · apply criterion.mpr
    intro u v e
    obtain ⟨l,k⟩ := Prod.mk.inj e
    have q : u.2.last = v.2.last := congrArg Prod.snd ((observed p u.2 v.2).mp l)
    rw [bit_value,bit_value] at k
    unfold absolute reply; rw [q,k]
  · exact fun _ _ ok h e => hidden_loss h d
      (criterion.mp ok (false,h) (true,h) (Prod.ext rfl e))

-- With free initial orientation the two candidates occur over every edge.
theorem hidden_full (p : Base g x) (s : Label) (y : Point) (i : Label) (c : Bool) :
    ∃ u : Trial s, edge g x u.2 = (y,i) ∧ color u.1 u.2.path = c := by
  obtain ⟨h,e⟩ := all_edges p s y i
  refine ⟨(c ^^ !(parity h.path),h),e,?_⟩
  exact (by decide : ∀ c t : Bool, (c ^^ !t ^^ !t) = c) c (parity h.path)

#print axioms hidden_loss
#print axioms full_word_fails
#print axioms relabel
#print axioms role_map
#print axioms initial_role
#print axioms relative_iff
#print axioms bit_value
#print axioms repair
#print axioms hidden_full
end TwistStudy.Memory.React.Formation.Handoff
