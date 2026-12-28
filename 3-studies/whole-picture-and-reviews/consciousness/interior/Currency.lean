import Revision
set_option autoImplicit false
noncomputable section
namespace Interior.Currency
open Interior.Revision Interior.Mutual

variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (alt : ∀ x, B x x = 0)

def run (y : V) : List V → V
  | [] => y
  | u::us => run (turn B u y) us

def flips (q y : V) : List V → List F
  | [] => []
  | u::us => (B y u * B u q) :: flips q (turn B u y) us

def live (y : V) : List V → Prop
  | [] => True
  | u::us => B y u = 1 ∧ live (turn B u y) us

def continuous (q y : V) : List V → Prop
  | [] => True
  | u::us => B (turn B u y) q = 1 ∧ continuous q (turn B u y) us

theorem endpoint (q y : V) (us : List V) :
    B (run B y us) q = B y q + (flips B q y us).sum := by
  induction us generalizing y with
  | nil => simp [run,flips]
  | cons u us ih => rw [run,ih,response,flips,List.sum_cons,add_assoc]

theorem throughout (q y : V) (hit : B y q = 1) (us : List V) :
    continuous B q y us ↔ ∀ b ∈ flips B q y us, b=0 := by
  induction us generalizing y with
  | nil => simp [continuous,flips]
  | cons u us ih =>
    have k : B (turn B u y) q = 1 ↔ B y u * B u q = 0 := by
      rw [response,hit]
      exact (by decide +kernel : ∀ t : F, 1+t=1 ↔ t=0) _
    rw [continuous,flips,List.forall_mem_cons]
    exact ⟨fun h => ⟨k.mp h.1,(ih _ h.1).mp h.2⟩,
      fun h => ⟨k.mpr h.1,(ih _ (k.mpr h.1)).mpr h.2⟩⟩

theorem log_only (q y : V) (us : List V) (h : live B y us) :
    flips B q y us = us.map (fun u => B u q) := by
  induction us generalizing y with
  | nil => rfl
  | cons u us ih =>
    rw [live] at h
    rw [flips,h.1,one_mul,ih _ h.2,List.map_cons]

-- Same initial state, same length, all turns hit. Paths merge exactly.
include alt in
theorem fork (y q : V) (h : B y q = 1) :
    live B y [q,q] ∧ live B y [y+q,y+q] ∧
    run B y [q,q] = y ∧ run B y [y+q,y+q] = y ∧
    B (turn B q y) q = 1 ∧ B (turn B (y+q) y) q = 0 := by
  have a : B y (y+q) = 1 := by rw [map_add,alt,zero_add,h]
  have back (u : V) : turn B u (turn B u y) = y :=
    congrArg Prod.fst (Interior.undo B alt (y,u))
  simp only [live,run,same_probe B alt,h,a,back,active_fix B alt y q h,and_self]

