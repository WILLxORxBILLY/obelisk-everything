import WhatIsCounted
open WhatIsCounted
namespace Past
variable {S : Nat → Prop} {ok : Act → Prop} {h k : List Act}

-- This list is used under membership. Its order only supplies a witness.
def causes : Item → List Act
  | .start _ => []
  | .made u v => causes u ++ causes v ++ [(u,v)]

theorem before (r : Allowed S ok h) {u v} (e : (u,v) ∈ h) :
    ∃ a b, h = a ++ (u,v)::b ∧ Allowed S ok a ∧ ready S ok a (u,v) := by
  obtain ⟨a,b,q⟩ := List.append_of_mem e
  have f := r a (u,v) b q
  simp only [List.nil_append] at f
  exact ⟨a,b,q,((runs_append a [] ((u,v)::b)).mp (by rw [← q]; exact r)).1,f⟩

theorem necessary (i : Item) : ∀ h, Allowed S ok h → present S h i →
    ∀ p ∈ causes i, p ∈ h := by
  induction i with
  | start _ => simp [causes]
  | made u v iu iv =>
    intro h r e p m
    obtain ⟨a,b,q,ra,f⟩ := before r (u:=u) (v:=v) e
    simp only [causes,List.mem_append,List.mem_singleton] at m
    rcases m with ((l|l)|l)
    · rw [q]; exact List.mem_append.mpr (.inl (iu a ra f.1 p l))
    · rw [q]; exact List.mem_append.mpr (.inl (iv a ra f.2.1 p l))
    · rw [l]; exact e

theorem nilRuns (k : List Act) : Runs S ok k [] := by intro a p b e; simp at e

theorem realize (i : Item) (c : Can S ok i) :
    Allowed S ok (causes i) ∧ present S (causes i) i := by
  induction i with
  | start n => exact ⟨nilRuns _,c⟩
  | made u v iu iv =>
    obtain ⟨ru,pu⟩ := iu c.1
    obtain ⟨rv,pv⟩ := iv c.2.1
    have uv : Allowed S ok (causes u ++ causes v) := by
      apply (runs_append _ _ _).mpr
      exact ⟨ru,runs_mono (by simp) rv⟩
    have f : ready S ok (causes u ++ causes v) (u,v) :=
      ⟨present_mono (fun _ m => List.mem_append.mpr (.inl m)) _ pu,
       present_mono (fun _ m => List.mem_append.mpr (.inr m)) _ pv,c.2.2⟩
    constructor
    · unfold Allowed
      rw [causes,runs_append,List.nil_append,runs_cons]
      exact ⟨uv,f,nilRuns _⟩
    · simp [present,causes]

theorem past_iff (i : Item) (c : Can S ok i) (p : Act) :
    (∀ h, Allowed S ok h → present S h i → p ∈ h) ↔ p ∈ causes i := by
  obtain ⟨r,e⟩ := realize i c
  exact ⟨fun f => f _ r e,fun m h rh ph => necessary i h rh ph p m⟩

-- Presence never requires an extension beyond the prefix witnessing it.
-- If a further act is required externally, every ready act is possible.
theorem suffix_iff (r : Allowed S ok h) (t : List Act) :
    Allowed S ok (h ++ t) ↔ Runs S ok h t := by
  unfold Allowed at *
  rw [runs_append,List.nil_append]
  exact and_iff_right r

theorem next_iff (r : Allowed S ok h) (p : Act) :
    Allowed S ok (h ++ [p]) ↔ ready S ok h p := by
  rw [suffix_iff r,runs_cons]
  exact and_iff_left (nilRuns _)

-- A condition tested on ok. No further call is made by this hypothesis.
def Returns (ok : Act → Prop) : Prop :=
  ∀ u v, ok (u,v) → ok (u,.made u v)

theorem detect (ret : Returns ok) (r : Allowed S ok h) (u v : Item) :
    ready S ok h (u,.made u v) ↔ (u,v) ∈ h := by
  refine ⟨fun q => q.2.1,fun e => ?_⟩
  obtain ⟨a,b,q,_,f⟩ := before r e
  have inc : ∀ p, p ∈ a → p ∈ h := fun p m => by rw [q]; exact List.mem_append.mpr (.inl m)
  exact ⟨present_mono inc _ f.1,e,ret u v f.2.2⟩

