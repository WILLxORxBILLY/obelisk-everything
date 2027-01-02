s{/-- \*\*8\. The old lengths stay.*?by decide \+kernel\n}{/-- **8. The old lengths stay.** Take any new link that a patch changes. If it is a third of an old link (a = the start of that old link, an old place), then the changes of the three thirds add up to nothing. -/
theorem old_stay : ∀ k : Kind, ∀ t ∈ (patches.getD k default).2, ∀ i ∈ ([0,1,2] : List ℤ), let d := sub t.1.2 t.1.1; let a := sub t.1.1 (times i d);
    (a.1 % 3 == 0 && a.2.1 % 3 == 0 && a.2.2 % 3 == 0) = true → raw k (a, a + d) + raw k (a + d, a + times 2 d) + raw k (a + times 2 d, a + times 3 d) = 0 := by decide +kernel
}s;
