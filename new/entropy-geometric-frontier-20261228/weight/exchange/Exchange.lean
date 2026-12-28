import ThreePorts

/-! Exact packet exchanges. No dynamics or probabilities assumed. -/
set_option autoImplicit false
namespace PacketExchange

open GravityCover
open GravityThreePorts (observed idx)
open Finset

variable {q n : ℕ} {C : Family (3*q) n}

structure History (C : Family (3*q) n) where
  S : Finset (Fin n)
  z : Bits (3*q)
  b : Bits (3*q)
  c : Bits q
  valid : observed C S z b c

def base (C : Family (3*q) n) : History C :=
  ⟨∅, fun _ => 1, fun _ => 0, fun _ => 1, baseline C, fun _ _ => rfl⟩

def late (S : Finset (Fin n)) (hs : exactCover C S) : History C :=
  ⟨S, fun _ => 0, fun _ => 1, fun _ => 0, active hs, fun _ _ => rfl⟩

theorem cases_history (hq : 0 < q) (ht : triples C) (u : History C) :
    u = base C ∨ ∃ S, ∃ hs : exactCover C S, u = late S hs := by
  obtain ⟨S,z,b,c,v⟩ := u
  rcases (GravityThreePorts.classify hq ht).mp v with
    ⟨rfl,rfl,rfl,rfl⟩ | ⟨hs,rfl,rfl,rfl⟩
  · exact Or.inl rfl
  · exact Or.inr ⟨S,hs,rfl⟩

def edits {m : ℕ} (u v : Bits m) : ℕ := (univ.filter fun i => u i ≠ v i).card

def cost (u v : History C) : ℕ :=
  edits u.z v.z + edits u.b v.b + edits u.c v.c +
  (u.S \ v.S).card + (v.S \ u.S).card

