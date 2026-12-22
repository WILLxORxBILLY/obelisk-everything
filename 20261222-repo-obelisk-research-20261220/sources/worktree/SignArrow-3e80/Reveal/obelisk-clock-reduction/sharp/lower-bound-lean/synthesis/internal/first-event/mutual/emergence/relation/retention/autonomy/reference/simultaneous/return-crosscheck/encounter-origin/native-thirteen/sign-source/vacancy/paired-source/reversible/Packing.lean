import Monitor
open Monitor Matrix
open scoped MatrixOrder ComplexOrder
namespace Packing
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 3200000
open CommonOnly
abbrev J := Fin 11
def both (i : J) : J × J := match i.val with
  | 0 => (1,2) | 1 => (4,3) | 2 => (7,4) | 3 => (2,5)
  | 4 => (5,6) | 5 => (0,7) | 6 => (3,0) | 7 => (6,1)
  | 8 => (1,9) | 9 => (10,4) | _ => (6,1)
def go (i : J) (b : Bool) := if b then (both i).2 else (both i).1
def read (i : I) : J :=
  if i=0 then 8 else if i=2 then 9 else if i=4 then 10 else
  ⟨(FirstVisit.C (rep i)).val, Nat.lt_trans (Fin.isLt _) (by decide)⟩
def label (w : W) := read (idx w)
theorem moves (w : W) (b : Bool) : label (w++[b])=go (label w) b := by
  rw [label,splits]
  exact (by decide +kernel : ∀ i : I, ∀ a : Bool, read (run i [a])=go (read i) a) _ _
def code (i : J) : Nat × Bool :=
  if i=8 then (0,false) else if i=9 then (2,false) else if i=10 then (7,false) else (i.val,true)
theorem observable (s : Native.Seed) (w : W) :
    code (label w)=((FirstVisit.C w).val, PairedDevice.observed s w) ∧ Function.Injective code := by
  rw [(PairedDevice.complete s).1,Paired.mechanical,Vacancy.productRep]
  exact ⟨(by decide +kernel : ∀ i : I, code (read i)=((FirstVisit.C (rep i)).val,Vacancy.lamp 1 i)) _,
    fun {i j} => (by decide +kernel : ∀ a b, code a=code b → a=b) i j⟩

def next (v : J → ℕ) (j : J) : ℕ := match j.val with
  | 0 => v 6 | 1 => v 0+v 8 | 2 => v 3 | 3 => v 1
  | 4 => v 2+v 9 | 5 => v 4 | 6 => v 7+v 10 | 7 => v 5
  | 8 => 1 | 9 => v 8 | _ => v 9
def slots : ℕ → J → ℕ
  | 0 => fun i => if i=8 then 1 else 0
  | n+1 => next (slots n)
theorem total (n : ℕ) : ∑ i, slots (n+1) i = 3*(n+1) := by
  have hop (v : J → ℕ) : (∑ i, next v i)=(∑ i, v i)+v 8+v 9+1 := by
    simp only [Fin.sum_univ_succ]
    change v 6+(v 0+v 8+(v 3+(v 1+(v 2+v 9+(v 4+(v 7+v 10+(v 5+(1+(v 8+(v 9+0)))))))))) =
      v 0+(v 1+(v 2+(v 3+(v 4+(v 5+(v 6+(v 7+(v 8+(v 9+(v 10+0))))))))))+v 8+v 9+1
    omega
  induction n with
  | zero => rw [slots,hop];simp [slots]
  | succ n ih =>
    have a : slots (n+1) 8=1 := rfl
    have b : slots (n+1) 9=1 := by cases n <;> rfl
    rw [slots,hop,ih,a,b];omega

variable {d : ℕ}
structure Run (d : ℕ) where
  cap : J → Op d
  pos : ∀ i, 0 ≤ cap i
  bound : (∑ i, cap i) ≤ 1
  jump : J → Bool → Op d →ₗ[ℝ] Op d
  inc : ∀ j b, Monotone (jump j b)
  one : ∀ j b, jump j b 1 ≤ cap j
  post : W → Op d
  init : post [] ≤ cap 8
  step : ∀ w b, post (w++[b])=jump (label (w++[b])) b (post w)

def Claim (t : Run d) (p : ℝ) (n : ℕ) (i : J) :=
  ∀ f : Op d →ₗ[ℝ] ℝ, Monotone f →
    (∀ w, w.length ≤ n → label w=i → p ≤ f (t.post w)) →
    (slots n i : ℝ)*p ≤ f (t.cap i)
