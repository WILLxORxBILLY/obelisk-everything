import Cube
/- The finite witnesses are lists of actual operand pairs. No unproved
   assertions about their reachability are input to the checker. -/
namespace Aperture
set_option autoImplicit false
set_option maxHeartbeats 15000000
set_option maxRecDepth 8192

def cells (f : Sites) := [f.a,f.b,f.c,f.d,pins.a,pins.b,pins.c,pins.d]
def combination (f : Sites) (m : V) :=
  add (synth f ⟨bit m 0,bit m 1,bit m 2,bit m 3⟩)
      (synth pins ⟨bit m 4,bit m 5,bit m 6,bit m 7⟩)

theorem independent : ∀ m : V, m ≠ 0 → combination E m ≠ 0 ∧ combination U m ≠ 0 :=
  by decide +kernel
def detected (f : Sites) (u : V) := (cells f).any (fun x => B x u)
theorem separating : ∀ u : V, u ≠ 0 → detected E u ∧ detected U u := by decide +kernel
theorem population : ((List.finRange 256).filter q).length = 120 := by decide +kernel

inductive Made (f : Sites) : V → Prop where
  | start {x} (h : x ∈ cells f) : Made f x
  | positive {x y} (a : Made f x) (b : Made f y) (hit : B x y) : Made f (add x y)

theorem odd {f : Sites} (h : (cells f).all q) {x : V} (m : Made f x) : q x := by
  induction m with
  | start e => exact List.all_eq_true.mp h _ e
  | positive _ _ hit i j => rw [quadratic,hit,i,j]; rfl

def accept (seen : List V) (p : V × V) :=
  if p.1 ∈ seen ∧ p.2 ∈ seen ∧ B p.1 p.2 then add p.1 p.2 :: seen else seen
def inspect (f : Sites) (cert : List (V × V)) := cert.foldl accept (cells f)

theorem sound (f : Sites) (cert : List (V × V)) (x : V)
    (h : x ∈ inspect f cert) : Made f x := by
  have aux (seen : List V) (hs : ∀ v ∈ seen, Made f v) (l : List (V × V)) :
      ∀ v ∈ l.foldl accept seen, Made f v := by
    induction l generalizing seen with
    | nil => exact hs
    | cons p l ih =>
      apply ih
      intro y hy
      unfold accept at hy
      split at hy
      · rename_i z
        cases List.mem_cons.mp hy with
        | inl e => rw [e]; exact .positive (hs _ z.1) (hs _ z.2.1) z.2.2
        | inr e => exact hs y e
      · exact hs y hy
  exact aux (cells f) (fun _ e => .start e) cert x h

-- Begin certificates
def certE : List (V × V) := [
  (1,2),(1,4),(1,16),(2,8),(2,32),(4,8),(4,64),(8,128),
  (16,32),(16,64),(32,128),(64,128),(1,10),(1,34),(1,12),(1,68),
  (1,48),(1,80),(2,5),(2,17),(2,12),(2,136),(2,48),(2,160),
  (4,17),(4,136),(4,80),(4,192),(8,34),(8,68),(8,160),(8,192),
  (16,160),(16,192),(32,80),(32,192),(3,68),(3,136),(3,80),(3,160),
  (5,34),(5,136),(5,48),(5,192),(17,10),(17,12),(17,160),(17,192),
  (10,68),(10,48),(10,192),(34,12),(34,80),(34,192),(12,80),(12,160),
  (68,48),(68,160),(136,48),(136,80),(1,42),(1,76),(1,112),(1,202),
  (1,226),(1,172),(1,228),(1,184),(1,216),(2,21),(2,140),(2,176),
  (2,197),(2,209),(2,92),(2,116),(2,228),(2,216),(4,208),(4,163),
  (4,177),(4,58),(4,184),(8,224),(8,83),(8,53),(8,114),(8,116),
  (16,139),(16,141),(32,71),(32,78),(3,21),(3,42),(3,92),(3,172),
  (3,116),(3,184),(5,76),(5,58),(5,202),(5,216),(17,112),(17,226),
  (17,228),(10,140),(10,228),(34,176),(34,216),(68,208),(68,184),(136,224)]

def certU : List (V × V) := [
  (14,13),(14,11),(14,32),(14,64),(14,128),(13,7),(13,16),(13,64),
  (13,128),(11,7),(11,16),(11,32),(11,128),(7,16),(7,32),(7,64),
  (16,32),(16,64),(32,128),(64,128),(14,10),(14,29),(14,12),(14,27),
  (14,39),(14,71),(14,48),(14,80),(13,5),(13,46),(13,12),(13,27),
  (13,139),(13,39),(13,48),(13,160),(11,78),(11,71),(11,80),(11,192),
  (7,141),(7,139),(7,160),(7,192),(16,141),(16,139),(16,160),(16,192),
  (32,78),(32,71),(32,80),(32,192),(3,139),(3,71),(3,80),(3,160),
  (5,39),(5,48),(5,192),(46,192),(10,27),(10,48),(10,192),(29,192),
  (12,80),(12,160),(27,160),(39,80),(14,202),(14,221),(14,172),(14,187),
  (13,197),(13,238),(13,92),(13,119),(11,163),(11,238),(11,58),(11,119),
  (7,83),(7,53),(7,221),(7,187),(3,92),(3,172),(3,187),(3,119),
  (5,58),(5,202),(5,221),(5,119),(46,202),(46,221),(78,172),(78,187),
  (10,187),(141,92),(141,119),(139,119),(4,208),(4,221),(2,176),(2,187),
  (41,187),(73,221),(8,224),(8,238),(1,112),(1,119),(22,119),(134,238)]
-- End certificates

private theorem checkE : ∀ x : V, q x = true → x ∈ inspect E certE := by decide +kernel
private theorem checkU : ∀ x : V, q x = true → x ∈ inspect U certU := by decide +kernel

theorem completeE (x : V) : Made E x ↔ q x = true :=
  ⟨odd (by decide), fun h => sound E certE x (checkE x h)⟩
theorem completeU (x : V) : Made U x ↔ q x = true :=
  ⟨odd (by decide), fun h => sound U certU x (checkU x h)⟩

#print axioms independent
#print axioms separating
#print axioms population
#print axioms completeE
#print axioms completeU
end Aperture
