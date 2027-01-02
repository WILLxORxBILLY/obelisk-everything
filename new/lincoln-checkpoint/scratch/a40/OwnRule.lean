/-
OwnRule.lean -- must there be one rule for all pairs? Lean 4.15.0 core only. No `sorry`. No imports.
Agent-written, Dec 31, 2026 (Maldacena session). Step 200. Steps 184, 188 and 196 ask for one table: what [u, v] is to w is fixed by what u is to w and v is to w, the same way for every pair u, v. Here every pair may have a rule of its own, and one for each side.
A comparison D has two answers, for a and b in each order, also for a thing with itself. Whenever D u v is yes, a thing c is there that u and v make (`Made`):
  left    two that u answers alike, and v answers alike, c answers alike.      right   two that answer u alike, and v alike, answer c alike.
          (c brings in nothing that u and v do not see. Nothing is said of other pairs.)
  new     by what c is to u and to v, it can be told from nothing, from u and from v. Also when u and v are one thing.
Some two things u and v are other to each other, both ways.
Results, for any number of things:
1. `self`       nothing is other to itself.      2. `both_ways`   what a is to b, b is to a, for all a and b.
3. `own_rule`   for EVERY pair u, v and every c that they make: c is other to w just when exactly one of u and v is. So all rules are one rule, the sum.
4. `short_road` a short proof of the same, with "a silent maker changes nothing" (Lincoln session, Quiet.lean) in place of "new to both" and of the first three places of the rule.
Each premise removed: `one_side` (only `left`: six things, one way somewhere), `without_alike` (four things, each other to the others). For the rest: `SameAndOther.without_new`, `without_one`, `Ways.round`.
How it is proved. Each lemma a1 to b5 is a statement about finitely many yes-or-no values. A small program (gen.py, in the scratch folder of the session) looked for the splits and wrote them down; Lean checks each. The lemmas say nothing by themselves; read from `Made` and from `self` on.
-/
namespace OwnRule
variable {U : Type}
/-- a rule with two inputs, by its four places -/
def tab (a b c d p q : Bool) : Bool := match p, q with | false, false => a | false, true => b | true, false => c | true, true => d
/-- c is what u and v make -/
structure Made (D : U → U → Bool) (u v c : U) : Prop where
  left : ∀ w w', D u w = D u w' → D v w = D v w' → D c w = D c w'
  right : ∀ w w', D w u = D w' u → D w v = D w' v → D w c = D w' c
  nothing : ¬ (D c u = false ∧ D c v = false)
  first : ¬ (D c u = D u u ∧ D c v = D u v)
  second : ¬ (D c u = D v u ∧ D c v = D v v)
def World (D : U → U → Bool) : Prop := ∀ u v, D u v = true → ∃ c, Made D u v c
variable {D : U → U → Bool}
/-- **Nothing is other to itself** (step 196). -/
theorem self (W : World D) (z : U) : D z z = false := by
  cases k : D z z with
  | false => rfl
  | true => obtain ⟨c, m⟩ := W z z k; exfalso; cases e : D c z with
    | false => exact m.nothing ⟨e, e⟩
    | true => exact m.first ⟨e.trans k.symm, e.trans k.symm⟩
/-- the rule of one pair, read off from who is answered alike -/
theorem rule {f g h : U → Bool} (a : ∀ w w', f w = f w' → g w = g w' → h w = h w') : ∃ a b c d : Bool, ∀ w, h w = tab a b c d (f w) (g w) := by
  have pick : ∀ p q : Bool, ∃ r : Bool, ∀ w, f w = p → g w = q → h w = r := fun p q => by
    rcases Classical.em (∃ w, f w = p ∧ g w = q) with ⟨w, i, j⟩ | n
    · exact ⟨h w, fun w' i' j' => a w' w (i'.trans i.symm) (j'.trans j.symm)⟩
    · exact ⟨false, fun w i j => (n ⟨w, i, j⟩).elim⟩
  obtain ⟨a, ha⟩ := pick false false; obtain ⟨b, hb⟩ := pick false true; obtain ⟨c, hc⟩ := pick true false; obtain ⟨d, hd⟩ := pick true true
  refine ⟨a, b, c, d, fun w => ?_⟩
  cases i : f w <;> cases j : g w
  · exact ha w i j
  · exact hb w i j
  · exact hc w i j
  · exact hd w i j
theorem differ {a b c d : Bool} (h : ¬ (a = b ∧ c = d)) : (xor a b || xor c d) = true := by
  cases a <;> cases b <;> cases c <;> cases d <;> first | rfl | exact (h ⟨rfl, rfl⟩).elim
theorem opened (_ : ∀ a, D a a = false) {u v c : U} (m : Made D u v c) (_ : D u v = true) : ∃ a b c' d a' b' c'' d' : Bool, (∀ w, D c w = tab a b c' d (D u w) (D v w)) ∧ (∀ w, D w c = tab a' b' c'' d' (D w u) (D w v)) ∧
    (D c u || D c v) = true ∧ (xor (D c u) (D u u) || xor (D c v) (D u v)) = true ∧ (xor (D c u) (D v u) || xor (D c v) (D v v)) = true := by
  obtain ⟨a, b, c', d, l⟩ := rule (f := D u) (g := D v) (h := D c) m.left
  obtain ⟨a', b', c'', d', r⟩ := rule (f := fun w => D w u) (g := fun w => D w v) (h := fun w => D w c) m.right
  refine ⟨a, b, c', d, a', b', c'', d', l, r, ?_, differ m.first, differ m.second⟩
  cases i : D c u <;> cases j : D c v <;> first | rfl | exact (m.nothing ⟨i, j⟩).elim
/-! ## Finite pieces, written by a program -/
theorem a1 (uu uv vu vv cu cv : Bool) (zu : uu = false) (zv : vv = false) (fuv : uv = true) (fvu : vu = true) (fcu : cu = false) (nc : (cu || cv) = true) (mc : (xor cu uu || xor cv uv) = true) : False := by
  obtain rfl : uu = false := by cases uu with | true => exact Bool.noConfusion (show true = false from zu) | false => rfl
  obtain rfl : uv = true := by cases uv with | false => exact Bool.noConfusion (show false = true from fuv) | true => rfl
  obtain rfl : vu = true := by cases vu with | false => exact Bool.noConfusion (show false = true from fvu) | true => rfl
  obtain rfl : vv = false := by cases vv with | true => exact Bool.noConfusion (show true = false from zv) | false => rfl
  obtain rfl : cu = false := by cases cu with | true => exact Bool.noConfusion (show true = false from fcu) | false => rfl
  obtain rfl : cv = true := by cases cv with | false => exact Bool.noConfusion (show false = true from nc) | true => rfl
  exact Bool.noConfusion (show false = true from mc)
theorem a2 (uu uv vu vv cu cv cc t00c t01c t10c t11c : Bool) (zu : uu = false) (zv : vv = false) (zc : cc = false) (fuv : uv = true) (fvu : vu = true) (fcv : cv = false) (Lcv : cv = tab t00c t01c t10c t11c uv vv) (nc : (cu || cv) = true) (qc : (xor cu vu || xor cv vv) = true) : False := by
  obtain rfl : uu = false := by cases uu with | true => exact Bool.noConfusion (show true = false from zu) | false => rfl
  obtain rfl : uv = true := by cases uv with | false => exact Bool.noConfusion (show false = true from fuv) | true => rfl
  obtain rfl : vu = true := by cases vu with | false => exact Bool.noConfusion (show false = true from fvu) | true => rfl
  obtain rfl : vv = false := by cases vv with | true => exact Bool.noConfusion (show true = false from zv) | false => rfl
  obtain rfl : cv = false := by cases cv with | true => exact Bool.noConfusion (show true = false from fcv) | false => rfl
  obtain rfl : cc = false := by cases cc with | true => exact Bool.noConfusion (show true = false from zc) | false => rfl
  obtain rfl : t10c = false := by cases t10c with | true => exact Bool.noConfusion (show false = true from Lcv) | false => rfl
  obtain rfl : cu = true := by cases cu with | false => exact Bool.noConfusion (show false = true from nc) | true => rfl
  exact Bool.noConfusion (show false = true from qc)
theorem a3 (uu uv uc vu vv vc cu cv cc du dc dd t00c t01c t10c t11c s00c s01c s10c s11c t00d t01d t10d t11d : Bool) (zu : uu = false) (zv : vv = false) (zc : cc = false) (zd : dd = false) (fuv : uv = true) (fvu : vu = true) (fuc : uc = false) (fdc : dc = false) (Lcu : cu = tab t00c t01c t10c t11c uu vu) (Lcv : cv = tab t00c t01c t10c t11c uv vv) (Lcc : cc = tab t00c t01c t10c t11c uc vc) (Ruc : uc = tab s00c s01c s10c s11c uu uv) (Rcc : cc = tab s00c s01c s10c s11c cu cv) (qc : (xor cu vu || xor cv vv) = true) (pd : cu = true) (Ldc : dc = tab t00d t01d t10d t11d cc uc) (nd : (dc || du) = true) (md : (xor dc cc || xor du cu) = true) : False := by
  obtain rfl : uu = false := by cases uu with | true => exact Bool.noConfusion (show true = false from zu) | false => rfl
  obtain rfl : uv = true := by cases uv with | false => exact Bool.noConfusion (show false = true from fuv) | true => rfl
  obtain rfl : uc = false := by cases uc with | true => exact Bool.noConfusion (show true = false from fuc) | false => rfl
  obtain rfl : vu = true := by cases vu with | false => exact Bool.noConfusion (show false = true from fvu) | true => rfl
  obtain rfl : vv = false := by cases vv with | true => exact Bool.noConfusion (show true = false from zv) | false => rfl
  obtain rfl : cu = true := by cases cu with | false => exact Bool.noConfusion (show false = true from pd) | true => rfl
  obtain rfl : cv = true := by cases cv with | false => exact Bool.noConfusion (show false = true from qc) | true => rfl
  obtain rfl : cc = false := by cases cc with | true => exact Bool.noConfusion (show true = false from zc) | false => rfl
  obtain rfl : dc = false := by cases dc with | true => exact Bool.noConfusion (show true = false from fdc) | false => rfl
  obtain rfl : dd = false := by cases dd with | true => exact Bool.noConfusion (show true = false from zd) | false => rfl
  obtain rfl : t01c = true := by cases t01c with | false => exact Bool.noConfusion (show true = false from Lcu) | true => rfl
  obtain rfl : t10c = true := by cases t10c with | false => exact Bool.noConfusion (show true = false from Lcv) | true => rfl
  obtain rfl : s01c = false := by cases s01c with | true => exact Bool.noConfusion (show false = true from Ruc) | false => rfl
  obtain rfl : s11c = false := by cases s11c with | true => exact Bool.noConfusion (show false = true from Rcc) | false => rfl
  obtain rfl : t00d = false := by cases t00d with | true => exact Bool.noConfusion (show false = true from Ldc) | false => rfl
  obtain rfl : vc = false := by cases vc with | true => exact Bool.noConfusion (show false = true from Lcc) | false => rfl
  obtain rfl : du = true := by cases du with | false => exact Bool.noConfusion (show false = true from nd) | true => rfl
  exact Bool.noConfusion (show false = true from md)
theorem a4 (uu uv uc vu vv vc vd ve cu cv cc cd du dv dc dd eu ev ec ed ee t00c t01c t10c t11c s00c s01c s10c s11c t00d t01d t10d t11d s00d s01d s10d s11d t00e t01e t10e t11e s00e s01e s10e s11e : Bool) (zu : uu = false) (zv : vv = false) (zc : cc = false) (zd : dd = false) (ze : ee = false) (fuv : uv = true) (fvu : vu = true) (fuc : uc = false) (Lcu : cu = tab t00c t01c t10c t11c uu vu) (Lcv : cv = tab t00c t01c t10c t11c uv vv) (Lcc : cc = tab t00c t01c t10c t11c uc vc) (Ruc : uc = tab s00c s01c s10c s11c uu uv) (Rvc : vc = tab s00c s01c s10c s11c vu vv) (Rcc : cc = tab s00c s01c s10c s11c cu cv) (Rdc : dc = tab s00c s01c s10c s11c du dv) (Rec : ec = tab s00c s01c s10c s11c eu ev) (qc : (xor cu vu || xor cv vv) = true) (pd : cu = true) (Ldu : du = tab t00d t01d t10d t11d cu uu) (Ldv : dv = tab t00d t01d t10d t11d cv uv) (Ldc : dc = tab t00d t01d t10d t11d cc uc) (Rvd : vd = tab s00d s01d s10d s11d vc vu) (Rcd : cd = tab s00d s01d s10d s11d cc cu) (Rdd : dd = tab s00d s01d s10d s11d dc du) (Red : ed = tab s00d s01d s10d s11d ec eu) (pe : dc = true) (Leu : eu = tab t00e t01e t10e t11e du cu) (Lev : ev = tab t00e t01e t10e t11e dv cv) (Lec : ec = tab t00e t01e t10e t11e dc cc) (Rve : ve = tab s00e s01e s10e s11e vd vc) (Ree : ee = tab s00e s01e s10e s11e ed ec) (ne : (ed || ec) = true) (me : (xor ed dd || xor ec dc) = true) (qe : (xor ed cd || xor ec cc) = true) : False := by
  obtain rfl : uu = false := by cases uu with | true => exact Bool.noConfusion (show true = false from zu) | false => rfl
  obtain rfl : uv = true := by cases uv with | false => exact Bool.noConfusion (show false = true from fuv) | true => rfl
  obtain rfl : uc = false := by cases uc with | true => exact Bool.noConfusion (show true = false from fuc) | false => rfl
  obtain rfl : vu = true := by cases vu with | false => exact Bool.noConfusion (show false = true from fvu) | true => rfl
  obtain rfl : vv = false := by cases vv with | true => exact Bool.noConfusion (show true = false from zv) | false => rfl
  obtain rfl : cu = true := by cases cu with | false => exact Bool.noConfusion (show false = true from pd) | true => rfl
  obtain rfl : cv = true := by cases cv with | false => exact Bool.noConfusion (show false = true from qc) | true => rfl
  obtain rfl : cc = false := by cases cc with | true => exact Bool.noConfusion (show true = false from zc) | false => rfl
  obtain rfl : dc = true := by cases dc with | false => exact Bool.noConfusion (show false = true from pe) | true => rfl
  obtain rfl : dd = false := by cases dd with | true => exact Bool.noConfusion (show true = false from zd) | false => rfl
  obtain rfl : ee = false := by cases ee with | true => exact Bool.noConfusion (show true = false from ze) | false => rfl
  obtain rfl : t01c = true := by cases t01c with | false => exact Bool.noConfusion (show true = false from Lcu) | true => rfl
  obtain rfl : t10c = true := by cases t10c with | false => exact Bool.noConfusion (show true = false from Lcv) | true => rfl
  obtain rfl : s01c = false := by cases s01c with | true => exact Bool.noConfusion (show false = true from Ruc) | false => rfl
  obtain rfl : s11c = false := by cases s11c with | true => exact Bool.noConfusion (show false = true from Rcc) | false => rfl
  obtain rfl : t00d = true := by cases t00d with | false => exact Bool.noConfusion (show true = false from Ldc) | true => rfl
  obtain rfl : vc = false := by cases vc with | true => exact Bool.noConfusion (show false = true from Lcc) | false => rfl
  obtain rfl : t00c = false := by cases t00c with | true => exact Bool.noConfusion (show false = true from Lcc) | false => rfl
  obtain rfl : s10c = false := by cases s10c with | true => exact Bool.noConfusion (show false = true from Rvc) | false => rfl
  cases du with
  | false =>
    obtain rfl : dv = false := by cases dv with | true => exact Bool.noConfusion (show true = false from Rdc) | false => rfl
    obtain rfl : s00c = true := by cases s00c with | false => exact Bool.noConfusion (show true = false from Rdc) | true => rfl
    obtain rfl : t10d = false := by cases t10d with | true => exact Bool.noConfusion (show false = true from Ldu) | false => rfl
    obtain rfl : t11d = false := by cases t11d with | true => exact Bool.noConfusion (show false = true from Ldv) | false => rfl
    obtain rfl : s10d = false := by cases s10d with | true => exact Bool.noConfusion (show false = true from Rdd) | false => rfl
    cases eu with
    | false =>
      obtain rfl : t01e = false := by cases t01e with | true => exact Bool.noConfusion (show false = true from Leu) | false => rfl
      obtain rfl : ev = false := by cases ev with | true => exact Bool.noConfusion (show true = false from Lev) | false => rfl
      obtain rfl : ec = true := by cases ec with | false => exact Bool.noConfusion (show false = true from Rec) | true => rfl
      obtain rfl : ed = true := by cases ed with | false => exact Bool.noConfusion (show false = true from me) | true => rfl
      exact Bool.noConfusion (show true = false from Red)
    | true =>
      obtain rfl : t01e = true := by cases t01e with | false => exact Bool.noConfusion (show true = false from Leu) | true => rfl
      obtain rfl : ev = true := by cases ev with | false => exact Bool.noConfusion (show false = true from Lev) | true => rfl
      obtain rfl : ec = false := by cases ec with | true => exact Bool.noConfusion (show true = false from Rec) | false => rfl
      obtain rfl : ed = true := by cases ed with | false => exact Bool.noConfusion (show false = true from ne) | true => rfl
      obtain rfl : s01d = true := by cases s01d with | false => exact Bool.noConfusion (show true = false from Red) | true => rfl
      obtain rfl : t10e = false := by cases t10e with | true => exact Bool.noConfusion (show false = true from Lec) | false => rfl
      obtain rfl : s10e = false := by cases s10e with | true => exact Bool.noConfusion (show false = true from Ree) | false => rfl
      obtain rfl : vd = true := by cases vd with | false => exact Bool.noConfusion (show false = true from Rvd) | true => rfl
      obtain rfl : ve = false := by cases ve with | true => exact Bool.noConfusion (show true = false from Rve) | false => rfl
      obtain rfl : cd = true := by cases cd with | false => exact Bool.noConfusion (show false = true from Rcd) | true => rfl
      exact Bool.noConfusion (show false = true from qe)
  | true =>
    obtain rfl : dv = true := by cases dv with | false => exact Bool.noConfusion (show true = false from Rdc) | true => rfl
    exact Bool.noConfusion (show true = false from Rdc)
