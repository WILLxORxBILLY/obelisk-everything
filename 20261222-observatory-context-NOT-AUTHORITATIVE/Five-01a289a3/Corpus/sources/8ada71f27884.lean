import ObeliskV6.Bridges.ComparisonTheorem
import ObeliskV6.Bridges.GluingRecovery

/-!
# The quaternion coset loop in degree three

**Stated choice.** Use the four graph embeddings of Q₈ in the registered
product group, with coset representatives 1 and t. Use normalized rational
cochains modulo integer turns. Pull the three-cochain back along the
projection, evaluate on the last degree-three generator of the registered
resolution, and measure in eighths. The definition of loop inserts the same
boundary value with opposite signs. Permutations in joint reorder
the lists over which the counts are taken.
-/
namespace ObeliskV6.Bridges.CosetLoops
open ObeliskV6.Cited.PointedMorita ObeliskV6.Cited.Comparison
open QuaternionFourClass (G gmul gmul_assoc pq pq_hom tt half4 om)
open QuaternionClass (Q mul one δ2)
open QuaternionBoundaries (emb)
open QuaternionResolution ComparisonTheorem
set_option maxHeartbeats 8000000
set_option maxRecDepth 8000
abbrev Phase := Q → Q → Q → Rat
def Normal (f : Phase) := ∀ a b c, a = 0 ∨ b = 0 ∨ c = 0 → f a b c = 0
def Closed (f : Phase) := ∀ a b c d, ∃ z : Int, cob3 mul f a b c d = z
def Exact (f : Phase) :=
  ∃ η : Q → Q → Rat, ∀ a b c, ∃ z : Int, f a b c - δ2 mul one η a b c = z
def entry (f : Phase) : List G → Rat
  | [a,b,c] => f (pq a) (pq b) (pq c)
  | _ => 0
def pull (f : Phase) (i : Nat) := evalB (fun _ => entry f) (Φ 3 i)
def value (f : Phase) := pull f 5

private theorem integral (f : Phase) (hf : Closed f) (x : BChain 16)
    (hx : ∀ t ∈ x, t.2.2.length = 4) :
    ∃ m : Int, evalB (fun _ => entry f) (dB gmul x) = m := by
  induction x with
  | nil => exact ⟨0, by simp [dB, evalB_nil]⟩
  | cons t x ih =>
    obtain ⟨M, hM⟩ := ih fun s hs => hx s (List.mem_cons_of_mem _ hs)
    have ht := hx t (List.mem_cons_self ..)
    obtain ⟨c, g, u⟩ := t
    match u, ht with
    | [a,b,k,d], _ =>
      obtain ⟨z,hz⟩ := hf (pq a) (pq b) (pq k) (pq d)
      refine ⟨c*z+M, ?_⟩
      have split : dB gmul ((c,g,[a,b,k,d]) :: x) =
          dB gmul [(c,g,[a,b,k,d])] ++ dB gmul x := by simp [dB,List.flatMap_cons]
      rw [split,evalB_append,hM]
      simp only [dB,bdTail,List.flatMap_cons,List.flatMap_nil,List.map_cons,List.map_nil,
        List.append_nil,evalB_cons,evalB_nil,entry,pq_hom]
      unfold cob3 at hz
      push_cast
      rw [← hz]
      grind

theorem eighths (f : Phase) (hf : Closed f) : ∃ m : Int, 8 * value f = m := by
  obtain ⟨m,hm⟩ := integral f hf (Φ 4 6) (phiOf_length gmul 0 D 4 6)
  rw [Φ_chain 3 6 (by decide) _,evalB_phiP] at hm
  change evalP (fun _ i => pull f i)
    [(1,0,5),(1,1,5),(1,2,5),(1,3,5),(1,4,5),(1,5,5),(1,6,5),(1,7,5)] = _ at hm
  simp only [evalP_cons,evalP_nil] at hm
  refine ⟨m,?_⟩
  unfold value
  push_cast at hm
  grind

