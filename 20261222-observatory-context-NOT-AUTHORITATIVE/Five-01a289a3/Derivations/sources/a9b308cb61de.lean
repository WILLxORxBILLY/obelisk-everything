import Obelisk

namespace Origins
set_option maxRecDepth 8192
set_option maxHeartbeats 3000000
set_option synthInstance.maxSize 4096

def Recover {X Y Z : Type} (r : X → Y) (t : X → Z) :=
  ∃ d : {y // ∃ x, r x = y} → Z, ∀ x, d ⟨r x,x,rfl⟩ = t x

theorem fibre {X Y Z : Type} (r : X → Y) (t : X → Z) :
    Recover r t ↔ ∀ a b, r a = r b → t a = t b :=
  Obelisk.recovery_iff_constant_on_fibres r t

section Abstract
variable {X : Type} (R : X → X → X → Prop)

def Closed (S : X → Prop) := ∀ x y z, S x → S y → R x y z → S z
def Generates (G : X → Prop) (x : X) := ∀ S, Closed R S → (∀ y, G y → S y) → S x

theorem exchange (U : X → Prop) {a b c : X} (ab : R a b c) (ac : R a c b) :
    Generates R (fun x => U x ∨ x = a ∨ x = b) =
    Generates R (fun x => U x ∨ x = a ∨ x = c) := by
  funext x
  apply propext
  constructor
  · intro p S h m
    apply p S h
    rintro y (e|rfl|rfl)
    · exact m y (.inl e)
    · exact m _ (.inr (.inl rfl))
    · exact h _ _ _ (m _ (.inr (.inl rfl))) (m _ (.inr (.inr rfl))) ac
  · intro p S h m
    apply p S h
    rintro y (e|rfl|rfl)
    · exact m y (.inl e)
    · exact m _ (.inr (.inl rfl))
    · exact h _ _ _ (m _ (.inr (.inl rfl))) (m _ (.inr (.inr rfl))) ab

theorem obstruction (U : X → Prop) {a b c : X} (ab : R a b c) (ac : R a c b)
    (out : ¬ U b) (ne : b ≠ a) (nc : b ≠ c) :
    ¬ Recover (Generates R) id := by
  rw [fibre]
  intro ok
  have eq : (fun x => U x ∨ x = a ∨ x = b) = (fun x => U x ∨ x = a ∨ x = c) :=
    ok _ _ (exchange R U ab ac)
  have k := Eq.mp (congrFun eq b) (Or.inr (Or.inr rfl))
  exact k.elim out (fun t => t.elim ne nc)

theorem postprocess {W Y Z : Type} (r : W → Y) (f : Y → Z) {T : Type} (t : W → T)
    (h : Recover (fun x => f (r x)) t) : Recover r t := by
  rw [fibre] at h ⊢
  exact fun x y e => h x y (congrArg f e)

theorem constant_record {W Y Z : Type} (r : W → Y) (t : W → Z) (c : ∀ x y, r x = r y)
    {A : Type} (f : W → A) :
    Recover (fun x => (r x,f x)) t ↔ ∀ x y, f x = f y → t x = t y := by
  rw [fibre]
  exact ⟨fun h x y e => h x y (Prod.ext (c _ _) e),fun h x y e => h x y (congrArg Prod.snd e)⟩

theorem rule_forced (x : X) (isolated : ∀ a b, ¬ R a b x) (G : X → Prop) :
    Generates R G x ↔ G x := by
  constructor
  · intro h
    have k := h (fun z => z = x → G x)
      (fun a b z _ _ r e => (isolated a b (e ▸ r)).elim)
      (fun z hz e => e ▸ hz)
    exact k rfl
  · exact fun hx _ _ m => m _ hx
end Abstract

abbrev V := BitVec 8
def bits (x : V) (i : Nat) := x.getLsbD i
def q (x : V) : Bool :=
  let a := bits x 0
  let b := bits x 1
  let c := bits x 2
  let d := bits x 3
  let e := bits x 4
  let f := bits x 5
  let g := bits x 6
  let h := bits x 7
  a ^^ b ^^ c ^^ d ^^ e ^^ f ^^ g ^^ h ^^
  (a && (b ^^ c ^^ d ^^ e)) ^^ (b && (e ^^ f ^^ g ^^ h)) ^^
  (c && (f ^^ g)) ^^ (d && f)
def pos (x y : V) := q (x ^^^ y) ^^ q x ^^ q y
def third (x y z : V) := pos x y = true ∧ z = x ^^^ y
def cl (G : List V) := Generates third (fun x => x ∈ G)
def C (x : V) := q x = true
def common : List V := [4,8,16,32,64,128]
def seed (w : Fin 3) : List V :=
  if w = 0 then [1,2] ++ common else if w = 1 then [1,3] ++ common else [2,3] ++ common

theorem closed_q : Closed third C := by
  intro x y z hx hy t
  obtain ⟨p,rfl⟩ := t
  unfold C at *
  unfold pos at p
  simpa [hx,hy] using p

theorem change (l : List V) (a b c : V) (p : third a b c) (q' : third a c b) :
    cl (a::b::l) = cl (a::c::l) := by
  unfold cl
  have h (t : V) : (fun x => x ∈ a::t::l) = (fun x => x ∈ l ∨ x = a ∨ x = t) := by
    funext x
    apply propext
    simp only [List.mem_cons]
    grind
  rw [h b,h c]
  exact exchange third _ p q'

theorem same (w : Fin 3) : cl (seed w) = cl (seed 0) := by
  have cases3 : ∀ i : Fin 3, i = 0 ∨ i = 1 ∨ i = 2 := by decide +kernel
  rcases cases3 w with rfl|rfl|rfl
  · rfl
  · exact change common 1 3 2 (by unfold third;decide +kernel) (by unfold third;decide +kernel)
  · have k : cl (2::1::common) = cl (seed 0) := by
      change cl (2::1::common) = cl (1::2::common)
      unfold cl
      have e : (fun x : V => x ∈ 2::1::common) = (fun x => x ∈ 1::2::common) := by
        funext x
        apply propext
        simp only [List.mem_cons]
        grind
      rw [e]
    exact (change common 2 3 1 (by unfold third;decide +kernel)
      (by unfold third;decide +kernel)).trans k

def sums : List V → List V
  | [] => [0]
  | a::l => sums l ++ (sums l).map (fun x => a ^^^ x)

theorem sums_len (l : List V) : (sums l).length = 2 ^ l.length := by
  induction l with
  | nil => rfl
  | cons x l ih => simp [sums,ih,Nat.pow_succ,Nat.mul_two]

theorem zero_sum (l : List V) : (0 : V) ∈ sums l := by
  induction l with
  | nil => simp [sums]
  | cons _ _ ih => exact List.mem_append_left _ ih

theorem in_sum (l : List V) : ∀ x ∈ l, x ∈ sums l := by
  induction l with
  | nil => simp
  | cons a l ih =>
    intro x h
    rcases List.mem_cons.mp h with rfl|h
    · exact List.mem_append_right _ (List.mem_map.mpr ⟨0,zero_sum _,BitVec.xor_zero⟩)
    · exact List.mem_append_left _ (ih x h)

theorem sum_xor (l : List V) : ∀ x ∈ sums l, ∀ y ∈ sums l, x ^^^ y ∈ sums l := by
  induction l with
  | nil => simp [sums]
  | cons a l ih =>
    intro x hx y hy
    simp only [sums,List.mem_append,List.mem_map] at hx hy ⊢
    rcases hx with u|⟨v,u,rfl⟩ <;> rcases hy with w|⟨t,w,rfl⟩
    · exact .inl (ih x u y w)
    · exact .inr ⟨_,ih x u t w,by rw [← BitVec.xor_assoc, BitVec.xor_comm a x,BitVec.xor_assoc]⟩
    · exact .inr ⟨_,ih v u y w,(BitVec.xor_assoc _ _ _).symm⟩
    · left
      rw [BitVec.xor_assoc,← BitVec.xor_assoc v a t, BitVec.xor_comm v a,
        ← BitVec.xor_assoc,← BitVec.xor_assoc,BitVec.xor_self,BitVec.zero_xor]
      exact ih v u t w

theorem span_check : ∀ i : Fin 256,
    ((sums (seed 0)).map BitVec.toFin).contains i = true := by decide +kernel

theorem minimum (l : List V) (e : cl l = cl (seed 0)) : 8 ≤ l.length := by
  have le (x : V) (m : x ∈ seed 0) : x ∈ sums l := by
    have h : cl (seed 0) x := fun _ _ k => k _ m
    rw [← e] at h
    exact h (fun y => y ∈ sums l)
      (fun a b c ha hb t => t.2.symm ▸ sum_xor l a ha b hb) (in_sum l)
  have sub : ∀ x ∈ sums (seed 0), x ∈ sums l := by
    suffices ∀ r : List V, (∀ a ∈ r, a ∈ sums l) → ∀ x ∈ sums r, x ∈ sums l from
      this _ le
    intro r
    induction r with
    | nil => simp [sums]; exact zero_sum l
    | cons a r ih =>
      intro k x h
      have tail := ih (fun t ht => k t (by simp [ht]))
      simp only [sums,List.mem_append,List.mem_map] at h
      rcases h with h|⟨y,hy,rfl⟩
      · exact tail _ h
      · exact sum_xor _ _ (k a (by simp)) _ (tail _ hy)
  have all : List.finRange 256 ⊆ (sums l).map BitVec.toFin := by
    intro i _
    obtain ⟨x,m,rfl⟩ := List.mem_map.mp (List.contains_iff_mem.mp (span_check i))
    exact List.mem_map.mpr ⟨x,sub x m,rfl⟩
  have card := (List.nodup_finRange 256).length_le_of_subset all
  rw [List.length_finRange,List.length_map,sums_len] at card
  apply Nat.le_of_not_gt
  intro h
  have u : 2^l.length ≤ 2^7 := Nat.pow_le_pow_right (by decide) (by omega)
  omega

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms fibre
#print axioms exchange
#print axioms obstruction
#print axioms postprocess
#print axioms constant_record
#print axioms rule_forced
#print axioms closed_q
#print axioms change
#print axioms same
#print axioms sums_len
#print axioms zero_sum
#print axioms in_sum
#print axioms sum_xor
#print axioms span_check
#print axioms minimum
end Origins