theorem a5 (uu uv uc vu vv vc cu cv cc t00c t01c t10c t11c s00c s01c s10c s11c : Bool) (zu : uu = false) (zv : vv = false) (zc : cc = false) (fuv : uv = true) (fvu : vu = true) (fuc : uc = true) (fvc : vc = false) (Lcv : cv = tab t00c t01c t10c t11c uv vv) (Lcc : cc = tab t00c t01c t10c t11c uc vc) (Ruc : uc = tab s00c s01c s10c s11c uu uv) (Rvc : vc = tab s00c s01c s10c s11c vu vv) (nc : (cu || cv) = true) (qc : (xor cu vu || xor cv vv) = true) : False := by
  obtain rfl : uu = false := by cases uu with | true => exact Bool.noConfusion (show true = false from zu) | false => rfl
  obtain rfl : uv = true := by cases uv with | false => exact Bool.noConfusion (show false = true from fuv) | true => rfl
  obtain rfl : uc = true := by cases uc with | false => exact Bool.noConfusion (show false = true from fuc) | true => rfl
  obtain rfl : vu = true := by cases vu with | false => exact Bool.noConfusion (show false = true from fvu) | true => rfl
  obtain rfl : vv = false := by cases vv with | true => exact Bool.noConfusion (show true = false from zv) | false => rfl
  obtain rfl : vc = false := by cases vc with | true => exact Bool.noConfusion (show true = false from fvc) | false => rfl
  obtain rfl : cc = false := by cases cc with | true => exact Bool.noConfusion (show true = false from zc) | false => rfl
  obtain rfl : t10c = false := by cases t10c with | true => exact Bool.noConfusion (show false = true from Lcc) | false => rfl
  obtain rfl : s01c = true := by cases s01c with | false => exact Bool.noConfusion (show true = false from Ruc) | true => rfl
  obtain rfl : s10c = false := by cases s10c with | true => exact Bool.noConfusion (show false = true from Rvc) | false => rfl
  obtain rfl : cv = false := by cases cv with | true => exact Bool.noConfusion (show true = false from Lcv) | false => rfl
  obtain rfl : cu = true := by cases cu with | false => exact Bool.noConfusion (show false = true from nc) | true => rfl
  exact Bool.noConfusion (show false = true from qc)
theorem a6 (uu uv uc vu vv vc cu cv cc t00c t01c t10c t11c s00c s01c s10c s11c : Bool) (zu : uu = false) (zv : vv = false) (zc : cc = false) (fuv : uv = true) (fvu : vu = true) (fuc : uc = true) (fvc : vc = true) (ft01c : t01c = false) (Lcu : cu = tab t00c t01c t10c t11c uu vu) (Lcc : cc = tab t00c t01c t10c t11c uc vc) (Ruc : uc = tab s00c s01c s10c s11c uu uv) (Rvc : vc = tab s00c s01c s10c s11c vu vv) (Rcc : cc = tab s00c s01c s10c s11c cu cv) (nc : (cu || cv) = true) : False := by
  obtain rfl : uu = false := by cases uu with | true => exact Bool.noConfusion (show true = false from zu) | false => rfl
  obtain rfl : uv = true := by cases uv with | false => exact Bool.noConfusion (show false = true from fuv) | true => rfl
  obtain rfl : uc = true := by cases uc with | false => exact Bool.noConfusion (show false = true from fuc) | true => rfl
  obtain rfl : vu = true := by cases vu with | false => exact Bool.noConfusion (show false = true from fvu) | true => rfl
  obtain rfl : vv = false := by cases vv with | true => exact Bool.noConfusion (show true = false from zv) | false => rfl
  obtain rfl : vc = true := by cases vc with | false => exact Bool.noConfusion (show false = true from fvc) | true => rfl
  obtain rfl : cc = false := by cases cc with | true => exact Bool.noConfusion (show true = false from zc) | false => rfl
  obtain rfl : t01c = false := by cases t01c with | true => exact Bool.noConfusion (show true = false from ft01c) | false => rfl
  obtain rfl : t11c = false := by cases t11c with | true => exact Bool.noConfusion (show false = true from Lcc) | false => rfl
  obtain rfl : s01c = true := by cases s01c with | false => exact Bool.noConfusion (show true = false from Ruc) | true => rfl
  obtain rfl : s10c = true := by cases s10c with | false => exact Bool.noConfusion (show true = false from Rvc) | true => rfl
  obtain rfl : cu = false := by cases cu with | true => exact Bool.noConfusion (show true = false from Lcu) | false => rfl
  obtain rfl : cv = true := by cases cv with | false => exact Bool.noConfusion (show false = true from nc) | true => rfl
  exact Bool.noConfusion (show false = true from Rcc)
theorem a7 (uu uv uc vu vv vc cu cv cc t00c t01c t10c t11c s00c s01c s10c s11c : Bool) (zu : uu = false) (zv : vv = false) (zc : cc = false) (fuv : uv = true) (fvu : vu = true) (fuc : uc = true) (fvc : vc = true) (ft10c : t10c = false) (Lcv : cv = tab t00c t01c t10c t11c uv vv) (Lcc : cc = tab t00c t01c t10c t11c uc vc) (Ruc : uc = tab s00c s01c s10c s11c uu uv) (Rvc : vc = tab s00c s01c s10c s11c vu vv) (Rcc : cc = tab s00c s01c s10c s11c cu cv) (nc : (cu || cv) = true) : False := by
  obtain rfl : uu = false := by cases uu with | true => exact Bool.noConfusion (show true = false from zu) | false => rfl
  obtain rfl : uv = true := by cases uv with | false => exact Bool.noConfusion (show false = true from fuv) | true => rfl
  obtain rfl : uc = true := by cases uc with | false => exact Bool.noConfusion (show false = true from fuc) | true => rfl
  obtain rfl : vu = true := by cases vu with | false => exact Bool.noConfusion (show false = true from fvu) | true => rfl
  obtain rfl : vv = false := by cases vv with | true => exact Bool.noConfusion (show true = false from zv) | false => rfl
  obtain rfl : vc = true := by cases vc with | false => exact Bool.noConfusion (show false = true from fvc) | true => rfl
  obtain rfl : cc = false := by cases cc with | true => exact Bool.noConfusion (show true = false from zc) | false => rfl
  obtain rfl : t10c = false := by cases t10c with | true => exact Bool.noConfusion (show true = false from ft10c) | false => rfl
  obtain rfl : t11c = false := by cases t11c with | true => exact Bool.noConfusion (show false = true from Lcc) | false => rfl
  obtain rfl : s01c = true := by cases s01c with | false => exact Bool.noConfusion (show true = false from Ruc) | true => rfl
  obtain rfl : s10c = true := by cases s10c with | false => exact Bool.noConfusion (show true = false from Rvc) | true => rfl
  obtain rfl : cv = false := by cases cv with | true => exact Bool.noConfusion (show true = false from Lcv) | false => rfl
  obtain rfl : cu = true := by cases cu with | false => exact Bool.noConfusion (show false = true from nc) | true => rfl
  exact Bool.noConfusion (show false = true from Rcc)
theorem a8 (uu uv uc vu vv vc cc t00c t01c t10c t11c : Bool) (zu : uu = false) (zv : vv = false) (zc : cc = false) (fuv : uv = true) (fvu : vu = true) (fuc : uc = true) (fvc : vc = true) (ft11c : t11c = true) (Lcc : cc = tab t00c t01c t10c t11c uc vc) : False := by
  obtain rfl : uu = false := by cases uu with | true => exact Bool.noConfusion (show true = false from zu) | false => rfl
  obtain rfl : uv = true := by cases uv with | false => exact Bool.noConfusion (show false = true from fuv) | true => rfl
  obtain rfl : uc = true := by cases uc with | false => exact Bool.noConfusion (show false = true from fuc) | true => rfl
  obtain rfl : vu = true := by cases vu with | false => exact Bool.noConfusion (show false = true from fvu) | true => rfl
  obtain rfl : vv = false := by cases vv with | true => exact Bool.noConfusion (show true = false from zv) | false => rfl
  obtain rfl : vc = true := by cases vc with | false => exact Bool.noConfusion (show false = true from fvc) | true => rfl
  obtain rfl : cc = false := by cases cc with | true => exact Bool.noConfusion (show true = false from zc) | false => rfl
  obtain rfl : t11c = true := by cases t11c with | false => exact Bool.noConfusion (show false = true from ft11c) | true => rfl
  exact Bool.noConfusion (show false = true from Lcc)
theorem a9 (uu uv uc vu vv vc cc t00c t01c t10c t11c s00c s01c s10c s11c : Bool) (zu : uu = false) (zv : vv = false) (zc : cc = false) (fuv : uv = true) (fvu : vu = true) (fuc : uc = true) (fvc : vc = true) (fs01c : s01c = false) (Lcc : cc = tab t00c t01c t10c t11c uc vc) (Ruc : uc = tab s00c s01c s10c s11c uu uv) : False := by
  obtain rfl : uu = false := by cases uu with | true => exact Bool.noConfusion (show true = false from zu) | false => rfl
  obtain rfl : uv = true := by cases uv with | false => exact Bool.noConfusion (show false = true from fuv) | true => rfl
  obtain rfl : uc = true := by cases uc with | false => exact Bool.noConfusion (show false = true from fuc) | true => rfl
  obtain rfl : vu = true := by cases vu with | false => exact Bool.noConfusion (show false = true from fvu) | true => rfl
  obtain rfl : vv = false := by cases vv with | true => exact Bool.noConfusion (show true = false from zv) | false => rfl
  obtain rfl : vc = true := by cases vc with | false => exact Bool.noConfusion (show false = true from fvc) | true => rfl
  obtain rfl : cc = false := by cases cc with | true => exact Bool.noConfusion (show true = false from zc) | false => rfl
  obtain rfl : t11c = false := by cases t11c with | true => exact Bool.noConfusion (show false = true from Lcc) | false => rfl
  obtain rfl : s01c = true := by cases s01c with | false => exact Bool.noConfusion (show true = false from Ruc) | true => rfl
  exact Bool.noConfusion (show true = false from fs01c)
theorem a10 (uu uv uc vu vv vc cc t00c t01c t10c t11c s00c s01c s10c s11c : Bool) (zu : uu = false) (zv : vv = false) (zc : cc = false) (fuv : uv = true) (fvu : vu = true) (fuc : uc = true) (fvc : vc = true) (fs10c : s10c = false) (Lcc : cc = tab t00c t01c t10c t11c uc vc) (Ruc : uc = tab s00c s01c s10c s11c uu uv) (Rvc : vc = tab s00c s01c s10c s11c vu vv) : False := by
  obtain rfl : uu = false := by cases uu with | true => exact Bool.noConfusion (show true = false from zu) | false => rfl
  obtain rfl : uv = true := by cases uv with | false => exact Bool.noConfusion (show false = true from fuv) | true => rfl
  obtain rfl : uc = true := by cases uc with | false => exact Bool.noConfusion (show false = true from fuc) | true => rfl
  obtain rfl : vu = true := by cases vu with | false => exact Bool.noConfusion (show false = true from fvu) | true => rfl
  obtain rfl : vv = false := by cases vv with | true => exact Bool.noConfusion (show true = false from zv) | false => rfl
  obtain rfl : vc = true := by cases vc with | false => exact Bool.noConfusion (show false = true from fvc) | true => rfl
  obtain rfl : cc = false := by cases cc with | true => exact Bool.noConfusion (show true = false from zc) | false => rfl
  obtain rfl : t11c = false := by cases t11c with | true => exact Bool.noConfusion (show false = true from Lcc) | false => rfl
  obtain rfl : s01c = true := by cases s01c with | false => exact Bool.noConfusion (show true = false from Ruc) | true => rfl
  obtain rfl : s10c = true := by cases s10c with | false => exact Bool.noConfusion (show true = false from Rvc) | true => rfl
  exact Bool.noConfusion (show true = false from fs10c)