private theorem vanish (f : Phase) (hn : Normal f) (i : Nat) (hi : i < 5) : pull f i = 0 := by
  have deg : ∀ j : Fin 5, ∀ t ∈ Φ 3 j.val,
      (match t.2.2 with
      | [a,b,c] => decide (pq a = 0 ∨ pq b = 0 ∨ pq c = 0)
      | _ => true) = true := by decide +kernel
  unfold pull
  rw [← evalB_zero (Φ 3 i)]
  apply evalB_congr
  intro t ht
  have ht' := deg ⟨i,hi⟩ t ht
  have hl := phiOf_length gmul 0 D 3 i t ht
  obtain ⟨c,g,u⟩ := t
  match u, hl with
  | [a,b,d], _ => exact hn _ _ _ (of_decide_eq_true ht')

private theorem sep (f : Phase) (hn : Normal f) (hf : Closed f)
    (hz : ∃ m : Int, value f = m) : Exact f := by
  have hl : ∀ a : G, gmul 0 a = a := fun a => (gmul_one a).1
  have hr : ∀ a : G, gmul a 0 = a := fun a => (gmul_one a).2
  let η (v : List G) := evalB (fun _ => entry f) (Hom gmul 0 Φ S 2 v)
  refine ⟨fun a b => η [emb 0 a,emb 0 b],?_⟩
  intro a b c
  let u := [emb 0 a,emb 0 b,emb 0 c]
  have hlen : ∀ k j, j < r k → ∀ t ∈ Φ k j, t.2.2.length = k :=
    fun k j _ => phiOf_length gmul 0 D k j
  have h := Hom_chain gmul 0 gmul_assoc hl hr r D S Φ r_zero S_index contract_zero
    contract_succ (fun _ => rfl) hlen (fun k j _ => Φ_chain k j) 3 (by decide) u rfl
    (fun _ => entry f)
  rw [evalB_Zof,evalB_phiP,evalB_hB] at h
  obtain ⟨m,hm⟩ := integral f hf (Hom gmul 0 Φ S 3 u)
    (Hom_length gmul 0 r S Φ r_zero S_index hlen 3 u rfl)
  obtain ⟨n,hv⟩ := evalP_int (fun _ i => pull f i) (Psi gmul 0 S 3 u) (by
    intro t ht
    have hj := Psi_index gmul 0 r S r_zero S_index 3 u t ht
    change t.2.2 < 6 at hj
    by_cases e : t.2.2 = 5
    · rw [e]; exact hz
    · exact ⟨0,by rw [vanish f hn _ (by omega)]; simp⟩)
  change _ = entry f u - evalP (fun _ i => pull f i) (Psi gmul 0 S 3 u) -
    evalB (fun _ => η) (dB gmul [(1,0,u)]) at h
  rw [hm,hv] at h
  have proj : ∀ x, pq (emb 0 x) = x := by decide
  simp only [u,entry,proj,dB,bdTail,List.flatMap_cons,List.flatMap_nil,List.map_cons,List.map_nil,
    List.append_nil,evalB_cons,evalB_nil,GluingRecovery.graphs.1] at h
  refine ⟨m+n,?_⟩
  simp only [δ2,one]
  push_cast at h ⊢
  grind

private def project (t : Int × G × List G) : Int × Q × Q × Q :=
  match t.2.2 with
  | [a,b,c] => (t.1,pq a,pq b,pq c)
  | _ => (0,0,0,0)

def chain := (Φ 3 5).map project
theorem pairing (f : Phase) : value f = QuaternionClass.pair3 f chain := by
  unfold value pull evalB QuaternionClass.pair3 chain
  rw [List.map_map]
  congr 1

open QuaternionClass (bd posPart negc pair3_int pair_delta pair2_perm pair2_cancel)
theorem classification (f : Phase) (hn : Normal f) (hf : Closed f) :
    Exact f ↔ ∃ m : Int, value f = m := by
  refine ⟨?_,sep f hn hf⟩
  rintro ⟨η,hη⟩
  obtain ⟨m,hm⟩ := pair3_int f (δ2 mul one η) chain hη
  have cl : (bd mul one chain).Perm
      (posPart (bd mul one chain) ++ (posPart (bd mul one chain)).map negc) := by
    decide +kernel
  rw [pair_delta,pair2_perm η cl,pair2_cancel] at hm
  exact ⟨m,by rw [pairing]; grind⟩

/-- Loop restriction of the four ambient terms with the two boundary
contributions. Centrality identifies the two copies of each input. -/
def loop (π : GluingRecovery.Bulk) (ψ : Phase) (i : Fin 4) (d : G) : Phase :=
  fun a b c => π (emb i a) (emb i b) (emb i c) d -
    π (emb i a) (emb i b) d (emb i c) + π (emb i a) d (emb i b) (emb i c) -
    π d (emb i a) (emb i b) (emb i c) + ψ a b c - ψ a b c

theorem diagonal (ψ : Phase) (i : Fin 4) :
    loop GluingRecovery.zero ψ i tt = (fun _ _ _ => 0) ∧
    loop (half4 om) ψ i 0 = (fun _ _ _ => 0) ∧
    loop (half4 om) ψ i tt = GluingRecovery.beta := by
  have e (π : GluingRecovery.Bulk) (d : G) :
      loop π ψ i d = fun a b c => -GluingRecovery.slide π d i a b c := by
    funext a b c
    unfold loop GluingRecovery.slide
    grind
  rw [e,e,e]
  change _ ∧ (fun a b c => -GluingRecovery.slide GluingRecovery.twist 0 i a b c) = _ ∧
    (fun a b c => -GluingRecovery.slide GluingRecovery.twist tt i a b c) = _
  rw [GluingRecovery.response 0 (by unfold GluingRecovery.Central; decide) i,
      GluingRecovery.response tt (by unfold GluingRecovery.Central; decide) i,
      ite_eq_right (by decide : QuaternionFourClass.aa 0 ≠ 1),
      ite_eq_left (by decide : QuaternionFourClass.aa tt = 1)]
  refine ⟨?_,?_,?_⟩
  · funext a b c; unfold GluingRecovery.slide GluingRecovery.zero; grind
  · funext a b c; rfl
  · funext a b c; exact Rat.neg_neg _

theorem coordinates (ψ : Phase) (i : Fin 4) :
    value (loop GluingRecovery.zero ψ i tt) = 0 ∧
    (∃ z : Int, value (loop (half4 om) ψ i tt) = 4/8 + z) ∧
    ¬ Exact (loop (half4 om) ψ i tt) := by
  rw [(diagonal ψ i).1,(diagonal ψ i).2.2]
  exact ⟨by decide +kernel, ⟨0,by decide +kernel⟩,QuaternionClass.not_coboundary⟩

def Integral (q : Rat) := q.den = 1
theorem integral_iff (q : Rat) : Integral q ↔ ∃ m : Int, q = m := by
  constructor
  · intro h
    exact ⟨q.num, (Rat.ext (by rw [Rat.num_intCast]) (by rw [Rat.den_intCast];exact Eq.symm h)).symm⟩
  · rintro ⟨m,rfl⟩
    exact Rat.den_intCast m

-- Normalized bar certificate. Three bits per entry, first input most significant.
def gen8 (a b c : Q) : Nat :=
  (0xc60c0a67938000000240fc0a167b0a166b81e7f80000000d07740b63818b1e3983df4b08e96208aa0387c6ee800000092fe600000001c12382ace800000209adb7064f11800000072eea81bffd04260b8904020a3eb9808db5040608800000034e658dcf6982051f8b44fe08aa8188aa0387c6ec800000034e758a167b02011f824bc00a1669886ba3064f1180000000200c0cac3981f26b83a06980cbe60b25ed8182ee0000000000000000000000000000000000000000000000000000000 >>> (3*(64*a.val+8*b.val+c.val))) % 8

def gen (a b c : Q) : Rat := (gen8 a b c : Rat) / 8

theorem generator : Normal gen ∧ Closed gen ∧
    (∀ k : Fin 8, Integral (k.val * value gen) ↔ k = 0) := by
  refine ⟨?_,?_,?_⟩
  · unfold Normal; decide +kernel
  · have check : ∀ a b c d : Q, (gen8 b c d + gen8 a (mul b c) d + gen8 a b c) % 8 =
        (gen8 (mul a b) c d + gen8 a b (mul c d)) % 8 := by decide +kernel
    intro a b c d
    have w := check a b c d
    let p := gen8 b c d + gen8 a (mul b c) d + gen8 a b c
    let n := gen8 (mul a b) c d + gen8 a b (mul c d)
    refine ⟨(p : Int) / 8 - (n : Int) / 8, ?_⟩
    have e : (p : Int) - n = 8 * ((p : Int) / 8 - (n : Int) / 8) := by unfold p n; omega
    have e' := congrArg (fun z : Int => (z : Rat)) e
    simp only [cob3,gen]
    unfold p n at e'
    push_cast at e' ⊢
    grind
  · unfold Integral; decide +kernel

def difference (f : Phase) (k : Fin 8) : Phase :=
  fun a b c => f a b c - k.val * gen a b c

theorem labels (f : Phase) (hn : Normal f) (hf : Closed f) :
    ∃ k : Fin 8, Exact (difference f k) ∧ ∀ l, Exact (difference f l) → k = l := by
  obtain ⟨m,hm⟩ := eighths f hf
  have eq (k : Fin 8) : Exact (difference f k) ↔ ∃ z : Int, m - 13*k.val = 8*z := by
    have h₁ : Normal (difference f k) := by
      intro a b c e
      simp [difference,hn _ _ _ e,generator.1 _ _ _ e]; grind
    have h₂ : Closed (difference f k) := by
      intro a b c d
      obtain ⟨p,hp⟩ := hf a b c d
      obtain ⟨q,hq⟩ := generator.2.1 a b c d
      refine ⟨p-k.val*q,?_⟩
      simp only [cob3,difference] at *
      push_cast
      grind
    have lin : value (difference f k) = value f - k.val * value gen := by
      rw [pairing,pairing,pairing]
      suffices ∀ L : List (Int × Q × Q × Q),
          QuaternionClass.pair3 (difference f k) L =
          QuaternionClass.pair3 f L - k.val * QuaternionClass.pair3 gen L from this chain
      intro L
      induction L with
      | nil => simp [QuaternionClass.pair3]; grind
      | cons t L ih =>
        simp only [QuaternionClass.pair3,List.map_cons,List.sum_cons,difference] at ih ⊢
        grind
    rw [classification _ h₁ h₂,lin,show value gen = 13/8 by decide +kernel]
    apply exists_congr
    intro z
    rw [← Rat.intCast_inj (a := m - 13 * k.val)]
    push_cast
    grind
  let k : Fin 8 := ⟨(5*m % 8).toNat,by omega⟩
  refine ⟨k,(eq k).mpr ⟨(m-13*k.val)/8,?_⟩,?_⟩
  · rw [show k.val = (5*m % 8).toNat from rfl]; omega
  · intro l e
    obtain ⟨z,hz⟩ := (eq l).mp e
    apply Fin.ext
    rw [show k.val = (5*m % 8).toNat from rfl]
    omega

/-! ## Mixed graph intersections
The bar tables below give a choice of origin for each graph. All offsets
are taken in eighths. Slot 64a + 8b + c stores one bit for an origin.
The certificate checks each differential against the ambient cocycle.
-/
abbrev Graph := Fin 4
def mask (i : Graph) : Nat :=
  match i.val with
  | 0 => 0x0
  | 1 => 0x6010dcac0000f64ee2e808c07a00f65ee24468c0a600bacacccc76060000e626ec327e0262001ede8c424afabe00f0e4e288a2b66a000000000000000000
  | 2 => 0x5c025050104e00aafcaaeaf6da3a00560042c02010e4009c9212009c9212004e3cfcfab4da1a00c21c02aebcd41a00405c720cfa8018000000000000000000
  | _ => 0x285c000684807600080036302e301000ccaaf68afafa1a0018303e0018303e00b8205060729a4000f648f0fc1cb41a00086870a87ab072000000000000000000
def base (i : Graph) (a b c : Q) :=
  (mask i >>> (64*a.val+8*b.val+c.val)) % 2

theorem origins : ∀ i a b c d,
    (base i b c d + base i (mul a b) c d + base i a (mul b c) d +
     base i a b (mul c d) + base i a b c) % 2 =
    om (emb i a) (emb i b) (emb i c) (emb i d) := by decide +kernel

def axis (i j : Graph) : Q :=
  if i ^^^ j = 1 then 2 else if i ^^^ j = 2 then 1 else 3
def power (g : Q) (a : Fin 4) : Q :=
  if a = 0 then 0 else if a = 1 then g else if a = 2 then 4 else mul 4 g

theorem intersection : ∀ i j, i ≠ j →
    (∀ a b, mul (power (axis i j) a) (power (axis i j) b) = power (axis i j) (a+b)) ∧
    (∀ a b, power (axis i j) a = power (axis i j) b → a = b) ∧
    (∀ x y, emb i x = emb j y ↔ x = y ∧ ∃ a, x = power (axis i j) a) := by decide +kernel

-- At the identity mixed representative every ambient term vanishes.
-- Right minus left boundary, k the difference of their class labels modulo 8.
abbrev Table := Fin 4 → Fin 4 → Fin 4 → Int
def overlap (i j : Graph) (t : Fin 2) (k : Fin 8) : Table := fun a b c =>
  let p := power (axis i j)
  4*(t.val : Int)*((base j (p a) (p b) (p c) : Int) - base i (p a) (p b) (p c)) +
    k.val * (gen8 (p a) (p b) (p c) : Int)
def cycle (F : Table) :=
  F 1 0 1 + F 1 1 1 + F 1 2 1 + F 1 3 1

theorem residue : ∀ i j, i ≠ j → ∀ t k,
    cycle (overlap i j t k) % 8 = (4*(t.val : Int) + 6*k.val) % 8 := by decide +kernel

def Full (F : Table) := ∃ η : Fin 4 → Fin 4 → Rat, ∀ a b c,
  ∃ z : Int, (F a b c : Rat) / 8 - δ2 (· + ·) (fun _ => 1) η a b c = z

def primitive (F : Table) (a b : Fin 4) : Int :=
  if b = 0 then 0 else if b = 1 then F a 0 1 else if b = 2 then F a 0 1 + F a 1 1
  else F a 0 1 + F a 1 1 + F a 2 1
def gap (F : Table) (a b c : Fin 4) :=
  F a b c - (primitive F b c - primitive F (a+b) c + primitive F a (b+c) - primitive F a b)

private theorem solves : ∀ i j, i ≠ j → ∀ t : Fin 2, ∀ k : Fin 8,
    k.val % 4 = 2*t.val → ∀ a b c, gap (overlap i j t k) a b c % 8 = 0 := by
  decide +kernel

theorem full_iff (i j : Graph) (ne : i ≠ j) (t : Fin 2) (k : Fin 8) :
    Full (overlap i j t k) ↔ k.val % 4 = 2*t.val := by
  let F := overlap i j t k
  constructor
  · rintro ⟨η,h⟩
    obtain ⟨p,hp⟩ := h 1 0 1
    obtain ⟨q,hq⟩ := h 1 1 1
    obtain ⟨r,hr⟩ := h 1 2 1
    obtain ⟨s,hs⟩ := h 1 3 1
    have z : cycle F = 8*(p+q+r+s) := by
      apply Rat.intCast_inj.mp
      simp only [δ2,cycle,F,show (1:Fin 4)+0 = 1 by rfl,show (0:Fin 4)+1 = 1 by rfl,
        show (1:Fin 4)+1 = 2 by rfl,show (1:Fin 4)+2 = 3 by rfl,show (2:Fin 4)+1 = 3 by rfl,
        show (1:Fin 4)+3 = 0 by rfl,show (3:Fin 4)+1 = 0 by rfl] at hp hq hr hs ⊢
      push_cast at hp hq hr hs ⊢
      grind
    have w := residue i j ne t k
    unfold F at z
    omega
  · intro ok
    refine ⟨fun a b => (primitive F a b : Rat)/8,fun a b c => ⟨gap F a b c / 8,?_⟩⟩
    have g : gap F a b c % 8 = 0 := solves i j ne t k ok a b c
    have e : gap F a b c = 8*(gap F a b c / 8) := by omega
    have u := congrArg (fun z : Int => (z : Rat)) e
    simp only [δ2,gap,F] at u ⊢
    push_cast at u ⊢
    grind

abbrev Choices := Fin 8 × Fin 8 × Fin 8
def triples (A B C : List (Fin 8)) : List Choices :=
  A.flatMap fun a => B.flatMap fun b => C.map fun c => (a,b,c)

private theorem permute {α β : Type} (L : List α) (f g : α → List β)
    (h : ∀ a, (f a).Perm (g a)) : (L.flatMap f).Perm (L.flatMap g) := by
  induction L with
  | nil => exact .nil
  | cons a L ih =>
    simp only [List.flatMap_cons]
    exact (h a).append ih

def ok (t : Fin 2) (a b : Fin 8) := (b-a).val % 4 == 2*t.val
def test (t : Fin 2) (u : Choices) :=
  ok t u.1 u.2.1 && ok t u.2.1 u.2.2 && ok t u.1 u.2.2
def allLabels := List.finRange 8

theorem joint (i j k : Graph) (ij : i ≠ j) (jk : j ≠ k) (ik : i ≠ k)
    (A B C : List (Fin 8)) (a : A.Perm allLabels) (b : B.Perm allLabels)
    (c : C.Perm allLabels) (t : Fin 2) :
    (∀ u : Choices, test t u = true ↔
      Full (overlap i j t (u.2.1-u.1)) ∧ Full (overlap j k t (u.2.2-u.2.1)) ∧
      Full (overlap i k t (u.2.2-u.1))) ∧
    ((triples A B C).filter (test t)).length = (if t = 0 then 32 else 0) ∧
    ((triples A B C).filter (fun u => ok t u.1 u.2.1 && ok t u.2.1 u.2.2)).length = 32 := by
  have p : (triples A B C).Perm (triples allLabels allLabels allLabels) := by
    unfold triples
    apply (a.flatMap_right _).trans
    apply permute
    intro x
    apply (b.flatMap_right _).trans
    apply permute
    intro y
    exact c.map _
  refine ⟨?_,?_,?_⟩
  · intro u
    simp [test,ok,full_iff i j ij,full_iff j k jk,full_iff i k ik,and_assoc]
  · rw [(p.filter _).length_eq]
    revert t; decide +kernel
  · rw [(p.filter _).length_eq]
    revert t; decide +kernel

/-- The standard generator is an admissible, nonexact normalized cocycle. -/
theorem generator_witness : Normal gen ∧ Closed gen ∧ ¬ Exact gen := by
  refine ⟨generator.1,generator.2.1,?_⟩
  intro e
  have h := (integral_iff _).mpr ((classification gen generator.1 generator.2.1).mp e)
  have bad : ¬ Integral (value gen) := by unfold Integral; decide +kernel
  exact bad h

end ObeliskV6.Bridges.CosetLoops