abbrev Trial (y : V) := {us : List V // live B y us ∧ us.length = 2}
def persisted (q y : V) (w : Trial B y) := continuous B q y w.val

include alt in
theorem history_min (y q : V) (h : B y q = 1) {M : Type} [Fintype M] :
    (∃ save : Trial B y → M, Recovers (fun w => (run B y w.val, save w))
      (persisted B q y)) ↔ 2 ≤ Fintype.card M := by
  constructor
  · rintro ⟨save,k⟩
    obtain ⟨a,b,c,d,e,f⟩ := fork B alt y q h
    let p : Trial B y := ⟨[q,q],a,rfl⟩
    let r : Trial B y := ⟨[y+q,y+q],b,rfl⟩
    have ne : save p ≠ save r := by
      intro same
      have eq := (Obelisk.recovery_iff_constant_on_fibres _ _).mp k p r
        (Prod.ext (c.trans d.symm) same)
      have pos : persisted B q y p := by
        change continuous B q y [q,q]
        exact ⟨e,by simpa only [run] using congrArg (fun z => B z q) c |>.trans h,trivial⟩
      have neg := Eq.mp eq pos
      change continuous B q y [y+q,y+q] at neg
      rw [continuous,f] at neg
      exact zero_ne_one neg.1
    exact Fintype.one_lt_card_iff.mpr ⟨_,_,ne⟩
  · classical
    intro hM
    obtain ⟨f⟩ := Function.Embedding.nonempty_of_card_le
      (show Fintype.card Bool ≤ Fintype.card M by simpa using hM)
    refine ⟨fun w => f (decide (persisted B q y w)),(Obelisk.recovery_iff_constant_on_fibres _ _).mpr ?_⟩
    intro u v e
    have l := f.injective (congrArg Prod.snd e)
    exact propext (by simpa using congrArg (fun b : Bool => b=true) l)

-- Any prior readout that fixes the initial answer must resolve change parity.
variable {H R : Type}
theorem current_iff (q y : V) (path : H → List V) (read : H → R) :
    Recovers read (fun h => B (run B y (path h)) q) ↔
    Recovers read (fun h => (flips B q y (path h)).sum) := by
  simp only [Recovers,Obelisk.recovery_iff_constant_on_fibres,endpoint,add_right_inj]

#print axioms endpoint
#print axioms throughout
#print axioms log_only
#print axioms fork
#print axioms history_min
#print axioms current_iff
end Interior.Currency

namespace Interior.Currency
open Interior.Revision Interior.Mutual
variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (alt : ∀ x, B x x = 0)

-- None = never interrupted, some 0 = absent now, some 1 = back again.
open scoped Classical in
def status (q y : V) (w : Trial B y) : Option F :=
  if persisted B q y w then none else some (B (run B y w.val) q)

include alt in
theorem statuses (q y : V) (h : B y q = 1) :
    Function.Surjective (status B q y) := by
  obtain ⟨a,b,c,d,e,f⟩ := fork B alt y q h
  have g : B (turn B q y) y = 1 := by
    rw [response,alt,zero_add,h,sym B alt q y,h,one_mul]
  have k : B (turn B y (turn B q y)) q = 0 := by
    rw [response,g,h,e,one_mul]
    decide +kernel
  have j : B (turn B q (turn B q y)) q = 1 := by rw [same_probe B alt,e]
  have l : B (turn B (y+q) (turn B (y+q) y)) q = 1 :=
    (congrArg (fun z => B z q) d).trans h
  intro t
  cases t with
  | none =>
    refine ⟨⟨[q,q],a,rfl⟩,?_⟩
    simp [status,persisted,continuous,e,j]
  | some v =>
    rcases (by decide +kernel : ∀ i : F, i=0 ∨ i=1) v with r|r
    · refine ⟨⟨[q,y],⟨h,g,trivial⟩,rfl⟩,?_⟩
      simp [status,persisted,continuous,run,e,k,r]
    · refine ⟨⟨[y+q,y+q],b,rfl⟩,?_⟩
      simp [status,persisted,continuous,run,f,l,r]

theorem sharp {X Y M : Type} [Fintype Y] [Fintype M] (t : X → Y)
    (all : Function.Surjective t) :
    (∃ save : X → M, Recovers save t) ↔ Fintype.card Y ≤ Fintype.card M := by
  constructor
  · rintro ⟨save,h⟩
    apply Fintype.card_le_of_injective (fun y => save (Classical.choose (all y)))
    intro a b e
    exact (Classical.choose_spec (all a)).symm.trans
      (((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ e).trans
        (Classical.choose_spec (all b)))
  · intro h
    obtain ⟨f⟩ := Function.Embedding.nonempty_of_card_le h
    exact ⟨fun x => f (t x),(Obelisk.recovery_iff_constant_on_fibres _ _).mpr
      (fun _ _ e => f.injective e)⟩

include alt in
theorem status_min (q y : V) (h : B y q = 1) {M : Type} [Fintype M] :
    (∃ save : Trial B y → M, Recovers save (status B q y)) ↔ 3 ≤ Fintype.card M := by
  rw [sharp _ (statuses B alt q y h),Fintype.card_option,show Fintype.card F = 2 by decide]

include alt in
theorem now_min (q y : V) (h : B y q = 1) {M : Type} [Fintype M] :
    (∃ save : Trial B y → M, Recovers save (fun w => B (run B y w.val) q)) ↔
    2 ≤ Fintype.card M := by
  have all : Function.Surjective (fun w : Trial B y => B (run B y w.val) q) := by
    intro i
    obtain ⟨w,e⟩ := statuses B alt q y h (some i)
    unfold status at e
    split at e
    · contradiction
    · exact ⟨w,Option.some.inj e⟩
  rw [sharp _ all,show Fintype.card F = 2 by decide]

#print axioms statuses
#print axioms status_min
#print axioms now_min
end Interior.Currency