theorem a11 (uu uv uc vu vv vc cu cv cc t00c t01c t10c t11c s00c s01c s10c s11c : Bool) (zu : uu = false) (zv : vv = false) (zc : cc = false) (fuv : uv = true) (fvu : vu = true) (fuc : uc = true) (fvc : vc = true) (fs11c : s11c = true) (Lcc : cc = tab t00c t01c t10c t11c uc vc) (Ruc : uc = tab s00c s01c s10c s11c uu uv) (Rvc : vc = tab s00c s01c s10c s11c vu vv) (Rcc : cc = tab s00c s01c s10c s11c cu cv) (nc : (cu || cv) = true) : False := by
  obtain rfl : uu = false := by cases uu with | true => exact Bool.noConfusion (show true = false from zu) | false => rfl
  obtain rfl : uv = true := by cases uv with | false => exact Bool.noConfusion (show false = true from fuv) | true => rfl
  obtain rfl : uc = true := by cases uc with | false => exact Bool.noConfusion (show false = true from fuc) | true => rfl
  obtain rfl : vu = true := by cases vu with | false => exact Bool.noConfusion (show false = true from fvu) | true => rfl
  obtain rfl : vv = false := by cases vv with | true => exact Bool.noConfusion (show true = false from zv) | false => rfl
  obtain rfl : vc = true := by cases vc with | false => exact Bool.noConfusion (show false = true from fvc) | true => rfl
  obtain rfl : cc = false := by cases cc with | true => exact Bool.noConfusion (show true = false from zc) | false => rfl
  obtain rfl : t11c = false := by cases t11c with | true => exact Bool.noConfusion (show false = true from Lcc) | false => rfl
  obtain rfl : s01c = true := by cases s01c with | false => exact Bool.noConfusion (show true = false from Ruc) | true => rfl
  obtain rfl : s10c = true := by cases s10c with | false => exact Bool.noConfusion (show true = false from Rvc) | true => rfl
  obtain rfl : s11c = true := by cases s11c with | false => exact Bool.noConfusion (show false = true from fs11c) | true => rfl
  cases cu with
  | false =>
    obtain rfl : cv = true := by cases cv with | false => exact Bool.noConfusion (show false = true from nc) | true => rfl
    exact Bool.noConfusion (show false = true from Rcc)
  | true =>
    obtain rfl : cv = true := by cases cv with | false => exact Bool.noConfusion (show false = true from Rcc) | true => rfl
    exact Bool.noConfusion (show false = true from Rcc)
theorem b2 (uu uv uw uc ud ue vu vv vw vc vd ve wu wv ww wc wd we cu cv cw cc cd ce du dv dw dc dd de eu ev ew ec ed ee t00c t01c t10c t11c s00c s01c s10c s11c t00d t01d t10d t11d s00d s01d s10d s11d t00e t01e t10e t11e s00e s01e s10e s11e : Bool) (zu : uu = false) (zv : vv = false) (zw : ww = false) (zc : cc = false) (zd : dd = false) (ze : ee = false) (fuv : uv = true) (fvu : vu = true) (fuw : uw = false) (fvw : vw = false) (fcw : cw = true) (Lcu : cu = tab t00c t01c t10c t11c uu vu) (Lcv : cv = tab t00c t01c t10c t11c uv vv) (Lcw : cw = tab t00c t01c t10c t11c uw vw) (Lcc : cc = tab t00c t01c t10c t11c uc vc) (Lcd : cd = tab t00c t01c t10c t11c ud vd) (Lce : ce = tab t00c t01c t10c t11c ue ve) (Ruc : uc = tab s00c s01c s10c s11c uu uv) (Rwc : wc = tab s00c s01c s10c s11c wu wv) (Rdc : dc = tab s00c s01c s10c s11c du dv) (Rec : ec = tab s00c s01c s10c s11c eu ev) (bt01c : t01c = true) (bt10c : t10c = true) (bt11c : t11c = false) (bs10c : s10c = true) (bs11c : s11c = false) (pd : uc = true) (Ldu : du = tab t00d t01d t10d t11d uu cu) (Ldv : dv = tab t00d t01d t10d t11d uv cv) (Ldw : dw = tab t00d t01d t10d t11d uw cw) (Lde : de = tab t00d t01d t10d t11d ue ce) (Rud : ud = tab s00d s01d s10d s11d uu uc) (Rvd : vd = tab s00d s01d s10d s11d vu vc) (Rwd : wd = tab s00d s01d s10d s11d wu wc) (Red : ed = tab s00d s01d s10d s11d eu ec) (bt01d : t01d = true) (bt10d : t10d = true) (bt11d : t11d = false) (bs01d : s01d = true) (bs10d : s10d = true) (bs11d : s11d = false) (Leu : eu = tab t00e t01e t10e t11e cu wu) (Lev : ev = tab t00e t01e t10e t11e cv wv) (Lew : ew = tab t00e t01e t10e t11e cw ww) (Lec : ec = tab t00e t01e t10e t11e cc wc) (Led : ed = tab t00e t01e t10e t11e cd wd) (Lee : ee = tab t00e t01e t10e t11e ce we) (Rue : ue = tab s00e s01e s10e s11e uc uw) (Rve : ve = tab s00e s01e s10e s11e vc vw) (Rce : ce = tab s00e s01e s10e s11e cc cw) (Rde : de = tab s00e s01e s10e s11e dc dw) (Ree : ee = tab s00e s01e s10e s11e ec ew) (ne : (ec || ew) = true) (me : (xor ec cc || xor ew cw) = true) (qe : (xor ec wc || xor ew ww) = true) : False := by
  obtain rfl : uu = false := by cases uu with | true => exact Bool.noConfusion (show true = false from zu) | false => rfl
  obtain rfl : uv = true := by cases uv with | false => exact Bool.noConfusion (show false = true from fuv) | true => rfl
  obtain rfl : uw = false := by cases uw with | true => exact Bool.noConfusion (show true = false from fuw) | false => rfl
  obtain rfl : uc = true := by cases uc with | false => exact Bool.noConfusion (show false = true from pd) | true => rfl
  obtain rfl : vu = true := by cases vu with | false => exact Bool.noConfusion (show false = true from fvu) | true => rfl
  obtain rfl : vv = false := by cases vv with | true => exact Bool.noConfusion (show true = false from zv) | false => rfl
  obtain rfl : vw = false := by cases vw with | true => exact Bool.noConfusion (show true = false from fvw) | false => rfl
  obtain rfl : ww = false := by cases ww with | true => exact Bool.noConfusion (show true = false from zw) | false => rfl
  obtain rfl : cw = true := by cases cw with | false => exact Bool.noConfusion (show false = true from fcw) | true => rfl
  obtain rfl : cc = false := by cases cc with | true => exact Bool.noConfusion (show true = false from zc) | false => rfl
  obtain rfl : dd = false := by cases dd with | true => exact Bool.noConfusion (show true = false from zd) | false => rfl
  obtain rfl : ee = false := by cases ee with | true => exact Bool.noConfusion (show true = false from ze) | false => rfl
  obtain rfl : t00c = true := by cases t00c with | false => exact Bool.noConfusion (show true = false from Lcw) | true => rfl
  obtain rfl : t01c = true := by cases t01c with | false => exact Bool.noConfusion (show false = true from bt01c) | true => rfl
  obtain rfl : t10c = true := by cases t10c with | false => exact Bool.noConfusion (show false = true from bt10c) | true => rfl
  obtain rfl : t11c = false := by cases t11c with | true => exact Bool.noConfusion (show true = false from bt11c) | false => rfl
  obtain rfl : s01c = true := by cases s01c with | false => exact Bool.noConfusion (show true = false from Ruc) | true => rfl
  obtain rfl : s10c = true := by cases s10c with | false => exact Bool.noConfusion (show false = true from bs10c) | true => rfl
  obtain rfl : s11c = false := by cases s11c with | true => exact Bool.noConfusion (show true = false from bs11c) | false => rfl
  obtain rfl : t01d = true := by cases t01d with | false => exact Bool.noConfusion (show false = true from bt01d) | true => rfl
  obtain rfl : t10d = true := by cases t10d with | false => exact Bool.noConfusion (show false = true from bt10d) | true => rfl
  obtain rfl : t11d = false := by cases t11d with | true => exact Bool.noConfusion (show true = false from bt11d) | false => rfl
  obtain rfl : s01d = true := by cases s01d with | false => exact Bool.noConfusion (show false = true from bs01d) | true => rfl
  obtain rfl : s10d = true := by cases s10d with | false => exact Bool.noConfusion (show false = true from bs10d) | true => rfl
  obtain rfl : s11d = false := by cases s11d with | true => exact Bool.noConfusion (show true = false from bs11d) | false => rfl
  obtain rfl : ud = true := by cases ud with | false => exact Bool.noConfusion (show false = true from Rud) | true => rfl
  obtain rfl : vc = true := by cases vc with | false => exact Bool.noConfusion (show false = true from Lcc) | true => rfl
  obtain rfl : vd = false := by cases vd with | true => exact Bool.noConfusion (show true = false from Rvd) | false => rfl
  obtain rfl : cu = true := by cases cu with | false => exact Bool.noConfusion (show false = true from Lcu) | true => rfl
  obtain rfl : cv = true := by cases cv with | false => exact Bool.noConfusion (show false = true from Lcv) | true => rfl
  obtain rfl : cd = true := by cases cd with | false => exact Bool.noConfusion (show false = true from Lcd) | true => rfl
  obtain rfl : du = true := by cases du with | false => exact Bool.noConfusion (show false = true from Ldu) | true => rfl
  obtain rfl : dv = false := by cases dv with | true => exact Bool.noConfusion (show true = false from Ldv) | false => rfl
  obtain rfl : dw = true := by cases dw with | false => exact Bool.noConfusion (show false = true from Ldw) | true => rfl
  obtain rfl : dc = true := by cases dc with | false => exact Bool.noConfusion (show false = true from Rdc) | true => rfl
  cases ec with
  | false =>
    obtain rfl : ew = true := by cases ew with | false => exact Bool.noConfusion (show false = true from ne) | true => rfl
    exact Bool.noConfusion (show false = true from me)
  | true =>
    cases ue with
    | false =>
      obtain rfl : s10e = false := by cases s10e with | true => exact Bool.noConfusion (show false = true from Rue) | false => rfl
      obtain rfl : ve = false := by cases ve with | true => exact Bool.noConfusion (show true = false from Rve) | false => rfl
      obtain rfl : ce = true := by cases ce with | false => exact Bool.noConfusion (show false = true from Lce) | true => rfl
      obtain rfl : de = true := by cases de with | false => exact Bool.noConfusion (show false = true from Lde) | true => rfl
      obtain rfl : s01e = true := by cases s01e with | false => exact Bool.noConfusion (show true = false from Rce) | true => rfl
      obtain rfl : s11e = true := by cases s11e with | false => exact Bool.noConfusion (show true = false from Rde) | true => rfl
      obtain rfl : ew = false := by cases ew with | true => exact Bool.noConfusion (show false = true from Ree) | false => rfl
      obtain rfl : t10e = false := by cases t10e with | true => exact Bool.noConfusion (show false = true from Lew) | false => rfl
      obtain rfl : wc = false := by cases wc with | true => exact Bool.noConfusion (show false = true from qe) | false => rfl
      obtain rfl : t00e = true := by cases t00e with | false => exact Bool.noConfusion (show true = false from Lec) | true => rfl
      cases eu with
      | false =>
        obtain rfl : ed = true := by cases ed with | false => exact Bool.noConfusion (show false = true from Red) | true => rfl
        obtain rfl : wd = true := by cases wd with | false => exact Bool.noConfusion (show true = false from Led) | true => rfl
        obtain rfl : t11e = true := by cases t11e with | false => exact Bool.noConfusion (show true = false from Led) | true => rfl
        obtain rfl : wu = false := by cases wu with | true => exact Bool.noConfusion (show false = true from Leu) | false => rfl
        obtain rfl : wv = false := by cases wv with | true => exact Bool.noConfusion (show false = true from Rwc) | false => rfl
        obtain rfl : we = false := by cases we with | true => exact Bool.noConfusion (show false = true from Lee) | false => rfl
        obtain rfl : ev = false := by cases ev with | true => exact Bool.noConfusion (show true = false from Lev) | false => rfl
        obtain rfl : s00c = true := by cases s00c with | false => exact Bool.noConfusion (show true = false from Rec) | true => rfl
        exact Bool.noConfusion (show false = true from Rwc)
      | true =>
        obtain rfl : wu = true := by cases wu with | false => exact Bool.noConfusion (show true = false from Leu) | true => rfl
        obtain rfl : wv = true := by cases wv with | false => exact Bool.noConfusion (show false = true from Rwc) | true => rfl
        obtain rfl : wd = true := by cases wd with | false => exact Bool.noConfusion (show false = true from Rwd) | true => rfl
        obtain rfl : ev = false := by cases ev with | true => exact Bool.noConfusion (show true = false from Rec) | false => rfl
        obtain rfl : ed = false := by cases ed with | true => exact Bool.noConfusion (show true = false from Red) | false => rfl
        obtain rfl : t11e = true := by cases t11e with | false => exact Bool.noConfusion (show true = false from Leu) | true => rfl
        exact Bool.noConfusion (show false = true from Lev)
    | true =>
      obtain rfl : s10e = true := by cases s10e with | false => exact Bool.noConfusion (show true = false from Rue) | true => rfl
      obtain rfl : ve = true := by cases ve with | false => exact Bool.noConfusion (show false = true from Rve) | true => rfl
      obtain rfl : ce = false := by cases ce with | true => exact Bool.noConfusion (show true = false from Lce) | false => rfl
      obtain rfl : de = true := by cases de with | false => exact Bool.noConfusion (show false = true from Lde) | true => rfl
      obtain rfl : ew = true := by cases ew with | false => exact Bool.noConfusion (show false = true from Ree) | true => rfl
      obtain rfl : t10e = true := by cases t10e with | false => exact Bool.noConfusion (show true = false from Lew) | true => rfl
      obtain rfl : s01e = false := by cases s01e with | true => exact Bool.noConfusion (show false = true from Rce) | false => rfl
      obtain rfl : s11e = true := by cases s11e with | false => exact Bool.noConfusion (show true = false from Rde) | true => rfl
      exact Bool.noConfusion (show false = true from Ree)
