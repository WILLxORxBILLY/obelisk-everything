import Init
set_option autoImplicit false
/-!
The grammar step of 11b and 14e, for every carrier, and the turn assembled from it.

Definitions `Sym` and `SilentDiag` are those of the register's own kernel
(`20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/Fundamental.lean`): F2's
symmetry and self-silence.  A law about a pair (u, v) that singles out nothing else may use only
leaves anchored at u and v (D3: no names, literals, constants or binders; F3: a leaf is named by
its anchor), combined with `other` (XOR, F4/F7) and `change` (AND, F9); the constant 1 only if
supplied (F6).

Results:
* `law_shape`: every such law is `c XOR (d AND D u v)`; with no constant, `c = false`.
* `bare_laws`: with no constant, a law is "nothing" or "D" itself.
* `witnessed_performs_every_positive`: if the law selects some positive pair (F2 read as
  witnessed), it selects every positive pair: no priority.
* `turn_from_grammar`: an update whose two coefficients are such laws, that merges no two
  profiles and keeps neither, is the identity or the turn.
-/
namespace PairLaw

def Sym {U : Type} (D : U → U → Bool) : Prop := ∀ a b, D a b = D b a
def SilentDiag {U : Type} (D : U → U → Bool) : Prop := ∀ a, D a a = false

inductive Law where
  | uu | uv | vu | vv            -- the four anchored leaves
  | one                          -- the constant 1, only if supplied
  | other (s t : Law)            -- XOR
  | change (s t : Law)           -- AND
  deriving Repr

def eval {U : Type} (D : U → U → Bool) (u v : U) : Law → Bool
  | .uu => D u u | .uv => D u v | .vu => D v u | .vv => D v v
  | .one => true
  | .other s t => xor (eval D u v s) (eval D u v t)
  | .change s t => (eval D u v s) && (eval D u v t)

def bare : Law → Prop
  | .one => False
  | .other s t => bare s ∧ bare t
  | .change s t => bare s ∧ bare t
  | _ => True

theorem law_shape {U : Type} (D : U → U → Bool) (hs : Sym D) (hd : SilentDiag D) :
    ∀ t : Law, ∃ c d : Bool, (bare t → c = false) ∧ ∀ u v, eval D u v t = xor c (d && D u v)
  | .uu => ⟨false, false, fun _ => rfl, fun u v => by show D u u = _; rw [hd u]; cases D u v <;> rfl⟩
  | .vv => ⟨false, false, fun _ => rfl, fun u v => by show D v v = _; rw [hd v]; cases D u v <;> rfl⟩
  | .uv => ⟨false, true, fun _ => rfl, fun u v => by show D u v = _; cases D u v <;> rfl⟩
  | .vu => ⟨false, true, fun _ => rfl, fun u v => by show D v u = _; rw [hs v u]; cases D u v <;> rfl⟩
  | .one => ⟨true, false, fun h => False.elim h, fun u v => by show true = _; cases D u v <;> rfl⟩
  | .other s t => by
      obtain ⟨c1, d1, b1, h1⟩ := law_shape D hs hd s
      obtain ⟨c2, d2, b2, h2⟩ := law_shape D hs hd t
      refine ⟨xor c1 c2, xor d1 d2, fun hb => ?_, fun u v => ?_⟩
      · rw [b1 hb.1, b2 hb.2]; rfl
      · show xor (eval D u v s) (eval D u v t) = _
        rw [h1, h2]
        cases c1 <;> cases c2 <;> cases d1 <;> cases d2 <;> cases D u v <;> rfl
  | .change s t => by
      obtain ⟨c1, d1, b1, h1⟩ := law_shape D hs hd s
      obtain ⟨c2, d2, b2, h2⟩ := law_shape D hs hd t
      refine ⟨c1 && c2, xor (xor (c1 && d2) (d1 && c2)) (d1 && d2), fun hb => ?_, fun u v => ?_⟩
      · rw [b1 hb.1]; rfl
      · show (eval D u v s && eval D u v t) = _
        rw [h1, h2]
        cases c1 <;> cases c2 <;> cases d1 <;> cases d2 <;> cases D u v <;> rfl

