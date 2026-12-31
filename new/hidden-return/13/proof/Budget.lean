import OneWait
namespace Budget

-- N is a signed integer sum. Its two endpoint correction is bounded by one.
theorem window (d n : Int) (close : -1 ≤ d-n ∧ d-n ≤ 1) :
    0 ≤ (d-1)*(n-1) := by
  by_cases u : d=1
  · simp [u]
  by_cases a : d<1
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  · exact Int.mul_nonneg (by omega) (by omega)

theorem pair_forces (d n a b : Int) (two : 2≤d)
    (s : a=1 ∨ a= -1) (t : b=1 ∨ b= -1)
    (edge : 2*(d-n)=b-a) (zero : (d-1)*(n-1)=0) :
    d=2 ∧ n=1 ∧ a= -1 ∧ b=1 := by
  have : n=1 := by
    by_cases h : n≤1
    · omega
    have t0 := Int.mul_pos (show 0<d-1 by omega) (show 0<n-1 by omega)
    omega
  omega

-- The positive band of the first pair cannot intersect the negative band of the next.
theorem apart (B : Int → Int) (p j : Int) (hp : 5≤p) (hj : 2≤j)
    (left : ∀ i, 2≤i → i≤p → B i=1)
    (right : ∀ i, j+2-p≤i → i≤j → B i= -1) : 2*p-1≤j := by
  by_cases q : j≤p
  · have := left j hj q
    have := right j (by omega) (by omega)
    omega
  · by_cases h : 2*p-1≤j
    · exact h
    have := left p (by omega) (by omega)
    have := right p (by omega) (by omega)
    omega

def term (n i g : Int) := if i<n then 1-g else if n<i then g else 0

theorem opposite (n i g : Int) :
    term n i g + term n i (1-g) = if i=n then 0 else 1 := by
  unfold term
  grind

theorem pointwise (g p f : Int) (g0 : g=0 ∨ g=1) (hf : 0≤f) :
    2*g+p*(p-1)+f*(f-1)-2*g*(p-f) ≥ 2*g+p*(p-1)-2*g*p := by
  have : 0≤f*(f-1) := by
    by_cases f0 : f=0
    · simp [f0]
    exact Int.mul_nonneg hf (by omega)
  rcases g0 with rfl|rfl <;> grind

theorem paired (t x y b : Rat) (h : x-y=2*(t-t*t))
    (lim : x-y≤2*(t-b)) : b≤t*t := by grind

theorem upper (t p h v s u : Rat)
    (count : (1-2*t+2*t*t-v/2)=t*t+(1-t)/2+s)
    (bound : s≥u+(p-3)*h) :
    v≤1-3*t+2*t*t-2*u-2*(p-3)*h := by grind

-- Orthogonal projection and signed loss on a two-atom cell, after clearing its mass.
theorem merge (s t u v : Rat) :
    (s+t)*(s*u*u+t*v*v)-(s*u+t*v)*(s*u+t*v)=s*t*(u-v)*(u-v) := by grind

theorem score (x y z t : Rat) :
    (x-t*t)^2+(y-2*t)^2+(z-t)^2 =
    x^2+y^2+z^2-(4*y+2*z)*t+(5-2*x)*t^2+t^4 := by grind

theorem tag_lower (N initial final step : Int)
    (a : 0≤initial) (d : final<N)
    (lo : N≤step)
    (h : final=initial+step) : False := by omega

#print axioms window
#print axioms pair_forces
#print axioms apart
#print axioms opposite
#print axioms pointwise
#print axioms paired
#print axioms upper
#print axioms merge
#print axioms score
#print axioms tag_lower
end Budget