theorem b3a (uu uv uw ue uc vu vv vw ve vc wu ww we eu ew ee cu cv cw ce cc t00e t01e t10e t11e s00e s01e s10e s11e t00c t01c t10c t11c s00c s01c s10c s11c : Bool) (zu : uu = false) (zv : vv = false) (zw : ww = false) (ze : ee = false) (zc : cc = false) (fuv : uv = true) (fvu : vu = true) (fwu : wu = true) (fuw : uw = false) (fwe : we = false) (Lew : ew = tab t00e t01e t10e t11e ww uw) (Lee : ee = tab t00e t01e t10e t11e we ue) (Rue : ue = tab s00e s01e s10e s11e uw uu) (Rve : ve = tab s00e s01e s10e s11e vw vu) (Rwe : we = tab s00e s01e s10e s11e ww wu) (Rce : ce = tab s00e s01e s10e s11e cw cu) (ne : (ew || eu) = true) (me : (xor ew ww || xor eu wu) = true) (Lcu : cu = tab t00c t01c t10c t11c uu vu) (Lcv : cv = tab t00c t01c t10c t11c uv vv) (Lcw : cw = tab t00c t01c t10c t11c uw vw) (Lce : ce = tab t00c t01c t10c t11c ue ve) (Lcc : cc = tab t00c t01c t10c t11c uc vc) (Ruc : uc = tab s00c s01c s10c s11c uu uv) (Rcc : cc = tab s00c s01c s10c s11c cu cv) (qc : (xor cu vu || xor cv vv) = true) (bt11c : t11c = false) (bs01c : s01c = true) (bs10c : s10c = true) (Scu : cu = xor uu vu) (Scw : cw = xor uw vw) : False := by
  obtain rfl : uu = false := by cases uu with | true => exact Bool.noConfusion (show true = false from zu) | false => rfl
  obtain rfl : uv = true := by cases uv with | false => exact Bool.noConfusion (show false = true from fuv) | true => rfl
  obtain rfl : uw = false := by cases uw with | true => exact Bool.noConfusion (show true = false from fuw) | false => rfl
  obtain rfl : vu = true := by cases vu with | false => exact Bool.noConfusion (show false = true from fvu) | true => rfl
  obtain rfl : vv = false := by cases vv with | true => exact Bool.noConfusion (show true = false from zv) | false => rfl
  obtain rfl : wu = true := by cases wu with | false => exact Bool.noConfusion (show false = true from fwu) | true => rfl
  obtain rfl : ww = false := by cases ww with | true => exact Bool.noConfusion (show true = false from zw) | false => rfl
  obtain rfl : we = false := by cases we with | true => exact Bool.noConfusion (show true = false from fwe) | false => rfl
  obtain rfl : ee = false := by cases ee with | true => exact Bool.noConfusion (show true = false from ze) | false => rfl
  obtain rfl : cu = true := by cases cu with | false => exact Bool.noConfusion (show false = true from Scu) | true => rfl
  obtain rfl : cv = true := by cases cv with | false => exact Bool.noConfusion (show false = true from qc) | true => rfl
  obtain rfl : cc = false := by cases cc with | true => exact Bool.noConfusion (show true = false from zc) | false => rfl
  obtain rfl : s01e = false := by cases s01e with | true => exact Bool.noConfusion (show false = true from Rwe) | false => rfl
  obtain rfl : t01c = true := by cases t01c with | false => exact Bool.noConfusion (show true = false from Lcu) | true => rfl
  obtain rfl : t10c = true := by cases t10c with | false => exact Bool.noConfusion (show true = false from Lcv) | true => rfl
  obtain rfl : t11c = false := by cases t11c with | true => exact Bool.noConfusion (show true = false from bt11c) | false => rfl
  obtain rfl : s01c = true := by cases s01c with | false => exact Bool.noConfusion (show false = true from bs01c) | true => rfl
  obtain rfl : s10c = true := by cases s10c with | false => exact Bool.noConfusion (show false = true from bs10c) | true => rfl
  obtain rfl : s11c = false := by cases s11c with | true => exact Bool.noConfusion (show false = true from Rcc) | false => rfl
  obtain rfl : uc = true := by cases uc with | false => exact Bool.noConfusion (show false = true from Ruc) | true => rfl
  obtain rfl : vc = true := by cases vc with | false => exact Bool.noConfusion (show false = true from Lcc) | true => rfl
  cases ew with
  | false =>
    obtain rfl : eu = true := by cases eu with | false => exact Bool.noConfusion (show false = true from ne) | true => rfl
    exact Bool.noConfusion (show false = true from me)
  | true =>
    obtain rfl : t00e = true := by cases t00e with | false => exact Bool.noConfusion (show true = false from Lew) | true => rfl
    obtain rfl : ue = true := by cases ue with | false => exact Bool.noConfusion (show false = true from Lee) | true => rfl
    obtain rfl : t01e = false := by cases t01e with | true => exact Bool.noConfusion (show false = true from Lee) | false => rfl
    obtain rfl : s00e = true := by cases s00e with | false => exact Bool.noConfusion (show true = false from Rue) | true => rfl
    cases ve with
    | false =>
      obtain rfl : ce = true := by cases ce with | false => exact Bool.noConfusion (show false = true from Lce) | true => rfl
      obtain rfl : cw = true := by cases cw with | false => exact Bool.noConfusion (show true = false from Rce) | true => rfl
      obtain rfl : s11e = true := by cases s11e with | false => exact Bool.noConfusion (show true = false from Rce) | true => rfl
      obtain rfl : vw = true := by cases vw with | false => exact Bool.noConfusion (show true = false from Scw) | true => rfl
      exact Bool.noConfusion (show false = true from Rve)
    | true =>
      obtain rfl : vw = true := by cases vw with | false => exact Bool.noConfusion (show true = false from Rve) | true => rfl
      obtain rfl : cw = true := by cases cw with | false => exact Bool.noConfusion (show false = true from Lcw) | true => rfl
      obtain rfl : ce = false := by cases ce with | true => exact Bool.noConfusion (show true = false from Lce) | false => rfl
      obtain rfl : s11e = true := by cases s11e with | false => exact Bool.noConfusion (show true = false from Rve) | true => rfl
      exact Bool.noConfusion (show false = true from Rce)
theorem b3 (uu uv uw ue uc uf vu vv vw ve vc vf wu ww we wf eu ew ee ef cu cv cw ce cc cf fu fw fe ff t00e t01e t10e t11e s00e s01e s10e s11e t00c t01c t10c t11c s00c s01c s10c s11c t00f t01f t10f t11f s00f s01f s10f s11f : Bool) (zu : uu = false) (zv : vv = false) (zw : ww = false) (ze : ee = false) (zc : cc = false) (zf : ff = false) (fuv : uv = true) (fvu : vu = true) (fwu : wu = true) (fuw : uw = false) (Leu : eu = tab t00e t01e t10e t11e wu uu) (Lew : ew = tab t00e t01e t10e t11e ww uw) (Lee : ee = tab t00e t01e t10e t11e we ue) (Lef : ef = tab t00e t01e t10e t11e wf uf) (Rue : ue = tab s00e s01e s10e s11e uw uu) (Rve : ve = tab s00e s01e s10e s11e vw vu) (Rwe : we = tab s00e s01e s10e s11e ww wu) (Ree : ee = tab s00e s01e s10e s11e ew eu) (Rce : ce = tab s00e s01e s10e s11e cw cu) (Rfe : fe = tab s00e s01e s10e s11e fw fu) (ne : (ew || eu) = true) (Lcu : cu = tab t00c t01c t10c t11c uu vu) (Lcv : cv = tab t00c t01c t10c t11c uv vv) (Lcw : cw = tab t00c t01c t10c t11c uw vw) (Lce : ce = tab t00c t01c t10c t11c ue ve) (Lcc : cc = tab t00c t01c t10c t11c uc vc) (Lcf : cf = tab t00c t01c t10c t11c uf vf) (Ruc : uc = tab s00c s01c s10c s11c uu uv) (Rcc : cc = tab s00c s01c s10c s11c cu cv) (qc : (xor cu vu || xor cv vv) = true) (bt11c : t11c = false) (bs01c : s01c = true) (bs10c : s10c = true) (Scu : cu = xor uu vu) (Scw : cw = xor uw vw) (pf : we = true) (Lfu : fu = tab t00f t01f t10f t11f wu eu) (Lfw : fw = tab t00f t01f t10f t11f ww ew) (Lfe : fe = tab t00f t01f t10f t11f we ee) (Lff : ff = tab t00f t01f t10f t11f wf ef) (Ruf : uf = tab s00f s01f s10f s11f uw ue) (Rvf : vf = tab s00f s01f s10f s11f vw ve) (Rwf : wf = tab s00f s01f s10f s11f ww we) (Ref : ef = tab s00f s01f s10f s11f ew ee) (Rcf : cf = tab s00f s01f s10f s11f cw ce) (Rff : ff = tab s00f s01f s10f s11f fw fe) (nf : (fw || fe) = true) (mf : (xor fw ww || xor fe we) = true) (qf : (xor fw ew || xor fe ee) = true) : False := by
  obtain rfl : uu = false := by cases uu with | true => exact Bool.noConfusion (show true = false from zu) | false => rfl
  obtain rfl : uv = true := by cases uv with | false => exact Bool.noConfusion (show false = true from fuv) | true => rfl
  obtain rfl : uw = false := by cases uw with | true => exact Bool.noConfusion (show true = false from fuw) | false => rfl
  obtain rfl : vu = true := by cases vu with | false => exact Bool.noConfusion (show false = true from fvu) | true => rfl
  obtain rfl : vv = false := by cases vv with | true => exact Bool.noConfusion (show true = false from zv) | false => rfl
  obtain rfl : wu = true := by cases wu with | false => exact Bool.noConfusion (show false = true from fwu) | true => rfl
  obtain rfl : ww = false := by cases ww with | true => exact Bool.noConfusion (show true = false from zw) | false => rfl
  obtain rfl : we = true := by cases we with | false => exact Bool.noConfusion (show false = true from pf) | true => rfl
  obtain rfl : ee = false := by cases ee with | true => exact Bool.noConfusion (show true = false from ze) | false => rfl
  obtain rfl : cu = true := by cases cu with | false => exact Bool.noConfusion (show false = true from Scu) | true => rfl
  obtain rfl : cv = true := by cases cv with | false => exact Bool.noConfusion (show false = true from qc) | true => rfl
  obtain rfl : cc = false := by cases cc with | true => exact Bool.noConfusion (show true = false from zc) | false => rfl
  obtain rfl : ff = false := by cases ff with | true => exact Bool.noConfusion (show true = false from zf) | false => rfl
  obtain rfl : s01e = true := by cases s01e with | false => exact Bool.noConfusion (show true = false from Rwe) | true => rfl
  obtain rfl : t01c = true := by cases t01c with | false => exact Bool.noConfusion (show true = false from Lcu) | true => rfl
  obtain rfl : t10c = true := by cases t10c with | false => exact Bool.noConfusion (show true = false from Lcv) | true => rfl
  obtain rfl : t11c = false := by cases t11c with | true => exact Bool.noConfusion (show true = false from bt11c) | false => rfl
  obtain rfl : s01c = true := by cases s01c with | false => exact Bool.noConfusion (show false = true from bs01c) | true => rfl
  obtain rfl : s10c = true := by cases s10c with | false => exact Bool.noConfusion (show false = true from bs10c) | true => rfl
  obtain rfl : s11c = false := by cases s11c with | true => exact Bool.noConfusion (show false = true from Rcc) | false => rfl
  obtain rfl : uc = true := by cases uc with | false => exact Bool.noConfusion (show false = true from Ruc) | true => rfl
  obtain rfl : vc = true := by cases vc with | false => exact Bool.noConfusion (show false = true from Lcc) | true => rfl
  cases fe with
  | false =>
    obtain rfl : fw = true := by cases fw with | false => exact Bool.noConfusion (show false = true from nf) | true => rfl
    obtain rfl : t10f = false := by cases t10f with | true => exact Bool.noConfusion (show false = true from Lfe) | false => rfl
    obtain rfl : s10f = false := by cases s10f with | true => exact Bool.noConfusion (show false = true from Rff) | false => rfl
    obtain rfl : ew = false := by cases ew with | true => exact Bool.noConfusion (show false = true from qf) | false => rfl
    obtain rfl : t00e = false := by cases t00e with | true => exact Bool.noConfusion (show false = true from Lew) | false => rfl
    obtain rfl : t00f = true := by cases t00f with | false => exact Bool.noConfusion (show true = false from Lfw) | true => rfl
    obtain rfl : eu = true := by cases eu with | false => exact Bool.noConfusion (show false = true from ne) | true => rfl
    exact Bool.noConfusion (show false = true from Ree)
  | true =>
    obtain rfl : fw = true := by cases fw with | false => exact Bool.noConfusion (show false = true from mf) | true => rfl
    obtain rfl : t10f = true := by cases t10f with | false => exact Bool.noConfusion (show true = false from Lfe) | true => rfl
    obtain rfl : s11f = false := by cases s11f with | true => exact Bool.noConfusion (show false = true from Rff) | false => rfl
    cases ew with
    | false =>
      obtain rfl : eu = true := by cases eu with | false => exact Bool.noConfusion (show false = true from ne) | true => rfl
      exact Bool.noConfusion (show false = true from Ree)
    | true =>
      obtain rfl : t00e = true := by cases t00e with | false => exact Bool.noConfusion (show true = false from Lew) | true => rfl
      obtain rfl : t01f = true := by cases t01f with | false => exact Bool.noConfusion (show true = false from Lfw) | true => rfl
      cases ve with
      | false =>
        obtain rfl : vw = true := by cases vw with | false => exact Bool.noConfusion (show false = true from Rve) | true => rfl
        obtain rfl : cw = true := by cases cw with | false => exact Bool.noConfusion (show false = true from Lcw) | true => rfl
        obtain rfl : s11e = false := by cases s11e with | true => exact Bool.noConfusion (show false = true from Rve) | false => rfl
        obtain rfl : ce = false := by cases ce with | true => exact Bool.noConfusion (show true = false from Rce) | false => rfl
        obtain rfl : fu = false := by cases fu with | true => exact Bool.noConfusion (show true = false from Rfe) | false => rfl
        obtain rfl : s10e = true := by cases s10e with | false => exact Bool.noConfusion (show true = false from Rfe) | true => rfl
        obtain rfl : ue = false := by cases ue with | true => exact Bool.noConfusion (show false = true from Lce) | false => rfl
        obtain rfl : eu = true := by cases eu with | false => exact Bool.noConfusion (show false = true from Ree) | true => rfl
        obtain rfl : t10e = true := by cases t10e with | false => exact Bool.noConfusion (show true = false from Leu) | true => rfl
        exact Bool.noConfusion (show false = true from Lee)
      | true =>
        cases ue with
        | false =>
          obtain rfl : ce = true := by cases ce with | false => exact Bool.noConfusion (show false = true from Lce) | true => rfl
          obtain rfl : t10e = false := by cases t10e with | true => exact Bool.noConfusion (show false = true from Lee) | false => rfl
          obtain rfl : s00e = false := by cases s00e with | true => exact Bool.noConfusion (show false = true from Rue) | false => rfl
          obtain rfl : eu = false := by cases eu with | true => exact Bool.noConfusion (show true = false from Leu) | false => rfl
          obtain rfl : fu = true := by cases fu with | false => exact Bool.noConfusion (show false = true from Lfu) | true => rfl
          obtain rfl : s10e = false := by cases s10e with | true => exact Bool.noConfusion (show false = true from Ree) | false => rfl
          obtain rfl : s11e = true := by cases s11e with | false => exact Bool.noConfusion (show true = false from Rfe) | true => rfl
          cases vf with
          | false =>
            cases wf with
            | false =>
              obtain rfl : ef = false := by cases ef with | true => exact Bool.noConfusion (show false = true from Lff) | false => rfl
              obtain rfl : t00f = false := by cases t00f with | true => exact Bool.noConfusion (show false = true from Lff) | false => rfl
              obtain rfl : s01f = false := by cases s01f with | true => exact Bool.noConfusion (show false = true from Rwf) | false => rfl
              obtain rfl : s10f = false := by cases s10f with | true => exact Bool.noConfusion (show false = true from Ref) | false => rfl
              obtain rfl : uf = true := by cases uf with | false => exact Bool.noConfusion (show false = true from Lef) | true => rfl
              obtain rfl : cf = true := by cases cf with | false => exact Bool.noConfusion (show false = true from Lcf) | true => rfl
              obtain rfl : t01e = false := by cases t01e with | true => exact Bool.noConfusion (show false = true from Lef) | false => rfl
              obtain rfl : s00f = true := by cases s00f with | false => exact Bool.noConfusion (show true = false from Ruf) | true => rfl
              obtain rfl : cw = true := by cases cw with | false => exact Bool.noConfusion (show true = false from Rcf) | true => rfl
              exact Bool.noConfusion (show true = false from Rcf)
            | true =>
              obtain rfl : ef = true := by cases ef with | false => exact Bool.noConfusion (show false = true from Lff) | true => rfl
              obtain rfl : t11f = false := by cases t11f with | true => exact Bool.noConfusion (show false = true from Lff) | false => rfl
              obtain rfl : s01f = true := by cases s01f with | false => exact Bool.noConfusion (show true = false from Rwf) | true => rfl
              obtain rfl : s10f = true := by cases s10f with | false => exact Bool.noConfusion (show true = false from Ref) | true => rfl
              obtain rfl : uf = true := by cases uf with | false => exact Bool.noConfusion (show true = false from Lef) | true => rfl
              obtain rfl : vw = true := by cases vw with | false => exact Bool.noConfusion (show false = true from Rvf) | true => rfl
              obtain rfl : cw = true := by cases cw with | false => exact Bool.noConfusion (show false = true from Lcw) | true => rfl
              obtain rfl : cf = true := by cases cf with | false => exact Bool.noConfusion (show false = true from Lcf) | true => rfl
              exact Bool.noConfusion (show true = false from Rcf)
          | true =>
            obtain rfl : vw = false := by cases vw with | true => exact Bool.noConfusion (show true = false from Rvf) | false => rfl
            obtain rfl : cw = false := by cases cw with | true => exact Bool.noConfusion (show true = false from Scw) | false => rfl
            obtain rfl : t00c = false := by cases t00c with | true => exact Bool.noConfusion (show false = true from Lcw) | false => rfl
            obtain rfl : s01f = true := by cases s01f with | false => exact Bool.noConfusion (show true = false from Rvf) | true => rfl
            obtain rfl : wf = true := by cases wf with | false => exact Bool.noConfusion (show false = true from Rwf) | true => rfl
            obtain rfl : ef = true := by cases ef with | false => exact Bool.noConfusion (show false = true from Lff) | true => rfl
            obtain rfl : cf = true := by cases cf with | false => exact Bool.noConfusion (show false = true from Rcf) | true => rfl
            obtain rfl : t11f = false := by cases t11f with | true => exact Bool.noConfusion (show false = true from Lff) | false => rfl
            obtain rfl : s10f = true := by cases s10f with | false => exact Bool.noConfusion (show true = false from Ref) | true => rfl
            obtain rfl : uf = true := by cases uf with | false => exact Bool.noConfusion (show true = false from Lef) | true => rfl
            exact Bool.noConfusion (show true = false from Lcf)
        | true =>
          obtain rfl : ce = false := by cases ce with | true => exact Bool.noConfusion (show true = false from Lce) | false => rfl
          obtain rfl : t11e = false := by cases t11e with | true => exact Bool.noConfusion (show false = true from Lee) | false => rfl
          obtain rfl : s00e = true := by cases s00e with | false => exact Bool.noConfusion (show true = false from Rue) | true => rfl
          obtain rfl : cw = true := by cases cw with | false => exact Bool.noConfusion (show false = true from Rce) | true => rfl
          obtain rfl : s11e = false := by cases s11e with | true => exact Bool.noConfusion (show false = true from Rce) | false => rfl
          obtain rfl : vw = true := by cases vw with | false => exact Bool.noConfusion (show true = false from Scw) | true => rfl
          exact Bool.noConfusion (show true = false from Rve)
