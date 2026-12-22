import ObeliskV6.Bridges.GraphGauge

/-! # Guard entries for `ObeliskV6.Bridges.GraphGauge`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Bridges.GraphGauge — `core/ObeliskV6/Bridges/GraphGauge.lean` -/

/--
info: structure ObeliskV6.Bridges.GraphGauge.Graph : Type
number of parameters: 0
fields:
  ObeliskV6.Bridges.GraphGauge.Graph.N : Nat
  ObeliskV6.Bridges.GraphGauge.Graph.edges : List (Nat × Nat)
  ObeliskV6.Bridges.GraphGauge.Graph.valid : ∀ (e : Nat × Nat), e ∈ self.edges → e.fst < self.N ∧ e.snd < self.N
constructor:
  ObeliskV6.Bridges.GraphGauge.Graph.mk (N : Nat) (edges : List (Nat × Nat))
    (valid : ∀ (e : Nat × Nat), e ∈ edges → e.fst < N ∧ e.snd < N) : ObeliskV6.Bridges.GraphGauge.Graph
-/
#guard_msgs in
#print ObeliskV6.Bridges.GraphGauge.Graph

/--
info: def ObeliskV6.Bridges.GraphGauge.Joins : ObeliskV6.Bridges.GraphGauge.Graph → Nat → Nat → Nat → Prop :=
fun (G : ObeliskV6.Bridges.GraphGauge.Graph) (i a b : Nat) =>
  ∃ (h : i < G.edges.length), G.edges[i] = (a, b) ∨ G.edges[i] = (b, a)
-/
#guard_msgs in
#print ObeliskV6.Bridges.GraphGauge.Joins

/--
info: inductive ObeliskV6.Bridges.GraphGauge.Walk : ObeliskV6.Bridges.GraphGauge.Graph →
  (Nat → Bool) → Nat → Nat → Bool → Prop
number of parameters: 3
constructors:
ObeliskV6.Bridges.GraphGauge.Walk.nil : ∀ {G : ObeliskV6.Bridges.GraphGauge.Graph} {z : Nat → Bool} {a : Nat},
  ObeliskV6.Bridges.GraphGauge.Walk G z a a false
ObeliskV6.Bridges.GraphGauge.Walk.cons : ∀ {G : ObeliskV6.Bridges.GraphGauge.Graph} {z : Nat → Bool} {a b c : Nat}
  {p : Bool} (i : Nat),
  ObeliskV6.Bridges.GraphGauge.Walk G z a b p →
    ObeliskV6.Bridges.GraphGauge.Joins G i b c → ObeliskV6.Bridges.GraphGauge.Walk G z a c (p ^^ z i)
-/
#guard_msgs in
#print ObeliskV6.Bridges.GraphGauge.Walk

/--
info: def ObeliskV6.Bridges.GraphGauge.delta : ObeliskV6.Bridges.GraphGauge.Graph → (Nat → Bool) → Nat → Bool :=
fun (G : ObeliskV6.Bridges.GraphGauge.Graph) (g : Nat → Bool) (i : Nat) =>
  match G.edges[i]? with
  | some e => g e.fst ^^ g e.snd
  | none => false
-/
#guard_msgs in
#print ObeliskV6.Bridges.GraphGauge.delta

/--
info: 'ObeliskV6.Bridges.GraphGauge.delta_joins' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.GraphGauge.delta_joins

/--
info: ObeliskV6.Bridges.GraphGauge.delta_joins (G : ObeliskV6.Bridges.GraphGauge.Graph) (g : Nat → Bool) {i a b : Nat}
  (h : ObeliskV6.Bridges.GraphGauge.Joins G i a b) : ObeliskV6.Bridges.GraphGauge.delta G g i = (g a ^^ g b)
-/
#guard_msgs in
#check ObeliskV6.Bridges.GraphGauge.delta_joins

/--
info: def ObeliskV6.Bridges.GraphGauge.gauge : ObeliskV6.Bridges.GraphGauge.Graph →
  (Nat → Bool) → (Nat → Bool) → Nat → Bool :=
