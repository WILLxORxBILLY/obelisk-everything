import Information
namespace Vacancy
open BoundaryFoundation Relational FirstVisit Receiver
open CommonOnly (idx I aa bb abab)
open EncounterOrigin (Reads)
open ObeliskV6.Bridges.QuaternionClass (Q)
open Obelisk.Readings.MixedWrites.Persistent (V F)
set_option autoImplicit false
set_option maxHeartbeats 4500000
set_option maxRecDepth 16000

def last (k : K) : W := baba.take (k.val+1)
def Blocked (m : M) (u : W) := m u=false ∧ m (u++A)=true ∧ m (u++B)=true
def Live (m : M) := ∀ u : W, openAt m u → m (u++A) ≠ m (u++B)
def pulse (m : M) (u : W) := m (u++A) ≠ m (u++B)

theorem terminal (k : K) (w : W) :
    Blocked (latch k) w ↔ w=last k := by
  constructor
  · intro h
    have t : ¬Can false w := fun i => Bool.noConfusion (h.1.symm.trans (compulsory (laws k).1 i))
    have a : ∀ j : K, ∀ i : I, lamp j i=false → (lamp j (action i false)=true) →
        (lamp j (action i true)=true) → rep i=last j := by decide +kernel
    have b : (idx w).val<8 := by
      by_contra d
      exact t ((possible _ _).mpr (by simp [origin,bit,Nat.le_of_not_lt d]))
    have d := h.2
    rw [latch,latch,CommonOnly.splits w A,CommonOnly.splits w B] at d
    exact (spelling w b).trans (a k _ h.1 d.1 d.2)
  · rintro rfl
    exact (by unfold Blocked; decide +kernel : ∀ j, Blocked (latch j) (last j)) k

theorem alternatives (k : K) (w : W) (h : latch k w=false) :
    pulse (latch k) w ↔ w≠last k := by
  have t : ∀ j : K, ∀ i : I, lamp j i=false →
      lamp j (action i false)=lamp j (action i true) →
        lamp j (action i false)=true ∧ lamp j (action i true)=true := by decide +kernel
  rw [Ne,← terminal]
  constructor
  · exact fun d b => d (b.2.1.trans b.2.2.symm)
  · intro u eq
    apply u
    refine ⟨h,?_⟩
    simp only [latch,CommonOnly.splits] at eq ⊢
    exact t k (idx w) h eq

theorem persistence {m : M} (h : Admissible m) : Live m ↔ OneSource m := by
  rw [bySource h]
  constructor
  · intro d
    have r := classify h
    rw [r] at d ⊢
    by_cases z : chooseIndex m=3
    · rw [z,late]
    have k := (terminal (chooseIndex m) _).mpr rfl
    have fresh : ∀ j : K, j≠3 → NewAt (last j) := by unfold NewAt; decide +kernel
    exact (d _ ⟨k.1,fresh _ z⟩ (k.2.1.trans k.2.2.symm)).elim
  · rintro rfl
    rw [← late]
    intro w p
    exact (alternatives _ _ p.1).mpr (fun e =>
      (by unfold NewAt; decide +kernel : ¬NewAt (last 3)) (e ▸ p.2))

theorem encounter (k : K) :
    path (latch k) (k.val+1)=last k ∧
    latch k (path (latch k) (k.val+2))=true ∧
    (Turn4 (latch k) 0 ↔ k=1) ∧ (Turn4 (latch k) 1 ↔ k=2) ∧
    (Turn4 (latch k) 2 ↔ k=3) := by
  exact (by unfold Turn4; decide +kernel :
    ∀ j : K, path (latch j) (j.val+1)=last j ∧
    latch j (path (latch j) (j.val+2))=true ∧
    (Turn4 (latch j) 0 ↔ j=1) ∧ (Turn4 (latch j) 1 ↔ j=2) ∧
    (Turn4 (latch j) 2 ↔ j=3)) k

