import Std
/- The graph of a splitter has two codings. Finite cardinality and the
   aggregation-to-rank cost are used separately in Report 47. -/
namespace Excess
variable {V : Type}
structure Bank (V : Type) where
  plus : V → V → V
  zero : V
  comm : ∀ x y, plus x y = plus y x
  cancel : ∀ x y, plus x (plus x y) = y
  swap : ∀ x y z w, plus (plus x y) (plus z w) = plus (plus x z) (plus y w)
  nil : ∀ x, plus x x = zero
  B : V → V → Bool
  sep : ∀ x, x ≠ zero → ∃ y, B x y = true

variable (G : Bank V) (M : V → V)
def N (x : V) := G.plus x (M x)
def D (x : V) := G.plus (M x) (M (M x))
def total (p : V × V) := G.plus p.1 p.2
def pack (p : V × V) := (total G p, G.plus p.1 (M (total G p)))
def unpack (p : V × V) := (G.plus (M p.1) p.2, G.plus (N G M p.1) p.2)
def pair (p : V × V) := (∃ u, p.1 = M u) ∧ (∃ v, p.2 = N G M v)
def cost (p : V × V) := ∃ z, p.2 = D G M z

theorem left (p : V × V) : unpack G M (pack G M p) = p := by
  rcases p with ⟨a,b⟩
  simp only [pack,unpack,total,N,Prod.mk.injEq]
  constructor
  · rw [G.comm a (M _),G.cancel]
  · rw [G.swap,G.nil,G.comm (G.plus a b) a,G.cancel]
    have h : G.plus b G.zero = b := by
      have h := G.cancel b b
      rwa [G.nil] at h
    exact h

theorem right (p : V × V) : pack G M (unpack G M p) = p := by
  rcases p with ⟨a,b⟩
  have h := G.cancel a a
  rw [G.nil] at h
  have q : total G (unpack G M (a,b)) = a := by
    simp only [total,unpack,N]
    rw [G.swap,G.comm a (M a),G.cancel,G.nil,h]
  simp only [pack,q,Prod.mk.injEq,true_and]
  simp only [unpack]
  rw [G.comm (G.plus (M a) b),G.cancel]

theorem encode (lin : ∀ x y, M (G.plus x y) = G.plus (M x) (M y))
    (p : V × V) (h : pair G M p) : cost G M (pack G M p) := by
  obtain ⟨⟨x,e⟩,y,f⟩ := h
  refine ⟨G.plus x y, ?_⟩
  simp only [pack,total,e,f,D,N,lin]
  rw [G.swap (M x) (M y) (M (M x)) (M (M y))]
  have t (a b c : V) : G.plus a (G.plus b c) = G.plus (G.plus a b) c := by
    have ha := G.cancel a a
    rw [G.nil] at ha
    have hc := G.cancel c c
    rw [G.nil,G.comm] at hc
    have j := G.swap a G.zero b c
    rwa [ha,hc] at j
  rw [t]

theorem decode (lin : ∀ x y, M (G.plus x y) = G.plus (M x) (M y))
    (p : V × V) (h : cost G M p) : pair G M (unpack G M p) := by
  obtain ⟨z,e⟩ := h
  constructor
  · refine ⟨G.plus p.1 (N G M z), ?_⟩
    simp only [unpack,e,D,N,lin]
  · refine ⟨G.plus p.1 (M z), ?_⟩
    simp only [unpack,e,D,N,lin]
    exact G.swap _ _ _ _

-- A nonzero self-adjoint defect with zero quadratic diagonal has
-- two nonzero distinct outputs, hence at least two independent bits.
theorem two (self : ∀ x y, G.B (D G M x) y = G.B (D G M y) x)
    (alt : ∀ x, G.B (D G M x) x = false)
    (nilB : ∀ x, G.B G.zero x = false) (x : V) (h : D G M x ≠ G.zero) :
    ∃ y, D G M y ≠ G.zero ∧ D G M y ≠ D G M x := by
  obtain ⟨y,hy⟩ := G.sep _ h
  rw [self] at hy
  refine ⟨y, ?_, ?_⟩
  · intro z
    simp [z,nilB] at hy
  · intro z
    simp [z,alt] at hy

#print axioms left
#print axioms right
#print axioms encode
#print axioms decode
#print axioms two
end Excess
