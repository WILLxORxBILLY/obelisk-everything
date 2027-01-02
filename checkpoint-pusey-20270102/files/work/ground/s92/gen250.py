def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
l=open('checks/AlwaysLost.lean',encoding='utf8').read()
l=r(l,"/-- the rate at which an act wears","""/-- **In general.** S: any finite set of states, of a place, of a block of many places, with whatever the things remember. p: how likely each is. F sends no two states to one and keeps how likely a state is. If some state that occurs has a push and keeps it, the push is not turned over in the mean. -/
theorem in_general {S : Type*} [Fintype S] (F : S ≃ S) (p : S → ℝ) (p0 : ∀ s, 0 ≤ p s) (even : ∀ s, p (F s) = p s) (Q : S → ℝ) (a : S) (keeps : Q (F a) = Q a) :
    -(∑ s, p s * Q s ^ 2) + 2 * p a * Q a ^ 2 ≤ ∑ s, p s * (Q s * Q (F s)) := by
  have same : ∑ s, p s * Q (F s) ^ 2 = ∑ s, p s * Q s ^ 2 := by
    rw [← Equiv.sum_comp F fun s => p s * Q s ^ 2]; exact sum_congr rfl fun s _ => by rw [even]
  have lone : p a * (2 * Q a) ^ 2 ≤ ∑ s, p s * (Q s + Q (F s)) ^ 2 := by
    have := single_le_sum (f := fun s => p s * (Q s + Q (F s)) ^ 2) (fun s _ => mul_nonneg (p0 s) (sq_nonneg _)) (mem_univ a)
    simp only [keeps] at this
    rwa [two_mul]
  have e : ∑ s, p s * (Q s + Q (F s)) ^ 2 = ∑ s, p s * Q s ^ 2 + ∑ s, p s * Q (F s) ^ 2 + 2 * ∑ s, p s * (Q s * Q (F s)) := by
    rw [mul_sum, ← sum_add_distrib, ← sum_add_distrib]; exact sum_congr rfl fun s _ => by ring
  rw [e, same] at lone
  linarith
/-- a thing that is alone in a block, at place `a.2` with way `a.1` and memory: the number and the sum of the ways stay, so its way stays, wherever in the block it is and whatever it remembers then -/
theorem lone_keeps_its_way {P : Type*} (F : Finset (V × P) → Finset (V × P)) (number : ∀ s, (F s).card = s.card) (whole : ∀ s, ∑ v ∈ F s, v.1 = ∑ v ∈ s, v.1) (a : V × P) : ∃ b : P, F {a} = {(a.1, b)} := by
  obtain ⟨d, h⟩ := card_eq_one.1 ((number {a}).trans (card_singleton a))
  have := whole {a}
  rw [h, sum_singleton, sum_singleton] at this
  exact ⟨d.2, by rw [h, ← this]⟩
/-- the rate at which an act wears""")
l=r(l,"So along each link a wave gets lower, whatever the act is and whatever the ways are. -/","So along each link a wave gets lower, whatever the act is and whatever the ways are.\n5. `in_general`, `lone_keeps_its_way`: the same for blocks of places and for things that remember. -/")
l=l.rstrip('\n')+"\n#print axioms AlwaysLost.in_general\n#print axioms AlwaysLost.lone_keeps_its_way\n"; open('checks/AlwaysLost.lean','w',encoding='utf8').write(l)
c=open('CHAIN.md',encoding='utf8').read()
def rep(a,b):
    global c; c=r(c,a,b)
rep("    - *It fits what was seen.* On the square net","    - *Memory and larger blocks do not help.* (Asked by the framework session.) Let a thing remember something, or let an act take in many places at once. A thing that is alone in the block still keeps its way, wherever in the block it is then and whatever it remembers (`lone_keeps_its_way`). So the push is not turned over there either (`in_general`). The loss can be made smaller so, but not nothing.\n    - *It fits what was seen.* On the square net")
rep("    - A crowd in which no thing is ever alone at a place, by the start or by the law. Not looked at.\n    - Acts that take in more than one place at once. Not looked at.\n","    - A crowd in which no thing is ever alone. An even crowd is not such: there a lone thing comes up at every filling but none and full. For other crowds this is not looked at.\n")
i=c.index("  - *Known before.* That the loss goes with 1/rate − 1/2, and that every act"); j=c.index("  - *What it is not.* It is about small waves in the mean",i)
c=c[:i]+"  - *Known before.* That the loss goes with 1/rate − 1/2, and that every act that mixes the ways and can be undone has a loss, is known for gases on a net (U. Frisch, D. d'Humières, B. Hasslacher, P. Lallemand, Y. Pomeau and J.-P. Rivet, 1987; named by the framework session from memory; it exists as named, checked against OpenAlex; not read here). New here is only the short reason, and what it says of whole things.\n"+c[j:]
rep("[Mine: the question, the reason, the proof.","[Mine: the question, the short reason, the proof.")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read()
t=r(t,"checks/AlwaysLost.lean (lone_stays, not_turned_over, rate_below_two, has_push);","checks/AlwaysLost.lean (lone_stays, not_turned_over, rate_below_two, has_push, in_general, lone_keeps_its_way);"); t=r(t,"on paper; acts over more than one place, and crowds in which no thing is ever alone, are not looked at","on paper; crowds that are not even, in which no thing is ever alone, are not looked at; that there is a loss is known for such gases (Frisch and others, 1987)")
open('STATUS.tsv','w',encoding='utf8').write(t)
