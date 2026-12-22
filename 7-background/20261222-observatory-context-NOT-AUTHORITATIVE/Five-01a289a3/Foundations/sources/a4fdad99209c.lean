import ReturnRelations

/-! From the observed five-word test to a conjugacy with the registered
Q8 × C2 table, at every choice of origin. No history group is supplied. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.Return.Machine
open Circuit
variable (m : Machine)
set_option maxHeartbeats 8000000

def orbit (x : X) : G → X
  | 0 => x
  | 1 => m.Q (m.R x)
  | 2 => m.S (m.P (m.R x))
  | 3 => m.P (m.Q x)
  | 4 => m.S x
  | 5 => m.S (m.Q (m.R x))
  | 6 => m.P (m.R x)
  | 7 => m.S (m.P (m.Q x))
  | 8 => m.S (m.P (m.Q (m.R x)))
  | 9 => m.P x
  | 10 => m.Q x
  | 11 => m.R x
  | 12 => m.P (m.Q (m.R x))
  | 13 => m.S (m.P x)
  | 14 => m.S (m.Q x)
  | _ => m.S (m.R x)

def Acts (f : G → X) := ∀ g, m.P (f g) = f (gmul a g) ∧
  m.Q (f g) = f (gmul b g) ∧ m.R (f g) = f (gmul c g)

theorem action (h : m.Test) (x : X) : m.Acts (m.orbit x) := by
  have pp (y) : m.P (m.P y) = m.S y := rfl
  have qq (y) := (m.common h y).1
  have rr (y) := (m.common h y).2
  intro g
  have cases16 : ∀ i : G, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 ∨ i = 7 ∨
    i = 8 ∨ i = 9 ∨ i = 10 ∨ i = 11 ∨ i = 12 ∨ i = 13 ∨ i = 14 ∨ i = 15 := by decide
  rcases cases16 g with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;>
    simp only [orbit,pp,qq,rr,m.sp,m.sq h,m.sr h,m.qp h,m.rp h,m.rq h,m.involution h] <;>
    exact ⟨rfl,rfl,rfl⟩

theorem onto (h : m.Test) (x : X) : ∀ y, ∃ g, m.orbit x g = y := by
  let hit (y : X) := ∃ g, m.orbit x g = y
  have base (y : X) (e : y.1 = x.1) : hit y := by
    rcases m.exhaust h x y e with rfl | rfl | rfl | rfl
    · exact ⟨0,rfl⟩
    · exact ⟨4,rfl⟩
    · exact ⟨12,rfl⟩
    · exact ⟨8,m.other h x⟩
  have step (f : Move) (v : V) (l : G) (p : Covers f v)
      (q : ∀ g, f (m.orbit x g) = m.orbit x (gmul l g))
      (y : X) (e : y.1 = xor x.1 v) : hit y := by
    obtain ⟨z,rfl⟩ := p.2.2 y
    rw [p.1] at e
    obtain ⟨g,hg⟩ := base z ((by decide : ∀ a b c : V, xor a c = xor b c → a = b) _ _ _ e)
    exact ⟨gmul l g,(q g).symm.trans (congrArg f hg)⟩
  intro y
  have full : ∀ u v : V, v = u ∨ v = xor u 1 ∨ v = xor u 2 ∨ v = xor u 3 := by decide
  rcases full x.1 y.1 with e|e|e|e
  · exact base y e
  · exact step _ _ a m.p (fun g => (m.action h x g).1) y e
  · exact step _ _ b m.q (fun g => (m.action h x g).2.1) y e
  · exact step _ _ c m.r (fun g => (m.action h x g).2.2) y e

def pack (y : X) : G := ⟨4*y.1.val+y.2.val,by omega⟩
theorem faithful16 (f : G → X) (sur : ∀ y, ∃ g, f g = y) (i j : G) (e : f i = f j) : i = j := by
  apply Classical.byContradiction; intro ne
  let rest := (List.finRange 16).erase i
  have cover : List.finRange 16 ⊆ rest.map (fun g => pack (f g)) := by
    intro k _
    obtain ⟨g,hg⟩ := sur (⟨k.val/4,by omega⟩,⟨k.val%4,by omega⟩)
    have eq : pack (f g) = k := by rw [hg]; apply Fin.ext; simp only [pack]; omega
    apply List.mem_map.mpr
    by_cases d : g = i
    · subst g; rw [e] at eq
      exact ⟨j,(List.mem_erase_of_ne (Ne.symm ne)).mpr (List.mem_finRange _),eq⟩
    · exact ⟨g,(List.mem_erase_of_ne d).mpr (List.mem_finRange _),eq⟩
  have bad := (by decide : (List.finRange 16).Nodup).length_le_of_subset cover
  simp [rest,List.length_erase_of_mem (List.mem_finRange i)] at bad

def Regular := ∃ f : G → X, (∀ y, ∃ g, f g = y) ∧ (∀ i j, f i = f j → i = j) ∧ m.Acts f

theorem regular_iff : m.Test ↔ m.Regular := by
  constructor
  · intro h
    exact ⟨_,m.onto h (0,0),faithful16 _ (m.onto h (0,0)),m.action h (0,0)⟩
  · rintro ⟨f,sur,injF,p⟩ x
    obtain ⟨g,rfl⟩ := sur x
    apply (panel_iff _ _ _ _ _).mpr
    have law : ∀ g, Apart (gmul a (gmul b (gmul c g))) (gmul b (gmul a (gmul c g)))
        (gmul a (gmul a g)) (gmul b (gmul b g)) (gmul c (gmul c g)) := by
      unfold Apart; decide +kernel
    have ne (i j : G) : f i ≠ f j ↔ i ≠ j := ⟨fun h e => h (congrArg f e),fun h e => h (injF _ _ e)⟩
    have pa (u) := (p u).1
    have pb (u) := (p u).2.1
    have pc (u) := (p u).2.2
    simp only [Apart,S,T,U,pa,pb,pc,ne]
    exact law g

#print axioms action
#print axioms onto
#print axioms faithful16
#print axioms regular_iff
end TwistStudy.Memory.Return.Machine
