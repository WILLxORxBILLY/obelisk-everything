import Mathlib
/-! Step 38, every finite connected graph: there are exactly 2^(E − V + 1) gauge classes.
Framework session, Dec 24. Mathlib v4.15.0. -/
section gauge
variable {V E : Type*} [Fintype V] [Fintype E] [DecidableEq V] (src dst : E → V)

/-- the gauge change: add g(x) + g(y) on every edge -/
def delta : (V → ZMod 2) →ₗ[ZMod 2] (E → ZMod 2) where
  toFun g e := g (src e) + g (dst e)
  map_add' g h := by funext e; simp; ring
  map_smul' c g := by funext e; simp; ring

/-- adjacency through some edge, in either direction -/
def Adj (u v : V) : Prop := ∃ e, (src e = u ∧ dst e = v) ∨ (src e = v ∧ dst e = u)

lemma zmod2_eq_of_add (a b : ZMod 2) (h : a + b = 0) : a = b := by
  fin_cases a <;> fin_cases b <;> simp_all <;> exact absurd h (by decide)

/-- on a connected graph, the gauge changes that do nothing are exactly the constants -/
lemma ker_delta (hconn : ∀ u v, Relation.ReflTransGen (Adj src dst) u v) (v0 : V) :
    LinearMap.ker (delta src dst) = Submodule.span (ZMod 2) {fun _ => (1 : ZMod 2)} := by
  ext g
  rw [LinearMap.mem_ker, Submodule.mem_span_singleton]
  constructor
  · intro hg
    have edge : ∀ e, g (src e) = g (dst e) := fun e =>
      zmod2_eq_of_add _ _ (congrFun hg e)
    have const : ∀ u, g u = g v0 := by
      intro u
      have := hconn v0 u
      induction this with
      | refl => rfl
      | tail _ hadj ih =>
        obtain ⟨e, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩ := hadj
        · rw [← h2, ← edge e, h1, ih]
        · rw [← h1, edge e, h2, ih]
    exact ⟨g v0, funext fun u => by simp [const u]⟩
  · rintro ⟨c, rfl⟩
    funext e
    show c • (1 : ZMod 2) + c • 1 = 0
    fin_cases c <;> rfl

/-- Step 38, the count: on a finite connected graph with at least one vertex, the number of gauge
classes of edge labellings is 2^(E − V + 1). -/
theorem gauge_class_count (hconn : ∀ u v, Relation.ReflTransGen (Adj src dst) u v) (v0 : V) :
    Nat.card ((E → ZMod 2) ⧸ LinearMap.range (delta src dst)) =
      2 ^ (Fintype.card E + 1 - Fintype.card V) := by
  have hker : Module.finrank (ZMod 2) (LinearMap.ker (delta src dst)) = 1 := by
    rw [ker_delta src dst hconn v0]
    apply finrank_span_singleton
    intro h; have := congrFun h v0; simp at this
  have hrn := LinearMap.finrank_range_add_finrank_ker (delta src dst)
  rw [hker, Module.finrank_fintype_fun_eq_card] at hrn
  have hq := Submodule.finrank_quotient_add_finrank (LinearMap.range (delta src dst))
  rw [Module.finrank_fintype_fun_eq_card] at hq
  haveI : Finite ((E → ZMod 2) ⧸ LinearMap.range (delta src dst)) :=
    Finite.of_surjective _ (Submodule.mkQ_surjective _)
  haveI := Fintype.ofFinite ((E → ZMod 2) ⧸ LinearMap.range (delta src dst))
  rw [Nat.card_eq_fintype_card, card_eq_pow_finrank (K := ZMod 2), ZMod.card]
  congr 1
  omega
end gauge
#print axioms gauge_class_count
