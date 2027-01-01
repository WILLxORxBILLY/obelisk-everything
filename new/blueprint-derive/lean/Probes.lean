import Calibration

namespace Calibrate

-- Pure fixed operands are XOR trees of the unknown installed axes and constants.
inductive Expr
  | const : V → Expr
  | axis : Axis → Expr
  | other : Expr → Expr → Expr

def eval : Expr → Key → V
  | .const c,_ => c
  | .axis i,x => actor i x
  | .other u v,x => eval u x ^^^ eval v x

def read (u v : Expr) (x : Key) := B (eval u x) (eval v x)

def affineBit (b : Key → Bool) :=
  ∀ i j k l : Key, i ^^^ j = k ^^^ l → (b i ^^ b j) = (b k ^^ b l)

-- Away from the twelve possibilities the extension need not equal the raw pairing.
def extendsOnBank (b : Key → Bool) :=
  ∃ f : Key → Bool, affineBit f ∧ ∀ x ∈ cases12, f x = b x

theorem sumLift {f g} (a : extendsOnBank f) (b : extendsOnBank g) :
    extendsOnBank (fun x => f x ^^ g x) := by
  obtain ⟨u,lin,h⟩ := a
  obtain ⟨v,add,q⟩ := b
  refine ⟨fun x => u x ^^ v x,?_,fun x hx => by simp only [h x hx,q x hx]⟩
  have ab : ∀ a b c d : Bool, ((a ^^ b) ^^ (c ^^ d)) = ((a ^^ c) ^^ (b ^^ d)) := by decide
  intro i j k l eq
  rw [ab,lin i j k l eq,add i j k l eq,ab]

-- The bilinear term between two linear combinations of axes is constant on
-- all installed cases, since the abstract five-axis form is fixed.
theorem raw (u v : Expr) : extendsOnBank (read u v) := by
  induction u with
  | other a b ih jh =>
    have eq : read (.other a b) v = fun x => read a v x ^^ read b v x :=
      funext fun _ => (bilinear _ _ _ _).1
    rw [eq]
    exact sumLift ih jh
  | const c =>
    induction v with
    | other a b ih jh =>
      have eq : read (.const c) (.other a b) = fun x => read (.const c) a x ^^ read (.const c) b x :=
        funext fun _ => (bilinear _ _ _ _).2
      rw [eq]
      exact sumLift ih jh
    | const d => exact ⟨fun _ => B c d,fun _ _ _ _ _ => rfl,fun _ _ => rfl⟩
    | axis j =>
      refine ⟨fun x => B c (actor j x),?_,fun _ _ => rfl⟩
      intro a b d e eq
      unfold B
      rw [← (bilinear _ _ _ _).2,← (bilinear _ _ _ _).2,coordinates j a b d e eq]
  | axis i =>
    induction v with
    | other a b ih jh =>
      have eq : read (.axis i) (.other a b) = fun x => read (.axis i) a x ^^ read (.axis i) b x :=
        funext fun _ => (bilinear _ _ _ _).2
      rw [eq]
      exact sumLift ih jh
    | const d =>
      refine ⟨fun x => B (actor i x) d,?_,fun _ _ => rfl⟩
      intro a b c e eq
      unfold B
      rw [← (bilinear _ _ _ _).1,← (bilinear _ _ _ _).1,coordinates i a b c e eq]
    | axis j =>
      exact ⟨fun _ => decide (i ≠ j),fun _ _ _ _ _ => rfl,
        fun x hx => (fixedPairs x hx i j).symm⟩

-- Any binary observation family admitting affine extensions on the chart needs
-- five bits. To see why, injectivity on actual rosters forces injectivity on
-- the entire 5-bit difference space. This implication is about fixed probes.
theorem spreads {n : Nat} (f : Fin n → Key → Bool) (lin : ∀ i, affineBit (f i))
    (ok : ∀ x ∈ cases12, ∀ y ∈ cases12, (∀ i, f i x = f i y) → x = y)
    (u v : Key) (same : ∀ i, f i u = f i v) : u = v := by
  obtain ⟨x,hx,y,hy,eq⟩ := dense (u ^^^ v)
  have identical : ∀ i, f i x = f i y := by
    intro i
    have bit := lin i u v x y eq
    rw [same i, Bool.xor_self] at bit
    exact (show ∀ p q : Bool, false = (p ^^ q) → p = q from by decide) _ _ bit
  rw [ok x hx y hy identical,BitVec.xor_self] at eq
  exact BitVec.xor_eq_zero_iff.mp eq

