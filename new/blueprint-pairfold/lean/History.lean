import Mass
namespace PF
set_option autoImplicit false
set_option maxRecDepth 10000
set_option maxHeartbeats 4000000

/-- Every invisible filling is a sum of alternating squares, one for each cut pair. -/
def mixed (u : Hidden) : Table :=
  ⟨
    0,
    0 + u.c12,
    0 + u.c13 - u.c12,
    0 + u.c14 - u.c13,
    0 + u.c15 - u.c14,
    0 - u.c15,
    0 - u.c12,
    0 + u.c23 + u.c12 - u.c13,
    0 + u.c24 + u.c13 - u.c23 - u.c14,
    0 + u.c25 + u.c14 - u.c24 - u.c15,
    0 + u.c15 - u.c25,
    0 - u.c23,
    0 + u.c34 + u.c23 - u.c24,
    0 + u.c35 + u.c24 - u.c34 - u.c25,
    0 + u.c25 - u.c35,
    0 - u.c34,
    0 + u.c45 + u.c34 - u.c35,
    0 + u.c35 - u.c45,
    0 - u.c45,
    0 + u.c45,
    0⟩

theorem mixed_inv (u : Hidden) : coord (mixed u) = u := by
  apply Hidden.ext <;> simp only [coord,mixed] <;> omega

theorem invisible (u : Hidden) : noMargins (mixed u) := by
  simp only [noMargins,mixed]
  repeat' apply And.intro
  all_goals first | trivial | omega

theorem from_prefix (x : Table) (h : noMargins x) : mixed (coord x) = x := by
  unfold noMargins at h
  apply Table.ext <;> simp only [coord,mixed] <;> omega

theorem source_prefix (x : Table) (h : noMargins x) : liftCoord x = coord x := by
  unfold noMargins at h
  apply Hidden.ext <;> simp only [coord,liftCoord] <;> omega

/-- Twice the double prefixes of the symmetric lift, including the diagonal. -/
@[ext] structure Cuts where
  c11 : Int
  c12 : Int
  c13 : Int
  c14 : Int
  c15 : Int
  c22 : Int
  c23 : Int
  c24 : Int
  c25 : Int
  c33 : Int
  c34 : Int
  c35 : Int
  c44 : Int
  c45 : Int
  c55 : Int
  deriving DecidableEq

def liftAll (x : Table) : Cuts :=
  ⟨
    x.c00 + x.c00,
    x.c00 + x.c01 + x.c00,
    x.c00 + x.c01 + x.c02 + x.c00,
    x.c00 + x.c01 + x.c02 + x.c03 + x.c00,
    x.c00 + x.c01 + x.c02 + x.c03 + x.c04 + x.c00,
    x.c00 + x.c01 + x.c11 + x.c00 + x.c01 + x.c11,
    x.c00 + x.c01 + x.c02 + x.c11 + x.c12 + x.c00 + x.c01 + x.c11,
    x.c00 + x.c01 + x.c02 + x.c03 + x.c11 + x.c12 + x.c13 + x.c00 + x.c01 + x.c11,
    x.c00 + x.c01 + x.c02 + x.c03 + x.c04 + x.c11 + x.c12 + x.c13 + x.c14 + x.c00 + x.c01 + x.c11,
    x.c00 + x.c01 + x.c02 + x.c11 + x.c12 + x.c22 + x.c00 + x.c01 + x.c02 + x.c11 + x.c12 + x.c22,
    x.c00 + x.c01 + x.c02 + x.c03 + x.c11 + x.c12 + x.c13 + x.c22 + x.c23 + x.c00 + x.c01 + x.c02 + x.c11 + x.c12 + x.c22,
    x.c00 + x.c01 + x.c02 + x.c03 + x.c04 + x.c11 + x.c12 + x.c13 + x.c14 + x.c22 + x.c23 + x.c24 + x.c00 + x.c01 + x.c02 + x.c11 + x.c12 + x.c22,
    x.c00 + x.c01 + x.c02 + x.c03 + x.c11 + x.c12 + x.c13 + x.c22 + x.c23 + x.c33 + x.c00 + x.c01 + x.c02 + x.c03 + x.c11 + x.c12 + x.c13 + x.c22 + x.c23 + x.c33,
    x.c00 + x.c01 + x.c02 + x.c03 + x.c04 + x.c11 + x.c12 + x.c13 + x.c14 + x.c22 + x.c23 + x.c24 + x.c33 + x.c34 + x.c00 + x.c01 + x.c02 + x.c03 + x.c11 + x.c12 + x.c13 + x.c22 + x.c23 + x.c33,
    x.c00 + x.c01 + x.c02 + x.c03 + x.c04 + x.c11 + x.c12 + x.c13 + x.c14 + x.c22 + x.c23 + x.c24 + x.c33 + x.c34 + x.c44 + x.c00 + x.c01 + x.c02 + x.c03 + x.c04 + x.c11 + x.c12 + x.c13 + x.c14 + x.c22 + x.c23 + x.c24 + x.c33 + x.c34 + x.c44⟩

