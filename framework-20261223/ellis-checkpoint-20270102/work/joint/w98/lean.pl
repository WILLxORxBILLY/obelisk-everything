s{(/-- \*\*3\. Two who keep\.)}{/-- **2b. Who is sure only of agreements.** S: all that is sure, of any sort, perhaps with nothing odd in it. Then either something odd is silent to all of it, and can be taken on as an i without giving up anything. Or nothing more can be asked: all that is silent to S is silent to each other. -/
theorem can_take_one (pol : ∀ u v, q (u + v) = q u + q v + B u v) (S : Set V) : (∃ J, q J = 1 ∧ ∀ s ∈ S, B s J = 0) ∨ ∀ u v, (∀ s ∈ S, B s u = 0) → (∀ s ∈ S, B s v = 0) → B u v = 0 := by
  by_cases h : ∃ J, q J = 1 ∧ ∀ s ∈ S, B s J = 0
  · exact .inl h
  · have no : ∀ J, (∀ s ∈ S, B s J = 0) → q J = 0 := fun J hJ => (bit (q J)).resolve_right fun o => h ⟨J, o, hJ⟩
    refine .inr fun u v hu hv => ?_
    have p := pol u v
    rw [no u hu, no v hv, no (u + v) fun s hs => by rw [map_add, hu s hs, hv s hs, add_zero], add_zero, zero_add] at p
    exact p.symm
$1} or die 1;
s/(#print axioms Keep\.sure_has_one\n)/$1#print axioms Keep.can_take_one\n/ or die 2;
