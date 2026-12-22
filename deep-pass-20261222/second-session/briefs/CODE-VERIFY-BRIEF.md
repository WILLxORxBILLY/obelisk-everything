# Brief: try to refute one code reading

Read `/tmp/claude-0/s/359679107335/scratchpad/bw/x/CODE-BRIEF.md` first. A reader followed it for one part of the code. You did not write that work. The same hard rules bind you: **never run, import or build collected code**, write only your output file and your own scripts, no git, no network, no other agents.

1. Run `python3 -I S/tools/bw_check.py <claims file> --field quote --show 60`. Record the result.
2. Before you read the report in detail, answer points 2 and 3 of the brief yourself from the code ("general or fixed?" and the map of the six steps and four questions). Then compare with the reader's answers.
3. For every claim about what a function does: open the cited file at the cited line and read the function. Is the claim true? Is it wider than the code?
4. Look for what the reader missed: entry points, files in the scope that the report never mentions, tests that show what the program is for, version files.

Write the output file named in your task:

`{"key":"…","check_tool":"…","claims_checked":N,"refuted":[{"id":"…","why":"…","evidence":"<label>:<line>"}],"weakened":[{"id":"…","why":"…"}],"missed":[{"what":"…","evidence":"<label>:<line>"}],"my_answer_general_or_fixed":"…","my_map":"…","agrees_with_reader":"yes | partly | no","notes":"…"}`
