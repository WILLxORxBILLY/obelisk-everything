import Separate

/-! Assemble copies in any family of packets, keeping packets separate.
The only obstruction to reflection for every word is a common divisor. -/
namespace Forcing.Reconstruction.Copies.Copy
open Forcing.Reconstruction.Copies.Repeat Forcing.Reconstruction.Copies.Cover
open ObeliskV6.Cocycles.Z2xZ2 ObeliskV6.Bridges.RefinementTable

noncomputable section
variable {I : Type*}

def packet (c : I → ℤ) (v : Bag) : I → Bag := fun i => c i • v
def pack (c : I → ℤ) : Words →ₗ[ℤ] Families I := Finsupp.lmapDomain ℤ ℤ (packet c)

theorem packed_atom (c : I → ℤ) (v : Bag) :
    pack c (atom v) = bracket (packet c v) := by
  rw [pack,atom,Finsupp.lmapDomain_apply,Finsupp.mapDomain_single,bracket]

theorem forward (c : I → ℤ) {z : Bag} {d : Words} (h : d ∈ rel z) :
    pack c d ∈ moves (packet c z) := by
  suffices rel z ≤ (moves (packet c z)).comap (pack c) from this h
  apply Submodule.span_le.mpr
  rintro _ ⟨x,y,rfl⟩
  change pack c _ ∈ moves _
  have pos (a b : Bag) : packet c (a+b) = packet c a + packet c b :=
    funext fun _ => smul_add _ _ _
  have neg (a b : Bag) : packet c (a-b) = packet c a - packet c b :=
    funext fun _ => smul_sub _ _ _
  have op (a : Bag) : packet c (H a) = point (packet c a) :=
    funext fun _ => (hscale _ _).symm
  rw [map_sub,map_add,map_add,packed_atom,packed_atom,packed_atom,packed_atom,
    pos,neg,pos,op,op]
  exact Submodule.subset_span ⟨packet c x,packet c y,rfl⟩

theorem project_packet (c : I → ℤ) (i : I) (d : Words) :
    project (fun u => u i) (pack c d) = lift (c i) d := by
  induction d using Finsupp.induction_linear with
  | zero => simp
  | add u v h k => rw [map_add,map_add,h,k,map_add]
  | single v a =>
    rw [show Finsupp.single v a = a • atom v by simp [atom]]
    rw [map_smul,packed_atom,map_smul,project_bracket,map_smul,lift_atom]
    rfl

/-- Natural sizes, including an empty packet, can be used. The integer
statement also permits reversed packets. -/
def CoprimeSizes (c : I → ℤ) : Prop :=
  ∀ n : ℤ, 1 < n → ¬ (∀ i, n ∣ c i)

private def kills (z : Bag) (d : Words) : Ideal ℤ where
  carrier := {n | n • d ∈ rel z}
  zero_mem' := by simp
  add_mem' := by
    intro x y hx hy
    change (x+y) • d ∈ rel z
    rw [add_smul]
    exact Submodule.add_mem _ hx hy
  smul_mem' := by
    intro x y hy
    change (x*y) • d ∈ rel z
    rw [mul_smul]
    exact Submodule.smul_mem _ x hy

theorem jointly {c : I → ℤ} (primitive : CoprimeSizes c) (z : Bag) (d : Words) :
    (∀ i, lift (c i) d ∈ rel (c i • z)) ↔ d ∈ rel z := by
  refine ⟨fun all => ?_,fun h i => lift_rel _ h⟩
  obtain ⟨a,g⟩ : ∃ a : ℤ, kills z d = Ideal.span ({a} : Set ℤ) :=
    Submodule.IsPrincipal.principal _
  have dv (i : I) : a ∣ (c i)^2 := by
    rw [← Ideal.mem_span_singleton,← g]
    exact descend (all i)
  have unit : a.natAbs = 1 := by
    by_contra bad
    obtain ⟨p,pr,hp⟩ := Nat.exists_prime_and_dvd bad
    apply primitive (p:ℤ) (by exact_mod_cast pr.one_lt)
    intro i
    rw [Int.natCast_dvd]
    apply pr.dvd_of_dvd_pow (m := (c i).natAbs) (n := 2)
    rw [← Int.natAbs_pow]
    exact dvd_trans hp (Int.natAbs_dvd_natAbs.mpr (dv i))
  have m : (1:ℤ) ∈ kills z d := by
    rw [g,Ideal.mem_span_singleton,← Int.natAbs_dvd_natAbs,unit]
    exact one_dvd _
  change (1:ℤ) • d ∈ rel z at m
  rwa [one_smul] at m