theorem b4 (uu uv uw uc ud vu vv vw ve vc vd wu wv ww wc wd eu ev ew ee ec ed cu cv cw ce cc cd du dv dw de dc dd t00e t01e t10e t11e s00e s01e s10e s11e t00c t01c t10c t11c s00c s01c s10c s11c t00d t01d t10d t11d s00d s01d s10d s11d : Bool) (zu : uu = false) (zv : vv = false) (zw : ww = false) (ze : ee = false) (zc : cc = false) (zd : dd = false) (fuv : uv = true) (fvu : vu = true) (fwu : wu = false) (fuw : uw = true) (Leu : eu = tab t00e t01e t10e t11e uu wu) (Lev : ev = tab t00e t01e t10e t11e uv wv) (Lew : ew = tab t00e t01e t10e t11e uw ww) (Lec : ec = tab t00e t01e t10e t11e uc wc) (Led : ed = tab t00e t01e t10e t11e ud wd) (Rve : ve = tab s00e s01e s10e s11e vu vw) (Ree : ee = tab s00e s01e s10e s11e eu ew) (Rce : ce = tab s00e s01e s10e s11e cu cw) (Rde : de = tab s00e s01e s10e s11e du dw) (ne : (eu || ew) = true) (me : (xor eu uu || xor ew uw) = true) (Lcu : cu = tab t00c t01c t10c t11c uu vu) (Lcv : cv = tab t00c t01c t10c t11c uv vv) (Lcw : cw = tab t00c t01c t10c t11c uw vw) (Lcc : cc = tab t00c t01c t10c t11c uc vc) (Lcd : cd = tab t00c t01c t10c t11c ud vd) (Ruc : uc = tab s00c s01c s10c s11c uu uv) (Rwc : wc = tab s00c s01c s10c s11c wu wv) (Rec : ec = tab s00c s01c s10c s11c eu ev) (Rcc : cc = tab s00c s01c s10c s11c cu cv) (Rdc : dc = tab s00c s01c s10c s11c du dv) (qc : (xor cu vu || xor cv vv) = true) (bt11c : t11c = false) (bs10c : s10c = true) (Scu : cu = xor uu vu) (Scd : cd = xor ud vd) (pd : uc = true) (Ldu : du = tab t00d t01d t10d t11d uu cu) (Ldv : dv = tab t00d t01d t10d t11d uv cv) (Ldw : dw = tab t00d t01d t10d t11d uw cw) (Ldc : dc = tab t00d t01d t10d t11d uc cc) (Ldd : dd = tab t00d t01d t10d t11d ud cd) (Rud : ud = tab s00d s01d s10d s11d uu uc) (Rvd : vd = tab s00d s01d s10d s11d vu vc) (Rwd : wd = tab s00d s01d s10d s11d wu wc) (Red : ed = tab s00d s01d s10d s11d eu ec) (Rcd : cd = tab s00d s01d s10d s11d cu cc) (Rdd : dd = tab s00d s01d s10d s11d du dc) (nd : (du || dc) = true) (md : (xor du uu || xor dc uc) = true) (qd : (xor du cu || xor dc cc) = true) : False := by
  obtain rfl : uu = false := by cases uu with | true => exact Bool.noConfusion (show true = false from zu) | false => rfl
  obtain rfl : uv = true := by cases uv with | false => exact Bool.noConfusion (show false = true from fuv) | true => rfl
  obtain rfl : uw = true := by cases uw with | false => exact Bool.noConfusion (show false = true from fuw) | true => rfl
  obtain rfl : uc = true := by cases uc with | false => exact Bool.noConfusion (show false = true from pd) | true => rfl
  obtain rfl : vu = true := by cases vu with | false => exact Bool.noConfusion (show false = true from fvu) | true => rfl
  obtain rfl : vv = false := by cases vv with | true => exact Bool.noConfusion (show true = false from zv) | false => rfl
  obtain rfl : wu = false := by cases wu with | true => exact Bool.noConfusion (show true = false from fwu) | false => rfl
  obtain rfl : ww = false := by cases ww with | true => exact Bool.noConfusion (show true = false from zw) | false => rfl
  obtain rfl : ee = false := by cases ee with | true => exact Bool.noConfusion (show true = false from ze) | false => rfl
  obtain rfl : cu = true := by cases cu with | false => exact Bool.noConfusion (show false = true from Scu) | true => rfl
  obtain rfl : cv = true := by cases cv with | false => exact Bool.noConfusion (show false = true from qc) | true => rfl
  obtain rfl : cc = false := by cases cc with | true => exact Bool.noConfusion (show true = false from zc) | false => rfl
  obtain rfl : dd = false := by cases dd with | true => exact Bool.noConfusion (show true = false from zd) | false => rfl
  obtain rfl : t01c = true := by cases t01c with | false => exact Bool.noConfusion (show true = false from Lcu) | true => rfl
  obtain rfl : t10c = true := by cases t10c with | false => exact Bool.noConfusion (show true = false from Lcv) | true => rfl
  obtain rfl : t11c = false := by cases t11c with | true => exact Bool.noConfusion (show true = false from bt11c) | false => rfl
  obtain rfl : s01c = true := by cases s01c with | false => exact Bool.noConfusion (show true = false from Ruc) | true => rfl
  obtain rfl : s10c = true := by cases s10c with | false => exact Bool.noConfusion (show false = true from bs10c) | true => rfl
  obtain rfl : s11c = false := by cases s11c with | true => exact Bool.noConfusion (show false = true from Rcc) | false => rfl
  obtain rfl : vc = true := by cases vc with | false => exact Bool.noConfusion (show false = true from Lcc) | true => rfl
  cases du with
  | false =>
    obtain rfl : dc = true := by cases dc with | false => exact Bool.noConfusion (show false = true from nd) | true => rfl
    exact Bool.noConfusion (show false = true from md)
  | true =>
    obtain rfl : dc = true := by cases dc with | false => exact Bool.noConfusion (show false = true from qd) | true => rfl
    obtain rfl : t01d = true := by cases t01d with | false => exact Bool.noConfusion (show true = false from Ldu) | true => rfl
    obtain rfl : t10d = true := by cases t10d with | false => exact Bool.noConfusion (show true = false from Ldc) | true => rfl
    obtain rfl : s11d = false := by cases s11d with | true => exact Bool.noConfusion (show false = true from Rdd) | false => rfl
    obtain rfl : vd = false := by cases vd with | true => exact Bool.noConfusion (show true = false from Rvd) | false => rfl
    obtain rfl : dv = false := by cases dv with | true => exact Bool.noConfusion (show true = false from Rdc) | false => rfl
    obtain rfl : t11d = false := by cases t11d with | true => exact Bool.noConfusion (show false = true from Ldv) | false => rfl
    cases eu with
    | false =>
      obtain rfl : ew = true := by cases ew with | false => exact Bool.noConfusion (show false = true from ne) | true => rfl
      exact Bool.noConfusion (show false = true from me)
    | true =>
      obtain rfl : t00e = true := by cases t00e with | false => exact Bool.noConfusion (show true = false from Leu) | true => rfl
      cases ud with
      | false =>
        obtain rfl : cd = false := by cases cd with | true => exact Bool.noConfusion (show true = false from Scd) | false => rfl
        obtain rfl : t00c = false := by cases t00c with | true => exact Bool.noConfusion (show false = true from Lcd) | false => rfl
        obtain rfl : t00d = false := by cases t00d with | true => exact Bool.noConfusion (show false = true from Ldd) | false => rfl
        obtain rfl : s01d = false := by cases s01d with | true => exact Bool.noConfusion (show false = true from Rud) | false => rfl
        obtain rfl : s10d = false := by cases s10d with | true => exact Bool.noConfusion (show false = true from Rcd) | false => rfl
        cases ev with
        | false =>
          obtain rfl : ec = true := by cases ec with | false => exact Bool.noConfusion (show false = true from Rec) | true => rfl
          obtain rfl : ed = false := by cases ed with | true => exact Bool.noConfusion (show true = false from Red) | false => rfl
          obtain rfl : wd = true := by cases wd with | false => exact Bool.noConfusion (show false = true from Led) | true => rfl
          obtain rfl : t01e = false := by cases t01e with | true => exact Bool.noConfusion (show false = true from Led) | false => rfl
          obtain rfl : wc = false := by cases wc with | true => exact Bool.noConfusion (show true = false from Rwd) | false => rfl
          obtain rfl : t10e = true := by cases t10e with | false => exact Bool.noConfusion (show true = false from Lec) | true => rfl
          obtain rfl : s00d = true := by cases s00d with | false => exact Bool.noConfusion (show true = false from Rwd) | true => rfl
          obtain rfl : wv = true := by cases wv with | false => exact Bool.noConfusion (show false = true from Lev) | true => rfl
          exact Bool.noConfusion (show false = true from Rwc)
        | true =>
          obtain rfl : ec = false := by cases ec with | true => exact Bool.noConfusion (show true = false from Rec) | false => rfl
          obtain rfl : ed = false := by cases ed with | true => exact Bool.noConfusion (show true = false from Red) | false => rfl
          obtain rfl : wd = true := by cases wd with | false => exact Bool.noConfusion (show false = true from Led) | true => rfl
          obtain rfl : t01e = false := by cases t01e with | true => exact Bool.noConfusion (show false = true from Led) | false => rfl
          obtain rfl : wc = false := by cases wc with | true => exact Bool.noConfusion (show true = false from Rwd) | false => rfl
          obtain rfl : t10e = false := by cases t10e with | true => exact Bool.noConfusion (show false = true from Lec) | false => rfl
          obtain rfl : s00d = true := by cases s00d with | false => exact Bool.noConfusion (show true = false from Rwd) | true => rfl
          obtain rfl : wv = true := by cases wv with | false => exact Bool.noConfusion (show true = false from Lev) | true => rfl
          exact Bool.noConfusion (show false = true from Rwc)
      | true =>
        obtain rfl : cd = true := by cases cd with | false => exact Bool.noConfusion (show false = true from Lcd) | true => rfl
        obtain rfl : s01d = true := by cases s01d with | false => exact Bool.noConfusion (show true = false from Rud) | true => rfl
        obtain rfl : s10d = true := by cases s10d with | false => exact Bool.noConfusion (show true = false from Rcd) | true => rfl
        cases vw with
        | false =>
          obtain rfl : cw = true := by cases cw with | false => exact Bool.noConfusion (show false = true from Lcw) | true => rfl
          obtain rfl : dw = false := by cases dw with | true => exact Bool.noConfusion (show true = false from Ldw) | false => rfl
          cases ew with
          | false =>
            obtain rfl : t10e = false := by cases t10e with | true => exact Bool.noConfusion (show false = true from Lew) | false => rfl
            obtain rfl : s10e = false := by cases s10e with | true => exact Bool.noConfusion (show false = true from Ree) | false => rfl
            obtain rfl : ve = false := by cases ve with | true => exact Bool.noConfusion (show true = false from Rve) | false => rfl
            obtain rfl : de = false := by cases de with | true => exact Bool.noConfusion (show true = false from Rde) | false => rfl
            cases ev with
            | false =>
              obtain rfl : ec = true := by cases ec with | false => exact Bool.noConfusion (show false = true from Rec) | true => rfl
              obtain rfl : ed = false := by cases ed with | true => exact Bool.noConfusion (show true = false from Red) | false => rfl
              obtain rfl : wc = true := by cases wc with | false => exact Bool.noConfusion (show true = false from Lec) | true => rfl
              obtain rfl : wd = true := by cases wd with | false => exact Bool.noConfusion (show false = true from Rwd) | true => rfl
              obtain rfl : t11e = true := by cases t11e with | false => exact Bool.noConfusion (show true = false from Lec) | true => rfl
              exact Bool.noConfusion (show false = true from Led)
            | true =>
              obtain rfl : wv = true := by cases wv with | false => exact Bool.noConfusion (show true = false from Lev) | true => rfl
              obtain rfl : wc = true := by cases wc with | false => exact Bool.noConfusion (show false = true from Rwc) | true => rfl
              obtain rfl : wd = true := by cases wd with | false => exact Bool.noConfusion (show false = true from Rwd) | true => rfl
              obtain rfl : ec = false := by cases ec with | true => exact Bool.noConfusion (show true = false from Rec) | false => rfl
              obtain rfl : ed = true := by cases ed with | false => exact Bool.noConfusion (show false = true from Red) | true => rfl
              obtain rfl : t11e = true := by cases t11e with | false => exact Bool.noConfusion (show true = false from Lev) | true => rfl
              exact Bool.noConfusion (show false = true from Lec)
          | true =>
            obtain rfl : t10e = true := by cases t10e with | false => exact Bool.noConfusion (show true = false from Lew) | true => rfl
            obtain rfl : s11e = false := by cases s11e with | true => exact Bool.noConfusion (show false = true from Ree) | false => rfl
            obtain rfl : ce = false := by cases ce with | true => exact Bool.noConfusion (show true = false from Rce) | false => rfl
            cases ev with
            | false =>
              obtain rfl : wv = true := by cases wv with | false => exact Bool.noConfusion (show false = true from Lev) | true => rfl
              obtain rfl : wc = true := by cases wc with | false => exact Bool.noConfusion (show false = true from Rwc) | true => rfl
              obtain rfl : wd = true := by cases wd with | false => exact Bool.noConfusion (show false = true from Rwd) | true => rfl
              obtain rfl : ec = true := by cases ec with | false => exact Bool.noConfusion (show false = true from Rec) | true => rfl
              obtain rfl : ed = false := by cases ed with | true => exact Bool.noConfusion (show true = false from Red) | false => rfl
              obtain rfl : t11e = true := by cases t11e with | false => exact Bool.noConfusion (show true = false from Lec) | true => rfl
              exact Bool.noConfusion (show false = true from Lev)
            | true =>
              obtain rfl : ec = false := by cases ec with | true => exact Bool.noConfusion (show true = false from Rec) | false => rfl
              obtain rfl : ed = true := by cases ed with | false => exact Bool.noConfusion (show false = true from Red) | true => rfl
              obtain rfl : wc = true := by cases wc with | false => exact Bool.noConfusion (show false = true from Lec) | true => rfl
              obtain rfl : wd = true := by cases wd with | false => exact Bool.noConfusion (show false = true from Rwd) | true => rfl
              obtain rfl : t11e = true := by cases t11e with | false => exact Bool.noConfusion (show true = false from Led) | true => rfl
              exact Bool.noConfusion (show false = true from Lec)
        | true =>
          obtain rfl : cw = false := by cases cw with | true => exact Bool.noConfusion (show true = false from Lcw) | false => rfl
          obtain rfl : dw = true := by cases dw with | false => exact Bool.noConfusion (show false = true from Ldw) | true => rfl
          cases ew with
          | false =>
            obtain rfl : t10e = false := by cases t10e with | true => exact Bool.noConfusion (show false = true from Lew) | false => rfl
            obtain rfl : s10e = false := by cases s10e with | true => exact Bool.noConfusion (show false = true from Ree) | false => rfl
            obtain rfl : ce = false := by cases ce with | true => exact Bool.noConfusion (show true = false from Rce) | false => rfl
            cases ev with
            | false =>
              obtain rfl : ec = true := by cases ec with | false => exact Bool.noConfusion (show false = true from Rec) | true => rfl
              obtain rfl : ed = false := by cases ed with | true => exact Bool.noConfusion (show true = false from Red) | false => rfl
              obtain rfl : wc = true := by cases wc with | false => exact Bool.noConfusion (show true = false from Lec) | true => rfl
              obtain rfl : wd = true := by cases wd with | false => exact Bool.noConfusion (show false = true from Rwd) | true => rfl
              obtain rfl : t11e = true := by cases t11e with | false => exact Bool.noConfusion (show true = false from Lec) | true => rfl
              exact Bool.noConfusion (show false = true from Led)
            | true =>
              obtain rfl : wv = true := by cases wv with | false => exact Bool.noConfusion (show true = false from Lev) | true => rfl
              obtain rfl : wc = true := by cases wc with | false => exact Bool.noConfusion (show false = true from Rwc) | true => rfl
              obtain rfl : wd = true := by cases wd with | false => exact Bool.noConfusion (show false = true from Rwd) | true => rfl
              obtain rfl : ec = false := by cases ec with | true => exact Bool.noConfusion (show true = false from Rec) | false => rfl
              obtain rfl : ed = true := by cases ed with | false => exact Bool.noConfusion (show false = true from Red) | true => rfl
              obtain rfl : t11e = true := by cases t11e with | false => exact Bool.noConfusion (show true = false from Lev) | true => rfl
              exact Bool.noConfusion (show false = true from Lec)
          | true =>
            obtain rfl : t10e = true := by cases t10e with | false => exact Bool.noConfusion (show true = false from Lew) | true => rfl
            obtain rfl : s11e = false := by cases s11e with | true => exact Bool.noConfusion (show false = true from Ree) | false => rfl
            obtain rfl : ve = false := by cases ve with | true => exact Bool.noConfusion (show true = false from Rve) | false => rfl
            obtain rfl : de = false := by cases de with | true => exact Bool.noConfusion (show true = false from Rde) | false => rfl
            cases ev with
            | false =>
              obtain rfl : wv = true := by cases wv with | false => exact Bool.noConfusion (show false = true from Lev) | true => rfl
              obtain rfl : wc = true := by cases wc with | false => exact Bool.noConfusion (show false = true from Rwc) | true => rfl
              obtain rfl : wd = true := by cases wd with | false => exact Bool.noConfusion (show false = true from Rwd) | true => rfl
              obtain rfl : ec = true := by cases ec with | false => exact Bool.noConfusion (show false = true from Rec) | true => rfl
              obtain rfl : ed = false := by cases ed with | true => exact Bool.noConfusion (show true = false from Red) | false => rfl
              obtain rfl : t11e = true := by cases t11e with | false => exact Bool.noConfusion (show true = false from Lec) | true => rfl
              exact Bool.noConfusion (show false = true from Lev)
            | true =>
              obtain rfl : ec = false := by cases ec with | true => exact Bool.noConfusion (show true = false from Rec) | false => rfl
              obtain rfl : ed = true := by cases ed with | false => exact Bool.noConfusion (show false = true from Red) | true => rfl
              obtain rfl : wc = true := by cases wc with | false => exact Bool.noConfusion (show false = true from Lec) | true => rfl
              obtain rfl : wd = true := by cases wd with | false => exact Bool.noConfusion (show false = true from Rwd) | true => rfl
              obtain rfl : t11e = true := by cases t11e with | false => exact Bool.noConfusion (show true = false from Led) | true => rfl
              exact Bool.noConfusion (show false = true from Lec)
