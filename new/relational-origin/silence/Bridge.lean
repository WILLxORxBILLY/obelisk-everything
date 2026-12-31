import Std
import Silence

-- Lean 4.15.0, importing the exact six files from Lincoln 32.
namespace Bridge
open Begins EveryWorld
variable {W : Type} {B : W → W → Bool} {p : Past W} {a b c : W}

def Hit (p : Past W) (a b : W) := ∃ c, p c = some (a,b)

theorem neighbors (f : Full p B) (e : p c = some (a,b)) :
    B a c = true ∧ B b c = true := by
  constructor
  · rw [f.symm a c,f.adds c a b e a,f.self a,f.symm b a,f.others c a b e]
    rfl
  · rw [f.symm b c,f.adds c a b e b,f.self b,f.others c a b e]
    rfl

-- The third positive incidence can force a zero without a production at that pair.
theorem silentCorner {d e g : W} (f : Full p B)
    (h : p d = some (a,b)) (i : p e = some (b,c)) (j : p g = some (d,c)) :
    B a c = false := by
  have t := f.others _ _ _ j
  rw [f.adds _ _ _ h,f.others _ _ _ i] at t
  cases h' : B a c with
  | false => rfl
  | true => rw [h'] at t; contradiction

theorem pack {α : Type} (l r : List α) (unique : l.Nodup) (sub : l ⊆ r) :
    l.length ≤ r.length := by
  classical
  induction l generalizing r with
  | nil => simp
  | cons x xs ih =>
    obtain ⟨absent,u⟩ := List.nodup_cons.mp unique
    have m : x ∈ r := sub (by simp)
    have h := ih (r.erase x) u (by
      intro y mem
      have ne : y ≠ x := fun e => absent (e ▸ mem)
      exact (List.mem_erase_of_ne ne).mpr (sub (List.mem_cons.mpr (.inr mem))))
    rw [List.length_erase_of_mem m] at h
    cases r with
    | nil => simp at m
    | cons _ _ => simp at h ⊢; exact h

-- Each active star doubles, even if its ancestry contains loops.
theorem level (w : World p B) (o : B a b = true) (n : Nat) :
    ∃ l : List W, l.Nodup ∧ l.length = 2^n ∧ ∀ x ∈ l, B a x = true := by
  classical
  induction n with
  | zero => exact ⟨[b],by simp,by simp,by simpa using o⟩
  | succ n ih =>
    obtain ⟨l,u,len,s⟩ := ih
    let L (x : W) := if h : B a x = true then Classical.choose (w.all a x h) else b
    let R (x : W) := if h : B a x = true then Classical.choose (w.all x a ((w.full.symm x a).trans h)) else b
    have left : ∀ x, B a x = true → p (L x) = some (a,x) := by
      intro x h
      unfold L
      rw [dif_pos h]
      exact Classical.choose_spec (w.all a x h)
    have right : ∀ x, B a x = true → p (R x) = some (x,a) := by
      intro x h
      unfold R
      rw [dif_pos h]
      exact Classical.choose_spec (w.all x a ((w.full.symm x a).trans h))
    have lift : ∀ f : W → W, (∀ x ∈ l, ∀ y ∈ l, f x = f y → x = y) → (l.map f).Nodup := by
      intro f h
      suffices gen : ∀ t : List W, t ⊆ l → t.Nodup → (t.map f).Nodup from
        gen l (fun _ m => m) u
      intro t
      induction t with
      | nil => simp
      | cons x xs ih =>
        intro sub nd
        obtain ⟨e,g⟩ := List.nodup_cons.mp nd
        have tail : xs ⊆ l := fun _ m => sub (List.mem_cons.mpr (.inr m))
        refine List.nodup_cons.mpr ⟨?_,ih tail g⟩
        intro k
        obtain ⟨y,m,eq⟩ := List.mem_map.mp k
        exact e ((h y (tail m) x (sub (by simp)) eq) ▸ m)
    refine ⟨l.map L ++ l.map R,?_,by simp [len,Nat.pow_succ,Nat.mul_two],?_⟩
    · apply List.pairwise_append.mpr
      refine ⟨lift L ?_,lift R ?_,?_⟩
      · intro x m y k e
        have t := left x (s x m)
        rw [e,left y (s y k)] at t
        exact (Prod.mk.inj (Option.some.inj t)).2.symm
      · intro x m y k e
        have t := right x (s x m)
        rw [e,right y (s y k)] at t
        exact (Prod.mk.inj (Option.some.inj t)).1.symm
      · intro x m y k e
        obtain ⟨j,v,rfl⟩ := List.mem_map.mp m
        obtain ⟨i,h,rfl⟩ := List.mem_map.mp k
        have t := left j (s j v)
        rw [e,right i (s i h)] at t
        have g := s j v
        rw [(Prod.mk.inj (Option.some.inj t)).2,w.full.self] at g
        contradiction
    · intro x m
      rcases List.mem_append.mp m with lt|rt
      · obtain ⟨i,h,rfl⟩ := List.mem_map.mp lt
        exact (neighbors w.full (left i (s i h))).1
      · obtain ⟨i,h,rfl⟩ := List.mem_map.mp rt
        exact (neighbors w.full (right i (s i h))).2

theorem outside (w : World p B) (o : B a b = true) (L : List W) :
    ∃ z, B a z = true ∧ z ∉ L := by
  obtain ⟨l,u,h,s⟩ := level w o L.length
  apply Classical.byContradiction
  intro bad
  have v : l ⊆ L := by
    intro x m
    exact Classical.byContradiction (fun k => bad ⟨x,s x m,k⟩)
  have k := pack l L u v
  rw [h] at k
  exact Nat.not_le_of_lt Nat.lt_two_pow_self k

-- Even giving every comparison, finitely many parent cells and all pointwise
-- creation queries ending in a finite roster does not certify saturation.
theorem indistinguishable (w : World p B) (o : B a b = true) (C Q : List W) :
    ∃ p' : Past W, Full p' B ∧ (∀ c ∈ C, p' c = p c) ∧
      (∀ x y, y ∈ Q → (Hit p' x y ↔ Hit p x y)) ∧
      (∃ z, B a z = true ∧ ¬ Hit p' a z) := by
  classical
  let last (t : W) := match p t with | none => a | some pair => pair.2
  obtain ⟨z,h,miss⟩ := outside w o (C.map last ++ Q)
  let p' (t : W) := if p t = some (a,z) then none else p t
  have back : ∀ t x y, p' t = some (x,y) → p t = some (x,y) := by
    intro t x y k
    unfold p' at k
    split at k
    · contradiction
    · exact k
  refine ⟨p',⟨w.full.self,w.full.symm,?_,?_⟩,?_,?_,z,h,?_⟩
  · exact fun t x y k => w.full.adds _ _ _ (back t x y k)
  · exact fun t x y k => w.full.others _ _ _ (back t x y k)
  · intro t m
    apply if_neg
    intro e
    exact miss (List.mem_append.mpr (.inl (List.mem_map.mpr ⟨t,m,by simp [last,e]⟩)))
  · intro x y mem
    constructor
    · exact fun ⟨t,k⟩ => ⟨t,back t x y k⟩
    · rintro ⟨t,k⟩
      have ne : y ≠ z := fun eq => miss (List.mem_append.mpr (.inr (eq ▸ mem)))
      exact ⟨t,by simp [p',k,ne]⟩
  · rintro ⟨t,e⟩
    have f := back t a z e
    simp [p',f] at e

#print axioms neighbors
#print axioms silentCorner
#print axioms level
#print axioms outside
#print axioms indistinguishable
end Bridge
