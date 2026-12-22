import FibreSplit

/-! Memory means a sufficient final code for the original and transformed
histories together. The code is arbitrary, with no online or group law.
We also count the extra alphabet when the original record is kept. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React
open Joint Return Privilege Auxiliary Circuit
variable {m : Machine} {x y z : X} {d u v : Path} {i j k : Key}
set_option maxHeartbeats 6000000

def joint (m : Machine) (x : X) (d w : Path) := (act m w x,act m (change d w) x)
def FitsBoth (m : Machine) (x : X) (d : Path) (n : Nat) :=
  ∃ code : Path → Fin n, Reads code (joint m x d)
def Extra (m : Machine) (x : X) (d : Path) (k : Nat) :=
  ∃ tag : Path → Fin k, Reads (fun w => (act m w x,tag w)) (fun w => act m (change d w) x)
def Minimum (P : Nat → Prop) (n : Nat) := P n ∧ ∀ j, P j → n ≤ j
def Exact (m : Machine) (x : X) (d : Path) (k : Nat) :=
  Minimum (FitsBoth m x d) (16*k) ∧ Minimum (Extra m x d) k

theorem pack {n : Nat} (p : Extra m x d n) : FitsBoth m x d (16*n) := by
  obtain ⟨tag,e⟩ := p
  let code := fun w => (⟨(name (act m w x)).val+16*(tag w).val,by omega⟩ : Fin (16*n))
  refine ⟨code,(fibres _ _).mpr fun u v eq => ?_⟩
  have a : name (act m u x) = name (act m v x) ∧ tag u = tag v := by
    simp only [code,Fin.ext_iff] at eq ⊢
    omega
  have sameX := (pack_state _).symm.trans ((congrArg state a.1).trans (pack_state _))
  exact Prod.ext sameX ((fibres _ _).mp e u v (Prod.ext sameX a.2))

theorem lower {n k : Nat} (p : FitsBoth m x d n) (det : X × X → Fin k)
    (sur : ∀ i, ∃ s t, Pair m x d s t ∧ det (s,t) = i) : k ≤ n := by
  obtain ⟨code,dec,ok⟩ := p
  classical
  let read := fun i => if h : ∃ w, code w = i then det (dec ⟨i,h⟩) else det (x,x)
  have h : List.finRange k ⊆ (List.finRange n).map read := by
    intro i _
    obtain ⟨s,t,⟨w,rfl,rfl⟩,rfl⟩ := sur i
    refine List.mem_map.mpr ⟨code w,List.mem_finRange _,?_⟩
    rw [show read (code w) = det (dec ⟨code w,⟨w,rfl⟩⟩) from dite_eq_left (by exact ⟨w,rfl⟩),ok]
    rfl
  simpa only [List.length_map,List.length_finRange] using (List.nodup_finRange k).length_le_of_subset h

theorem exact_of {k : Nat} (p : Extra m x d k)
    (low : ∀ n, FitsBoth m x d n → 16*k ≤ n) : Exact m x d k :=
  ⟨⟨pack p,low⟩,p,fun _ e => by have := low _ (pack e); omega⟩

theorem small (r : Reuse m x) (ok : Works m x d) : Exact m x d 1 := by
  apply exact_of
  · exact ⟨fun _ => 0,(fibres _ _).mpr fun u v e =>
      (fibres _ _).mp ok u v (congrArg Prod.fst e)⟩
  · intro n p
    apply lower p (fun s => name s.1)
    intro a
    obtain ⟨w,e⟩ := onto r x (state a)
    exact ⟨_,_,⟨w,rfl,rfl⟩,by change name (act m w x) = a; rw [e]; exact
      (by decide +kernel : ∀ b : G, name (state b) = b) a⟩

theorem medium (r : Reuse m x) (bad : ¬m.Regular) (h : Swap m i j d)
    (c : CentralTwo m d) : Exact m x d 2 := by
  apply exact_of
  · let tag := fun w => if act m (change d w) x = act m w x then (0 : Fin 2) else 1
    refine ⟨tag,(fibres _ _).mpr fun u v e => ?_⟩
    have a := (thin r bad c _ _).mp ⟨u,rfl,rfl⟩
    have b := (thin r bad c _ _).mp ⟨v,rfl,rfl⟩
    simp only [Prod.mk.injEq,tag] at e
    grind
  · intro n p
    let det := fun s : X × X =>
      (⟨(name s.1).val + (if s.2 = s.1 then 0 else 16),by split <;> omega⟩ : Fin 32)
    apply lower p det
    intro a
    let b : G := ⟨a.val%16,by omega⟩
    have e : name (state b) = b := (by decide +kernel : ∀ j : G, name (state j) = j) b
    by_cases t : a.val < 16
    · refine ⟨_,_,diagonal r bad d (state b),?_⟩
      apply Fin.ext; simp only [det,e,ite_true,b]; omega
    · refine ⟨_,_,(independent r bad _ _).mpr (diagonal r bad d (state b)),?_⟩
      apply Fin.ext; simp only [det,e,ite_eq_right (free h _),b]; omega

theorem large (r : Reuse m x) (bad : ¬m.Regular) (h : Swap m i j d)
    (c : ¬CentralTwo m d) : Exact m x d 4 := by
  apply exact_of
  · refine ⟨fun w => (act m (change d w) x).2,(fibres _ _).mpr fun u v e => ?_⟩
    obtain ⟨f,g⟩ := Prod.mk.inj e
    exact Prod.ext ((same_view h ⟨u,rfl,rfl⟩).trans
      ((congrArg Prod.fst f).trans (same_view h ⟨v,rfl,rfl⟩).symm)) g
  · intro n p
    let det := fun s : X × X => (⟨(name s.1).val + 16*s.2.2.val,by omega⟩ : Fin 64)
    apply lower p det
    intro a
    let b : G := ⟨a.val%16,by omega⟩
    have e : name (state b) = b := (by decide +kernel : ∀ j : G, name (state j) = j) b
    refine ⟨state b,((state b).1,⟨a.val/16,by omega⟩),(thick r bad h c _ _).mpr rfl,?_⟩
    apply Fin.ext; simp only [det,e,b]; omega

theorem costs (r : Reuse m x) (h : Swap m i j d) :
    (m.Regular ∧ Works m x d ∧ Exact m x d 1) ∨
    (¬m.Regular ∧ ¬Works m x d ∧ CentralTwo m d ∧ Exact m x d 2) ∨
    (¬m.Regular ∧ ¬Works m x d ∧ ¬CentralTwo m d ∧ Exact m x d 4) := by
  by_cases a : m.Regular
  · have w := (works_iff r h).mpr a
    exact .inl ⟨a,w,small r w⟩
  have b := mt (works_iff r h).mp a
  by_cases c : CentralTwo m d
  · exact .inr (.inl ⟨a,b,c,medium r a h c⟩)
  · exact .inr (.inr ⟨a,b,c,large r a h c⟩)

#print axioms pack
#print axioms lower
#print axioms small
#print axioms medium
#print axioms large
#print axioms costs
#print axioms exact_of
end TwistStudy.Memory.React
