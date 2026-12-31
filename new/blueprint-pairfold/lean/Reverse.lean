import Mass

/-! Full-state fibres when the initial margins are not supplied. -/

namespace PF
set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 4000000

def kernel (a b c : Int) : Table :=
  ⟨c, -2*c, -2*b, 2*b, 2*a, -2*a, b, 2*c, -2*a, -2*b, 2*a,
    a, -2*c, -2*a, 2*b, a, 2*c, -2*b, b, -2*c, c⟩

theorem form (x : Table) (h : step x = zero) :
    x = kernel x.c33 x.c44 x.c55 := by
  have e45 : x.c45 = -2*x.c55 := by
    have s := congrArg Table.c55 h
    simp only [step,zero] at s
    omega
  have e34 : x.c34 = 2*x.c55 := by
    have s := congrArg Table.c44 h
    simp only [step,zero] at s
    omega
  have e23 : x.c23 = -2*x.c55 := by
    have s := congrArg Table.c33 h
    simp only [step,zero] at s
    omega
  have e12 : x.c12 = 2*x.c55 := by
    have s := congrArg Table.c22 h
    simp only [step,zero] at s
    omega
  have e01 : x.c01 = -2*x.c55 := by
    have s := congrArg Table.c11 h
    simp only [step,zero] at s
    omega
  have e00 : x.c00 = x.c55 := by
    have s := congrArg Table.c00 h
    simp only [step,zero] at s
    omega
  have e35 : x.c35 = -2*x.c44 := by
    have s := congrArg Table.c45 h
    simp only [step,zero] at s
    omega
  have e25 : x.c25 = 2*x.c44 := by
    have s := congrArg Table.c35 h
    simp only [step,zero] at s
    omega
  have e14 : x.c14 = -2*x.c44 := by
    have s := congrArg Table.c24 h
    simp only [step,zero] at s
    omega
  have e03 : x.c03 = 2*x.c44 := by
    have s := congrArg Table.c13 h
    simp only [step,zero] at s
    omega
  have e02 : x.c02 = -2*x.c44 := by
    have s := congrArg Table.c02 h
    simp only [step,zero] at s
    omega
  have e11 : x.c11 = x.c44 := by
    have s := congrArg Table.c01 h
    simp only [step,zero] at s
    omega
  have e24 : x.c24 = -2*x.c33 := by
    have s := congrArg Table.c34 h
    simp only [step,zero] at s
    omega
  have e15 : x.c15 = 2*x.c33 := by
    have s := congrArg Table.c25 h
    simp only [step,zero] at s
    omega
  have e05 : x.c05 = -2*x.c33 := by
    have s := congrArg Table.c15 h
    simp only [step,zero] at s
    omega
  have e04 : x.c04 = 2*x.c33 := by
    have s := congrArg Table.c05 h
    simp only [step,zero] at s
    omega
  have e13 : x.c13 = -2*x.c33 := by
    have s := congrArg Table.c03 h
    simp only [step,zero] at s
    omega
  have e22 : x.c22 = x.c33 := by
    have s := congrArg Table.c12 h
    simp only [step,zero] at s
    omega
  apply Table.ext <;> simp only [kernel] <;> omega

theorem vanish (a b c : Int) : step (kernel a b c) = zero := by
  apply Table.ext <;> simp only [step,kernel,zero] <;> omega

def leftA (x : Table) := x.c04 - x.c05 - x.c13 + x.c15 + x.c22 - x.c24 + x.c33
def leftB (x : Table) := -x.c02 + x.c03 + x.c11 - x.c14 + x.c25 - x.c35 + x.c44
def leftC (x : Table) := x.c00 - x.c01 + x.c12 - x.c23 + x.c34 - x.c45 + x.c55

