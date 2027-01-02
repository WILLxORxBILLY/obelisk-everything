/-! # A place on three charge planes has its own i. Lean 4.15.0, core only. Agent-written, Dec 27, 2026.
Three charge planes (F8), nothing disclosed. Profiles: three pairs of bits. Charge (step 23): the number of planes that are not neither, by twos. -/
namespace OwnI
abbrev W := Bool × Bool
abbrev W3 := W × W × W
def b1 (u v : W) : Bool := xor (u.1 &amp;&amp; v.2) (u.2 &amp;&amp; v.1)
def s1 (u : W) : Bool := u.1 || u.2
def B (u v : W3) : Bool := xor (b1 u.1 v.1) (xor (b1 u.2.1 v.2.1) (b1 u.2.2 v.2.2))
def q (u : W3) : Bool := xor (s1 u.1) (xor (s1 u.2.1) (s1 u.2.2))
def a1 (u v : W) : W := (xor u.1 v.1, xor u.2 v.2)
def add (u v : W3) : W3 := (a1 u.1 v.1, a1 u.2.1 v.2.1, a1 u.2.2 v.2.2)
def o : W := (false, false)
def J : W := (true, false)
def X : W := (false, true)
def Y : W := (true, true)
def all1 : List W := [o, J, X, Y]
def all3 : List W3 := all1.flatMap fun a =&gt; all1.flatMap fun b =&gt; all1.map fun c =&gt; (a, b, c)
/-- the joint profile: one meaning on each of the three planes. It is charged. -/
def g : W3 := (X, X, X)
def silent : List W3 := all3.filter fun w =&gt; !B w g
/-- **1. The joint profile is charged and silent to all that is left. Of w and w + g exactly one is charged.** So it is step 62's J: the i. -/
theorem own_i : q g = true ∧ silent.length = 32 ∧ (∀ w ∈ silent, q (add w g) = !q w) := by decide
/-- the two ways round, as uncharged profiles on two planes each -/
def round : List W3 := [(o, J, Y), (Y, o, J), (J, Y, o)]
def back : List W3 := [(o, Y, J), (J, o, Y), (Y, J, o)]
/-- **2. What is left is two charge planes, and each carries three uncharged profiles, other to each other and silent to the i:** step 62's pattern for the cone of step 27.
No disclosure is used. -/
theorem both_ways_uncharged : ((round ++ back).all fun u =&gt; !q u &amp;&amp; !B u g) = true := by decide
theorem other_inside : ([round, back].all fun s =&gt; s.all fun u =&gt; s.all fun v =&gt; u == v || B u v) = true := by decide
theorem silent_across : (round.all fun u =&gt; back.all fun v =&gt; !B u v) = true := by decide
/-- in each plane the third is the sum of the other two, up to the joint profile -/
theorem third_is_the_sum : ([round, back].all fun s =&gt; s.all fun a =&gt; s.all fun b =&gt; a == b || s.contains (add (add a b) g) || s.contains (add a b)) = true := by decide
/-- **3. The turns that keep the joint profile: 16 charged profiles, one for each class** -/
theorem sixteen_turns : (silent.filter q).length = 16 := by decide
/-- **4. A full silent set for the place:** the three uncharged differences of X on two planes. Only two are independent. -/
theorem its_silent_set : let m := [((X, X, o) : W3), (o, X, X), (X, o, X)]
    (∀ u ∈ m, q u = false ∧ B u g = false) ∧ (∀ u ∈ m, ∀ v ∈ m, B u v = false) ∧ add (X, X, o) (o, X, X) = (X, o, X) := by decide
end OwnI
#print axioms OwnI.own_i
#print axioms OwnI.other_inside
#print axioms OwnI.third_is_the_sum
