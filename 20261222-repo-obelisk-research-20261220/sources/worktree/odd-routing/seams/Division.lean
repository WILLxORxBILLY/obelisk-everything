import Product
namespace Moving
open Compatibility
open ObeliskV6.Bridges.QuaternionFourClass (G gmul)
open ObeliskV6.Bridges.ExchangeSelectors.Return (Reads)
set_option maxHeartbeats 16000000

-- A finite sequence of allowed redistributions actually reaches the
-- same triple, rather than merely producing equal invariant readings.
theorem reduce (s : T) (a : ok s) : ∃ w, shift s w = canonical s := by
  suffices ∀ n, ∀ t : T, (rankStep t).1 < n → ok t →
      ∃ w, shift t w = canonical t from this _ s (Nat.lt_succ_self _) a
  intro n
  induction n with
  | zero => intro t r;exact False.elim (Nat.not_lt_zero _ r)
  | succ n ih =>
    intro t r g
    rcases descent t.x t.y t.z g with e | lt
    · exact ⟨[],e⟩
    · obtain ⟨v,w⟩ := (valid t.x t.y t.z g).1 (rankStep t).2
      have m : (rankStep (down t)).1 < (rankStep t).1 := lt
      have b : total (down t) = total t := w.1
      have c : canonical (down t) = canonical t := by unfold canonical yes odd;rw [b]
      obtain ⟨p,q⟩ := ih (down t) (Nat.lt_of_lt_of_le m (Nat.le_of_lt_succ r)) v
      exact ⟨(rankStep t).2 :: p,q.trans c⟩

def allFuture (s : T) := fun w => shift s w
def board (f : G → G → G) (e : Arrival) := seat e.i (f e.u e.v) e.u e.v
def record (f : G → G → G) (e : Arrival) := allFuture (shift (board f e) e.w)
def Legal (f : G → G → G) := ∀ u v, active u v → ∀ i, ok (seat i (f u v) u v)
def SeparateSides (f : G → G → G) :=
  ∀ u v x y, active u v → active x y →
    total (seat true (f u v) u v) ≠ total (seat false (f x y) x y)
def Good (f : G → G → G) := Reads (record f) Arrival.i

theorem collapse {s t : T} (a : ok s) (b : ok t) (h : total s = total t) :
    ∃ w w', allFuture (shift s w) = allFuture (shift t w') := by
  obtain ⟨w,r⟩ := reduce s a
  obtain ⟨w',r'⟩ := reduce t b
  have e : canonical s = canonical t := by unfold canonical yes odd;rw [h]
  exact ⟨w,w',congrArg allFuture (r.trans (e.trans r'.symm))⟩

theorem criterion {f : G → G → G} (a : Legal f) : Good f ↔ SeparateSides f := by
  unfold Good Reads
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h u v x y p q e
    obtain ⟨w,w',b⟩ := collapse (a u v p true) (a x y q false) e
    exact Bool.noConfusion (h ⟨true,u,v,p,w⟩ ⟨false,x,y,q,w'⟩ b)
  · intro h i j eq
    have d (e : Arrival) : total (record f e []) = total (board f e) :=
      (preserved _ (a e.u e.v e.live e.i) e.w).2
    have e := (d i).symm.trans ((congrArg total (congrFun eq [])).trans (d j))
    obtain ⟨i,u,v,p,_⟩ := i
    obtain ⟨j,x,y,q,_⟩ := j
    cases i <;> cases j
    · rfl
    · exact False.elim (h x y u v q p e.symm)
    · exact False.elim (h u v x y p q e)
    · rfl

theorem repair {f : G → G → G} (a : Legal f) {u v x y : G}
    (p : active u v) (q : active x y)
    (eq : total (seat true (f u v) u v) = total (seat false (f x y) x y)) :
    ¬ Good f ∧ Reads (fun e => (record f e,e.i)) Arrival.i ∧
    ∃ i j : Arrival, i.i = true ∧ j.i = false ∧ record f i = record f j ∧
      ∀ (Z : Type) (tag : Arrival → Z),
        Reads (fun e => (record f e,tag e)) Arrival.i → tag i ≠ tag j := by
  obtain ⟨w,w',b⟩ := collapse (a u v p true) (a x y q false) eq
  let i : Arrival := ⟨true,u,v,p,w⟩
  let j : Arrival := ⟨false,x,y,q,w'⟩
  have d : i.i ≠ j.i := by exact Bool.noConfusion
  refine ⟨fun h => d ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h i j b),?_,
    i,j,rfl,rfl,b,?_⟩
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro s t h;exact congrArg Prod.snd h
  · intro Z tag h e
    exact d ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h i j (Prod.ext b e))

-- Swapping both source roles and the vacant site cyclically permutes
-- the full entries when the formation operation is symmetric.
theorem mustOrder {f : G → G → G} (a : Legal f) (g : Good f) (u v : G)
    (p : active u v) : f u v ≠ f v u := by
  intro h
  have q : active v u := by
    simp only [active,Bool.and_eq_true,bne_iff_ne] at *
    exact ⟨⟨p.1.2,p.1.1⟩,Ne.symm p.2⟩
  have c : ∀ x y z : G, ok ⟨x,y,z⟩ → total ⟨x,y,z⟩ = total ⟨z,x,y⟩ := by decide +kernel
  apply (criterion a).mp g u v v u p q
  rw [← h]
  exact c _ _ _ (a u v p true)