theorem bare_laws {U : Type} (D : U → U → Bool) (hs : Sym D) (hd : SilentDiag D)
    (t : Law) (hb : bare t) :
    (∀ u v, eval D u v t = false) ∨ (∀ u v, eval D u v t = D u v) := by
  obtain ⟨c, d, bc, h⟩ := law_shape D hs hd t
  have hc := bc hb
  cases d
  · left; intro u v; rw [h, hc]; rfl
  · right; intro u v; rw [h, hc]; cases D u v <;> rfl

theorem witnessed_performs_every_positive {U : Type} (D : U → U → Bool) (hs : Sym D)
    (hd : SilentDiag D) (t : Law)
    (witnessed : ∃ u v, D u v = true ∧ eval D u v t = true) :
    ∀ u v, D u v = true → eval D u v t = true := by
  obtain ⟨c, d, _, h⟩ := law_shape D hs hd t
  obtain ⟨u0, v0, hD0, he0⟩ := witnessed
  intro u v hD
  rw [h] at he0 ⊢
  rw [hD0] at he0
  rw [hD]
  exact he0

/-- The update of target x by actor a with coefficient laws `tx` (on x) and `ta` (on a):
    `F x = (tx ? x : 0) + (ta ? a : 0)`, each law read at the pair (a, x). -/
def upd {V : Type} (D : V → V → Bool) (a : V) (addA : V → V) (zero : V) (tx ta : Law) (x : V) : V :=
  if eval D a x tx then (if eval D a x ta then addA x else x)
  else (if eval D a x ta then addA zero else zero)

theorem turn_from_grammar {V : Type} (D : V → V → Bool) (hs : Sym D) (hd : SilentDiag D)
    (a : V) (addA : V → V) (zero : V) (tx ta : Law)
    (moves : ∀ z, addA z ≠ z)
    (silent : ∀ z, D a (addA z) = D a z)
    (dzero : D a zero = false)
    (visible : ∃ z, D a z = true)
    (inj : ∀ x y, upd D a addA zero tx ta x = upd D a addA zero tx ta y → x = y)
    (keep0 : upd D a addA zero tx ta zero = zero) :
    (∀ x, upd D a addA zero tx ta x = x) ∨
    (∀ x, upd D a addA zero tx ta x = (if D a x then addA x else x)) := by
  obtain ⟨cx, dx, _, hx⟩ := law_shape D hs hd tx
  obtain ⟨ca, da, _, ha⟩ := law_shape D hs hd ta
  obtain ⟨z, hz⟩ := visible
  have sa : D a (addA zero) = false := by rw [silent, dzero]
  have sz : D a (addA z) = true := by rw [silent, hz]
  have key : ∀ x, upd D a addA zero tx ta x =
      (if xor cx (dx && D a x) then (if xor ca (da && D a x) then addA x else x)
       else (if xor ca (da && D a x) then addA zero else zero)) := by
    intro x; simp only [upd, hx, ha]
  -- coefficient of x is 1 on silent targets
  have a0 : cx = true := by
    cases h : cx
    · exfalso
      have e := inj zero (addA zero) (by rw [key, key, dzero, sa, h]; simp)
      exact moves zero e.symm
    · rfl
  -- and on positive targets
  have a1 : xor cx dx = true := by
    cases h : xor cx dx
    · exfalso
      have h' : xor cx (dx && true) = false := by simpa using h
      have e := inj z (addA z) (by rw [key, key, hz, sz, h']; simp)
      exact moves z e.symm
    · rfl
  have dx0 : dx = false := by
    rw [a0] at a1
    cases hdx : dx
    · rfl
    · rw [hdx] at a1; exact absurd a1 (by decide)
  -- neither stays neither
  have ca0 : ca = false := by
    cases h : ca
    · rfl
    · exfalso
      have k := keep0
      rw [key, dzero, a0, h] at k
      simp at k
      exact moves zero k
  cases hda : da
  · left; intro x; rw [key, a0, dx0, ca0, hda]; cases D a x <;> rfl
  · right; intro x; rw [key, a0, dx0, ca0, hda]; cases D a x <;> rfl

end PairLaw
#print axioms PairLaw.law_shape
#print axioms PairLaw.bare_laws
#print axioms PairLaw.witnessed_performs_every_positive
#print axioms PairLaw.turn_from_grammar