theorem recover {c : I → ℤ} (primitive : CoprimeSizes c) (z : Bag) (d : Words) :
    pack c d ∈ moves (packet c z) ↔ d ∈ rel z := by
  refine ⟨fun h => (jointly primitive _ _).mp ?_,forward c⟩
  intro i
  have a := project_proof (fun u => u i) (fun _ _ => rfl) (fun _ _ => rfl)
    (fun _ => rfl) h
  rw [project_packet] at a
  exact a

theorem pack_lift (c : I → ℤ) (n : ℤ) (d : Words) :
    pack c (lift n d) = pack (fun i => c i * n) d := by
  induction d using Finsupp.induction_linear with
  | zero => simp
  | add u v h k => rw [map_add,map_add,h,k,map_add]
  | single v a =>
    rw [show Finsupp.single v a = a • atom v by simp [atom]]
    rw [map_smul,lift_atom,map_smul,packed_atom,map_smul,packed_atom]
    have p : packet c (n • v) = packet (fun i => c i*n) v :=
      funext fun _ => (mul_smul _ _ _).symm
    rw [p]

theorem unavoidable {c : I → ℤ} {n : ℤ} (hn : 1 < n) (dv : ∀ i, n ∣ c i) :
    ∃ z a b : Bag, z ≠ 0 ∧ a ≠ b ∧ atom a - atom b ∉ rel z ∧
      pack c (atom a - atom b) ∈ moves (packet c z) := by
  obtain ⟨z,a,b,nz,ne,m,h⟩ := no_uniform_factor n hn
  refine ⟨z,a,b,nz,ne,m,?_⟩
  let g (i : I) := c i / n
  have e : (fun i => g i*n) = c := funext fun i => Int.ediv_mul_cancel (dv i)
  have u : packet g (n • z) = packet c z := by
    funext i
    exact (mul_smul (g i) n z).symm.trans (congrArg (fun k : ℤ => k • z) (congrFun e i))
  have p := forward g h
  rwa [pack_lift,e,u] at p

theorem criterion (c : I → ℤ) :
    (∀ z d, pack c d ∈ moves (packet c z) ↔ d ∈ rel z) ↔ CoprimeSizes c := by
  refine ⟨fun all n hn h => ?_,fun t => recover t⟩
  obtain ⟨z,a,b,_,_,ne,m⟩ := unavoidable hn h
  exact ne ((all _ _).mp m)

def adjacent (n : ℤ) (b : Bool) : ℤ := if b then n+1 else n

theorem neighbours (n : ℤ) : CoprimeSizes (adjacent n) := by
  intro k hk h
  have left : k ∣ n := h false
  have right : k ∣ n+1 := h true
  have small := Int.le_of_dvd (by decide : (0:ℤ) < 1) ((dvd_add_right left).mp right)
  omega

theorem two_batches (n : ℤ) (z : Bag) (d : Words) :
    lift n d ∈ rel (n • z) ∧ lift (n+1) d ∈ rel ((n+1) • z) ↔ d ∈ rel z := by
  rw [← jointly (neighbours n) z d]
  exact ⟨fun h b => by cases b; exact h.1; exact h.2,fun h => ⟨h false,h true⟩⟩

end
end Forcing.Reconstruction.Copies.Copy

#print axioms Forcing.Reconstruction.Copies.Copy.jointly
#print axioms Forcing.Reconstruction.Copies.Copy.criterion
#print axioms Forcing.Reconstruction.Copies.Copy.unavoidable
#print axioms Forcing.Reconstruction.Copies.Copy.two_batches
