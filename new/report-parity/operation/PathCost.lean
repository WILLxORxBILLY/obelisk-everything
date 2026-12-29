import Distance
namespace Distance
open OnlyThoseTwo OnlyThoseTwo.Thing Together
set_option autoImplicit false
variable {V : Type} {F : Frame V} {L : Law V} {r t : Rec V}
variable {ρ : Nat → V → V} {s : Nat → Thing V} {d : Nat}

def path (s : Nat → Thing V) : Nat → Thing V
  | 0 => s 0
  | n+1 => made (path s n) (s (n+1))

/-- Only the predecessor meets each next point in the first table. -/
def Route (F : Frame V) (s : Nat → Thing V) (d : Nat) :=
  ∀ n < d, hit F (s n) (s (n+1)) ∧
    ∀ i < n, F.B (mean F (s i)) (mean F (s (n+1))) = false

theorem silentTail (F : Frame V) (s : Nat → Thing V) (q : Thing V) (n : Nat)
    (silent : ∀ i, 0 < i → i ≤ n → F.B (mean F (s i)) (mean F q) = false) :
    F.B (mean F (path s n)) (mean F q) = F.B (mean F (s 0)) (mean F q) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [path,mean,B_add',silent _ (by omega) (by omega),
      ih (fun i a b => silent _ a (by omega))]
    cases F.B (mean F (s 0)) (mean F q) <;> rfl

theorem gate (F : Frame V) (s : Nat → Thing V) (n : Nat) (extra : Bool)
    (first : F.B (mean F (s 0)) (mean F (s (n+2))) = extra)
    (mid : ∀ i, 0 < i → i ≤ n → F.B (mean F (s i)) (mean F (s (n+2))) = false)
    (last : hit F (s (n+1)) (s (n+2))) :
    F.B (mean F (path s (n+1))) (mean F (s (n+2))) = !extra := by
  unfold hit at last
  rw [path,mean,B_add',silentTail F s _ _ mid,first,last]
  cases extra <;> rfl

theorem fires (route : Route F s d) (n : Nat) (lt : n < d) :
    hit F (path s n) (s (n+1)) := by
  obtain ⟨last,other⟩ := route n lt
  cases n with
  | zero => exact last
  | succ n =>
    exact gate F s n false (other 0 (by omega)) (fun i _ l => other i (by omega)) last

/-- All inputs persist, and already available products are free. -/
theorem available (two : OnlyTwo L) (mg : ByMeaning F L) (nn : NoNames F L) (act : Acts F L)
    (inputs : ∀ i ≤ d, s i ∈ r) (route : Route F s d) :
    ∃ t, Later F L r t ∧ path s d ∈ t ∧ t.length ≤ r.length + d := by
  induction d with
  | zero => exact ⟨r,.refl,inputs 0 (by omega),by omega⟩
  | succ n ih =>
    obtain ⟨z,h,u,g⟩ := ih (fun i a => inputs _ (by omega)) (fun i a => route _ (by omega))
    by_cases mem : path s (n+1) ∈ z
    · exact ⟨z,h,mem,by omega⟩
    have v := h.sub F _ (inputs (n+1) (by omega))
    have pos := fires route n (by omega)
    exact ⟨_,h.act ⟨u,v,pos,every_other F two mg nn act _ _ _ pos,mem⟩,
      List.mem_cons_self,by simp;omega⟩

def Fresh (r : Rec V) := ∀ u v, made u v ∉ r

theorem absent {u v : Thing V} (start : Fresh r) (miss : ¬ hit F u v) :
    ¬ Makeable F L r (made u v) := by
  rintro ⟨t,h,m⟩
  induction h with
  | refl => exact start u v m
  | act _ ok ih =>
    rcases List.mem_cons.mp m with eq|mem
    · cases eq;exact miss ok.2.2.1
    · exact ih mem

theorem swap_path (ρ : Nat → V → V) (s : Nat → Thing V) (n : Nat) :
    swap ρ (path s n) = path (swap ρ ∘ s) n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [path,swap,ih,path];rfl

/-- One extra edge in the alternative closes the path and cancels the last firing. -/
theorem blocked (L : Law V) (start : Fresh r) (n : Nat)
    (first : hit F (s 0) (s (n+2)))
    (mid : ∀ i, 0 < i → i ≤ n → F.B (mean F (s i)) (mean F (s (n+2))) = false)
    (last : hit F (s (n+1)) (s (n+2))) :
    ¬ Makeable F L r (path s (n+2)) := by
  apply absent start
  intro pos
  exact Bool.false_ne_true ((gate F s n true first mid last).symm.trans pos)

#print axioms silentTail
#print axioms gate
#print axioms fires
#print axioms available
#print axioms absent
#print axioms swap_path
#print axioms blocked
end Distance
