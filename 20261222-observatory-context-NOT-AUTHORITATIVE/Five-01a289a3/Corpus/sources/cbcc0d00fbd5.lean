import JointFactor

/-! Capacity counts distinct simultaneous endpoints. Fits permits unused
or duplicate codes. No multiplication on the coding states is required. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.Joint
open Return
variable {t : Bool} {J : Rel}

def Fits (J : Rel) (n : Nat) := ∃ r : Fin n → G, ∃ s : Fin n → E,
  ∀ g x, J g x → ∃ i, r i = g ∧ s i = x

theorem count {n k : Nat} (h : Fits J n) (tag : G → E → Fin k)
    (cover : ∀ u, ∃ g x, J g x ∧ tag g x = u) : k ≤ n := by
  obtain ⟨r,s,f⟩ := h
  have sub : List.finRange k ⊆ (List.finRange n).map (fun i => tag (r i) (s i)) := by
    intro u _
    obtain ⟨g,x,p,rfl⟩ := cover u
    obtain ⟨i,rfl,rfl⟩ := f g x p
    exact List.mem_map.mpr ⟨i,List.mem_finRange _,rfl⟩
  have nd : (List.finRange k).Nodup := List.nodup_finRange k
  simpa only [List.length_map,List.length_finRange] using nd.length_le_of_subset sub

theorem lower (h : System t J) {n} (p : Fits J n) : 16 ≤ n := by
  apply count p (fun g _ => g)
  intro g
  obtain ⟨x,e⟩ := h.left g
  exact ⟨g,x,e,rfl⟩

theorem gap (h : System t J) (bad : ¬ Single J) {n} (p : Fits J n) : 32 ≤ n := by
  let f := fun g => Classical.choose (h.left g)
  have ok (g) : J g (f g) := Classical.choose_spec (h.left g)
  let tag := fun (g : G) (x : E) => (⟨g.val + (if x = f g then 0 else 16),by split <;> omega⟩ : Fin 32)
  apply count p tag
  intro i
  let g : G := ⟨i.val%16, by omega⟩
  by_cases e : i.val < 16
  · refine ⟨g,_,ok g,?_⟩
    apply Fin.ext; simp [tag,g]; omega
  · refine ⟨g,_,double h bad (ok g),?_⟩
    apply Fin.ext
    simp only [tag,ite_eq_right (unitE t (f g)).2.2.1]
    unfold g; simp only; omega

theorem fits_iff (h : System t J) : Fits J 16 ↔ Single J := by
  constructor
  · intro p; exact Classical.byContradiction (fun n => (by decide : ¬ 32 ≤ 16) (gap h n p))
  · intro s
    obtain ⟨f,_,e⟩ := graph h s
    exact ⟨id,f,fun g x p => ⟨g,rfl,(e g x).mp p⟩⟩

theorem observable_iff (h : System t J) : Observable J ↔ Shared t J := by
  rw [shared_iff h]
  refine ⟨determined h,fun p => ?_⟩
  obtain ⟨f,hf,e⟩ := graph h p
  obtain ⟨u,v,_⟩ := forced hf
  refine ⟨fun g => f g == 0,fun x => x == 0,fun g x q => by simp only [(e g x).mp q],0,?_⟩
  change (f z == 0) ≠ (f 0 == 0)
  rw [v,u]; decide

-- Exact control. Even full agreement on the two visible bits and
-- composability do not force the central sign to be shared.
def Visible (g : G) (x : E) := Two.vis (index g) = Two.vis x
theorem visible_system (t : Bool) : System t Visible := by
  refine ⟨fun g => ⟨index g,rfl⟩,fun x => ⟨sec x,?_⟩,?_⟩
  · exact congrArg Two.vis (section_law.2.1 false x)
  · intro g k x y p q
    unfold Visible at *
    rw [← product.1, (product.2.1 _ _ _).1,Two.quotient.1,Two.quotient.1,p,q]

theorem extra : ¬ Single Visible := by
  intro h
  exact (by decide : (0:E) ≠ 2) (h 0 0 2 rfl rfl)

theorem one_more : Fits Visible 32 := by
  let r : Fin 32 → G := fun i => ⟨i.val%16,by omega⟩
  let s := fun i => if i.val < 16 then index (r i) else flip true (index (r i))
  refine ⟨r,s,fun g x p => ?_⟩
  have v := (Two.quotient.2.2.1 true x (index g)).mp (Eq.symm p)
  rcases v with rfl|rfl
  · let i : Fin 32 := ⟨g.val,by omega⟩
    have e : r i = g := by apply Fin.ext; simp only [r,i]; omega
    exact ⟨i,e,by simp only [s,ite_eq_left (show i.val < 16 from g.isLt),e]⟩
  · let i : Fin 32 := ⟨g.val+16,by omega⟩
    have e : r i = g := by apply Fin.ext; simp only [r,i]; omega
    exact ⟨i,e,by simp only [s,ite_eq_right (show ¬ i.val < 16 by unfold i; simp),e]; rfl⟩

theorem optimal_control :
    System false Visible ∧ Fits Visible 32 ∧ (∀ n, Fits Visible n → 32 ≤ n) ∧ ¬ Observable Visible :=
  ⟨visible_system _,one_more,fun _ => gap (visible_system false) extra,
    fun p => extra (determined (visible_system false) p)⟩

#print axioms lower
#print axioms gap
#print axioms fits_iff
#print axioms observable_iff
#print axioms optimal_control
end TwistStudy.Memory.Joint
