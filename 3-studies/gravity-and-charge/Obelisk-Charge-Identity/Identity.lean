import Action
namespace IdentityLaw
open Otherness.Return
noncomputable section
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}

def run (B : LinearMap.BilinForm F V) : List V → V → V
  | [], x => x
  | q :: qs, x => run B qs (turn B q x)

theorem comparison (alt : B.IsAlt) (qs : List V) (x y : V) :
    B (run B qs x) (run B qs y) = B x y := by
  induction qs generalizing x y with
  | nil => rfl
  | cons q qs ih => rw [run,run,ih,isometry alt]

theorem append (u v : List V) (x : V) :
    run B (u ++ v) x = run B v (run B u x) := by
  induction u generalizing x with
  | nil => rfl
  | cons q u ih => simp only [List.cons_append,run,ih]

theorem recovery (alt : B.IsAlt) (qs : List V) (x : V) :
    run B qs.reverse (run B qs x) = x := by
  induction qs generalizing x with
  | nil => rfl
  | cons q qs ih =>
    rw [List.reverse_cons,append]; simp only [run,ih]; exact involutive alt q x

variable {S : Set V} {x : V}

inductive Reach (B : LinearMap.BilinForm F V) (S : Set V) (x : V) : V → Prop
  | base : Reach B S x x
  | step {y q : V} : Reach B S x y → q ∈ S → Reach B S x (turn B q y)

inductive Linked (B : LinearMap.BilinForm F V) (S : Set V) (x : V) : V → Prop
  | base : Linked B S x x
  | edge {z q : V} : Linked B S x z → q ∈ S → B z q = 1 → Linked B S x q

theorem touches {z : V} (h : Linked B S x z) (q : V) (e : B z q = 1) :
    ∃ y, Reach B S x y ∧ B y q = 1 := by
  induction h generalizing q with
  | base => exact ⟨x,.base,e⟩
  | @edge a b _ mem ab ih =>
    obtain ⟨y,r,hy⟩ := ih b ab
    rcases binary (B y q) with h|h
    · exact ⟨_,.step r mem,by rw [hit hy,map_add,LinearMap.add_apply,h,zero_add,e]⟩
    exact ⟨y,r,h⟩

theorem component (fin : Set.Finite {y | Reach B S x y}) :
    Set.Finite {z | Linked B S x z} := by
  apply ((fin.prod fin).image (fun p : V × V => p.1 + p.2) |>.insert x).subset
  intro z hz
  change Linked B S x z at hz
  cases hz with
  | base => exact Set.mem_insert _ _
  | @edge a b path mem ab =>
    obtain ⟨y,r,hy⟩ := touches path z ab
    apply Set.mem_insert_of_mem
    exact ⟨(y,turn B z y),⟨r,Reach.step r mem⟩,by
      change y + turn B z y = z
      rw [hit hy,← add_assoc,double,zero_add]⟩

theorem orbit (w : V → ℝ) (nn : ∀ i, 0 ≤ w i) (norm : HasSum w 1)
    (inv : ∀ q ∈ S, ∀ y, w (turn B q y) = w y) (pos : 0 < w x) :
    Set.Finite {y | Reach B S x y} := by
  classical
  have tend : Filter.Tendsto (fun s : Finset V => ∑ t ∈ s, w t) Filter.atTop (nhds 1) := norm
  obtain ⟨s,hs⟩ := (tend.eventually (lt_mem_nhds (show 1-w x < 1 by linarith))).exists
  change 1-w x < ∑ t ∈ s, w t at hs
  apply s.finite_toSet.subset
  intro y r
  change Reach B S x y at r
  have same : w y = w x := by
    induction r with
    | base => rfl
    | step _ mem ih => rw [inv _ mem,ih]
  change y ∈ s
  by_contra out
  have h := norm.summable.sum_le_tsum (insert y s) (fun i _ => nn i)
  rw [Finset.sum_insert out,norm.tsum_eq] at h
  linarith

#print axioms comparison
#print axioms recovery
#print axioms component
#print axioms orbit
end
end IdentityLaw
