import Collapse
import Mathlib.Algebra.Polynomial.Roots
open Polynomial Finset
namespace Poly
noncomputable section
abbrev Plan := List ℤ → ℤ[X]
abbrev EndVal := List ℤ → ℤ
def split (f : ℤ[X]) := f.eval 0 + f.eval 1

def loss (F : EndVal) (q d : ℕ) (g : Plan) : ℕ → List ℤ → ℤ → ℕ
  | 0, p, c => if c = F p then 0 else 1
  | n+1, p, c =>
    if (g p).natDegree ≤ d ∧ split (g p) = c then
      ∑ i : Fin q, loss F q d g n (i.val :: p) ((g p).eval (i.val : ℤ))
    else q^(n+1)

def Honest (F : EndVal) (d : ℕ) (h : Plan) : ℕ → List ℤ → ℤ → Prop
  | 0, p, c => c = F p
  | n+1, p, c => (h p).natDegree ≤ d ∧ split (h p) = c ∧
      ∀ z : ℤ, Honest F d h n (z :: p) ((h p).eval z)

variable {F : EndVal} {q d n : ℕ} {h : Plan} {p : List ℤ} {c : ℤ}

theorem complete (ok : Honest F d h n p c) (s : ℕ) :
    loss F s d h n p c = 0 := by
  induction n generalizing p c with
  | zero => simp [loss, show c = F p from ok]
  | succ n ih =>
    rw [Honest] at ok
    rw [loss, ite_eq_left ⟨ok.1,ok.2.1⟩]
    exact sum_eq_zero fun i _ => ih (ok.2.2 i.val)