fun (G : ObeliskV6.Bridges.GraphGauge.Graph) (z g : Nat → Bool) (i : Nat) =>
  z i ^^ ObeliskV6.Bridges.GraphGauge.delta G g i
-/
#guard_msgs in
#print ObeliskV6.Bridges.GraphGauge.gauge

/--
info: 'ObeliskV6.Bridges.GraphGauge.walk_gauge' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.GraphGauge.walk_gauge

/--
info: ObeliskV6.Bridges.GraphGauge.walk_gauge (G : ObeliskV6.Bridges.GraphGauge.Graph) (z g : Nat → Bool) {a b : Nat}
  {p : Bool} (w : ObeliskV6.Bridges.GraphGauge.Walk G z a b p) :
  ObeliskV6.Bridges.GraphGauge.Walk G (ObeliskV6.Bridges.GraphGauge.gauge G z g) a b (p ^^ g a ^^ g b)
-/
#guard_msgs in
#check ObeliskV6.Bridges.GraphGauge.walk_gauge

/--
info: 'ObeliskV6.Bridges.GraphGauge.closed_gauge_invariant' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.GraphGauge.closed_gauge_invariant

/--
info: ObeliskV6.Bridges.GraphGauge.closed_gauge_invariant (G : ObeliskV6.Bridges.GraphGauge.Graph) (z g : Nat → Bool)
  {a : Nat} {p : Bool} (w : ObeliskV6.Bridges.GraphGauge.Walk G z a a p) :
  ObeliskV6.Bridges.GraphGauge.Walk G (ObeliskV6.Bridges.GraphGauge.gauge G z g) a a p
-/
#guard_msgs in
#check ObeliskV6.Bridges.GraphGauge.closed_gauge_invariant

/--
info: 'ObeliskV6.Bridges.GraphGauge.walk_pure' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.GraphGauge.walk_pure

/--
info: ObeliskV6.Bridges.GraphGauge.walk_pure (G : ObeliskV6.Bridges.GraphGauge.Graph) (g : Nat → Bool) {a b : Nat} {p : Bool}
  (w : ObeliskV6.Bridges.GraphGauge.Walk G (ObeliskV6.Bridges.GraphGauge.delta G g) a b p) : p = (g a ^^ g b)
-/
#guard_msgs in
#check ObeliskV6.Bridges.GraphGauge.walk_pure

/--
info: 'ObeliskV6.Bridges.GraphGauge.joins_symm' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.GraphGauge.joins_symm

/--
info: ObeliskV6.Bridges.GraphGauge.joins_symm (G : ObeliskV6.Bridges.GraphGauge.Graph) {i a b : Nat}
  (h : ObeliskV6.Bridges.GraphGauge.Joins G i a b) : ObeliskV6.Bridges.GraphGauge.Joins G i b a
-/
#guard_msgs in
#check ObeliskV6.Bridges.GraphGauge.joins_symm

/--
info: 'ObeliskV6.Bridges.GraphGauge.walk_append' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.GraphGauge.walk_append

