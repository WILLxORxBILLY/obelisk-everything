import Std
namespace Obelisk

structure Model (V : Type) where
  zero : V
  add : V → V → V
  B : V → V → Bool
  self : ∀ x, B x x = false
  sym : ∀ x y, B x y = B y x
  right : ∀ x y z, B x (add y z) = xor (B x y) (B x z)
  cold : ∀ x, B x zero = false
  ext : ∀ x y, (∀ r : V → Bool, r zero = false →
    (∀ a b, r (add a b) = xor (r a) (r b)) → r x = r y) → x = y

variable {V : Type} (M : Model V)
def P (a x : V) := if M.B a x then M.add a x else M.zero
def T (a x : V) := if M.B a x then M.add x a else x

theorem restore (x y : V) (h : M.B x y = true) : P M (P M x y) y = x := by
  have e := M.sym y x
  have h' : M.B (M.add x y) y = true := by rw [M.sym, M.right, e, h, M.self]; rfl
  apply M.ext
  intro r hz hr
  simp [P, h, h', hr]

theorem turnFree (a x : V) :
    T M a x = M.add x (P M x (M.add a x)) := by
  have e := M.sym x a
  apply M.ext
  intro r hz hr
  cases h : M.B a x <;> simp [T,P,M.right,M.self,e,h,hr,hz] <;> cases r a <;> cases r x <;> rfl

theorem productFree (a x : V) :
    P M a x = M.add x (T M (M.add a x) x) := by
  have h' : M.B (M.add a x) x = M.B a x := by
    rw [M.sym, M.right, M.sym x a, M.self]; simp
  apply M.ext
  intro r hz hr
  cases h : M.B a x <;> simp [T,P,h',h,hr,hz]

def gate (x y z : V) :=
  M.add (P M x y) (M.add (P M z (P M x (M.add x y)))
    (P M y (M.add x (M.add z (P M y z)))))

theorem independent (x y z : V) :
    gate M x y z = if M.B x y then z else M.zero := by
  have e := M.sym y x
  have f := M.sym z y
  apply M.ext
  intro r hz hr
  cases h : M.B x y <;> cases k : M.B y z <;>
    simp [gate,P,M.right,M.self,M.cold,e,f,h,k,hr,hz] <;>
    cases r x <;> cases r y <;> cases r z <;> rfl

inductive Expr (I : Type)
  | leaf (i : I)
  | other (a b : Expr I)
  | prod (a b : Expr I)

variable {I : Type}
def eval (v : I → V) : Expr I → V
  | .leaf i => v i
  | .other a b => M.add (eval v a) (eval v b)
  | .prod a b => P M (eval v a) (eval v b)

inductive Tree (I : Type)
  | out (e : Expr I)
  | test (i j : I) (hi lo : Tree I)

def readTree (v : I → V) : Tree I → V
  | .out e => eval M v e
  | .test i j hi lo => if M.B (v i) (v j) then readTree v hi else readTree v lo

def mask (x y z : Expr I) : Expr I :=
  .other (.prod x y) (.other (.prod z (.prod x (.other x y)))
    (.prod y (.other x (.other z (.prod y z)))))

def compile : Tree I → Expr I
  | .out e => e
  | .test i j hi lo =>
    .other (compile lo) (mask (.leaf i) (.leaf j) (.other (compile hi) (compile lo)))

theorem compiled (v : I → V) (t : Tree I) :
    eval M v (compile t) = readTree M v t := by
  have hg : ∀ a b c : Expr I, eval M v (mask a b c) =
      gate M (eval M v a) (eval M v b) (eval M v c) := by intros; rfl
  induction t with
  | out => rfl
  | test i j hi lo ih il =>
    rw [compile,eval,hg,independent]
    simp only [eval,ih,il,readTree]
    apply M.ext
    intro r hz hr
    cases h : M.B (v i) (v j) <;> simp [hr,hz] <;> cases r (readTree M v lo) <;> cases r (readTree M v hi) <;> rfl

theorem obstruction (h : V → V) (pres : ∀ x y, M.B (h x) (h y) = M.B x y)
    (v a : V) (fixed : h a = a) : M.B (M.add v (h v)) a = false := by
  have e := pres a v
  rw [fixed] at e
  rw [M.sym, M.right, e]
  simp

-- No predicate of the entire static input separates the two expansions.
theorem noDetection {S E : Type} (s : S) (e : E) (test : S → Prop) :
    ¬ (∀ trace : List E, test s ↔ trace ≠ []) := by
  intro h
  exact (h []).mp ((h [e]).mpr (by simp)) rfl

-- A positive exchange itself allows unlimited strict predecessors.
theorem before (x y : V) (hot : M.B x y = true) :
    T M (M.add x y) x = y ∧ T M (M.add x y) y = x := by
  have e := M.sym y x
  have a : M.B (M.add x y) x = true := by rw [M.sym,M.right,M.self,hot]; rfl
  have b : M.B (M.add x y) y = true := by rw [M.sym,M.right,e,hot,M.self]; rfl
  constructor <;> apply M.ext <;> intro r hz hr <;> simp [T,a,b,hr] <;> cases r x <;> cases r y <;> rfl

#print axioms restore
#print axioms turnFree
#print axioms productFree
#print axioms independent
#print axioms compiled
#print axioms obstruction
#print axioms noDetection
#print axioms before
end Obelisk