theorem dichotomy (hq : 0 < q) (ht : triples C) (u v : History C) :
    (u.c = v.c ∧ cost u v ≤ 2*q) ∨ (u.c ≠ v.c ∧ cost u v = 8*q) := by
  have ne : (fun _ : Fin q => (1 : ℕ)) ≠ (fun _ => 0) :=
    fun h => Nat.one_ne_zero (congrFun h ⟨0,hq⟩)
  rcases cases_history hq ht u with rfl | ⟨S,hs,rfl⟩ <;>
    rcases cases_history hq ht v with rfl | ⟨T,ht',rfl⟩
  · exact Or.inl ⟨rfl, by simp [cost, base, edits]⟩
  · right
    refine ⟨ne, ?_⟩
    simp [cost, base, late, edits, cover_size (q:=q) rfl ht ht']
    omega
  · right
    refine ⟨Ne.symm ne, ?_⟩
    simp [cost, base, late, edits, cover_size (q:=q) rfl ht hs]
    omega
  · left
    refine ⟨rfl, ?_⟩
    have h₁ : (S \ T).card ≤ S.card := card_le_card sdiff_subset
    have h₂ : (T \ S).card ≤ T.card := card_le_card sdiff_subset
    have := cover_size (q:=q) rfl ht hs
    have := cover_size (q:=q) rfl ht ht'
    simp [cost, late, edits]
    omega

theorem short_paths (hq : 0 < q) (ht : triples C) {u v : History C}
    (path : Relation.ReflTransGen (fun x y : History C => cost x y < 8*q) u v) :
    u.c = v.c := by
  induction path with
  | refl => rfl
  | tail _ e ih =>
    apply ih.trans
    rcases dichotomy hq ht _ _ with h | h
    · exact h.1
    · exact False.elim ((Nat.ne_of_lt e) h.2)

theorem far_from_base (hq : 0 < q) (ht : triples C) (u : History C)
    (hn : u ≠ base C) : cost (base C) u = 8*q := by
  rcases cases_history hq ht u with h | ⟨S,hs,rfl⟩
  · exact absurd h hn
  rcases dichotomy hq ht (base C) (late S hs) with h | h
  · exact False.elim (Nat.one_ne_zero (congrFun h.1 ⟨0,hq⟩))
  · exact h.2

theorem isometry_fixes_base (hq : 0 < q) (ht : triples C)
    {S T : Finset (Fin n)} (hs : exactCover C S) (ht' : exactCover C T) (st : S ≠ T)
    (f : History C ≃ History C) (iso : ∀ x y, cost (f x) (f y) = cost x y) :
    f (base C) = base C := by
  have far (v : History C) (h : v ≠ f (base C)) : cost (f (base C)) v = 8*q := by
    obtain ⟨u,rfl⟩ := f.surjective v
    rw [iso, far_from_base hq ht u (fun e => h (congrArg f e))]
  rcases cases_history hq ht (f (base C)) with h | ⟨U,hu,h⟩
  · exact h
  have unique (V : Finset (Fin n)) (hv : exactCover C V) : V = U := by
    by_contra neq
    have e := far (late V hv) (by rw [h]; exact fun he => neq (congrArg History.S he))
    rw [h] at e
    rcases dichotomy hq ht (late U hu) (late V hv) with hh | hh
    · omega
    · exact hh.1 rfl
  exact False.elim (st ((unique S hs).trans (unique T ht').symm))

#print axioms cases_history
#print axioms dichotomy
#print axioms short_paths
#print axioms far_from_base
#print axioms isometry_fixes_base

/-- Homogeneous counter equations on the union of the two supports.
The x-coordinates are explicitly zero outside the chosen cover. -/
def kernel (C : Family (3*q) n) (S : Finset (Fin n))
    (x : Fin n → ℤ) (z b : Fin (3*q) → ℤ) (c : Fin q → ℤ) : Prop :=
  (∀ j, j ∉ S → x j = 0) ∧
  (∀ i, z i + b i = 0 ∧ b i + z (GravityCover.next i) = 0 ∧
    z i + (∑ j ∈ S.filter (fun j => i ∈ C j), x j) = 0) ∧
  (∀ j l, b (idx j l) + c j = 0)

private theorem single {S : Finset (Fin n)} (hc : exactCover C S)
    (i : Fin (3*q)) :
    ∃ j, S.filter (fun j => i ∈ C j) = {j} ∧ j ∈ S := by
  obtain ⟨j,h⟩ := Finset.card_eq_one.mp (hc i)
  refine ⟨j,h,?_⟩
  have e : j ∈ S.filter (fun j => i ∈ C j) := by rw [h]; simp
  exact (mem_filter.mp e).1

theorem primitive (hq : 0 < q) (ht : triples C)
    {S : Finset (Fin n)} (hc : exactCover C S)
    (x : Fin n → ℤ) (z b : Fin (3*q) → ℤ) (c : Fin q → ℤ) :
    kernel C S x z b c ↔ ∃ t : ℤ,
      (∀ i, z i = t) ∧ (∀ i, b i = -t) ∧ (∀ j, c j = t) ∧
      (∀ j, x j = if j ∈ S then -t else 0) := by
  constructor
  · rintro ⟨outside,h,hh⟩
    let t := z ⟨0,by omega⟩
    have hz (i : Fin (3*q)) : z i = t := by
      rcases i with ⟨i,hi⟩
      induction i with
      | zero => rfl
      | succ i ih =>
        have hlt : i < 3*q := Nat.lt_of_succ_lt hi
        have he : GravityCover.next (⟨i,hlt⟩ : Fin (3*q)) = ⟨i+1,hi⟩ :=
          Fin.ext (Nat.mod_eq_of_lt hi)
        obtain ⟨p,r,_⟩ := h ⟨i,hlt⟩
        rw [he] at r
        have := ih hlt
        omega
    have hb (i : Fin (3*q)) : b i = -t := by
      have := (h i).1
      rw [hz] at this
      omega
    refine ⟨t,hz,hb,?_,?_⟩
    · intro j
      have := hh j 0
      rw [hb] at this
      omega
    · intro j
      split
      · rename_i hj
        obtain ⟨i,hi⟩ := card_pos.mp (show 0 < (C j).card by rw [ht j]; decide)
        obtain ⟨k,hk,_⟩ := single hc i
        have mem : j ∈ S.filter (fun a => i ∈ C a) := mem_filter.mpr ⟨hj,hi⟩
        rw [hk, mem_singleton] at mem
        have := (h i).2.2
        rw [hk, sum_singleton, hz, ← mem] at this
        omega
      · exact outside j (by assumption)
  · rintro ⟨t,hz,hb,hw,hx⟩
    refine ⟨fun j h => by simp [hx, h], ?_, ?_⟩
    · intro i
      obtain ⟨j,hj,hmem⟩ := single hc i
      simp only [hj, sum_singleton, hx, hmem, ↓reduceIte, hz, hb]
      omega
    · intro j l
      rw [hb,hw]
      omega

#print axioms primitive
end PacketExchange
