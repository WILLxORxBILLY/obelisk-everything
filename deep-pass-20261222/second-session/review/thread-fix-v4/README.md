# The correction of sections 3 and 5 for version 4

Agent-written, 2026-12-23. Eight agents each corrected one part of version 3 from the 103 faults of `../thread-check-v3/` and from the lists "Changes to the thread" in the family summaries (`../../studies/lines/`). Each fix was checked against the source file. A second agent then tried to refute each corrected part. The briefs are `../../briefs/FIX-BRIEF.md` and `../../briefs/VERIFY-BRIEF.md`.

- `parts-before/`: the parts as they stood in version 3 (`A2a` is steps 3.1 and 3.2; `A2b` is 3.3; `A2c` is 3.4 to 3.6; `B1` is 3.7 and 3.8; `B2` is 3.9 and 3.10; `B3` is 3.11; `B4` is 3.12 to 3.15; `C2` is the first table of section 5).
- `<part>.changes.md`: every fault and every proposed change that the agent handled: applied, applied with other wording, or rejected, with the new sentence, the file and line that the agent opened, and the reason.
- `<part>.verify.md`: the report of the second agent. Its exact corrections were applied by script.
- `results-of-the-agents.json`: the structured results, with what each correcting agent still thought wrong (`still_wrong`) and what each checking agent named as not handled (`unhandled_faults`).
- The corrected parts are in `../thread-parts/v4/`. The new evidence records are in `../thread-evidence/` (files that start with `v4-`).

The correcting agents worked under a limit on length and left some known doubts in place. A further round without that limit went through them against the sources: `doubts-settled.json` holds 212 changes and 162 points left as they were, each with a reason. `changes-merged-by-hand.json` holds the few changes that the orchestrating agent merged by hand where two agents had changed one sentence. `last-check.json` holds the 187 faults of the last round of eleven readers (see `../thread-check-v4/`), each with its exact old and new text; all were applied.