variable (t : Run d) (p : ℝ)
theorem cap_sum (i j : J) (h : i≠j) : t.cap i+t.cap j ≤ 1 := by
  have a : ({i,j} : Finset J) ⊆ Finset.univ := Finset.subset_univ _
  have e := Finset.sum_le_sum_of_subset_of_nonneg (f:=t.cap) a (fun k _ _ => t.pos k)
  simpa [h] using e.trans t.bound
theorem all (n : ℕ) (i : J) : Claim t p n i := by
  induction n generalizing i with
  | zero =>
    intro f hf g
    by_cases a : i=8
    · subst i
      simpa [slots] using (g [] (by simp) rfl).trans (hf t.init)
    · have m := hf (t.pos i)
      simpa [slots,a] using m
  | succ n ih =>
    intro f hf g
    have low (j : J) (b : Bool) (u : go j b=i) :
        (slots n j : ℝ)*p ≤ f (t.jump i b (t.cap j)) := by
      apply ih j (f.comp (t.jump i b)) (hf.comp (t.inc i b))
      intro w l e
      have x : label (w++[b])=i := by rw [moves,e,u]
      have z := g (w++[b]) (by simpa using l) x
      rw [t.step,x] at z
      exact z
    have single (j : J) (b : Bool) (u : go j b=i) (c : slots (n+1) i=slots n j) :
        (slots (n+1) i : ℝ)*p ≤ f (t.cap i) := by
      rw [c]
      have h := (Finset.single_le_sum (f:=t.cap) (fun j _ => t.pos j) (Finset.mem_univ j)).trans t.bound
      exact (low j b u).trans (hf (((t.inc i b) h).trans (t.one i b)))
    have pair (j k : J) (b : Bool) (a : j≠k) (u : go j b=i) (v : go k b=i)
        (c : slots (n+1) i=slots n j+slots n k) : (slots (n+1) i : ℝ)*p ≤ f (t.cap i) := by
      rw [c,Nat.cast_add,add_mul]
      apply (add_le_add (low j b u) (low k b v)).trans
      rw [← map_add,← map_add]
      exact hf (((t.inc i b) (cap_sum t j k a)).trans (t.one i b))
    have start (e : i=8) : (slots (n+1) i : ℝ)*p ≤ f (t.cap i) := by
      subst i
      change ((1 : ℕ) : ℝ)*p ≤ _
      simpa using (g [] (by simp) rfl).trans (hf t.init)
    have cases11 : ∀ j : J, j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 ∨ j=6 ∨ j=7 ∨ j=8 ∨ j=9 ∨ j=10 := by decide
    rcases cases11 i with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · exact single 6 true rfl rfl
    · exact pair 0 8 false (by decide) rfl rfl rfl
    · exact single 3 false rfl rfl
    · exact single 1 true rfl rfl
    · exact pair 2 9 true (by decide) rfl rfl rfl
    · exact single 4 false rfl rfl
    · exact pair 7 10 false (by decide) rfl rfl rfl
    · exact single 5 true rfl rfl
    · exact start rfl
    · exact single 8 true rfl rfl
    · exact single 9 false rfl rfl

def weight : Op d →ₗ[ℝ] ℝ :=
  Complex.reLm.comp (Matrix.traceLinearMap (Fin d) ℝ ℂ)
theorem throughout (n : ℕ) (h : ∀ w : W, w.length≤n+1 → p ≤ mass (t.post w)) :
    (3 * ((n : ℝ)+1))*p ≤ d := by
  have k (i : J) := all t p (n+1) i weight (fun _ _ a => trMono a) (fun w l _ => h w l)
  have r := Finset.sum_le_sum (s:=Finset.univ) (fun i _ => k i)
  rw [← Finset.sum_mul, ← Nat.cast_sum, total, ← map_sum] at r
  push_cast at r
  apply r.trans
  exact (trMono t.bound).trans_eq trOne
theorem numerical (h : ∀ w : W, w.length≤32512 → 1-127/16384 ≤ mass (t.post w)) :
    96780 ≤ d := by
  have z := throughout t (1-127/16384) 32511 h
  by_contra bad
  have b : (d:ℝ) ≤ 96779 := by exact_mod_cast (show d ≤ 96779 by omega)
  norm_num at z
  linarith
end
end Packing
#print axioms Packing.moves
#print axioms Packing.observable
#print axioms Packing.total
#print axioms Packing.cap_sum
#print axioms Packing.all
#print axioms Packing.throughout
#print axioms Packing.numerical
