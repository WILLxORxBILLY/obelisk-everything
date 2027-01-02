# Turns the first DISCLOSED.md (85a48bab) into the second one: perl -0pi fix_disc.pl DISCLOSED.md
s|Nothing in the repository was changed\.\n|Nothing in the repository was changed. Corrected the same day by the twenty-fifth run (`READ.md`): the sign is not the only way to see a step. Point 2 of the answer, and sections 1 and 4.\n|;
s|And the sign does tell\. \[Lean: `the_sign_tells`\]\n|And the sign does tell. [Lean: `the_sign_tells`] It is not the only way: see section 1.\n|;
s|\*\*When is it told\?\*\* When a view|**When is it told?** One way: when a view|;
s|(\*\*What can tell it\?\*\* The sign:)|**There is a simpler way, which I had missed.** A view that only reads which meanings are there sees x + y come. So it sees the first step, with no sign. On one pair it never sees another. [Lean: `Told.meanings_see_one`]\n\n$1|;
s|By section 1, then no lasting view tells that anything has happened\. So the question to force is: can a world in which something has happened be one in which nobody can tell\?|~~Then no lasting view tells that anything has happened.~~ That was wrong: the first step is still seen. `READ.md` takes the question up.|;