theorem b5 (uu uv ux uy ug uc ud vu vv vx vy vg vc vd xu xv xx xy xg xc xd yu yv yx yy yg yc yd gu gv gx gy gg gc gd cu cv cx cy cg cc cd du dv dc dd t00g t01g t10g t11g s00g s01g s10g s11g t00c t01c t10c t11c s00c s01c s10c s11c t00d t01d t10d t11d s00d s01d s10d s11d : Bool) (zu : uu = false) (zv : vv = false) (zx : xx = false) (zy : yy = false) (zg : gg = false) (zc : cc = false) (zd : dd = false) (fuv : uv = true) (fvu : vu = true) (fyx : yx = true) (fxy : xy = false) (fux : ux = false) (fuy : uy = false) (fvx : vx = false) (fvy : vy = false) (fxu : xu = false) (fyu : yu = false) (fxv : xv = false) (fyv : yv = false) (Lgu : gu = tab t00g t01g t10g t11g yu xu) (Lgv : gv = tab t00g t01g t10g t11g yv xv) (Lgx : gx = tab t00g t01g t10g t11g yx xx) (Lgy : gy = tab t00g t01g t10g t11g yy xy) (Lgg : gg = tab t00g t01g t10g t11g yg xg) (Lgc : gc = tab t00g t01g t10g t11g yc xc) (Lgd : gd = tab t00g t01g t10g t11g yd xd) (Rug : ug = tab s00g s01g s10g s11g uy ux) (Rvg : vg = tab s00g s01g s10g s11g vy vx) (Rxg : xg = tab s00g s01g s10g s11g xy xx) (Ryg : yg = tab s00g s01g s10g s11g yy yx) (Rgg : gg = tab s00g s01g s10g s11g gy gx) (Rcg : cg = tab s00g s01g s10g s11g cy cx) (ng : (gy || gx) = true) (mg : (xor gy yy || xor gx yx) = true) (Lcu : cu = tab t00c t01c t10c t11c uu vu) (Lcv : cv = tab t00c t01c t10c t11c uv vv) (Lcx : cx = tab t00c t01c t10c t11c ux vx) (Lcg : cg = tab t00c t01c t10c t11c ug vg) (Lcc : cc = tab t00c t01c t10c t11c uc vc) (Lcd : cd = tab t00c t01c t10c t11c ud vd) (Ruc : uc = tab s00c s01c s10c s11c uu uv) (Rxc : xc = tab s00c s01c s10c s11c xu xv) (Ryc : yc = tab s00c s01c s10c s11c yu yv) (Rgc : gc = tab s00c s01c s10c s11c gu gv) (Rcc : cc = tab s00c s01c s10c s11c cu cv) (Rdc : dc = tab s00c s01c s10c s11c du dv) (qc : (xor cu vu || xor cv vv) = true) (bt11c : t11c = false) (bs10c : s10c = true) (Scu : cu = xor uu vu) (Scx : cx = xor ux vx) (Scy : cy = xor uy vy) (pd : uc = true) (Ldu : du = tab t00d t01d t10d t11d uu cu) (Ldv : dv = tab t00d t01d t10d t11d uv cv) (Ldc : dc = tab t00d t01d t10d t11d uc cc) (Ldd : dd = tab t00d t01d t10d t11d ud cd) (Rud : ud = tab s00d s01d s10d s11d uu uc) (Rvd : vd = tab s00d s01d s10d s11d vu vc) (Rxd : xd = tab s00d s01d s10d s11d xu xc) (Ryd : yd = tab s00d s01d s10d s11d yu yc) (Rgd : gd = tab s00d s01d s10d s11d gu gc) (Rcd : cd = tab s00d s01d s10d s11d cu cc) (Rdd : dd = tab s00d s01d s10d s11d du dc) (nd : (du || dc) = true) (md : (xor du uu || xor dc uc) = true) (qd : (xor du cu || xor dc cc) = true) : False := by
  obtain rfl : uu = false := by cases uu with | true => exact Bool.noConfusion (show true = false from zu) | false => rfl
  obtain rfl : uv = true := by cases uv with | false => exact Bool.noConfusion (show false = true from fuv) | true => rfl
  obtain rfl : ux = false := by cases ux with | true => exact Bool.noConfusion (show true = false from fux) | false => rfl
  obtain rfl : uy = false := by cases uy with | true => exact Bool.noConfusion (show true = false from fuy) | false => rfl
  obtain rfl : uc = true := by cases uc with | false => exact Bool.noConfusion (show false = true from pd) | true => rfl
  obtain rfl : vu = true := by cases vu with | false => exact Bool.noConfusion (show false = true from fvu) | true => rfl
  obtain rfl : vv = false := by cases vv with | true => exact Bool.noConfusion (show true = false from zv) | false => rfl
  obtain rfl : vx = false := by cases vx with | true => exact Bool.noConfusion (show true = false from fvx) | false => rfl
  obtain rfl : vy = false := by cases vy with | true => exact Bool.noConfusion (show true = false from fvy) | false => rfl
  obtain rfl : xu = false := by cases xu with | true => exact Bool.noConfusion (show true = false from fxu) | false => rfl
  obtain rfl : xv = false := by cases xv with | true => exact Bool.noConfusion (show true = false from fxv) | false => rfl
  obtain rfl : xx = false := by cases xx with | true => exact Bool.noConfusion (show true = false from zx) | false => rfl
  obtain rfl : xy = false := by cases xy with | true => exact Bool.noConfusion (show true = false from fxy) | false => rfl
  obtain rfl : yu = false := by cases yu with | true => exact Bool.noConfusion (show true = false from fyu) | false => rfl
  obtain rfl : yv = false := by cases yv with | true => exact Bool.noConfusion (show true = false from fyv) | false => rfl
  obtain rfl : yx = true := by cases yx with | false => exact Bool.noConfusion (show false = true from fyx) | true => rfl
  obtain rfl : yy = false := by cases yy with | true => exact Bool.noConfusion (show true = false from zy) | false => rfl
  obtain rfl : gg = false := by cases gg with | true => exact Bool.noConfusion (show true = false from zg) | false => rfl
  obtain rfl : cu = true := by cases cu with | false => exact Bool.noConfusion (show false = true from Scu) | true => rfl
  obtain rfl : cv = true := by cases cv with | false => exact Bool.noConfusion (show false = true from qc) | true => rfl
  obtain rfl : cx = false := by cases cx with | true => exact Bool.noConfusion (show true = false from Scx) | false => rfl
  obtain rfl : cy = false := by cases cy with | true => exact Bool.noConfusion (show true = false from Scy) | false => rfl
  obtain rfl : cc = false := by cases cc with | true => exact Bool.noConfusion (show true = false from zc) | false => rfl
  obtain rfl : dd = false := by cases dd with | true => exact Bool.noConfusion (show true = false from zd) | false => rfl
  obtain rfl : t00c = false := by cases t00c with | true => exact Bool.noConfusion (show false = true from Lcx) | false => rfl
  obtain rfl : t01c = true := by cases t01c with | false => exact Bool.noConfusion (show true = false from Lcu) | true => rfl
  obtain rfl : t10c = true := by cases t10c with | false => exact Bool.noConfusion (show true = false from Lcv) | true => rfl
  obtain rfl : t11c = false := by cases t11c with | true => exact Bool.noConfusion (show true = false from bt11c) | false => rfl
  obtain rfl : s01c = true := by cases s01c with | false => exact Bool.noConfusion (show true = false from Ruc) | true => rfl
  obtain rfl : s10c = true := by cases s10c with | false => exact Bool.noConfusion (show false = true from bs10c) | true => rfl
  obtain rfl : s11c = false := by cases s11c with | true => exact Bool.noConfusion (show false = true from Rcc) | false => rfl
  obtain rfl : vc = true := by cases vc with | false => exact Bool.noConfusion (show false = true from Lcc) | true => rfl
  cases du with
  | false =>
    obtain rfl : dc = true := by cases dc with | false => exact Bool.noConfusion (show false = true from nd) | true => rfl
    exact Bool.noConfusion (show false = true from md)
  | true =>
    obtain rfl : dc = true := by cases dc with | false => exact Bool.noConfusion (show false = true from qd) | true => rfl
    obtain rfl : t01d = true := by cases t01d with | false => exact Bool.noConfusion (show true = false from Ldu) | true => rfl
    obtain rfl : t10d = true := by cases t10d with | false => exact Bool.noConfusion (show true = false from Ldc) | true => rfl
    obtain rfl : s11d = false := by cases s11d with | true => exact Bool.noConfusion (show false = true from Rdd) | false => rfl
    obtain rfl : vd = false := by cases vd with | true => exact Bool.noConfusion (show true = false from Rvd) | false => rfl
    obtain rfl : dv = false := by cases dv with | true => exact Bool.noConfusion (show true = false from Rdc) | false => rfl
    obtain rfl : t11d = false := by cases t11d with | true => exact Bool.noConfusion (show false = true from Ldv) | false => rfl
    cases ug with
    | false =>
      obtain rfl : s00g = false := by cases s00g with | true => exact Bool.noConfusion (show false = true from Rug) | false => rfl
      obtain rfl : vg = false := by cases vg with | true => exact Bool.noConfusion (show true = false from Rvg) | false => rfl
      obtain rfl : xg = false := by cases xg with | true => exact Bool.noConfusion (show true = false from Rxg) | false => rfl
      obtain rfl : cg = false := by cases cg with | true => exact Bool.noConfusion (show true = false from Rcg) | false => rfl
      cases yg with
      | false =>
        obtain rfl : t00g = false := by cases t00g with | true => exact Bool.noConfusion (show false = true from Lgg) | false => rfl
        obtain rfl : s01g = false := by cases s01g with | true => exact Bool.noConfusion (show false = true from Ryg) | false => rfl
        obtain rfl : gu = false := by cases gu with | true => exact Bool.noConfusion (show true = false from Lgu) | false => rfl
        obtain rfl : gv = false := by cases gv with | true => exact Bool.noConfusion (show true = false from Lgv) | false => rfl
        obtain rfl : gy = false := by cases gy with | true => exact Bool.noConfusion (show true = false from Lgy) | false => rfl
        obtain rfl : gx = true := by cases gx with | false => exact Bool.noConfusion (show false = true from ng) | true => rfl
        exact Bool.noConfusion (show false = true from mg)
      | true =>
        obtain rfl : t10g = false := by cases t10g with | true => exact Bool.noConfusion (show false = true from Lgg) | false => rfl
        obtain rfl : s01g = true := by cases s01g with | false => exact Bool.noConfusion (show true = false from Ryg) | true => rfl
        obtain rfl : gx = false := by cases gx with | true => exact Bool.noConfusion (show true = false from Lgx) | false => rfl
        obtain rfl : gy = true := by cases gy with | false => exact Bool.noConfusion (show false = true from ng) | true => rfl
        obtain rfl : t00g = true := by cases t00g with | false => exact Bool.noConfusion (show true = false from Lgy) | true => rfl
        obtain rfl : s10g = false := by cases s10g with | true => exact Bool.noConfusion (show false = true from Rgg) | false => rfl
        obtain rfl : gu = true := by cases gu with | false => exact Bool.noConfusion (show false = true from Lgu) | true => rfl
        obtain rfl : gv = true := by cases gv with | false => exact Bool.noConfusion (show false = true from Lgv) | true => rfl
        obtain rfl : gc = false := by cases gc with | true => exact Bool.noConfusion (show true = false from Rgc) | false => rfl
        cases xc with
        | false =>
          obtain rfl : yc = true := by cases yc with | false => exact Bool.noConfusion (show false = true from Lgc) | true => rfl
          obtain rfl : s00c = true := by cases s00c with | false => exact Bool.noConfusion (show true = false from Ryc) | true => rfl
          exact Bool.noConfusion (show false = true from Rxc)
        | true =>
          obtain rfl : s00c = true := by cases s00c with | false => exact Bool.noConfusion (show true = false from Rxc) | true => rfl
          obtain rfl : yc = true := by cases yc with | false => exact Bool.noConfusion (show false = true from Ryc) | true => rfl
          obtain rfl : t11g = false := by cases t11g with | true => exact Bool.noConfusion (show false = true from Lgc) | false => rfl
          cases ud with
          | false =>
            obtain rfl : cd = false := by cases cd with | true => exact Bool.noConfusion (show true = false from Lcd) | false => rfl
            obtain rfl : t00d = false := by cases t00d with | true => exact Bool.noConfusion (show false = true from Ldd) | false => rfl
            obtain rfl : s01d = false := by cases s01d with | true => exact Bool.noConfusion (show false = true from Rud) | false => rfl
            obtain rfl : s10d = false := by cases s10d with | true => exact Bool.noConfusion (show false = true from Rcd) | false => rfl
            obtain rfl : xd = false := by cases xd with | true => exact Bool.noConfusion (show true = false from Rxd) | false => rfl
            obtain rfl : yd = false := by cases yd with | true => exact Bool.noConfusion (show true = false from Ryd) | false => rfl
            obtain rfl : gd = true := by cases gd with | false => exact Bool.noConfusion (show false = true from Lgd) | true => rfl
            exact Bool.noConfusion (show true = false from Rgd)
          | true =>
            obtain rfl : cd = true := by cases cd with | false => exact Bool.noConfusion (show false = true from Lcd) | true => rfl
            obtain rfl : s01d = true := by cases s01d with | false => exact Bool.noConfusion (show true = false from Rud) | true => rfl
            obtain rfl : s10d = true := by cases s10d with | false => exact Bool.noConfusion (show true = false from Rcd) | true => rfl
            obtain rfl : xd = true := by cases xd with | false => exact Bool.noConfusion (show false = true from Rxd) | true => rfl
            obtain rfl : yd = true := by cases yd with | false => exact Bool.noConfusion (show false = true from Ryd) | true => rfl
            obtain rfl : gd = true := by cases gd with | false => exact Bool.noConfusion (show false = true from Rgd) | true => rfl
            exact Bool.noConfusion (show true = false from Lgd)
    | true =>
      obtain rfl : s00g = true := by cases s00g with | false => exact Bool.noConfusion (show true = false from Rug) | true => rfl
      obtain rfl : vg = true := by cases vg with | false => exact Bool.noConfusion (show false = true from Rvg) | true => rfl
      obtain rfl : xg = true := by cases xg with | false => exact Bool.noConfusion (show false = true from Rxg) | true => rfl
      obtain rfl : cg = true := by cases cg with | false => exact Bool.noConfusion (show false = true from Rcg) | true => rfl
      exact Bool.noConfusion (show true = false from Lcg)