theorem hits (k : K) (n : Nat) : Turn4 (latch k) n ↔ n+1=k.val := by
  have c := encounter k
  match n with
  | 0 => rw [c.2.2.1]; exact (by decide : ∀ j : K, j=1 ↔ 0+1=j.val) k
  | 1 => rw [c.2.2.2.1]; exact (by decide : ∀ j : K, j=2 ↔ 1+1=j.val) k
  | 2 => rw [c.2.2.2.2]; exact (by decide : ∀ j : K, j=3 ↔ 2+1=j.val) k
  | n+3 =>
    have q : k.val<4 := k.isLt
    have pers (z : Nat) : latch k (path (latch k) (k.val+2+z))=true := by
      induction z with
      | zero => exact c.2.1
      | succ z ih =>
        rw [← Nat.add_assoc,path]
        exact (laws k).1.2.1 _ _ ih
    have m : latch k (path (latch k) (n+3+2))=true := by
      rw [show n+3+2=k.val+2+(n+3-k.val) by omega]
      exact pers _
    constructor
    · intro t
      have eq := t.2.2
      let u := path (latch k) (n+3+2)
      have w : path (latch k) (n+3+3)=u++[contact (latch k) (n+3+2)] := rfl
      unfold contact at eq
      rw [← guided,← guided,w] at eq
      exact absurd eq (by
        unfold emits
        rw [Charge.pairEq,m,show latch k (u++[contact (latch k) (n+3+2)])=true from
          (laws k).1.2.1 _ _ m]
        exact (by decide : ∀ v, equality true v≠equality true (!v)) _)
    · omega

-- Interpret effectiveness directly in the three active native charges.
def compare (x y r : V) (b : Bool) :=
  Pulse.mask (if b then F x y else x) r != 0
theorem trichotomy : ∀ x y r : V, x≠0 → y≠0 → x≠y → r≠0 →
    ((compare x y r false ≠ compare x y r true) ↔ r≠y) ∧
    (compare x y r true=false → compare x y r false=true) ∧
    (compare x y r false=true ∧ compare x y r true=true ↔ r=y) := by
  decide +kernel

def wired (m : M) (x y : V) (r : W → V) :=
  ∀ u : W, m u=false → r u≠0 ∧ ∀ b, m (u++[b])=compare x y (r u) b

theorem physicalCriterion (m : M) (x y : V) (r : W → V) (hx : x≠0) (hy : y≠0) (d : x≠y)
    (law : Doubles m) (p : Holds m) (o : m []=false) (s : m B=false)
    (wire : wired m x y r) :
    Admissible m ∧ ((∀ w, openAt m w → r w≠y) ↔ m=expected) ∧
    (∃ w, m w=false ∧ r w=y ∧ ∀ v, m v=false → r v=y → v=w) := by
  have a := wire [] o
  have q : m A=true := (a.2 false).trans
    ((trichotomy _ _ _ hx hy d a.1).2.1 ((a.2 true).symm.trans s))
  have h : Admissible m := ⟨⟨law,p,q⟩,o,s⟩
  have test (u : W) (g : m u=false) : pulse m u ↔ r u≠y := by
    obtain ⟨nz,l⟩ := wire u g
    unfold pulse
    rw [l false,l true]
    exact (trichotomy x y _ hx hy d nz).1
  have hit (u : W) : Blocked m u ↔ m u=false ∧ r u=y := by
    unfold Blocked
    constructor
    · rintro ⟨g,j,k⟩
      obtain ⟨nz,l⟩ := wire u g
      exact ⟨g,(trichotomy _ _ _ hx hy d nz).2.2.mp
        ⟨(l false).symm.trans j,(l true).symm.trans k⟩⟩
    · rintro ⟨g,k⟩
      obtain ⟨nz,l⟩ := wire u g
      have b := (trichotomy _ _ _ hx hy d nz).2.2.mpr k
      exact ⟨g,(l false).trans b.1,(l true).trans b.2⟩
  refine ⟨h,?_,?_⟩
  · rw [← bySource h,← persistence h]
    exact ⟨fun f w u => (test w u.1).mpr (f w u),fun f w u => (test w u.1).mp (f w u)⟩
  · have v (w : W) : (m w=false ∧ r w=y) ↔ w=last (chooseIndex m) := by
      rw [← hit]
      exact (show Blocked m w ↔ w=last (chooseIndex m) from
        (congrArg (fun g => Blocked g w) (classify h)).to_iff.trans (terminal _ _))
    have g := (v _).mpr rfl
    exact ⟨_,g.1,g.2,fun z j k => (v z).mp ⟨j,k⟩⟩
end Vacancy
