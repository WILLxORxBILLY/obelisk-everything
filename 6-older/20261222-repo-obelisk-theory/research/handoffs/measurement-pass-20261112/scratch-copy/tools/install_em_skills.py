import os
SRC = "/private/tmp/claude-501/-Users-will-Developer-obelisk/86df4ae0-0580-43bb-8d0c-9276b92c0719/scratchpad/raw/em_skills"
NOTE = '''
## Local note for this machine (added 12 November 2026; not part of Emergent Mind's text)

- When the user says "Emergent Mind", "emergentmind", or anything close, they mean: use this API to find things. Use it; do not substitute a web search for it.
- The key is already stored. Do not ask the user for it. It is in `~/.config/emergentmind/api_key` (readable only by them) and is exported as `EMERGENT_MIND_API_KEY` in new shells. If the variable is not set in your shell, read the file inside the command, for example `-H "x-api-key: $(cat ~/.config/emergentmind/api_key)"`. Never print the key or write it anywhere else.
- A command wraps the read-only endpoints and finds the key by itself: `emergentmind search "..."`, `emergentmind trending`, `emergentmind paper <arXiv id>`, `emergentmind problems "..."`, `emergentmind random`, `emergentmind problem <slug>`, `emergentmind findings <slug>` (`emergentmind --help` for options). Prefer it for searching.
- If the key is ever refused (HTTP 401), ask the user to run `emergentmind set-key`.
- Every query or request sent to the service must be in generic scientific terms: no person's name, no project name, nothing about who is asking or why.
- The index is arXiv. For literatures that live elsewhere (hydrology, ecology, medicine, law), say so and use other search tools as well.
- Publishing a finding puts text on a public page. Never do it without the user's explicit go-ahead for that specific finding.
'''
TRIG = {"emergent-mind-papers": ' Also use whenever the user says "Emergent Mind", "emergentmind" or similar: that means search papers through this API.',
        "emergent-mind-open-problems": ' Also use when the user says "Emergent Mind" together with open problems, conjectures or findings.'}
for src, name in (("papers.md", "emergent-mind-papers"), ("open-problems.md", "emergent-mind-open-problems")):
    t = open(os.path.join(SRC, src)).read()
    head, rest = t.split("\n---\n", 1)
    lines = head.split("\n")
    for i, l in enumerate(lines):
        if l.startswith("description: "):
            lines[i] = l.rstrip() + TRIG[name]
    marker = "\n## About this skill\n"
    assert marker in rest
    rest = rest.replace(marker, NOTE + marker, 1)
    d = os.path.expanduser("~/.claude/skills/" + name); os.makedirs(d, exist_ok=True)
    open(os.path.join(d, "SKILL.md"), "w").write("\n".join(lines) + "\n---\n" + rest)
    print("installed", d)