/-- **Two that are other to each other.** They and what they make are other to each other, both ways, and the rule of the pair goes by the sum but perhaps for those silent to both. -/
theorem sees (W : World D) {u v c : U} (Mc : Made D u v c) (fuv : D u v = true) (fvu : D v u = true) : ∃ t00c t01c t10c t11c s00c s01c s10c s11c : Bool, (∀ w, D c w = tab t00c t01c t10c t11c (D u w) (D v w)) ∧ (∀ w, D w c = tab s00c s01c s10c s11c (D w u) (D w v)) ∧
    (D c u || D c v) = true ∧ (xor (D c u) (D u u) || xor (D c v) (D u v)) = true ∧ (xor (D c u) (D v u) || xor (D c v) (D v v)) = true ∧
    t01c = true ∧ t10c = true ∧ t11c = false ∧ s01c = true ∧ s10c = true ∧ s11c = false ∧ D c u = true ∧ D c v = true ∧ D u c = true ∧ D v c = true := by
  have Z := self W
  obtain ⟨t00c, t01c, t10c, t11c, s00c, s01c, s10c, s11c, Lc, Rc, nc, mc, qc⟩ := opened Z Mc fuv
  have pc := fuv
  have hcu : D c u = true := by cases fcu : D c u with | true => rfl | false => exact (a1 (D u u) (D u v) (D v u) (D v v) (D c u) (D c v) (Z u) (Z v) fuv fvu fcu nc mc).elim
  have hcv : D c v = true := by cases fcv : D c v with | true => rfl | false => exact (a2 (D u u) (D u v) (D v u) (D v v) (D c u) (D c v) (D c c) t00c t01c t10c t11c (Z u) (Z v) (Z c) fuv fvu fcv (Lc v) nc qc).elim
  have fuc : D u c = true := by
    cases fuc : D u c with
    | true => rfl
    | false =>
      exfalso
      have pd := hcu
      obtain ⟨d, Md⟩ := W c u hcu
      obtain ⟨t00d, t01d, t10d, t11d, s00d, s01d, s10d, s11d, Ld, Rd, nd, md, qd⟩ := opened Z Md hcu
      have pe : D d c = true := by cases fdc : D d c with | true => rfl | false => exact (a3 (D u u) (D u v) (D u c) (D v u) (D v v) (D v c) (D c u) (D c v) (D c c) (D d u) (D d c) (D d d) t00c t01c t10c t11c s00c s01c s10c s11c t00d t01d t10d t11d (Z u) (Z v) (Z c) (Z d) fuv fvu fuc fdc (Lc u) (Lc v) (Lc c) (Rc u) (Rc c) qc pd (Ld c) nd md).elim
      obtain ⟨e, Me⟩ := W d c pe
      obtain ⟨t00e, t01e, t10e, t11e, s00e, s01e, s10e, s11e, Le, Re, ne, me, qe⟩ := opened Z Me pe
      exact a4 (D u u) (D u v) (D u c) (D v u) (D v v) (D v c) (D v d) (D v e) (D c u) (D c v) (D c c) (D c d) (D d u) (D d v) (D d c) (D d d) (D e u) (D e v) (D e c) (D e d) (D e e) t00c t01c t10c t11c s00c s01c s10c s11c t00d t01d t10d t11d s00d s01d s10d s11d t00e t01e t10e t11e s00e s01e s10e s11e (Z u) (Z v) (Z c) (Z d) (Z e) fuv fvu fuc (Lc u) (Lc v) (Lc c) (Rc u) (Rc v) (Rc c) (Rc d) (Rc e) qc pd (Ld u) (Ld v) (Ld c) (Rd v) (Rd c) (Rd d) (Rd e) pe (Le u) (Le v) (Le c) (Re v) (Re e) ne me qe
  have fvc : D v c = true := by cases fvc : D v c with | true => rfl | false => exact (a5 (D u u) (D u v) (D u c) (D v u) (D v v) (D v c) (D c u) (D c v) (D c c) t00c t01c t10c t11c s00c s01c s10c s11c (Z u) (Z v) (Z c) fuv fvu fuc fvc (Lc v) (Lc c) (Rc u) (Rc v) nc qc).elim
  have b1 : t01c = true := by cases ft01c : t01c with | true => rfl | false => exact (a6 (D u u) (D u v) (D u c) (D v u) (D v v) (D v c) (D c u) (D c v) (D c c) t00c t01c t10c t11c s00c s01c s10c s11c (Z u) (Z v) (Z c) fuv fvu fuc fvc ft01c (Lc u) (Lc c) (Rc u) (Rc v) (Rc c) nc).elim
  have b2 : t10c = true := by cases ft10c : t10c with | true => rfl | false => exact (a7 (D u u) (D u v) (D u c) (D v u) (D v v) (D v c) (D c u) (D c v) (D c c) t00c t01c t10c t11c s00c s01c s10c s11c (Z u) (Z v) (Z c) fuv fvu fuc fvc ft10c (Lc v) (Lc c) (Rc u) (Rc v) (Rc c) nc).elim
  have b3 : t11c = false := by cases ft11c : t11c with | false => rfl | true => exact (a8 (D u u) (D u v) (D u c) (D v u) (D v v) (D v c) (D c c) t00c t01c t10c t11c (Z u) (Z v) (Z c) fuv fvu fuc fvc ft11c (Lc c)).elim
  have b4 : s01c = true := by cases fs01c : s01c with | true => rfl | false => exact (a9 (D u u) (D u v) (D u c) (D v u) (D v v) (D v c) (D c c) t00c t01c t10c t11c s00c s01c s10c s11c (Z u) (Z v) (Z c) fuv fvu fuc fvc fs01c (Lc c) (Rc u)).elim
  have b5 : s10c = true := by cases fs10c : s10c with | true => rfl | false => exact (a10 (D u u) (D u v) (D u c) (D v u) (D v v) (D v c) (D c c) t00c t01c t10c t11c s00c s01c s10c s11c (Z u) (Z v) (Z c) fuv fvu fuc fvc fs10c (Lc c) (Rc u) (Rc v)).elim
  have b6 : s11c = false := by cases fs11c : s11c with | false => rfl | true => exact (a11 (D u u) (D u v) (D u c) (D v u) (D v v) (D v c) (D c u) (D c v) (D c c) t00c t01c t10c t11c s00c s01c s10c s11c (Z u) (Z v) (Z c) fuv fvu fuc fvc fs11c (Lc c) (Rc u) (Rc v) (Rc c) nc).elim
  exact ⟨t00c, t01c, t10c, t11c, s00c, s01c, s10c, s11c, Lc, Rc, nc, mc, qc, b1, b2, b3, b4, b5, b6, hcu, hcv, fuc, fvc⟩
/-- **The sum, for a pair that is other both ways.** -/
theorem sum_two (W : World D) {u v c : U} (Mc : Made D u v c) (fuv : D u v = true) (fvu : D v u = true) : ∀ w, D c w = xor (D u w) (D v w) := by
  intro w
  have Z := self W
  obtain ⟨t00c, t01c, t10c, t11c, s00c, s01c, s10c, s11c, Lc, Rc, nc, mc, qc, bt01c, bt10c, bt11c, bs01c, bs10c, bs11c, _, fcv, fuc, _⟩ := sees W Mc fuv fvu
  have pc := fuv
  have k := Lc w
  cases fuw : D u w <;> cases fvw : D v w <;> rw [fuw, fvw] at k
  · cases fcw : D c w with
    | false => rfl
    | true =>
      exfalso
      have hcu : D c u = true := by have := Lc u; rw [Z u, fvu] at this; exact this.trans bt01c
      have pd := fuc; have pe := fcw
      obtain ⟨d, Md⟩ := W u c fuc
      obtain ⟨t00d, t01d, t10d, t11d, s00d, s01d, s10d, s11d, Ld, Rd, nd, md, qd, bt01d, bt10d, bt11d, bs01d, bs10d, bs11d, _⟩ := sees W Md fuc hcu
      obtain ⟨e, Me⟩ := W c w fcw
      obtain ⟨t00e, t01e, t10e, t11e, s00e, s01e, s10e, s11e, Le, Re, ne, me, qe⟩ := opened Z Me fcw
      exact b2 (D u u) (D u v) (D u w) (D u c) (D u d) (D u e) (D v u) (D v v) (D v w) (D v c) (D v d) (D v e) (D w u) (D w v) (D w w) (D w c) (D w d) (D w e) (D c u) (D c v) (D c w) (D c c) (D c d) (D c e) (D d u) (D d v) (D d w) (D d c) (D d d) (D d e) (D e u) (D e v) (D e w) (D e c) (D e d) (D e e) t00c t01c t10c t11c s00c s01c s10c s11c t00d t01d t10d t11d s00d s01d s10d s11d t00e t01e t10e t11e s00e s01e s10e s11e (Z u) (Z v) (Z w) (Z c) (Z d) (Z e) fuv fvu fuw fvw fcw (Lc u) (Lc v) (Lc w) (Lc c) (Lc d) (Lc e) (Rc u) (Rc w) (Rc d) (Rc e) bt01c bt10c bt11c bs10c bs11c pd (Ld u) (Ld v) (Ld w) (Ld e) (Rd u) (Rd v) (Rd w) (Rd e) bt01d bt10d bt11d bs01d bs10d bs11d (Le u) (Le v) (Le w) (Le c) (Le d) (Le e) (Re u) (Re v) (Re c) (Re d) (Re e) ne me qe
  · exact k.trans bt01c
  · exact k.trans bt10c
  · exact k.trans bt11c
