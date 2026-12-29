import Circuit
open Preservation ObeliskDictionary
namespace Price
variable {n : Nat} {ι : Type}
local notation "Z" => (fun _ : Fin n => false)
local infixl:65 " +ₒ " => otherProfile

variable {L K V : List (P n)} {a b : Wire n} {d : P n}
variable {S : Bank n} {o : ι → Wire n} {m : Nat}

theorem remnant (q : Detect K V o) (s : Sub K) (j : V ⊆ K)
    (i : d ∈ V) (p : Dir V a) {J : List (P n)} (u : J ⊆ V) (z : ∀ y ∈ J, a y = a Z) :
    Detect K J (fun l x => o l (pin a d x)) := by
  have inK (x) (h : x ∈ K) : pin a d x ∈ K := by
    rw [pin];split
    · exact s.add x h d (j i)
    · exact h
  constructor
  · intro l x h
    exact (q.1 l _ (inK x h)).trans (q.1 l _ (inK Z s.zero)).symm
  intro b f g x e
  have t : pin a d (x +ₒ b) = pin a d x +ₒ b := by
    have y := p x b (u f)
    rw [z b f,Bool.xor_assoc,Bool.xor_self,Bool.xor_false] at y
    rw [pin,pin,y]
    split
    · funext k
      exact Bool.xor_right_comm _ _ _
    · rfl
  have h : pin a d x ∈ K := q.2 b (u f) g _ (fun l => by rw [← t];exact e l)
  rw [pin] at h
  split at h
  · have e0 := s.add _ h _ (j i)
    rwa [Oriented.undo] at e0
  · exact h

theorem nonzero (s : Sub V) (z : 2 ≤ V.length) : ∃ d ∈ V, d ≠ Z := by
  by_cases h : ∃ d ∈ V, d ≠ Z
  · exact h
  have sub : V ⊆ [Z] := by
    intro i m;exact List.mem_singleton.mpr (Classical.byContradiction (fun e => h ⟨i,m,e⟩))
  have l := s.nd.length_le_of_subset sub
  simp only [List.length_cons,List.length_nil] at l;omega

-- If L has size at least 2^b times the exceptional space K and
-- 2^(j+1) hidden displacements must be detected outside K,
-- b+j paid gates are necessary, for any number of output wires.
theorem lower (b j : Nat) (s : Sub L) (k : Sub K) (i : K ⊆ L)
    (u : ∃ x, x ∉ K) (sz : 2^b * K.length ≤ L.length)
    (f : ∀ a, S a → ∀ x y, a (x +ₒ y) = ((a x ^^ a y) ^^ a Z))
    (v : Sub V) (skip : V ⊆ K) (size : 2^(j+1) ≤ V.length)
    (net : Program S m o) (det : Detect K V o) : b+j ≤ m := by
  induction j generalizing V m o with
  | zero =>
    obtain ⟨d,mv,g⟩ := nonzero v size
    have r := slice_bound net s (i (skip mv)) (fun a h x _ y _ => f a h x y) g mv skip det
    have h : 0 < K.length := by
      have a := v.nd.length_le_of_subset skip;omega
    exact (Nat.pow_le_pow_iff_right (by decide : 1 < (2:Nat))).mp
      (Nat.le_of_mul_le_mul_right (Nat.le_trans sz r) h)
  | succ j ih =>
    rcases eliminate (V:=V) net (fun a h x y _ => f a h x y) with r|⟨t,a,d,eq,md,_,p,small⟩
    · obtain ⟨d,mv,g⟩ := nonzero v (Nat.le_trans (Nat.pow_le_pow_right
        (by decide : 0 < (2:Nat)) (show 1 ≤ j+1+1 by omega)) size)
      obtain ⟨x,h⟩ := u
      apply False.elim
      apply h
      apply det.2 d mv g
      intro l
      rw [r l x d mv,det.1 l d (skip mv),Bool.xor_assoc,Bool.xor_self,Bool.xor_false]
    · obtain ⟨J,r,h,bd,e⟩ := half v (a:=a) (fun x _ y m => p x y m)
      have nd := remnant det k skip md p h (fun y m => (e y (h m)).mp m)
      have nsz : 2^(j+1) ≤ J.length := by
        rw [Nat.pow_succ] at size;omega
      have q := ih r (fun _ w => skip (h w)) nsz small nd
      omega

theorem exact_lower (b j : Nat) (s : Sub L) (k : Sub K) (i : K ⊆ L)
    (u : ∃ x, x ∉ K) (sz : L.length = 2^(b+(j+1))) (ks : K.length = 2^(j+1))
    (f : ∀ a, S a → ∀ x y, a (x +ₒ y) = ((a x ^^ a y) ^^ a Z))
    (net : Program S m o) (det : Detect K K o) : b+(j+1)-1 ≤ m := by
  have q := lower b j s k i u (by rw [sz,ks,Nat.pow_add 2 b (j+1)]; exact Nat.le_refl _) f k (fun _ w => w)
    (Nat.le_of_eq ks.symm) net det
  omega

end Price
#print axioms Price.remnant
#print axioms Price.nonzero
#print axioms Price.lower
#print axioms Price.exact_lower
