import Proof
open Imprint
namespace Collective
set_option autoImplicit false
abbrev Rel (X : Type) := X → X → Bool
variable {X : Type}
def covered (g : Rel X) (k : Nat) :=
  ∃ l : List X, l.length ≤ k ∧ ∀ x y, x ≠ y → x ∉ l → y ∉ l → g x y = true
theorem grow {g : Rel X} {k l : Nat} (h : covered g k) (e : k ≤ l) : covered g l := by
  obtain ⟨w,u,p⟩ := h
  exact ⟨w,Nat.le_trans u e,p⟩

section
variable [DecidableEq X]
inductive Walk (g : Rel X) : Nat → Rel X → Prop
| stay : Walk g 0 g
| more {h : Rel X} {k : Nat} (w : Walk g k h) (a b : X) (e : h a b = true) :
    Walk g (k+1) (exchange h a b)

variable {g h : Rel X} {k t : Nat}
theorem change (a b : X) (y : Rel X)
    (silent : ∀ x, y x x = false) (e : y a b = true) :
    exchange y a b a b = true ∧ exchange (exchange y a b) a b = y :=
  undo y a b (silent a) e

theorem addOne (a b : X) (u : covered g t) : covered (exchange g a b) (t+1) := by
  obtain ⟨w,z,p⟩ := u
  refine ⟨b::w,by simpa,?_⟩
  intro x y n hx hy
  simp only [List.mem_cons,not_or] at hx hy
  simp [exchange,n,hx.1,hy.1,p x y n hx.2 hy.2]

theorem both (w : Walk g k h) :
    (∀ r, covered g r → covered h (r+k)) ∧ (∀ r, covered h r → covered g (r+k)) := by
  induction w with
  | stay => exact ⟨fun _ c => c,fun _ c => c⟩
  | @more q j _ a b _ ih =>
    constructor
    · intro r c
      exact addOne a b (ih.1 r c)
    · intro r c
      obtain ⟨l,z,p⟩ := c
      have back : covered q (r+1) := by
        refine ⟨b::l,by simpa,?_⟩
        intro x y n hx hy
        simp only [List.mem_cons,not_or] at hx hy
        simpa [exchange,n,hx.1,hy.1] using p x y n hx.2 hy.2
      exact grow (ih.2 _ back) (by omega)
end

variable {n : Nat}
abbrev Slot (n : Nat) := Option (Fin n × Bool)
def side (k : Nat) (x : Fin n × Bool) := x.2 && decide (x.1.val < k)
def cut (n k : Nat) : Rel (Slot n)
  | none,none => false
  | none,some _ | some _,none => true
  | some x,some y => (x != y) && (side k x == side k y)

theorem blank (n : Nat) : covered (cut n 0) 0 := by
  refine ⟨[],Nat.le_refl _,?_⟩
  intro x y ne _ _
  cases x <;> cases y <;> simp_all [cut,side]

theorem cost {i : Nat} (lim : i ≤ n) {k : Nat} (h : covered (cut n i) k) : i ≤ k := by
  obtain ⟨w,b,p⟩ := h
  let index : Slot n → Nat := fun x => match x with
    | none => n
    | some z => z.1.val
  have sub : List.range i ⊆ w.map index := by
    intro j m
    have u := List.mem_range.mp m
    let z : Fin n := ⟨j,by omega⟩
    by_cases e : some (z,true) ∈ w
    · exact List.mem_map.mpr ⟨_,e,rfl⟩
    by_cases f : some (z,false) ∈ w
    · exact List.mem_map.mpr ⟨_,f,rfl⟩
    have eq := p _ _ (by simp) e f
    simp [cut,side,z,u] at eq
  have len := List.nodup_range.length_le_of_subset sub
  simp only [List.length_range,List.length_map] at len
  omega

def pos (i : Nat) (h : i < n) : Slot n := some (⟨i,h⟩,true)
theorem toggle {i : Nat} (h : i < n) :
    exchange (cut n i) none (pos i h) = cut n (i+1) := by
  have status (x : Fin n × Bool) (ne : x ≠ (⟨i,h⟩,true)) :
      side (i+1) x = side i x := by
    rcases x with ⟨⟨j,hj⟩,b⟩
    cases b
    · rfl
    · simp [side] at *
      omega
  funext x y
  cases x with
  | none => cases y <;> simp [exchange,pos,cut]
  | some x =>
    cases y with
    | none => simp [exchange,pos,cut]
    | some y =>
      by_cases e : x = y
      · subst y; simp [exchange,cut]
      by_cases a : x = (⟨i,h⟩,true)
      · subst x
        have f := Ne.symm e
        simp [exchange,pos,cut,e,status y f,bne_iff_ne.mpr e]; simp [side]
      by_cases b : y = (⟨i,h⟩,true)
      · subst y
        simp [exchange,pos,cut,a,status x a,bne_iff_ne.mpr a]; simp [side]
      simp [exchange,pos,cut,a,b,status x a,status y b]