-- With exact act labels and constant view, equality of permitted words
-- already captures the entire set of earlier acts.
def SameFuture (S : Nat → Prop) (ok : Act → Prop) (h k : List Act) : Prop :=
  ∀ t, Runs S ok h t ↔ Runs S ok k t

theorem same_iff (ret : Returns ok) (r : Allowed S ok h) (s : Allowed S ok k) :
    SameFuture S ok h k ↔ ∀ p, p ∈ h ↔ p ∈ k := by
  constructor
  · intro e p
    rcases p with ⟨u,v⟩
    rw [← detect ret r, ← detect ret s]
    have t := e [(u,.made u v)]
    rw [runs_cons,runs_cons,and_iff_left (nilRuns _),and_iff_left (nilRuns _)] at t
    exact t
  · exact fun set w => runs_congr set w

theorem same_after_iff (ret : Returns ok) (r : Allowed S ok h)
    {t} (l : Runs S ok h t) :
    SameFuture S ok h (h ++ t) ↔ ∀ p ∈ t, p ∈ h := by
  rw [same_iff ret r ((suffix_iff r t).mpr l)]
  constructor
  · exact fun e p m => (e p).mpr (List.mem_append.mpr (.inr m))
  · intro sub p
    simp only [List.mem_append]
    exact ⟨Or.inl,fun m => m.elim id (sub p)⟩

theorem old_ready (r : Allowed S ok h) {p} (e : p ∈ h) : ready S ok h p := by
  obtain ⟨a,b,q,_,f⟩ := before r (u:=p.1) (v:=p.2) e
  exact ready_mono (fun _ m => by rw [q]; exact List.mem_append.mpr (.inl m)) f

theorem preserve_one (ret : Returns ok) (r : Allowed S ok h) (p : Act) :
    (Allowed S ok (h ++ [p]) ∧ SameFuture S ok h (h ++ [p])) ↔ p ∈ h := by
  constructor
  · rintro ⟨l,e⟩
    exact (same_iff ret r l).mp e p |>.mpr (by simp)
  · intro m
    have l := (next_iff r p).mpr (old_ready r m)
    exact ⟨l,(same_after_iff ret r ((suffix_iff r _).mp l)).mpr (by simpa using m)⟩

-- A known, nonempty history always has a further option changing the
-- class, by choosing an old act of greatest right-operand depth.
theorem deeper (ret : Returns ok) (r : Allowed S ok h) (e : h ≠ []) :
    ∃ p, Allowed S ok (h ++ [p]) ∧ ¬ SameFuture S ok h (h ++ [p]) := by
  have best (l : List Act) (ne : l ≠ []) :
      ∃ p ∈ l, ∀ q ∈ l, depth q.2 ≤ depth p.2 := by
    induction l with
    | nil => contradiction
    | cons p t ih =>
      by_cases z : t = []
      · subst t; exact ⟨p,by simp,by simp⟩
      obtain ⟨w,m,b⟩ := ih z
      by_cases c : depth w.2 ≤ depth p.2
      · refine ⟨p,by simp,fun q n => ?_⟩
        rcases List.mem_cons.mp n with rfl|g
        · exact Nat.le_refl _
        · exact Nat.le_trans (b q g) c
      · refine ⟨w,List.mem_cons_of_mem _ m,fun q n => ?_⟩
        rcases List.mem_cons.mp n with rfl|g
        · exact Nat.le_of_not_ge c
        · exact b q g
  obtain ⟨⟨u,v⟩,m,b⟩ := best h e
  have l := (next_iff r _).mpr ((detect ret r u v).mpr m)
  refine ⟨_,l,fun s => ?_⟩
  have c := b _ ((preserve_one ret r _).mp ⟨l,s⟩)
  change max (depth u) (depth v) + 1 ≤ depth v at c
  omega
end Past
#print axioms Past.before
#print axioms Past.necessary
#print axioms Past.realize
#print axioms Past.past_iff
#print axioms Past.suffix_iff
#print axioms Past.next_iff
#print axioms Past.detect
#print axioms Past.same_iff
#print axioms Past.same_after_iff
#print axioms Past.old_ready
#print axioms Past.preserve_one
#print axioms Past.deeper