/-- A X + X A, including both terms on a symmetric pair. -/
def path (x : Cuts) : Cuts :=
  ⟨
    x.c12 + x.c12,
    x.c22 + x.c11 + x.c13,
    x.c23 + x.c12 + x.c14,
    x.c24 + x.c13 + x.c15,
    x.c25 + x.c14,
    x.c12 + x.c23 + x.c12 + x.c23,
    x.c13 + x.c33 + x.c22 + x.c24,
    x.c14 + x.c34 + x.c23 + x.c25,
    x.c15 + x.c35 + x.c24,
    x.c23 + x.c34 + x.c23 + x.c34,
    x.c24 + x.c44 + x.c33 + x.c35,
    x.c25 + x.c45 + x.c34,
    x.c34 + x.c45 + x.c34 + x.c45,
    x.c35 + x.c55 + x.c44,
    x.c45 + x.c45⟩

def balance (x : Table) : Prop :=
    x.c00 + x.c01 + x.c02 + x.c03 + x.c04 + x.c05 + x.c00 = 0 ∧
    x.c11 + x.c12 + x.c13 + x.c14 + x.c15 + x.c01 + x.c11 = 0 ∧
    x.c22 + x.c23 + x.c24 + x.c25 + x.c02 + x.c12 + x.c22 = 0 ∧
    x.c33 + x.c34 + x.c35 + x.c03 + x.c13 + x.c23 + x.c33 = 0 ∧
    x.c44 + x.c45 + x.c04 + x.c14 + x.c24 + x.c34 + x.c44 = 0 ∧
    x.c55 + x.c05 + x.c15 + x.c25 + x.c35 + x.c45 + x.c55 = 0

def initial (x : Hidden) : Cuts :=
  ⟨
    0,
    x.c12,
    x.c13,
    x.c14,
    x.c15,
    0,
    x.c23,
    x.c24,
    x.c25,
    0,
    x.c34,
    x.c35,
    0,
    x.c45,
    0⟩

theorem outset (u : Hidden) : liftAll (mixed u) = initial u := by
  apply Cuts.ext <;> simp only [liftAll,mixed,initial] <;> omega

theorem balanced (x : Table) (h : noMargins x) : balance x := by
  unfold noMargins at h
  unfold balance
  repeat' apply And.intro
  all_goals omega

theorem stays (x : Table) (h : balance x) : balance (step x) := by
  simp only [balance,step] at *
  repeat' apply And.intro
  all_goals omega

theorem intertwine (x : Table) (h : balance x) :
    liftAll (step x) = path (liftAll x) := by
  unfold balance at h
  apply Cuts.ext <;> simp only [path,liftAll,step] <;> omega

def twice (h : History) : History :=
  ⟨2*h.c11, 2*h.c12, 2*h.c13, 2*h.c21, 2*h.c22,
   2*h.c31, 2*h.c32, 2*h.c33, 2*h.c41, 2*h.c42⟩