theorem append {X : Type} [DecidableEq X] {g h t : Rel X} {i j : Nat}
    (p : Walk g i h) (q : Walk h j t) : Walk g (i+j) t := by
  induction q with
  | stay => exact p
  | more _ a b e ih => exact .more ih a b e

theorem segments {i j : Nat} (s : i ≤ j) (t : j ≤ n) :
    Walk (cut n i) (j-i) (cut n j) ∧ Walk (cut n j) (j-i) (cut n i) := by
  induction j with
  | zero =>
    have e : i = 0 := by omega
    subst i; exact ⟨.stay,.stay⟩
  | succ j ih =>
    by_cases sj : ¬ i ≤ j
    · have e : i = j+1 := by omega
      subst i; rw [Nat.sub_self]; exact ⟨.stay,.stay⟩
    obtain ⟨p,q⟩ := ih (by omega) (by omega)
    have a : cut n j none (pos j t) = true := rfl
    have b := undo (cut n j) none (pos j t) rfl a
    rw [toggle t] at b
    constructor
    · have w := Walk.more p _ _ a
      rw [toggle t] at w
      exact (show j-i+1 = j+1-i by omega) ▸ w
    · have v := Walk.more (Walk.stay (g := cut n (j+1))) _ _ b.1
      rw [b.2] at v
      have w := append v q
      rw [show 1+(j-i) = j+1-i by omega] at w
      exact w

theorem threshold {i : Nat} (lim : i ≤ n) : covered (cut n i) i := by
  have w := (segments (Nat.zero_le i) lim).1
  simpa using (both w).1 0 (blank n)

theorem exactDistance {i j k : Nat} (s : i ≤ j) (t : j ≤ n) :
    (∃ d ≤ k, Walk (cut n i) d (cut n j)) ↔ j-i ≤ k := by
  constructor
  · rintro ⟨d,b,w⟩
    have e := cost t ((both w).1 i (threshold (Nat.le_trans s t)))
    omega
  · exact fun h => ⟨_,h,(segments s t).1⟩

theorem exactReturn {i k : Nat} (t : i ≤ n) :
    (∃ d ≤ k, Walk (cut n i) d (cut n 0)) ↔ i ≤ k := by
  constructor
  · rintro ⟨d,b,w⟩
    have e := cost t ((both w).2 0 (blank n))
    omega
  · intro h
    exact ⟨i,h,by simpa using (segments (Nat.zero_le i) t).2⟩

-- All endpoints after bounded but otherwise unrestricted interference.
structure Case (n i j r s : Nat) where
  high : Bool
  now : Rel (Slot n)
  len : Nat
  bound : len ≤ if high then s else r
  path : Walk (cut n (if high then j else i)) len now

variable {i j r s : Nat}
theorem split (a : i ≤ j) (b : j ≤ n) (gap : i+r+s < j)
    (x : Case n i j r s) : covered x.now (i+r) ↔ x.high = false := by
  obtain ⟨high,g,k,le,w⟩ := x
  cases high
  · simp at le w
    exact ⟨fun _ => rfl,fun _ => grow ((both w).1 i (threshold (Nat.le_trans a b))) (by omega)⟩
  · simp at le w
    constructor
    · intro h
      have e := cost b ((both w).2 _ h)
      omega
    · intro h; contradiction

theorem meetAt (a : i ≤ j) (b : j ≤ n) (hit : j ≤ i+r+s) :
    ∃ x y : Case n i j r s, x.now = y.now ∧ x.high = false ∧ y.high = true := by
  let m := min j (i+r)
  have u : i ≤ m := by unfold m; omega
  have v : m ≤ j := by unfold m; omega
  exact ⟨⟨false,cut n m,m-i,by simp; omega,(segments u (Nat.le_trans v b)).1⟩,
    ⟨true,cut n m,j-m,by simp; unfold m; omega,(segments v b).2⟩,rfl,rfl,rfl⟩

theorem robust (a : i ≤ j) (b : j ≤ n) :
    Rec (fun x : Case n i j r s => covered x.now (i+r)) Case.high ↔ i+r+s < j := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    by_cases e : i+r+s < j
    · exact e
    obtain ⟨x,y,q,l,k⟩ := meetAt a b (Nat.le_of_not_gt e)
    have z := h x y (by rw [q])
    simp [l,k] at z
  · intro gap x y eq
    have f : x.high = false ↔ y.high = false :=
      (split a b gap x).symm.trans ((Iff.of_eq eq).trans (split a b gap y))
    cases hx : x.high <;> cases hy : y.high <;> simp_all