private def pack {n} (f : Fin n → Bool) : BitVec n :=
  (BitVec.ofBoolListLE (List.ofFn f)).cast (by simp)

private theorem packed {n} (f : Fin n → Bool) (i : Fin n) :
    (pack f).getLsbD i.val = f i := by
  simp [pack]
  rw [← BitVec.getLsbD_eq_getElem,BitVec.getLsbD_ofBoolListLE]
  simp [List.getD]

private theorem price {n} (xs : List Key) (unique : xs.Nodup)
    (f : Fin n → Key → Bool)
    (ok : ∀ x ∈ xs, ∀ y ∈ xs, (∀ i, f i x = f i y) → x = y) : xs.length ≤ 2^n := by
  let enc := fun x => pack (fun i => f i x)
  have valid : (xs.map (fun x => (enc x).toFin)).Nodup := by
    rw [List.Nodup,List.pairwise_map]
    apply List.Pairwise.imp_of_mem _ unique
    intro a b ha hb neq eq
    apply neq
    apply ok a ha b hb
    have inj : ∀ x y : BitVec n, x.toFin = y.toFin → x = y := by
      intro x y
      cases x
      cases y
      simp
    have same := inj (enc a) (enc b) eq
    intro i
    have bit := congrArg (fun p : BitVec n => p.getLsbD i.val) same
    exact (packed _ i).symm.trans (bit.trans (packed _ i))
  have bound := valid.length_le_of_subset (l₂ := List.finRange (2^n))
    (fun {_} _ => List.mem_finRange _)
  simpa using bound

theorem affineWidth {n : Nat} (b : Fin n → Key → Bool) (lifts : ∀ i, extendsOnBank (b i))
    (ok : ∀ x ∈ cases12, ∀ y ∈ cases12, (∀ i, b i x = b i y) → x = y) : 5 ≤ n := by
  let g := fun i => Classical.choose (lifts i)
  have lin : ∀ i, affineBit (g i) := fun i => (Classical.choose_spec (lifts i)).1
  have restrict : ∀ i x, x ∈ cases12 → g i x = b i x :=
    fun i => (Classical.choose_spec (lifts i)).2
  have injective : ∀ x ∈ cases12, ∀ y ∈ cases12, (∀ i, g i x = g i y) → x = y := by
    intro x hx y hy h
    apply ok x hx y hy
    intro i
    rw [← restrict i x hx,← restrict i y hy]
    exact h i
  let space : List Key := (List.finRange 32).map BitVec.ofFin
  have uniq : space.Nodup := by decide +kernel
  have bound := price space uniq g (fun x _ y _ => spreads g lin injective x y)
  have size : space.length = 32 := by simp [space]
  by_cases small : n ≤ 4
  · have p := Nat.pow_le_pow_right (n := 2) (by decide) small
    omega
  · omega

theorem fixedWidth {n : Nat} (u v : Fin n → Expr)
    (ok : ∀ x ∈ cases12, ∀ y ∈ cases12,
      (∀ i, read (u i) (v i) x = read (u i) (v i) y) → x = y) : 5 ≤ n :=
  affineWidth _ (fun i => raw (u i) (v i)) ok

theorem adaptiveWidth {n : Nat} (b : Fin n → Key → Bool)
    (ok : ∀ x ∈ cases12, ∀ y ∈ cases12, (∀ i, b i x = b i y) → x = y) : 4 ≤ n := by
  have bound := price cases12 (by decide) b ok
  have count : cases12.length = 12 := by decide
  by_cases small : n ≤ 3
  · have p := Nat.pow_le_pow_right (n := 2) (by decide) small
    omega
  · omega

-- A four-read strategy. The last read depends on the XOR of two earlier comparisons.
-- The five distinct fixed comparisons of this strategy form a parallel solution.
def four (x : Key) : List Bool :=
  let test := B (actor 1 x) 1
  [B (actor 0 x) 1,test,B (actor 3 x) 1,B (actor (if test ^^ B (actor 0 x) 1 then 3 else 1) x) 2]
def five (x : Key) : List Bool :=
  [B (actor 0 x) 1,B (actor 1 x) 1,B (actor 1 x) 2,B (actor 3 x) 1,B (actor 3 x) 2]

set_option maxHeartbeats 6000000 in
theorem achieve : (cases12.map four).Nodup ∧ (cases12.map five).Nodup := by decide +kernel

end Calibrate
#print axioms Calibrate.raw
#print axioms Calibrate.spreads
#print axioms Calibrate.affineWidth
#print axioms Calibrate.fixedWidth
#print axioms Calibrate.adaptiveWidth
#print axioms Calibrate.achieve