theorem stable (x : Table) (h : step (step x) = zero) : step x = zero := by
  have w := form (step x) h
  have a : (step x).c33 = 0 := by
    have s := congrArg leftA w
    simp only [leftA,kernel,step] at s ⊢
    omega
  have b : (step x).c44 = 0 := by
    have s := congrArg leftB w
    simp only [leftB,kernel,step] at s ⊢
    omega
  have c : (step x).c55 = 0 := by
    have s := congrArg leftC w
    simp only [leftC,kernel,step] at s ⊢
    omega
  rw [a,b,c] at w
  rw [w]
  decide

def finalTable (x : Table) := step (step (step (step x)))

theorem cancel (x y : Table) (h : step (step x) = step (step y)) : step x = step y := by
  apply (sub_zero _ _).mp
  rw [← linear]
  apply stable
  rw [linear,linear,sub_zero]
  exact h

theorem same (x y : Table) : finalTable x = finalTable y ↔ step x = step y := by
  constructor
  · intro h
    exact cancel _ _ (cancel _ _ (cancel _ _ h))
  · intro h
    unfold finalTable
    rw [h]

/-- It suffices to know three cumulative end margins at time zero. -/
theorem threeEnds (x y : Table) (h : finalTable x = finalTable y)
    (a : tap1 x = tap1 y) (b : tap2 x = tap2 y) (c : tap3 x = tap3 y) : x = y := by
  have z := (same x y).mp h
  have k := form (sub x y) (by rw [linear,sub_zero,z])
  simp only [tap1,tap2,tap3] at a b c
  have a₀ := congrArg Table.c00 k
  have b₀ := congrArg Table.c01 k
  have c₀ := congrArg Table.c02 k
  have d₀ := congrArg Table.c11 k
  have e₀ := congrArg Table.c12 k
  have f₀ := congrArg Table.c22 k
  simp only [sub,kernel] at a₀ b₀ c₀ d₀ e₀ f₀
  apply (sub_zero _ _).mp
  rw [k]
  have ea : (sub x y).c33 = 0 := by simp only [sub]; omega
  have eb : (sub x y).c44 = 0 := by simp only [sub]; omega
  have ec : (sub x y).c55 = 0 := by simp only [sub]; omega
  rw [ea,eb,ec]
  decide

theorem withMargins (x y : Table) (h : finalTable x = finalTable y)
    (e : noMargins (sub x y)) : x = y := by
  simp only [noMargins,sub] at e
  exact threeEnds x y h (by unfold tap1; omega) (by unfold tap2; omega) (by unfold tap3; omega)


/-- Three disjoint blocks. The two singleton increments are diagonal cells. -/
structure Block where
  p1 : Int
  p2 : Int
  p3 : Int
  p4 : Int
  n1 : Int
  n2 : Int
  n3 : Int

def ga (x : Table) : Block := ⟨x.c22,x.c33,x.c04,x.c15,x.c05,x.c13,x.c24⟩
def gb (x : Table) : Block := ⟨x.c11,x.c44,x.c03,x.c25,x.c02,x.c14,x.c35⟩
def gc (x : Table) : Block := ⟨x.c00,x.c55,x.c12,x.c34,x.c01,x.c23,x.c45⟩

def lo (x : Block) := min (min x.p1 x.p2) (min (x.p3/2) (x.p4/2))
def hi (x : Block) := min x.n1 (min x.n2 x.n3) / 2
def width (x : Block) := lo x + hi x
def sum7 (x : Block) := x.p1 + x.p2 + x.p3 + x.p4 + x.n1 + x.n2 + x.n3
def allowed (x : Block) (i : Int) := -lo x ≤ i ∧ i ≤ hi x
def fits (x : Block) (i : Int) :=
  0 ≤ x.p1 + i ∧ 0 ≤ x.p2 + i ∧ 0 ≤ x.p3 + 2*i ∧ 0 ≤ x.p4 + 2*i ∧
  0 ≤ x.n1 - 2*i ∧ 0 ≤ x.n2 - 2*i ∧ 0 ≤ x.n3 - 2*i

theorem interval (x : Block) (i : Int) : fits x i ↔ allowed x i := by
  unfold fits allowed lo hi
  omega

theorem price (x : Block) : 6 * width x ≤ sum7 x := by
  unfold width lo hi sum7
  omega

