import Reverse

/-!
State count of a forward residual compiler and masked-value refinement.
The supplied finite representative lists are relative to a declared domain.
This counts states only. Storing arbitrary residuals and finding representatives
can cost more than evaluating one observed suffix.
-/
namespace Reuse
namespace Compiler
variable {X Y L V : Type} {k n : Nat}

def realises (f : X → Y) (dom : X → Prop) (k : Nat) :=
  ∃ read : Fin k → Option Y, ∀ x, dom x → ∃ t, read t = some (f x)

/-- The distinct attained rows count the exact number of codes required.
    An equality test on row values is explicit in the upper bound. -/
theorem exact_width [DecidableEq Y] (f : X → Y) (dom : X → Prop) (reps : List Y)
    (nd : reps.Nodup) (full : ∀ y, y ∈ reps ↔ ∃ x, dom x ∧ f x = y) :
    realises f dom k ↔ reps.length ≤ k := by
  constructor
  · rintro ⟨read,works⟩
    refine rank_lower nd read ?_
    intro y hy
    obtain ⟨x,hx,rfl⟩ := (full y).mp hy
    exact works x hx
  · intro cap
    exact ⟨fun t => reps[t.val]?,fun x hx =>
      rank_upper reps cap (f x) ((full (f x)).mpr ⟨x,hx,rfl⟩)⟩

def row (f : List L → Y) (u : List L) : List L → Y := fun v => f (u ++ v)

theorem consume (f : List L → Y) (u v : List L) :
    row (row f u) v = row f (u ++ v) := by
  funext w
  simp [row]

theorem right_stable (f : List L → Y) (u u' : List L)
    (h : row f u = row f u') (v : List L) : row f (u ++ v) = row f (u' ++ v) := by
  rw [← consume, ← consume, h]

theorem recover_here (f : List L → Y) (u : List L) : row f u [] = f u := by simp [row]

/-- Future tests may depend on the suffix and on its answer, without
    accessing distinctions between two prefixes that the compiler erased. -/
theorem condition_stable {B : Type} (test : List L → Y → B) {f g : List L → Y} (h : f = g) :
    (fun z => test z (f z)) = fun z => test z (g z) := by rw [h]

theorem right_derivative (E : Rel V L) (A : V → Prop) (h : L → Bits n)
    (x : V) (s t : Bits n) (u : List L) :
    row (residual E A h x s t) u =
    fun w => ∃ b, through E x u b ∧ residual E A h b (add s (delta h u)) t w := by
  funext w
  exact propext (residual_cut E A h x s t u w)

/-- If a particular prefix reaches a unique controller, a single residual
    at that controller suffices. Otherwise the right derivative is a union. -/
theorem unique_endpoint (E : Rel V L) (A : V → Prop) (h : L → Bits n)
    (x y : V) (s t : Bits n) (u : List L) (hit : through E x u y)
    (unique : ∀ z, through E x u z → z = y) :
    row (residual E A h x s t) u = residual E A h y (add s (delta h u)) t := by
  rw [right_derivative]
  funext w
  apply propext
  constructor
  · rintro ⟨z,hz,k⟩
    rwa [unique z hz] at k
  · exact fun k => ⟨y,hit,k⟩

instance bitsDecEq : DecidableEq (Bits n) := fun x y =>
  if h : ∀ i ∈ List.finRange n, x i = y i
  then isTrue (funext fun i => h i (List.mem_finRange i))
  else isFalse (fun e => h (fun i _ => congrFun e i))

/-- A common abstract value may be used for absence. Use a separate sentinel
    when a present value of zero is an observable event. -/
def masked (blank : Y) (f : List L → Y) (h : L → Bits n)
    (r : Bits n) (w : List L) : Y :=
  if delta h w = r then f w else blank

theorem nonblank (blank : Y) (f : List L → Y) (h : L → Bits n)
    (r : Bits n) (w : List L) :
    masked blank f h r w ≠ blank ↔ delta h w = r ∧ f w ≠ blank := by
  by_cases e : delta h w = r <;> simp [masked,e]

/-- Equality of observed counts, masses or tagged support values. A visible
    witness enforces one common budget and all in-budget payloads. -/
theorem payload_iff (blank : Y) (f g : List L → Y) (h : L → Bits n)
    (r t : Bits n) (liveRow : ∃ w, masked blank f h r w ≠ blank) :
    masked blank f h r = masked blank g h t ↔
    r = t ∧ ∀ w, delta h w = r → f w = g w := by
  constructor
  · intro eq
    obtain ⟨w,hw⟩ := liveRow
    have a := ((nonblank blank f h r w).mp hw).1
    rw [eq] at hw
    have b := ((nonblank blank g h t w).mp hw).1
    have rt := a.symm.trans b
    refine ⟨rt,?_⟩
    intro z hz
    have x := congrFun eq z
    rw [← rt] at x
    simpa [masked,hz] using x
  · rintro ⟨rfl,eq⟩
    funext w
    by_cases e : delta h w = r
    · simp [masked,e,eq w e]
    · simp [masked,e]

theorem reached_zero (h : L → Bits n) (r : Bits n) (w : List L) (hw : delta h w = r) :
    masked none (fun _ => some (0:Nat)) h r w ≠ none ∧
    masked (0:Nat) (fun _ => 0) h r w = 0 := by simp [masked,hw]

end Compiler
end Reuse
