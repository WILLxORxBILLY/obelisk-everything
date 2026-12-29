import Fair

namespace Together
open OnlyThoseTwo OnlyThoseTwo.Thing Fair
set_option autoImplicit false
variable {V : Type} (F : Frame V) (ρ : Nat → V → V)

/-- Change initial values, preserving the full ordered construction. -/
def swap : Thing V → Thing V
  | start x i => start (ρ i x) i
  | made u v => made (swap u) (swap v)

def Same := ∀ i x, ρ i (ρ i x) = x

theorem back (inv : Same ρ) (x : Thing V) : swap ρ (swap ρ x) = x := by
  induction x with
  | start x i => rw [swap,swap,inv]
  | made a b h k => rw [swap,swap,h,k]

def hit (u v : Thing V) := F.B (mean F u) (mean F v) = true
def both (u v : Thing V) := hit F u v ∧ hit F (swap ρ u) (swap ρ v)

/-- Bookkeeping for the intersection of two sets of permitted histories.
The left comparison is already checked by Allowed. -/
def otherSide : Law V := fun _ u v => hit F (swap ρ u) (swap ρ v)

theorem local_test : OnlyTwo (otherSide F ρ) := fun _ _ _ _ h => h

theorem repeat_hit {u v : Thing V} (h : hit F u v) : hit F (made u v) v := by
  unfold hit at *
  rw [mean,B_add',h,F.self]; rfl

theorem live {r : Rec V} (edge : ∃ u ∈ r, ∃ v ∈ r, both F ρ u v) :
    Live F (otherSide F ρ) r := by
  intro t k
  obtain ⟨a,ha,b,hb,p⟩ := edge
  obtain ⟨u,hu,⟨v,hv,m⟩,top⟩ := longest (fun x => ∃ y ∈ t, both F ρ x y) t
    ⟨a,k.sub F _ ha,b,k.sub F _ hb,p⟩
  refine ⟨u,v,hu,hv,m.1,m.2,?_⟩
  intro madeAlready
  have z := top _ madeAlready ⟨v,hv,repeat_hit F m.1,repeat_hit F m.2⟩
  simp at z; omega

def right (p : Nat → Rec V) := fun n => (p n).map (swap ρ)

variable {L : Law V} {p : Nat → Rec V}
variable (two : OnlyTwo L) (mg : ByMeaning F L) (nn : NoNames F L) (act : Acts F L)
include two mg nn act

theorem left_run (h : Runs F (otherSide F ρ) p) : Runs F L p := by
  intro n
  obtain ⟨u,v,⟨a,b,q,_,k⟩,e⟩ := h n
  exact ⟨u,v,⟨a,b,q,every_other F two mg nn act _ _ _ q,k⟩,e⟩

theorem right_run (inv : Same ρ) (h : Runs F (otherSide F ρ) p) :
    Runs F L (right ρ p) := by
  intro n
  obtain ⟨u,v,⟨a,b,_,q,k⟩,e⟩ := h n
  refine ⟨swap ρ u,swap ρ v,⟨List.mem_map_of_mem a,List.mem_map_of_mem b,
    q,every_other F two mg nn act _ _ _ q,?_⟩,?_⟩
  · intro bad
    obtain ⟨x,m,r⟩ := List.mem_map.mp bad
    change swap ρ x = swap ρ (made u v) at r
    have eq := congrArg (swap ρ) r
    rw [back ρ inv,back ρ inv] at eq
    exact k (eq ▸ m)
  · rw [right,e,List.map_cons,swap,right]

/-- Both projected runs obey the original law. Every ordered pair
positive in both and actually present gets served. -/
theorem synchronize (inv : Same ρ) {r : Rec V} (edge : ∃ u ∈ r, ∃ v ∈ r, both F ρ u v) :
    ∃ p, p 0 = r ∧ Runs F L p ∧ Runs F L (right ρ p) ∧
      ∀ u v, Occurs p u → Occurs p v → both F ρ u v → Occurs p (made u v) := by
  obtain ⟨p,z,h,k⟩ := schedule (local_test F ρ) (live F ρ edge)
  exact ⟨p,z,left_run F ρ two mg nn act h,right_run F ρ two mg nn act inv h,
    fun u v a b m => (closed_iff (local_test F ρ) h).mp k u v a b m.1 m.2⟩

#print axioms back
#print axioms local_test
#print axioms repeat_hit
#print axioms live
#print axioms left_run
#print axioms right_run
#print axioms synchronize
end Together