def sensor (a b c d : Cuts) : History :=
  ⟨a.c11, a.c22, a.c33, b.c11, b.c22, c.c11, c.c22, c.c33, d.c11, d.c22⟩

theorem taps (x : Table) : twice (acquire x) =
    sensor (liftAll (step x)) (liftAll (step (step x)))
      (liftAll (step (step (step x)))) (liftAll (step (step (step (step x))))) := by
  apply History.ext <;> simp only [acquire,twice,sensor,liftAll,tap1,tap2,tap3] <;> omega

def readings (u : Hidden) : History :=
  let a := path (initial u)
  let b := path a
  let c := path b
  sensor a b c (path c)

/-- The code contains no oracle giving a cumulative mass. -/
theorem raw_to_hidden (x : Table) (h : noMargins x) :
    twice (acquire x) = readings (coord x) := by
  have h₀ := balanced x h
  have h₁ := stays _ h₀
  have h₂ := stays _ h₁
  have h₃ := stays _ h₂
  have w := outset (coord x)
  rw [from_prefix x h] at w
  rw [taps,intertwine _ h₃,intertwine _ h₂,intertwine _ h₁,intertwine _ h₀,w]
  rfl

/-- Rows ordered by tick and then left cut. -/
def measure (u : Hidden) : History :=
  ⟨u.c12, u.c12+u.c23, u.c23+u.c34, u.c13, 2*u.c13+u.c24,
   5*u.c12+u.c14+3*u.c23,
   8*u.c12+3*u.c14+9*u.c23+u.c25+3*u.c34,
   3*u.c12+3*u.c14+9*u.c23+3*u.c25+9*u.c34+3*u.c45,
   9*u.c13+u.c15+4*u.c24,
   20*u.c13+4*u.c15+16*u.c24+4*u.c35⟩

theorem coefficients (u : Hidden) : readings u = twice (measure u) := by
  apply History.ext <;> simp only [readings,initial,path,sensor,twice,measure] <;> omega

theorem from_actual (x : Table) (h : noMargins x) :
    acquire x = measure (coord x) := by
  have e := (raw_to_hidden x h).trans (coefficients _)
  simp only [twice, History.mk.injEq] at e
  apply History.ext <;> omega

/-- Integer divisions are exact on the acquired lattice. -/
def decode (r : History) : Hidden :=
  ⟨r.c11, r.c21, r.c31-2*r.c11-3*r.c12, r.c41-r.c21-4*r.c22,
   r.c12-r.c11, r.c22-2*r.c21, 4*r.c11+3*r.c12-3*r.c13-3*r.c31+r.c32,
   r.c11-r.c12+r.c13, 4*r.c21-r.c41+r.c42/4,
   2*r.c31-3*r.c11-r.c32+r.c33/3⟩

theorem divisibility (u : Hidden) :
    (measure u).c42 % 4 = 0 ∧ (measure u).c33 % 3 = 0 := by
  simp only [measure]
  omega

theorem exact (u : Hidden) : decode (measure u) = u := by
  apply Hidden.ext <;> simp only [decode,measure] <;> omega

theorem receive (x r : Table) (h : noMargins (sub x r)) :
    decode (subtract (acquire x) (acquire r)) = coord (sub x r) := by
  rw [← acquire_sub, from_actual _ h, exact]

theorem restore (x r : Table) (h : noMargins (sub x r)) :
    plus r (mixed (decode (subtract (acquire x) (acquire r)))) = x := by
  rw [receive _ _ h, from_prefix _ h]
  apply Table.ext <;> simp only [plus,sub] <;> omega

#print axioms mixed_inv
#print axioms invisible
#print axioms from_prefix
#print axioms source_prefix
#print axioms stays
#print axioms intertwine
#print axioms raw_to_hidden
#print axioms coefficients
#print axioms from_actual
#print axioms divisibility
#print axioms exact
#print axioms receive
#print axioms restore
end PF
