import Geometry
namespace Sparse
set_option autoImplicit false
set_option maxHeartbeats 2000000
set_option maxRecDepth 8192

/- Small finite sums over lists. No choice of a basis of a kernel is needed. -/
variable {α β : Type}
def S (L : List α) (f : α → Int) : Int := (L.map f).sum
@[simp] theorem nil (f : α → Int) : S [] f = 0 := rfl
@[simp] theorem cons (x : α) (L : List α) (f : α → Int) :
    S (x::L) f = f x + S L f := by simp [S]
theorem same {L : List α} {f g : α → Int}
    (h : ∀ x, x ∈ L → f x = g x) : S L f = S L g := by
  unfold S
  exact congrArg List.sum (List.map_congr_left h)
theorem const (L : List α) (c : Int) : S L (fun _ => c) = ↑L.length * c := by
  induction L with
  | nil => simp
  | cons a L ih => simp [ih,Int.add_mul,Int.add_comm]
theorem plus (L : List α) (f g : α → Int) :
    S L (fun a => f a + g a) = S L f + S L g := by
  induction L with
  | nil => simp
  | cons a L ih => simp only [cons,ih]; omega
theorem times (L : List α) (f : α → Int) (c : Int) :
    S L (fun a => f a * c) = S L f * c := by
  induction L with
  | nil => simp
  | cons a L ih => simp [ih,Int.add_mul]
theorem swap (L : List α) (K : List β) (f : α → β → Int) :
    S L (fun a => S K (f a)) = S K (fun b => S L (fun a => f a b)) := by
  induction L with
  | nil => simp [const]
  | cons a L ih =>
    simp only [cons,ih]
    rw [plus]
theorem perm {L K : List α} (h : L.Perm K) (f : α → Int) : S L f = S K f := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp only [cons,ih]
  | swap => simp only [cons]; omega
  | trans _ _ ih jh => exact ih.trans jh
theorem point [DecidableEq α] {L : List α} (d : L.Nodup)
    {a : α} (ha : a ∈ L) (c : Int) :
    S L (fun x => if a=x then c else 0) = c := by
  induction L with
  | nil => contradiction
  | cons b L ih =>
    obtain ⟨hn,d⟩ := List.nodup_cons.mp d
    rw [cons]
    by_cases e : a=b
    · subst b
      have h := same (L:=L) (f:=fun x => if a=x then c else (0:Int))
          (g:=fun _ => 0) (fun x hx => ite_eq_right (fun (p : a=x) => hn (p.symm ▸ hx)))
      simp [h,const]
    · simp [e,ih d ((List.mem_cons.mp ha).resolve_left e)]
theorem mono {L : List α} {f g : α → Int}
    (h : ∀ x, x ∈ L → f x ≤ g x) : S L f ≤ S L g := by
  induction L with
  | nil => simp
  | cons a L ih =>
    rw [cons,cons]
    exact Int.add_le_add (h a (by simp)) (ih (fun x hx => h x (by simp [hx])))
theorem sub {L K : List α} (d : L.Nodup) (dk : K.Nodup) (incl : L ⊆ K)
    (f : α → Int) (nn : ∀ x, 0 ≤ f x) : S L f ≤ S K f := by
  classical
  have h : S L f = S K (fun y => S L (fun x => if x=y then f x else 0)) := by
    rw [←swap L K (fun x y => if x=y then f x else 0)]
    -- K is only used for the full coordinate cube below.
    apply same
    intro x hx
    exact (point (by assumption) (incl hx) (f x)).symm
  rw [h]
  apply mono
  intro y _
  by_cases hy : y ∈ L
  · have e : S L (fun x => if x=y then f x else 0) = f y := by
      rw [←point d hy (f y)] -- avoid changing the summand on the left
      apply same
      intro x _
      by_cases h : x=y <;> simp [h,Ne.symm]
    exact Int.le_of_eq e
  · have h := same (L:=L) (f:=fun x => if x=y then f x else (0:Int))
        (g:=fun _ => 0) (fun x hx => ite_eq_right (fun (p : x=y) => hy (p ▸ hx)))
    simpa [h,const] using nn y

abbrev cube := List.finRange 256
def chi (x w : V) : Int := if B x w then -1 else 1
def amp (L : List V) (w : V) := S L (fun x => chi x w)
def energy (L : List V) (w : V) := amp L w * amp L w
theorem shifted (L : List V) (d : L.Nodup) (a : V) : (L.map (add a)).Nodup := by
  apply List.pairwise_map.mpr
  apply List.Pairwise.imp _ d
  exact fun ne eq => ne (injective _ eq)
theorem shift (u : V) (f : V → Int) : S cube (fun x => f (add u x)) = S cube f := by
  have p : (cube.map (add u)).Perm cube := by
    apply (List.perm_ext_iff_of_nodup (shifted _ (List.nodup_finRange 256) u)
      (List.nodup_finRange _)).mpr
    intro a
    constructor
    · intro _; exact List.mem_finRange _
    · intro _
      exact List.mem_map.mpr ⟨add u a,List.mem_finRange _,cancel u a⟩
  simpa [S,List.map_map,Function.comp_def] using perm p f
