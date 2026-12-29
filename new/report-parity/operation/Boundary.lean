import Ten
namespace Together
open OnlyThoseTwo OnlyThoseTwo.Thing Fair
set_option autoImplicit false
variable {V : Type} {F : Frame V} {ρ : Nat → V → V} {p : Nat → Rec V} {L : Law V}

def step (F : Frame V) (L : Law V) (r t : Rec V) :=
  ∃ u v, Allowed F L r u v ∧ t = made u v :: r

theorem shared {r t : Rec V} (a : step F L r t)
    (b : step F L (r.map (swap ρ)) (t.map (swap ρ))) :
    ∃ u ∈ r, ∃ v ∈ r, both F ρ u v := by
  obtain ⟨u,v,h,rfl⟩ := a
  obtain ⟨x,y,k,eq⟩ := b
  rw [List.map_cons,swap] at eq
  obtain ⟨rfl,rfl⟩ := Thing.made.inj (List.cons.inj eq).1
  exact ⟨u,h.1,v,h.2.1,h.2.2.1,k.2.2.1⟩

theorem common_iff (two : OnlyTwo L) (mg : ByMeaning F L)
    (nn : NoNames F L) (act : Acts F L) (inv : Same ρ) (r : Rec V) :
    (∃ p, p 0 = r ∧ Runs F L p ∧ Runs F L (right ρ p)) ↔
    ∃ u ∈ r, ∃ v ∈ r, both F ρ u v := by
  constructor
  · rintro ⟨p,rfl,h,k⟩
    exact shared (h 0) (k 0)
  · intro edge
    obtain ⟨p,z,h,k,_⟩ := synchronize F ρ two mg nn act inv edge
    exact ⟨p,z,h,k⟩

/-- A fresh common act is a permanent source of ambiguity.
The new record also admits an unbounded common continuation. -/
theorem forever (two : OnlyTwo L) (mg : ByMeaning F L)
    (nn : NoNames F L) (act : Acts F L) (inv : Same ρ) {r t : Rec V}
    (a : step F L r t) (b : step F L (r.map (swap ρ)) (t.map (swap ρ))) :
    ∃ p, p 0 = t ∧ Runs F L p ∧ Runs F L (right ρ p) := by
  obtain ⟨u,m,v,n,h⟩ := shared a b
  obtain ⟨x,y,_,rfl⟩ := a
  exact (common_iff two mg nn act inv _).mpr
    ⟨u,List.mem_cons_of_mem _ m,v,List.mem_cons_of_mem _ n,h⟩

/-- Keep all ordered syntax and tags, erase only initial values. -/
def roles : Thing V → Thing Unit
  | start _ i => start () i
  | made u v => made (roles u) (roles v)

def transcript (p : Nat → Rec V) := fun n => (p n).map roles

theorem role_shape (ρ : Nat → V → V) (u : Thing V) : roles (swap ρ u) = roles u := by
  induction u with
  | start => rfl
  | made u v i j => rw [swap,roles,i,j];rfl

theorem same_record (ρ : Nat → V → V) (p : Nat → Rec V) :
    transcript (right ρ p) = transcript p := by
  funext n
  unfold transcript right
  rw [List.map_map]
  exact List.map_congr_left fun x _ => role_shape ρ x

#print axioms shared
#print axioms common_iff
#print axioms forever
#print axioms role_shape
#print axioms same_record
end Together

namespace Ten
open OnlyThoseTwo Fair Together FiveSpace
set_option autoImplicit false

def Active (p : Nat → Rec V) :=
  p 0 = first ∧ right changeAt p 0 = second ∧
  Runs frame (fun _ _ _ => True) p ∧ Runs frame (fun _ _ _ => True) (right changeAt p) ∧
  (∀ x ∈ edges, ∀ y ∈ edges, Joint frame changeAt p (code x) (code y)) ∧ Rich p

def bit (r : Rec V) :=
  r.foldl (fun b u => b ^^ weight (mean frame u)) false

theorem opposite : bit first = true ∧ bit second = false := by decide +kernel

theorem no_reader (read : (Nat → Rec Unit) → Bool) :
    ∃ p, Active p ∧
    ¬ (read (transcript p) = bit (p 0) ∧
       read (transcript (right changeAt p)) = bit (right changeAt p 0)) := by
  obtain ⟨p,h⟩ := witness
  refine ⟨p,h,?_⟩
  rw [same_record,h.1,h.2.1,opposite.1,opposite.2]
  rintro ⟨a,b⟩
  cases a.symm.trans b

#print axioms opposite
#print axioms no_reader
end Ten