theorem misses (f g : ℤ[X]) (hf : f.natDegree ≤ d) (hg : g.natDegree ≤ d)
    (ne : f ≠ g) (s : ℕ) :
    s - d ≤ #{i : Fin s | f.eval (i.val : ℤ) ≠ g.eval (i.val : ℤ)} := by
  let P := fun i : Fin s => f.eval (i.val : ℤ) = g.eval (i.val : ℤ)
  have e : #(univ.filter P) ≤ (f-g).roots.toFinset.card := by
    apply card_le_card_of_injOn (fun i : Fin s => (i.val : ℤ))
    · intro i hi
      change (i.val : ℤ) ∈ (f-g).roots.toFinset
      rw [Multiset.mem_toFinset, mem_roots (sub_ne_zero.mpr ne)]
      exact show (f-g).eval (i.val : ℤ) = 0 by
        rw [eval_sub, sub_eq_zero]
        exact (mem_filter.mp hi).2
    · intro i _ j _ hij
      exact Fin.ext (Int.ofNat_inj.mp hij)
  have b := e.trans (Multiset.toFinset_card_le _ |>.trans
    ((card_roots' _).trans ((natDegree_sub_le f g).trans (max_le hf hg))))
  have a := card_filter_add_card_filter_not (s := univ) P
  rw [card_univ,Fintype.card_fin] at a
  change s - d ≤ #(univ.filter fun i => ¬ P i)
  omega

theorem sound (ok : Honest F d h n p c) (g : Plan) (x : ℤ) (bad : x ≠ c) :
    (q-d)^n ≤ loss F q d g n p x := by
  induction n generalizing p c x with
  | zero => simp [loss, show c = F p from ok] at bad ⊢; simp [bad]
  | succ n ih =>
    rw [Honest] at ok
    rw [loss]
    split_ifs with a
    · have ne : g p ≠ h p := fun e => bad (a.2.symm.trans ((congrArg split e).trans ok.2.1))
      let S := univ.filter fun i : Fin q => (g p).eval (i.val : ℤ) ≠ (h p).eval (i.val : ℤ)
      rw [pow_succ']
      calc
        _ ≤ S.card * (q-d)^n := Nat.mul_le_mul_right _ (misses _ _ a.1 ok.1 ne q)
        _ = ∑ _i ∈ S, (q-d)^n := by rw [sum_const, smul_eq_mul]
        _ ≤ ∑ i ∈ S, loss F q d g n (i.val :: p) ((g p).eval (i.val : ℤ)) :=
          sum_le_sum fun i hi => ih (ok.2.2 _) _ (mem_filter.mp hi).2
        _ ≤ _ := sum_le_sum_of_subset_of_nonneg (subset_univ _) (by intros; omega)
    · exact Nat.pow_le_pow_left (Nat.sub_le _ _) _

theorem exactGame (ok : Honest F d h n p c) (hq : d < q) (x : ℤ) :
    (∃ g, loss F q d g n p x = 0) ↔ x = c := by
  constructor
  · rintro ⟨g,hg⟩
    by_contra b
    exact (Nat.ne_of_gt (pow_pos (Nat.sub_pos_of_lt hq) n))
      (Nat.eq_zero_of_le_zero ((sound ok g x b).trans_eq hg))
  · rintro rfl
    exact ⟨h,complete ok q⟩

#print axioms complete
#print axioms sound
#print axioms exactGame

def cube (F : EndVal) : ℕ → List ℤ → ℤ
  | 0,p => F p
  | r+1,p => cube F r (0::p) + cube F r (1::p)

-- The only degree hypothesis concerns the terminal function, on arbitrary integer inputs.
def Sections (F : EndVal) (d : ℕ) :=
  ∀ u p : List ℤ, ∃ f : ℤ[X], f.natDegree ≤ d ∧ ∀ z, f.eval z = F (u ++ z::p)

lemma partialSum (hs : Sections F d) (r : ℕ) (u p : List ℤ) :
    ∃ f : ℤ[X], f.natDegree ≤ d ∧ ∀ z, f.eval z = cube F r (u ++ z::p) := by
  induction r generalizing u with
  | zero => exact hs u p
  | succ r ih =>
    obtain ⟨f,hf,ef⟩ := ih (0::u)
    obtain ⟨g,hg,eg⟩ := ih (1::u)
    exact ⟨f+g,(natDegree_add_le _ _).trans (max_le hf hg),fun z => by
      rw [eval_add,ef,eg]; rfl⟩

theorem strategy (hs : Sections F d) (r : ℕ) :
    ∃ h, Honest F d h r [] (cube F r []) := by
  choose f deg val using fun p : List ℤ => partialSum hs (r-p.length-1) [] p
  refine ⟨f,?_⟩
  suffices ∀ t p, t + List.length p = r → Honest F d f t p (cube F t p) from
    this r [] rfl
  intro t
  induction t with
  | zero => intros; rfl
  | succ t ih =>
    intro p hp
    have e : ∀ z, (f p).eval z = cube F t (z::p) := by
      simpa only [List.nil_append,show r-p.length-1 = t by omega] using val p
    rw [Honest]
    refine ⟨deg p,by rw [split,e,e]; rfl,fun z => ?_⟩
    rw [e]
    exact ih _ (by simp only [List.length_cons]; omega)

open Collapse
variable {I : Type} [Fintype I] [DecidableEq I]
def Pass (r q d k L : ℕ) (A : (I → ℕ) → EndVal) :=
  ∃ a : I → ℕ, 0 < ∑ i, a i ∧ (∑ i, a i) ≤ (2*k+1)*Fintype.card I ∧
    ∃ x : ℤ, k^L * x.natAbs ≤ (∑ i, a i)^L ∧ ∃ g, loss (A a) q d g r [] x = 0

theorem paired (B : I → I → Bool) (A : (I → ℕ) → EndVal) (r k : ℕ)
    (deg : ∀ a, Sections (A a) d)
    (encoding : ∀ a, cube (A a) r [] = words B a (lengthAt n) [])
    (hq : d < q) : Pass r q d k (lengthAt n) A ↔ Test B n k := by
  unfold Pass Test
  refine exists_congr fun a => and_congr_right fun _ => and_congr_right fun _ => ?_
  obtain ⟨f,hf⟩ := strategy (deg a) r
  simp only [exactGame hf hq, encoding, count, exists_eq_right]
#print axioms paired

-- Exact attainment for a fixed degree-d error polynomial, cleared of denominators.
def cheat (b : ℤ[X]) (r : ℕ) (u : List ℤ) : ℤ[X] :=
  C ((split b)^(r-u.length-1) * (u.map (fun z => b.eval z)).prod) * b

theorem attain (b : ℤ[X]) (db : b.natDegree ≤ d)
    (roots : #{i : Fin q | b.eval (i.val : ℤ) = 0} = d)
    (r : ℕ) (u : List ℤ) (hu : n+u.length = r) :
    loss (fun _ => 0) q d (cheat b r) n u
      (split b ^ n * (u.map (fun z => b.eval z)).prod) =
      if (u.map (fun z => b.eval z)).prod = 0 then 0 else (q-d)^n := by
  induction n generalizing u with
  | zero => simp [loss]
  | succ n ih =>
    have e : r-u.length-1 = n := by omega
    have step (z : ℤ) : (cheat b r u).eval z =
        split b ^ n * ((z::u).map (fun y => b.eval y)).prod := by
      simp only [cheat,e,eval_mul,eval_C,List.map_cons,List.prod_cons]
      ring
    have de : (cheat b r u).natDegree ≤ d := by
      unfold cheat
      exact (natDegree_mul_le.trans (by rw [natDegree_C,zero_add]; exact db))
    have sp : split (cheat b r u) = split b ^ (n+1) * (u.map (fun z => b.eval z)).prod := by
      rw [split, step, step, pow_succ]
      simp only [List.map_cons,List.prod_cons,split]
      ring
    rw [loss,ite_eq_left ⟨de,sp⟩]
    simp_rw [step,fun z : ℤ => ih (z::u) (by simp only [List.length_cons]; omega),
      List.map_cons,List.prod_cons]
    by_cases h0 : (u.map (fun z => b.eval z)).prod = 0
    · simp [h0]
    · simp only [mul_eq_zero,h0,or_false,ite_false]
      have a := card_filter_add_card_filter_not (s := univ)
        (fun i : Fin q => b.eval (i.val : ℤ) = 0)
      rw [roots,card_univ,Fintype.card_fin] at a
      have cnt : #{i : Fin q | ¬ b.eval (i.val : ℤ) = 0} = q-d := by omega
      simp_rw [← ite_not (b.eval _ = 0)]
      rw [← sum_filter,sum_const, cnt,smul_eq_mul,pow_succ']

theorem powerGap (t : ℕ) :
    (2:ℝ)^t * (((5+2*Real.sqrt 5)/25)^2)^(5*t) < ((1:ℝ)/5)^(5*t) ∨ t = 0 := by
  by_cases h0 : t = 0
  · exact Or.inr h0
  left
  rw [pow_mul,pow_mul,← mul_pow]
  apply pow_lt_pow_left₀ _ (by positivity) h0
  have z : Real.sqrt 5 < 9/4 := by
    nlinarith [Real.sq_sqrt (show (0:ℝ) ≤ 5 by norm_num)]
  calc
    _ ≤ 2 * (((5+2*(9/4:ℝ))/25)^2)^5 := by gcongr
    _ < _ := by norm_num
#print axioms attain
#print axioms powerGap
end
end Poly

namespace Poly
noncomputable section

def coord : ℕ → EndVal
  | _, [] => 0
  | 0, z::_ => z
  | i+1, _::p => coord i p

theorem variableSection (i : ℕ) : Sections (coord i) 1 := by
  intro u
  induction u generalizing i with
  | nil =>
    intro p
    cases i with
    | zero => exact ⟨X,by simp,fun z => by simp [coord]⟩
    | succ i => exact ⟨C (coord i p),by simp,fun z => by simp [coord]⟩
  | cons a u ih =>
    intro p
    cases i with
    | zero => exact ⟨C a,by simp,fun z => by simp [coord]⟩
    | succ i => exact ih i p

inductive Expr where
  | atom (i : ℕ)
  | lit (v : ℤ)
  | plus (x y : Expr)
  | times (x y : Expr)
open Expr

def val : Expr → EndVal
  | atom i => coord i
  | lit v => fun _ => v
  | plus x y => fun p => val x p + val y p
  | times x y => fun p => val x p * val y p

def deg : Expr → ℕ
  | atom _ => 1
  | lit _ => 0
  | plus x y => max (deg x) (deg y)
  | times x y => deg x + deg y

theorem sections (a : Expr) : Sections (val a) (deg a) := by
  induction a with
  | atom i => exact variableSection i
  | lit v => exact fun _ _ => ⟨C v,by simp [deg],fun z => by simp [val]⟩
  | plus x y hx hy =>
    intro u p
    obtain ⟨f,hf,ef⟩ := hx u p
    obtain ⟨g,hg,eg⟩ := hy u p
    exact ⟨f+g,(natDegree_add_le _ _).trans (max_le_max hf hg),fun z => by
      rw [eval_add,ef,eg]; rfl⟩
  | times x y hx hy =>
    intro u p
    obtain ⟨f,hf,ef⟩ := hx u p
    obtain ⟨g,hg,eg⟩ := hy u p
    exact ⟨f*g,natDegree_mul_le.trans (Nat.add_le_add hf hg),fun z => by
      rw [eval_mul,ef,eg]; rfl⟩

structure Graph where
  parts : List (List (ℕ × ℤ))
  edges : List (ℕ × ℕ)

def Graph.expr (G : Graph) :=
  ((G.parts.map fun P => (P.map fun v => times (lit v.2) (atom v.1)).foldr plus (lit 0)) ++
    (G.edges.map fun e => plus (lit 1) (times (lit (-1)) (times (atom e.1) (atom e.2)))))
    |>.foldr times (lit 1)

theorem graphExact (G : Graph) (r q : ℕ) (hq : deg G.expr < q) (x : ℤ) :
    (∃ g, loss (val G.expr) q (deg G.expr) g r [] x = 0) ↔
       x = cube (val G.expr) r [] := by
  obtain ⟨_,ok⟩ := strategy (sections G.expr) r
  exact exactGame ok hq x

open Collapse
theorem collapseGame {J : ℕ → Type} [∀ r, Fintype (J r)] [∀ r, DecidableEq (J r)]
    {D : ℕ → Type} [∀ r, CStarAlgebra (D r)] [∀ r, Nontrivial (D r)]
    [∀ r, PartialOrder (D r)] [∀ r, StarOrderedRing (D r)]
    (B : ∀ r, J r → J r → Bool) (U : ∀ r, System (B r) (D r))
    (n R d q : ℕ → ℕ) (size : ∀ r, Fintype.card (J r) ≤ lengthAt (n r))
    (G : ∀ r, (J r → ℕ) → Graph)
    (budget : ∀ r a, deg (G r a).expr ≤ d r) (large : ∀ r, d r < q r)
    (encode : ∀ r a, cube (val (G r a).expr) (R r) [] = words (B r) a (lengthAt (n r)) []) :
    (∀ k : ℕ, 0 < k → ∃ N : ℕ, ∀ r ≥ N, Spectral (U r) k) ↔
    (∀ k : ℕ, 0 < k → ∃ N : ℕ, ∀ r ≥ N,
      Pass (R r) (q r) (d r) k (lengthAt (n r)) (fun a => val (G r a).expr)) := by
  have e (r k : ℕ) := paired (n := n r) (B r) (fun a => val (G r a).expr) (R r) k
    (fun a u p => by
      obtain ⟨f,hf,ef⟩ := sections (G r a).expr u p
      exact ⟨f,hf.trans (budget r a),ef⟩) (encode r) (large r)
  simp only [e]
  exact collapse_iff B U n size
#print axioms graphExact
#print axioms collapseGame
end
end Poly

namespace Poly
theorem sharp {d q : ℕ} (hd : 0 < d) (hq : d < q) (r : ℕ) :
    ∃ x : ℤ, x ≠ 0 ∧ ∃ g, loss (fun _ => 0) q d g r [] x = (q-d)^r := by
  let z : Fin q := ⟨0, by omega⟩
  let one : Fin q := ⟨1, by omega⟩
  let T := (univ.erase z).erase one
  have onem : one ∈ univ.erase z := by simp [one,z,Fin.ext_iff]
  have tc : T.card = q-1-1 := by
    rw [show T = (univ.erase z).erase one from rfl,card_erase_of_mem onem,card_erase_of_mem (mem_univ _),
      card_univ,Fintype.card_fin]
  obtain ⟨U,sub,cu⟩ := exists_subset_card_eq (s := T) (n := d-1) (by omega)
  let S := insert one U
  have cs : S.card = d := by
    have h : one ∉ U := fun h => (mem_erase.mp (sub h)).1 rfl
    rw [show S = insert one U from rfl,card_insert_of_notMem h,cu]
    omega
  have nz : z ∉ S := by
    intro a
    rcases mem_insert.mp a with a|a
    · simp [z,one,Fin.ext_iff] at a
    · exact (mem_erase.mp (mem_erase.mp (sub a)).2).1 rfl
  let b : ℤ[X] := ∏ i ∈ S, (X - C (i.val : ℤ))
  have db : b.natDegree ≤ d := by
    unfold b
    refine le_trans (natDegree_prod_le _ _) ?_
    simp only [natDegree_X_sub_C]; simp [cs]
  have ev (i : Fin q) : b.eval (i.val : ℤ) = 0 ↔ i ∈ S := by
    simp only [b,eval_prod,eval_sub,eval_X,eval_C,prod_eq_zero_iff,sub_eq_zero,
      Int.ofNat_inj,Fin.val_inj]
    simp
  have roots : #{i : Fin q | b.eval (i.val : ℤ) = 0} = d := by
    simp_rw [ev]
    simpa using cs
  have h1 : b.eval 1 = 0 := (ev one).mpr (mem_insert_self _ _)
  have h0 : b.eval 0 ≠ 0 := fun h => nz ((ev z).mp h)
  have nn : split b ≠ 0 := by rwa [split,h1,add_zero]
  exact ⟨_,pow_ne_zero r nn,cheat b r,by simpa using attain b db roots r [] (n := r) rfl⟩
#print axioms sharp
end Poly