theorem fullRead (a : i ≤ j) (b : j ≤ n) :
    Rec (fun x : Case n i j r s => x.now) Case.high ↔ i+r+s < j := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    by_cases e : i+r+s < j
    · exact e
    obtain ⟨x,y,q,l,k⟩ := meetAt a b (Nat.le_of_not_gt e)
    have z := h x y q
    simp [l,k] at z
  · intro gap x y eq
    exact (Obelisk.recovery_iff_constant_on_fibres _ _).mp ((robust a b).mpr gap) x y (by rw [eq])

-- Each changing link on this actual three-slot restriction needs both others.
-- The level varies. The outside slot remains on the unselected side.
section
variable (N : Nat) (h : 2 ≤ N)
def a : Slot N := pos 0 (by omega)
def b : Slot N := pos 1 (by omega)
def c : Slot N := some (⟨0,by omega⟩,false)
def ab (t : Fin 3) := cut N t.val (a N h) (b N h)
def ac (t : Fin 3) := cut N t.val (a N h) (c N h)
def bc (t : Fin 3) := cut N t.val (b N h) (c N h)
def need (u v w : Fin 3 → Bool) :=
  Rec (fun t => (u t,v t)) w ∧ ¬ Rec u w ∧ ¬ Rec v w
theorem interlocked :
    need (ab N h) (ac N h) (bc N h) ∧
    need (ac N h) (bc N h) (ab N h) ∧
    need (bc N h) (ab N h) (ac N h) := by
  have three : ∀ t : Fin 3, t = 0 ∨ t = 1 ∨ t = 2 := by decide
  have x : ab N h = (fun t => decide (t.val ≠ 1)) := by
    funext t
    have ne : (⟨0,by omega⟩ : Fin N) ≠ ⟨1,by omega⟩ := by intro e; have := congrArg Fin.val e; contradiction
    have u : ((⟨0,by omega⟩ : Fin N),true) ≠ (⟨1,by omega⟩,true) :=
      fun eq => ne (Prod.mk.inj eq).1
    rcases three t with rfl|rfl|rfl <;> simp [ab,a,b,pos,cut,bne_iff_ne.mpr u,side]
  have y : ac N h = (fun t => decide (t.val = 0)) := by
    funext t
    have u : ((⟨0,by omega⟩ : Fin N),true) ≠ (⟨0,by omega⟩,false) := by simp
    rcases three t with rfl|rfl|rfl <;> simp [ac,a,c,pos,cut,bne_iff_ne.mpr u,side]
  have z : bc N h = (fun t => decide (t.val ≤ 1)) := by
    funext t
    have u : ((⟨1,by omega⟩ : Fin N),true) ≠ (⟨0,by omega⟩,false) := by simp
    rcases three t with rfl|rfl|rfl <;> simp [bc,b,c,pos,cut,bne_iff_ne.mpr u,side]
  rw [x,y,z]
  unfold need Rec
  simp only [Obelisk.recovery_iff_constant_on_fibres]
  decide +kernel
end

-- Reversibility on the whole space of comparison tables with a silent diagonal.
section
variable [DecidableEq X]
theorem reverse {g h : Rel X} {k : Nat} (d : ∀ x, g x x = false) (w : Walk g k h) :
    (∀ x, h x x = false) ∧ Walk h k g := by
  induction w with
  | stay => exact ⟨d,.stay⟩
  | @more q j _ a b e ih =>
    refine ⟨fun x => by simp [exchange,ih.1],?_⟩
    have u := undo q a b (ih.1 a) e
    have p := Walk.more (Walk.stay (g := exchange q a b)) a b u.1
    rw [u.2] at p
    have z := append p ih.2
    rwa [Nat.add_comm] at z

theorem noArrow {Y : Type} (knows : Y → Y → Prop)
    (antisym : ∀ u v, knows u v → knows v u → u = v)
    (read : Rel X → Y)
    (forward : ∀ g h k, (∀ x, g x x = false) → Walk g k h → knows (read g) (read h))
    {g h : Rel X} {k : Nat} (d : ∀ x, g x x = false) (w : Walk g k h) :
    read g = read h := by
  have rev := reverse d w
  exact antisym _ _ (forward g h k d w) (forward h g k rev.1 rev.2)
end

#print axioms exactDistance
#print axioms exactReturn
#print axioms interlocked
#print axioms robust
#print axioms fullRead
#print axioms noArrow
end Collective
