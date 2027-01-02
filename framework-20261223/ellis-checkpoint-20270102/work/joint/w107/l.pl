s/  rw \[map_add, ask B P self h\.other _ \(filter_subset _ _\) q hq, at_even B P h/  have hA : At B P t ⊆ P := filter_subset _ _\n  rw [map_add, ask B P self h.other (At B P t) hA q hq, at_even B P h/ or die 1;
s/  rw \[map_sum, inter_comm, At, At, ←.*?\n  rw \[show .*?\n  rw \[card_filter, Nat\.cast_sum\]/  have e : At B P s ∩ At B P t = (At B P t).filter fun p => B s p = 1 := by ext; simp only [At, mem_inter, mem_filter]; tauto\n  rw [map_sum, e, card_filter, Nat.cast_sum]/s or die 2;
s/\(inP : ∀ p q, near p q → p ∈ P ∧ q ∈ P\) // or die 3;
s/Checked for all links between 8 places, which is as many as four links can have\. -\/\n.*?by decide \+kernel\n/Checked for all links between 5 places. Four links that all share a place with the first one have no more. -\/
def links : List (Nat × Nat) := (List.range 5).flatMap fun a => (List.range a).map fun b => (b, a)
def touch (p : Nat) (e : Nat × Nat) : Bool := e.1 == p || e.2 == p
def share (e f : Nat × Nat) : Bool := e != f && (touch e.1 f || touch e.2 f)
def meet (l : List (Nat × Nat)) : Bool := (List.range 5).any fun p => l.all (touch p)
def ring (l : List (Nat × Nat)) : Bool := ((List.range 5).filter fun p => l.any (touch p)).length == 3
theorem four_links_meet : (links.all fun a => links.all fun b => links.all fun c => !(share a b && share a c && share b c) || ((meet [a, b, c] != ring [a, b, c]) && links.all fun d => !(share a d && share b d && share c d) || meet [a, b, c, d])) = true := by decide +kernel
/s or die 4;