theorem fits_all (x : Table) (a b c : Int) :
    nonnegative (plus x (kernel a b c)) ↔
    allowed (ga x) a ∧ allowed (gb x) b ∧ allowed (gc x) c := by
  rw [← interval,← interval,← interval]
  simp only [nonnegative,plus,kernel,fits,ga,gb,gc]
  omega

theorem sub_iff (x y z : Table) : sub x y = z ↔ x = plus y z := by
  constructor
  · intro h
    rw [← h]
    apply Table.ext <;> simp only [plus,sub] <;> omega
  · intro h
    rw [h]
    apply Table.ext <;> simp only [plus,sub] <;> omega

theorem fibre (x y : Table) : finalTable y = finalTable x ∧ nonnegative y ↔
    ∃ a b c, y = plus x (kernel a b c) ∧
       allowed (ga x) a ∧ allowed (gb x) b ∧ allowed (gc x) c := by
  rw [same,← sub_zero,← linear]
  constructor
  · rintro ⟨h,w⟩
    have k := (sub_iff _ _ _).mp (form _ h)
    refine ⟨_,_,_, k, (fits_all _ _ _ _).mp ?_⟩
    rw [← k]
    exact w
  · rintro ⟨a,b,c,k,z⟩
    rw [(sub_iff _ _ _).mpr k,vanish,k,fits_all]
    exact ⟨rfl,z⟩

theorem unique (x : Table) (a b c i j k : Int)
    (h : plus x (kernel a b c) = plus x (kernel i j k)) : a = i ∧ b = j ∧ c = k := by
  have u := congrArg Table.c33 h
  have v := congrArg Table.c44 h
  have w := congrArg Table.c55 h
  simp only [plus,kernel] at u v w
  omega

theorem sizes (x : Table) (p : nonnegative x) :
    0 ≤ width (ga x) ∧ 0 ≤ width (gb x) ∧ 0 ≤ width (gc x) := by
  have e : plus x (kernel 0 0 0) = x := by
    apply Table.ext <;> simp only [plus,kernel] <;> omega
  have s := (fits_all x 0 0 0).mp (by rw [e]; exact p)
  unfold allowed at s
  unfold width
  omega

theorem budget (x : Table) :
    6 * (width (ga x) + width (gb x) + width (gc x)) ≤ mass x := by
  have u := price (ga x)
  have v := price (gb x)
  have w := price (gc x)
  have z : sum7 (ga x) + sum7 (gb x) + sum7 (gc x) = mass x := by
    simp only [sum7,ga,gb,gc,mass]
    omega
  omega

def population (x : Table) : Nat :=
  ((width (ga x)).toNat+1)*((width (gb x)).toNat+1)*((width (gc x)).toNat+1)

theorem max12 (x : Table) (p : nonnegative x) (q : mass x = 24) :
    population x ≤ 12 := by
  have u := sizes _ p
  have v := budget x
  have w : ∀ a b c : Fin 5, a.val + b.val + c.val ≤ 4 →
      (a.val+1)*(b.val+1)*(c.val+1) ≤ 12 := by decide +kernel
  exact w ⟨(width (ga x)).toNat,by omega⟩ ⟨(width (gb x)).toNat,by omega⟩
    ⟨(width (gc x)).toNat,by omega⟩ (by simp only; omega)

def full : Table := ⟨0,2,2,0,0,4, 0,0,4,2,0, 0,2,4,0, 0,0,2, 0,2, 0⟩

theorem attained : nonnegative full ∧ mass full = 24 ∧
    width (ga full) = 2 ∧ width (gb full) = 1 ∧ width (gc full) = 1 ∧
    population full = 12 := by
  unfold nonnegative
  decide +kernel

#print axioms form
#print axioms vanish
#print axioms stable
#print axioms same
#print axioms threeEnds
#print axioms withMargins
#print axioms interval
#print axioms fibre
#print axioms unique
#print axioms sizes
#print axioms budget
#print axioms max12
#print axioms attained
end PF
