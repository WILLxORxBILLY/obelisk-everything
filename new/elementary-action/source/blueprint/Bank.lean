import Counting
namespace Sparse
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 8192

/-- Packed outputs, addition by binary XOR. -/
def Linear (C : V → Nat) := ∀ a b, C (add a b) = (C a ^^^ C b)
def Detect (C : V → Nat) := ∀ a, q a=true → C a ≠ 0
def Ker (C : V → Nat) := cube.filter (fun x => decide (C x=0))
def Pos := cube.filter q
def Fibre (C : V → Nat) (z : Nat) := Pos.filter (fun x => decide (C x=z))

theorem size : Pos.length = 120 := by decide
theorem zero {C : V → Nat} (l : Linear C) : C 0=0 := by
  simpa [add_self] using l 0 0
theorem singular {C : V → Nat} (d : Detect C) (a : V)
    (e : C a = 0) : q a = false := by
  cases h : q a
  · rfl
  · exact absurd e (d a h)
theorem kernel_size {C : V → Nat} (l : Linear C) (d : Detect C) :
    (Ker C).length ≤ 16 := by
  apply isotropic _ (List.filter_sublist.nodup (List.nodup_finRange 256))
  intro x hx y hy
  have k := of_decide_eq_true (List.mem_filter.mp hx).2
  have p := of_decide_eq_true (List.mem_filter.mp hy).2
  have h := singular d (add x y) (by rw [l,k,p,Nat.xor_self])
  simpa [polar,singular d x k,singular d y p] using h
theorem kernel_dimension {C : V → Nat} (l : Linear C) (d : Detect C)
    {r : Nat} (card : (Ker C).length = 2^r) : r ≤ 4 := by
  have h := kernel_size l d
  rw [card] at h
  exact (Nat.pow_le_pow_iff_right (by decide : 1 < (2:Nat))).mp h
theorem fibre_size {C : V → Nat} (l : Linear C) (d : Detect C) (z : Nat) :
    (Fibre C z).length ≤ 8 := by
  apply eight _ (List.filter_sublist.nodup (List.filter_sublist.nodup
      (List.nodup_finRange 256)))
  · intro x h
    exact (List.mem_filter.mp (List.mem_filter.mp h).1).2
  · intro x hx y hy
    apply singular d
    have k := of_decide_eq_true (List.mem_filter.mp hx).2
    have p := of_decide_eq_true (List.mem_filter.mp hy).2
    rw [l,k,p,Nat.xor_self]

theorem filtered (L : List V) (C : V → Nat) (z : Nat) :
    ↑(L.filter (fun x => decide (C x=z))).length =
    S L (fun a => if C a=z then 1 else 0) := by
  induction L with
  | nil => simp
  | cons a L ih =>
    by_cases e : C a=z
    · simp [e,ih,Int.add_comm]
    · simp [e,ih]
theorem count (C : V → Nat) (P : List Nat) (p : P.Nodup)
    (fits : ∀ a, q a=true → C a ∈ P) :
    S P (fun z => ↑(Fibre C z).length) = 120 := by
  simp only [Fibre,filtered]
  rw [swap P Pos (fun z a => if C a=z then 1 else 0)]
  have h (a : V) (ha : a ∈ Pos) :
      S P (fun z => if C a=z then 1 else 0) = 1 :=
    point p (fits a (List.mem_filter.mp ha).2) 1
  rw [same h,const,size]
  decide

/-- Pairwise separation is required on the exposed positive images only. -/
def Separates {n : Nat} (C : Fin n → V → Nat) :=
  ∀ i j a b, q a=true → q b=true → C i a=C j b → i=j

theorem bySite {n : Nat} {C : Fin n → V → Nat}
    (l : ∀ i, Linear (C i)) (d : ∀ i, Detect (C i)) (sep : Separates C)
    (z : Nat) : S (List.finRange n) (fun i => ↑(Fibre (C i) z).length) ≤ 8 := by
  by_cases ex : ∃ i a, q a=true ∧ C i a=z
  · obtain ⟨j,b,hb,eb⟩ := ex
    rw [←point (List.nodup_finRange n) (List.mem_finRange j) 8]
    apply mono
    intro i _
    by_cases e : j=i
    · have h := fibre_size (l i) (d i) z
      rw [ite_eq_left e]; omega
    · have h : Fibre (C i) z = [] := by
        apply List.filter_eq_nil_iff.mpr
        intro a ha eq
        exact e (sep j i b a hb (List.mem_filter.mp ha).2
           (eb.trans (of_decide_eq_true eq).symm))
      simp [h,e]
  · have h (i : Fin n) : Fibre (C i) z = [] := by
      apply List.filter_eq_nil_iff.mpr
      intro a ha eq
      exact ex ⟨i,a,(List.mem_filter.mp ha).2,of_decide_eq_true eq⟩
    simp [h,const]

theorem packing {n : Nat} {C : Fin n → V → Nat}
    (l : ∀ i, Linear (C i)) (d : ∀ i, Detect (C i)) (sep : Separates C)
    {P : List Nat} (p : P.Nodup) (fits : ∀ i a, q a=true → C i a ∈ P) :
    15*n ≤ P.length := by
  have h := mono (L:=P) (g:=fun _ => (8:Int))
      (f:=fun z => S (List.finRange n) (fun i => ↑(Fibre (C i) z).length))
      (fun z _ => bySite l d sep z)
  rw [swap P (List.finRange n) (fun z i => ↑(Fibre (C i) z).length),const] at h
  have row (i : Fin n) (_ : i ∈ List.finRange n) :
      S P (fun z => ↑(Fibre (C i) z).length) = 120 := count _ _ p (fits i)
  rw [same row,const,List.length_finRange] at h
  omega

theorem atLeastFifteen {C : V → Nat} (l : Linear C) (d : Detect C)
    {P : List Nat} (p : P.Nodup) (fits : ∀ a, q a=true → C a ∈ P) :
    15 ≤ P.length := by
  apply packing (n:=1) (C:=fun _ => C) (fun _ => l) (fun _ => d) _ p (fun _ => fits)
  intro i j _ _ _ _ _
  exact Fin.ext (by omega)

theorem tenBits {w : Nat} {C : Fin 63 → V → Nat}
    (l : ∀ i, Linear (C i)) (d : ∀ i, Detect (C i)) (sep : Separates C)
    (bound : ∀ i a, C i a < 2^w) : 10 ≤ w := by
  have p := (List.nodup_range (n:=2^w)).erase 0
  have h := packing l d sep p (fun i a ha =>
    (List.mem_erase_of_ne (d i a ha)).mpr (List.mem_range.mpr (bound i a)))
  rw [List.length_erase_of_mem (List.mem_range.mpr (Nat.two_pow_pos w)),List.length_range] at h
  by_cases e : 10 ≤ w
  · exact e
  have t : 2^w ≤ (512:Nat) := Nat.pow_le_pow_right (by decide : 0 < (2:Nat))
    (show w ≤ 9 by omega)
  omega

#print axioms size
#print axioms zero
#print axioms singular
#print axioms kernel_dimension
#print axioms fibre_size
#print axioms atLeastFifteen
#print axioms packing
#print axioms tenBits
end Sparse
