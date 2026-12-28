import Futures
import Capacity
set_option autoImplicit false
open Futures

namespace Agreement
variable {V : Type} (W : SBil V) (Cr : V → Prop)
  (add : ∀ a b, Cr a → Cr b → Cr (W.add a b))
  {s t : St V}

def agrees (s t : St V) := ∀ v, s.F v → t.F v → s.σ v = t.σ v
def required (s t : St V) (c v : V) :=
  (s.σ v ^^ t.σ (W.add v c)) ^^ W.β v c

include add in
theorem unique (hs : good W Cr s) (ht : good W Cr t) (h : agrees s t)
    {c : V} (hc : W.own c = false) {v w : V}
    (sv : s.F v) (tv : t.F (W.add v c)) (sw : s.F w) (tw : t.F (W.add w c)) :
    required W s t c v = required W s t c w := by
  have e : W.add (W.add v c) (W.add w c) = W.add v w := by
    rw [W.assoc, W.comm w c, ← W.assoc c c w, W.add_self, W.zero_add]
  have same := h _ (full_add W Cr add hs.1 sv sw) (e ▸ full_add W Cr add ht.1 tv tw)
  rw [hs.2.2 _ _ sv sw, ← e, ht.2.2 _ _ tv tw, W.βl, W.βr, W.βr] at same
  have sil := ht.2.1 _ tw
  rw [own_add, hs.2.1 _ sw, hc] at sil
  have symm : W.β w c = W.β c w := by
    change (false ^^ false ^^ (W.β w c ^^ W.β c w)) = false at sil
    cases p : W.β w c <;> cases q : W.β c w <;> simp_all only [Bool.false_bne, Bool.bne_false, Bool.true_bne, Bool.not_true, Bool.true_eq_false]
  change W.β c c = false at hc
  rw [hc, ← symm] at same
  unfold required
  revert same
  generalize s.σ v = a; generalize s.σ w = b
  generalize t.σ (W.add v c) = d; generalize t.σ (W.add w c) = f
  generalize W.β v w = g; generalize W.β v c = i; generalize W.β w c = j
  revert a b d f g i j
  decide

theorem betaZero (c : V) : W.β W.zero c = false := by
  have e := W.βl W.zero W.zero c
  rw [W.zero_add] at e
  simpa using e

theorem signZero (hs : good W Cr s) (z : s.F W.zero) : s.σ W.zero = false := by
  have e := hs.2.2 _ _ z z
  rw [W.zero_add, betaZero] at e
  simpa using e

include add in
theorem keep (hs : good W Cr s) (ht : good W Cr t) (h : agrees s t)
    (c : V) (inC : Cr c) (hc : W.own c = false) :
    ∃ r, allowed s c r ∧ allowed t c r ∧ agrees (Futures.next W s c r) (Futures.next W t c r) := by
  classical
  have z : Cr W.zero := by simpa only [W.add_self] using add c c inC inC
  have zs : s.F W.zero := full_zero W.bil Cr z hs.1
  have zt : t.F W.zero := full_zero W.bil Cr z ht.1
  obtain ⟨r, compat⟩ : ∃ r, ∀ v, s.F v → t.F (W.add v c) → required W s t c v = r := by
    by_cases pair : ∃ w, s.F w ∧ t.F (W.add w c)
    · obtain ⟨w, sw, tw⟩ := pair
      exact ⟨_, fun _ sv tv => unique W Cr add hs ht h hc sv tv sw tw⟩
    · exact ⟨false, fun v sv tv => False.elim (pair ⟨v,sv,tv⟩)⟩
  change W.β c c = false at hc
  have a : allowed s c r := by
    intro sc
    rw [← compat c sc (by rwa [W.add_self]), required, W.add_self, signZero W Cr ht zt, hc]
    simp
  have b : allowed t c r := by
    intro tc
    rw [← compat W.zero zs (by rwa [W.zero_add]), required, W.zero_add, signZero W Cr hs zs, betaZero]
    simp
  refine ⟨r,a,b,?_⟩
  intro v sv tv
  have cancel : W.add (W.add v c) c = v := add_cancel W.bil _ _
  have eqβ : W.β (W.add v c) c = W.β v c := by rw [W.βl, hc]; simp
  rcases sv with ⟨sv,_⟩ | ⟨sv,_⟩ <;> rcases tv with ⟨tv,_⟩ | ⟨tv,_⟩
  all_goals try simp only [SBil.bil] at sv tv
  · rw [next_A W sv, next_A W tv, h v sv tv]
  · have e := next_B W Cr add ht b tv
    rw [cancel, eqβ] at e
    rw [next_A W sv, e, ← compat v sv tv, required]
    generalize s.σ v = p; generalize t.σ (W.add v c) = q; generalize W.β v c = u
    revert p q u; decide
  · have e := next_B W Cr add hs a sv
    have f := compat _ sv (by rwa [cancel])
    rw [required, cancel, eqβ] at f
    rw [cancel, eqβ] at e
    rw [next_A W tv, e, ← f]
    generalize s.σ (W.add v c) = p; generalize t.σ v = q; generalize W.β v c = u
    revert p q u; decide
  · have e := next_B W Cr add hs a sv
    have f := next_B W Cr add ht b tv
    rw [cancel] at e f
    rw [e,f,h _ sv tv]

abbrev Question := { c : V // Cr c ∧ W.own c = false }

def move (s : St V) (q : Question W Cr) (r : Bool) (u : St V) :=
  allowed s q.val r ∧ u = Futures.next W s q.val r

include add in
theorem sharedOutcome {O : Type} (test : Capacity.Test (Question W Cr) Bool O)
    (hs : good W Cr s) (ht : good W Cr t) (h : agrees s t) :
    ∃ o, Capacity.possible (move W Cr) test s o ∧ Capacity.possible (move W Cr) test t o := by
  apply Capacity.common _ (fun x y => good W Cr x ∧ good W Cr y ∧ agrees x y) _ test s t ⟨hs, ht, h⟩
  rintro x y ⟨hx,hy,hxy⟩ ⟨c,ic,hc⟩
  obtain ⟨r,a,b,e⟩ := keep W Cr add hx hy hxy c ic hc
  exact ⟨r, _, _, ⟨a, rfl⟩, ⟨b, rfl⟩, next_good W Cr add hx c ic hc r a,
    next_good W Cr add hy c ic hc r b, e⟩

#print axioms unique
#print axioms keep
#print axioms sharedOutcome

/- Failure of sign agreement is precisely guaranteed pair discrimination.
    A Bool output is enough, and a single question suffices. -/
include add in
theorem iff_all_tests (hs : good W Cr s) (ht : good W Cr t) :
    agrees s t ↔ ∀ test : Capacity.Test (Question W Cr) Bool Bool,
      ∃ o, Capacity.possible (move W Cr) test s o ∧ Capacity.possible (move W Cr) test t o := by
  constructor
  · intro h test
    exact sharedOutcome W Cr add test hs ht h
  · intro h v sv tv
    let q : Question W Cr := ⟨v, hs.1.1 v sv, hs.2.1 v sv⟩
    obtain ⟨o, ⟨r, _, ⟨a, _⟩, e⟩, ⟨p, _, ⟨b, _⟩, f⟩⟩ :=
      h (.ask q (fun ans => .done ans))
    change o = r at e
    change o = p at f
    exact (a sv).symm.trans (e.symm.trans (f.trans (b tv)))

#print axioms iff_all_tests
end Agreement