/--
info: ObeliskV6.Bridges.GraphGauge.walk_append (G : ObeliskV6.Bridges.GraphGauge.Graph) (z : Nat → Bool) {a b c : Nat}
  {p q : Bool} (w : ObeliskV6.Bridges.GraphGauge.Walk G z a b p) (w' : ObeliskV6.Bridges.GraphGauge.Walk G z b c q) :
  ObeliskV6.Bridges.GraphGauge.Walk G z a c (p ^^ q)
-/
#guard_msgs in
#check ObeliskV6.Bridges.GraphGauge.walk_append

/--
info: 'ObeliskV6.Bridges.GraphGauge.walk_reverse' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.GraphGauge.walk_reverse

/--
info: ObeliskV6.Bridges.GraphGauge.walk_reverse (G : ObeliskV6.Bridges.GraphGauge.Graph) (z : Nat → Bool) {a b : Nat}
  {p : Bool} (w : ObeliskV6.Bridges.GraphGauge.Walk G z a b p) : ObeliskV6.Bridges.GraphGauge.Walk G z b a p
-/
#guard_msgs in
#check ObeliskV6.Bridges.GraphGauge.walk_reverse

/--
info: 'ObeliskV6.Bridges.GraphGauge.walk_any' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.GraphGauge.walk_any

/--
info: ObeliskV6.Bridges.GraphGauge.walk_any (G : ObeliskV6.Bridges.GraphGauge.Graph) (z z' : Nat → Bool) {a b : Nat}
  {p : Bool} (w : ObeliskV6.Bridges.GraphGauge.Walk G z a b p) :
  ∃ (q : Bool), ObeliskV6.Bridges.GraphGauge.Walk G z' a b q
-/
#guard_msgs in
#check ObeliskV6.Bridges.GraphGauge.walk_any

/--
info: def ObeliskV6.Bridges.GraphGauge.Connected : ObeliskV6.Bridges.GraphGauge.Graph → Prop :=
fun (G : ObeliskV6.Bridges.GraphGauge.Graph) =>
  ∀ (v : Nat), v < G.N → ∃ (p : Bool), ObeliskV6.Bridges.GraphGauge.Walk G (fun (x : Nat) => false) 0 v p
-/
#guard_msgs in
#print ObeliskV6.Bridges.GraphGauge.Connected

/--
info: 'ObeliskV6.Bridges.GraphGauge.exact_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.GraphGauge.exact_iff

/--
info: ObeliskV6.Bridges.GraphGauge.exact_iff (G : ObeliskV6.Bridges.GraphGauge.Graph)
  (hc : ObeliskV6.Bridges.GraphGauge.Connected G) (z : Nat → Bool) :
  (∃ (g : Nat → Bool), ∀ (i : Nat), i < G.edges.length → z i = ObeliskV6.Bridges.GraphGauge.delta G g i) ↔
    ∀ (a : Nat) (p : Bool), ObeliskV6.Bridges.GraphGauge.Walk G z a a p → p = false
-/
#guard_msgs in
#check ObeliskV6.Bridges.GraphGauge.exact_iff

/--
info: 'ObeliskV6.Bridges.GraphGauge.gauge_equivalent_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.GraphGauge.gauge_equivalent_iff

/--
info: ObeliskV6.Bridges.GraphGauge.gauge_equivalent_iff (G : ObeliskV6.Bridges.GraphGauge.Graph)
  (hc : ObeliskV6.Bridges.GraphGauge.Connected G) (z z' : Nat → Bool) :
  (∃ (g : Nat → Bool), ∀ (i : Nat), i < G.edges.length → z' i = ObeliskV6.Bridges.GraphGauge.gauge G z g i) ↔
    ∀ (a : Nat) (p : Bool), ObeliskV6.Bridges.GraphGauge.Walk G (fun (i : Nat) => z i ^^ z' i) a a p → p = false
-/
#guard_msgs in
#check ObeliskV6.Bridges.GraphGauge.gauge_equivalent_iff

/--
info: 'ObeliskV6.Bridges.GraphGauge.delta_kernel' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.GraphGauge.delta_kernel

/--
info: ObeliskV6.Bridges.GraphGauge.delta_kernel (G : ObeliskV6.Bridges.GraphGauge.Graph)
  (hc : ObeliskV6.Bridges.GraphGauge.Connected G) (g g' : Nat → Bool) :
  (∀ (i : Nat),
      i < G.edges.length → ObeliskV6.Bridges.GraphGauge.delta G g i = ObeliskV6.Bridges.GraphGauge.delta G g' i) ↔
    (∀ (v : Nat), v < G.N → g' v = g v) ∨ ∀ (v : Nat), v < G.N → g' v = !g v
-/
#guard_msgs in
#check ObeliskV6.Bridges.GraphGauge.delta_kernel

/--
info: 'ObeliskV6.Bridges.GraphGauge.graph_gauge_witness' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.GraphGauge.graph_gauge_witness

/--
info: ObeliskV6.Bridges.GraphGauge.graph_gauge_witness :
  ObeliskV6.Bridges.GraphGauge.Joins { N := 3, edges := [(0, 1), (1, 2), (2, 0)], valid := ⋯ } 0 0 1
-/
#guard_msgs in
#check ObeliskV6.Bridges.GraphGauge.graph_gauge_witness