/-- **Nothing goes one way at one of the two.** -/
theorem at_the_pair (W : World D) {u v : U} (fuv : D u v = true) (fvu : D v u = true) (w : U) : D w u = D u w := by
  have Z := self W
  obtain ⟨c, Mc⟩ := W u v fuv
  have Sc := sum_two W Mc fuv fvu
  have pc := fuv
  cases fwu : D w u <;> cases fuw : D u w
  · rfl
  · exfalso
    obtain ⟨t00c, t01c, t10c, t11c, s00c, s01c, s10c, s11c, Lc, Rc, nc, mc, qc, bt01c, bt10c, bt11c, bs01c, bs10c, bs11c, _, _, fuc, _⟩ := sees W Mc fuv fvu
    have pd := fuc; have pe := fuw
    obtain ⟨d, Md⟩ := W u c fuc
    obtain ⟨t00d, t01d, t10d, t11d, s00d, s01d, s10d, s11d, Ld, Rd, nd, md, qd⟩ := opened Z Md fuc
    obtain ⟨e, Me⟩ := W u w fuw
    obtain ⟨t00e, t01e, t10e, t11e, s00e, s01e, s10e, s11e, Le, Re, ne, me, qe⟩ := opened Z Me fuw
    exact b4 (D u u) (D u v) (D u w) (D u c) (D u d) (D v u) (D v v) (D v w) (D v e) (D v c) (D v d) (D w u) (D w v) (D w w) (D w c) (D w d) (D e u) (D e v) (D e w) (D e e) (D e c) (D e d) (D c u) (D c v) (D c w) (D c e) (D c c) (D c d) (D d u) (D d v) (D d w) (D d e) (D d c) (D d d) t00e t01e t10e t11e s00e s01e s10e s11e t00c t01c t10c t11c s00c s01c s10c s11c t00d t01d t10d t11d s00d s01d s10d s11d (Z u) (Z v) (Z w) (Z e) (Z c) (Z d) fuv fvu fwu fuw (Le u) (Le v) (Le w) (Le c) (Le d) (Re v) (Re e) (Re c) (Re d) ne me (Lc u) (Lc v) (Lc w) (Lc c) (Lc d) (Rc u) (Rc w) (Rc e) (Rc c) (Rc d) qc bt11c bs10c (Sc u) (Sc d) pd (Ld u) (Ld v) (Ld w) (Ld c) (Ld d) (Rd u) (Rd v) (Rd w) (Rd e) (Rd c) (Rd d) nd md qd
  · exfalso
    obtain ⟨t00c, t01c, t10c, t11c, s00c, s01c, s10c, s11c, Lc, Rc, nc, mc, qc, bt01c, bt10c, bt11c, bs01c, bs10c, bs11c, _⟩ := sees W Mc fuv fvu
    have pe := fwu
    obtain ⟨e, Me⟩ := W w u fwu
    obtain ⟨t00e, t01e, t10e, t11e, s00e, s01e, s10e, s11e, Le, Re, ne, me, qe⟩ := opened Z Me fwu
    have pf : D w e = true := by cases fwe : D w e with | true => rfl | false => exact (b3a (D u u) (D u v) (D u w) (D u e) (D u c) (D v u) (D v v) (D v w) (D v e) (D v c) (D w u) (D w w) (D w e) (D e u) (D e w) (D e e) (D c u) (D c v) (D c w) (D c e) (D c c) t00e t01e t10e t11e s00e s01e s10e s11e t00c t01c t10c t11c s00c s01c s10c s11c (Z u) (Z v) (Z w) (Z e) (Z c) fuv fvu fwu fuw fwe (Le w) (Le e) (Re u) (Re v) (Re w) (Re c) ne me (Lc u) (Lc v) (Lc w) (Lc e) (Lc c) (Rc u) (Rc c) qc bt11c bs01c bs10c (Sc u) (Sc w)).elim
    obtain ⟨f, Mf⟩ := W w e pf
    obtain ⟨t00f, t01f, t10f, t11f, s00f, s01f, s10f, s11f, Lf, Rf, nf, mf, qf⟩ := opened Z Mf pf
    exact b3 (D u u) (D u v) (D u w) (D u e) (D u c) (D u f) (D v u) (D v v) (D v w) (D v e) (D v c) (D v f) (D w u) (D w w) (D w e) (D w f) (D e u) (D e w) (D e e) (D e f) (D c u) (D c v) (D c w) (D c e) (D c c) (D c f) (D f u) (D f w) (D f e) (D f f) t00e t01e t10e t11e s00e s01e s10e s11e t00c t01c t10c t11c s00c s01c s10c s11c t00f t01f t10f t11f s00f s01f s10f s11f (Z u) (Z v) (Z w) (Z e) (Z c) (Z f) fuv fvu fwu fuw (Le u) (Le w) (Le e) (Le f) (Re u) (Re v) (Re w) (Re e) (Re c) (Re f) ne (Lc u) (Lc v) (Lc w) (Lc e) (Lc c) (Lc f) (Rc u) (Rc c) qc bt11c bs01c bs10c (Sc u) (Sc w) pf (Lf u) (Lf w) (Lf e) (Lf f) (Rf u) (Rf v) (Rf w) (Rf e) (Rf c) (Rf f) nf mf qf
  · rfl
/-- **Nothing goes one way anywhere.** -/
theorem both_ways (W : World D) {u v : U} (fuv : D u v = true) (fvu : D v u = true) (a b : U) : D a b = D b a := by
  have Z := self W
  have key : ∀ y x, D y x = true → D x y = false → False := by
    intro y x fyx fxy
    -- if one of the two were other to u or v, it would be so both ways, and then nothing goes one way at it
    have far : ∀ p q, D p q = true → D q p = true → D p x = false ∧ D x p = false ∧ D p y = false ∧ D y p = false := by
      intro p q pq qp
      have px := at_the_pair W pq qp x; have py := at_the_pair W pq qp y
      have hx : D p x = false := by
        cases k : D p x with
        | false => rfl
        | true => have := at_the_pair W (px.trans k) k y; rw [fyx, fxy] at this; cases this
      have hy : D p y = false := by
        cases k : D p y with
        | false => rfl
        | true => have := at_the_pair W (py.trans k) k x; rw [fyx, fxy] at this; cases this
      exact ⟨hx, px.trans hx, hy, py.trans hy⟩
    obtain ⟨fux, fxu, fuy, fyu⟩ := far u v fuv fvu
    obtain ⟨fvx, fxv, fvy, fyv⟩ := far v u fvu fuv
    obtain ⟨c, Mc⟩ := W u v fuv
    have Sc := sum_two W Mc fuv fvu
    obtain ⟨t00c, t01c, t10c, t11c, s00c, s01c, s10c, s11c, Lc, Rc, nc, mc, qc, bt01c, bt10c, bt11c, bs01c, bs10c, bs11c, _, _, fuc, _⟩ := sees W Mc fuv fvu
    have pc := fuv; have pd := fuc; have pg := fyx
    obtain ⟨d, Md⟩ := W u c fuc
    obtain ⟨t00d, t01d, t10d, t11d, s00d, s01d, s10d, s11d, Ld, Rd, nd, md, qd⟩ := opened Z Md fuc
    obtain ⟨g, Mg⟩ := W y x fyx
    obtain ⟨t00g, t01g, t10g, t11g, s00g, s01g, s10g, s11g, Lg, Rg, ng, mg, qg⟩ := opened Z Mg fyx
    exact b5 (D u u) (D u v) (D u x) (D u y) (D u g) (D u c) (D u d) (D v u) (D v v) (D v x) (D v y) (D v g) (D v c) (D v d) (D x u) (D x v) (D x x) (D x y) (D x g) (D x c) (D x d) (D y u) (D y v) (D y x) (D y y) (D y g) (D y c) (D y d) (D g u) (D g v) (D g x) (D g y) (D g g) (D g c) (D g d) (D c u) (D c v) (D c x) (D c y) (D c g) (D c c) (D c d) (D d u) (D d v) (D d c) (D d d) t00g t01g t10g t11g s00g s01g s10g s11g t00c t01c t10c t11c s00c s01c s10c s11c t00d t01d t10d t11d s00d s01d s10d s11d (Z u) (Z v) (Z x) (Z y) (Z g) (Z c) (Z d) fuv fvu fyx fxy fux fuy fvx fvy fxu fyu fxv fyv (Lg u) (Lg v) (Lg x) (Lg y) (Lg g) (Lg c) (Lg d) (Rg u) (Rg v) (Rg x) (Rg y) (Rg g) (Rg c) ng mg (Lc u) (Lc v) (Lc x) (Lc g) (Lc c) (Lc d) (Rc u) (Rc x) (Rc y) (Rc g) (Rc c) (Rc d) qc bt11c bs10c (Sc u) (Sc x) (Sc y) pd (Ld u) (Ld v) (Ld c) (Ld d) (Rd u) (Rd v) (Rd x) (Rd y) (Rd g) (Rd c) (Rd d) nd md qd
  cases h : D a b <;> cases k : D b a
  · rfl
  · exact (key b a k h).elim
  · exact (key a b h k).elim
  · rfl
/-- **One rule.** Let every pair have a rule of its own. If some two are other to each other, then for every pair, and for whatever they make, the rule is the sum. -/
theorem own_rule (W : World D) {x y : U} (xy : D x y = true) (yx : D y x = true) :
    (∀ a, D a a = false) ∧ (∀ a b, D a b = D b a) ∧ ∀ u v c, D u v = true → Made D u v c → ∀ w, D c w = xor (D u w) (D v w) ∧ D w c = xor (D w u) (D w v) :=
  have s := both_ways W xy yx
  ⟨self W, s, fun u v _ uv m w => have k := sum_two W m uv ((s v u).trans uv) w; ⟨k, by rw [s w _, k, s u w, s v w]⟩⟩
/-! ## A short road, if a silent maker changes nothing -/
/-- c is what u and v make; if v is silent to w, c is to w what u is; if w is silent to u, w is to c what it is to v (Lincoln session, `Audit39.Half`). Of a w that both makers are other to nothing is said, but that c answers all such alike: each pair may have its own answer. -/
structure Quietly (D : U → U → Bool) (u v c : U) : Prop where
  left_v : ∀ w, D v w = false → D c w = D u w
  right_u : ∀ w, D w u = false → D w c = D w v
  last : ∀ w w', D u w = true → D v w = true → D u w' = true → D v w' = true → D c w = D c w'
/-- **The same end by a proof one can read.** If v were silent to u, and u other to v: u is other to c and v silent to c, so c is to itself what u is to it, other. So all goes both ways. Then both makers are other to c. So c is to all that both are other to what it is to itself: silent. No start pair is asked. -/
theorem short_road (self : ∀ a, D a a = false) (makes : ∀ u v, D u v = true → ∃ c, Quietly D u v c) :
    (∀ a b, D a b = D b a) ∧ ∀ u v c, D u v = true → Quietly D u v c → ∀ w, D c w = xor (D u w) (D v w) := by
  have one : ∀ u v, D u v = true → D v u = false → False := fun u v uv vu => by
    obtain ⟨c, q⟩ := makes u v uv
    have uc : D u c = true := (q.right_u u (self u)).trans uv
    have vc : D v c = false := (q.right_u v vu).trans (self v)
    have cc := (q.left_v c vc).trans uc
    rw [self c] at cc; cases cc
  have sym : ∀ a b, D a b = D b a := fun a b => by
    cases h : D a b <;> cases k : D b a
    · rfl
    · exact (one b a k h).elim
    · exact (one a b h k).elim
    · rfl
  refine ⟨sym, fun u v c uv q w => ?_⟩
  have uc : D u c = true := (q.right_u u (self u)).trans uv
  have vc : D v c = true := (sym v c).trans ((q.left_v v (self v)).trans uv)
  cases h : D u w <;> cases k : D v w
  · exact (q.left_v w k).trans h
  · exact (sym c w).trans ((q.right_u w ((sym w u).trans h)).trans ((sym w v).trans k))
  · exact (q.left_v w k).trans h
  · exact (q.last w c h k uc vc).trans (self c)
/-! ## Each premise removed -/
/-- some thing of n can be looked for -/
instance someFin {n : Nat} (P : Fin n → Prop) [DecidablePred P] : Decidable (∃ x, P x) :=
  if h : ∀ x, ¬ P x then .isFalse fun ⟨x, k⟩ => h x k else .isTrue (Classical.byContradiction fun k => h fun x p => k ⟨x, p⟩)
def sixD (a b : Fin 6) : Bool := (([14, 5, 11, 48, 4, 1] : List Nat).getD a.1 0).testBit b.1
/-- **From one side only.** Six things. All is asked but `right`: 0 and 1 are other to each other, and 0 is other to 3, but 3 not to 0. -/
theorem one_side : (sixD 0 1 = true ∧ sixD 1 0 = true) ∧ (∀ u v, sixD u v = true → ∃ c, (∀ w w', sixD u w = sixD u w' → sixD v w = sixD v w' → sixD c w = sixD c w') ∧
    ¬ (sixD c u = false ∧ sixD c v = false) ∧ ¬ (sixD c u = sixD u u ∧ sixD c v = sixD u v) ∧ ¬ (sixD c u = sixD v u ∧ sixD c v = sixD v v)) ∧ sixD 0 3 = true ∧ sixD 3 0 = false := by decide
/-- **If c may bring in something of its own.** Four things, each other to the three others. What two make can be told from nothing and from both. But 3 and what 0 and 1 make, 2, are answered alike by 0 and by 1, and not by 2. The rule is not the sum. -/
theorem without_alike : let D : Fin 4 → Fin 4 → Bool := fun a b => !(a == b)
    (D 0 1 = true ∧ D 1 0 = true) ∧ (∀ u v, D u v = true → ∃ c, ¬ (D c u = false ∧ D c v = false) ∧ ¬ (D c u = D u u ∧ D c v = D u v) ∧ ¬ (D c u = D v u ∧ D c v = D v v)) ∧ ∀ c, ¬ ∀ w, D c w = xor (D 0 w) (D 1 w) := by decide
#print axioms self
#print axioms both_ways
#print axioms own_rule
#print axioms short_road
#print axioms one_side
#print axioms without_alike
end OwnRule
