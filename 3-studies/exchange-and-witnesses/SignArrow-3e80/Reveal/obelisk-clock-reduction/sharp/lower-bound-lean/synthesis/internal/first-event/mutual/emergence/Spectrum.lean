import FirstContact
namespace Spectrum
open Register Extension
variable (S : ℤ → Prop) [DecidablePred S]
def F (k : ℤ) := baseMap (run S k)
theorem stopped (k : ℤ) (z : H) (s : S z.1) :
    run S k (z,blank) = (z,blank) :=
  still S k _ (by simp [ink,s,Ne.symm distinct])
theorem moved (k : ℤ) (z : H) (s : ¬S z.1) :
    run S k (z,blank) = (shift k z,ink S (shift k z)) := by
  simpa only [show ink S z = blank by simp [ink,s]] using onLine S k z
theorem project (k : ℤ) (z : H) :
    F S k z = if S z.1 then z else shift k z := by
  unfold F baseMap
  by_cases s : S z.1
  · rw [stopped S k z s,ite_eq_left s]
  · rw [moved S k z s,ite_eq_right s]
theorem event (k : ℤ) (z : H) :
    marked (run S k) z ↔ ¬ S z.1 ∧ S (z.1+k) := by
  unfold marked;by_cases s : S z.1
  · rw [stopped S k z s];simp [s]
  · rw [moved S k z s];by_cases e : S (z.1+k) <;> simp [s,ink,shift,e,distinct]
-- A collision detects a write even on a boundary where resets elsewhere are possible.
theorem clash (k : ℤ) :
    ¬Function.Injective (F S k) ↔ ∃ t, ¬ S t ∧ S (t+k) := by
  constructor
  · intro ne
    by_contra! a
    apply ne
    intro z w e
    rw [project,project] at e
    split at e <;> split at e
    · exact e
    · rename_i h n
      subst z;exact (a _ n h).elim
    · rename_i h n
      subst w;exact (a _ h n).elim
    · rcases z with ⟨x,b⟩;rcases w with ⟨y,c⟩;simpa [shift] using e
  · rintro ⟨t,h,s⟩ inj
    have e : F S k (t,false) = F S k (t+k,false) := by simp [project,shift,h,s]
    have q : t = t+k := (Prod.mk.inj (inj e)).1
    exact h (q.symm ▸ s)
theorem balance (k : ℤ) : safe S k ↔ Function.Injective (F S (-k)) := by
  rw [safeIff,(show Function.Injective (F S (-k)) ↔ ¬¬Function.Injective (F S (-k)) from not_not.symm),clash]
  constructor
  · rintro a ⟨t,h,e⟩
    exact h (by simpa using a _ e)
  · intro h t a;by_contra e
    exact h ⟨t+k,e,by simpa using a⟩
def bit (k : ℤ) (z : H) := decide ((run S k (z,blank)).2.1 ≠ 0)
theorem bitIff (k : ℤ) (z : H) : bit S k z = true ↔ marked (run S k) z := by
  rw [event,bit]
  by_cases s : S z.1
  · rw [stopped S k z s];simp [s]
  · rw [moved S k z s];by_cases e : S (z.1+k) <;> simp [s,ink,shift,e,hot,blank]
theorem repair (k : ℤ) :
    Return.solve (fun z => (F S k z,bit S k z)) id ∧
    (Return.solve (F S k) id ↔ safe S (-k)) := by
  unfold Return.solve
  rw [Obelisk.recovery_iff_constant_on_fibres,Obelisk.recovery_iff_constant_on_fibres,
      balance,neg_neg]
  refine ⟨?_,Iff.rfl⟩
  intro x y same
  obtain ⟨e,h⟩ := Prod.mk.inj same
  have sep (z : H) :
      (run S k (z,blank)).2 = if bit S k z then hot else blank := by
    simp only [bitIff,event]
    by_cases s : S z.1
    · rw [stopped S k z s];simp [s]
    · rw [moved S k z s];by_cases d : S (z.1+k) <;> simp [ink,shift,s,d]
  have a : run S k (x,blank) = run S k (y,blank) := Prod.ext e (by rw [sep,sep,h])
  exact (Prod.mk.inj ((reversible S k).1 a)).1
structure Additive (K : ℤ → Prop) : Prop where
  zero : K 0
  add : ∀ {i j}, K i → K j → K (i+j)
theorem realise (h : Additive S) (k : ℤ) :
    (safe S k ↔ S k) ∧ (native S k ↔ S k) ∧
    (Function.Injective (F S k) ↔ S (-k)) := by
  have t (d : ℤ) : closed S d ↔ S d :=
    ⟨fun q => by simpa using q 0 h.zero,fun a _ b => h.add b a⟩
  refine ⟨(safeIff S k).trans (t k),(nativeIff S k).trans (t k),?_⟩
  have b := balance S (-k)
  rw [neg_neg] at b
  exact b.symm.trans ((safeIff _ _).trans (t _))
theorem universal {X : Type} (P : X → Prop) (g : Dihedral.Perm X) :
    Additive (Dihedral.holds P g) :=
  ⟨Dihedral.identity P g,fun a b => Dihedral.add a b⟩
-- Same physical initial state, first encounter and hidden collision for every one-sided K.
def z (t : ℤ) : H := (t,false)
theorem sameFirst (h : S 0) (n : ¬ S (-1)) :
    chart S (z (-1),blank) = (z (-1),blank) ∧
    run S 1 (z (-1),blank) = (z 0,hot) ∧
    run S 1 (z 0,blank) = (z 0,blank) ∧
    ¬Return.solve (F S 1) id := by
  have eq : run S 1 (z (-1),blank) = (z 0,hot) := by
    rw [moved S 1 _ n];simp [shift,z,ink,h]
  have b := stopped S 1 (z 0) h
  refine ⟨by rw [moving];simp [ink,z,n],eq,b,?_⟩
  unfold Return.solve
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro a
  have bad := a (z (-1)) (z 0) (by unfold F baseMap;rw [eq,b])
  simp [z] at bad
-- The entire classification, on a fixed pair of physical perfect matchings.
theorem classification :
    (∃ P : State → Prop, ∀ k : ℤ, Dihedral.holds P rotor k ↔ S k) ↔ Additive S := by
  constructor
  · rintro ⟨P,e⟩
    have c := universal P rotor
    exact ⟨(e 0).mp c.zero,fun {i j} a b => (e _).mp (c.add ((e i).mpr a) ((e j).mpr b))⟩
  · intro h
    let P (p : State) := (chart S p).2 ≠ blank
    refine ⟨P,fun k => ?_⟩
    rw [← (realise S h k).1]
    constructor
    · intro d p b
      by_contra e
      have u : P (chart S p) := by unfold P;rw [twice S p];exact e
      have j := d _ u
      rw [actual] at b
      exact j b
    · intro d p b c
      have y : (run S k (chart S p)).2 = blank := by
        rw [actual,twice S p];exact c
      exact b (d _ y)