theorem paired (a b : V) :
    S cube (fun u => chi a u * chi b u) = if a=b then 256 else 0 := by
  by_cases e : a=b
  · subst b
    have p : ∀ u : V, chi a u * chi a u = 1 := by
      intro u; cases h : B a u <;> simp [chi,h]
    simp [p,const,cube]
  · obtain ⟨w,hw⟩ := distinct e
    let f (u : V) := chi a u * chi b u
    have neg : S cube (fun u => f (add w u)) = S cube (fun u => f u * (-1)) := by
      apply same
      intro u _
      simp only [f,chi,linear']
      cases p : B a w <;> cases r : B b w <;> cases B a u <;> cases B b u <;>
        simp_all
    rw [shift w f,times] at neg
    rw [ite_eq_right e]
    change S cube f = 0
    omega
theorem expand (L : List V) (u : V) :
    energy L u = S L (fun a => S L (fun b => chi a u * chi b u)) := by
  unfold energy amp
  have h (a : V) :
      S L (fun b => chi a u * chi b u) = chi a u * S L (fun b => chi b u) := by
    simp only [Int.mul_comm (chi a u),times]
  simp only [h,times]
theorem ortho (L : List V) (d : L.Nodup) :
    S cube (energy L) = ↑L.length * 256 := by
  rw [show energy L = _ from funext (expand L)]
  rw [swap cube L (fun u a => S L (fun b => chi a u * chi b u)),←const L 256]
  apply same
  intro a ha
  rw [swap cube L (fun u b => chi a u * chi b u)]
  simp only [paired]
  exact point d ha 256


/-- A pairwise orthogonal set need not be a subspace.
    Its size is at most 16, by character cancellation on the entire cube. -/
theorem isotropic (L : List V) (d : L.Nodup)
    (orth : ∀ x, x ∈ L → ∀ y, y ∈ L → B x y = false) : L.length ≤ 16 := by
  have e (u : V) (hu : u ∈ L) : energy L u = ↑L.length * ↑L.length := by
    have h : amp L u = S L (fun _ => 1) := by
      apply same
      intro a ha
      simp [chi,orth a ha u hu]
    simp [energy,h,const]
  have n (u : V) : 0 ≤ energy L u := by
    cases Int.le_total 0 (amp L u) with
    | inl t => exact Int.mul_nonneg t t
    | inr t => exact Int.mul_nonneg_of_nonpos_of_nonpos t t
  have h := sub d (List.nodup_finRange 256) (fun x _ => List.mem_finRange x) (energy L) n
  rw [ortho _ d,same (f:=energy L) e,const] at h
  by_cases small : L.length ≤ 16
  · exact small
  have hh := Int.le_of_mul_le_mul_left h (by omega)
  have l : (17:Int) ≤ ↑L.length := by omega
  have g := Int.mul_le_mul_of_nonneg_right l (show 0 ≤ (L.length:Int) by omega)
  omega

/-- Singularity of all pair differences suffices for the stronger
    eight-point bound when all list members are positive. -/
theorem eight (L : List V) (d : L.Nodup)
    (active : ∀ u, u ∈ L → q u = true)
    (ker : ∀ u, u ∈ L → ∀ v, v ∈ L → q (add u v) = false) : L.length ≤ 8 := by
  by_cases nil' : L=[]
  · simp [nil']
  obtain ⟨a,ha⟩ := List.exists_mem_of_ne_nil L nil'
  have orth (u : V) (hu : u ∈ L) (v : V) (hv : v ∈ L) : B u v = false := by
    simpa [polar,active u hu,active v hv] using ker u hu v hv
  have dd : (L ++ L.map (add a)).Nodup := by
    refine List.nodup_append.mpr ⟨d,shifted L d a,?_⟩
    intro x hx y hy eq
    obtain ⟨z,hz,rfl⟩ := List.mem_map.mp hy
    have ax := active x hx
    rw [eq,ker a ha z hz] at ax
    contradiction
  have cap := isotropic _ dd (by
    intro x hx y hy
    rcases List.mem_append.mp hx with h|h <;> rcases List.mem_append.mp hy with k|k
    · exact orth x h y k
    · obtain ⟨v,hv,rfl⟩ := List.mem_map.mp k
      simp [linear',orth x h a ha,orth x h v hv]
    · obtain ⟨u,hu,rfl⟩ := List.mem_map.mp h
      simp [linear,orth a ha y k,orth u hu y k]
    · obtain ⟨u,hu,rfl⟩ := List.mem_map.mp h
      obtain ⟨v,hv,rfl⟩ := List.mem_map.mp k
      simp [linear,linear',alt,orth u hu v hv,orth u hu a ha,orth a ha v hv])
  rw [List.length_append,List.length_map] at cap
  omega

#print axioms ortho
#print axioms isotropic
#print axioms eight
end Sparse
