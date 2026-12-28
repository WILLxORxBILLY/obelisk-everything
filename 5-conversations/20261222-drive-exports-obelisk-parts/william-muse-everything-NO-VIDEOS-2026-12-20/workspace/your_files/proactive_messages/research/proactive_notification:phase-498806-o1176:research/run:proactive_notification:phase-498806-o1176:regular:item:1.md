<!-- proactive-explanation:run:proactive_notification:phase-498806-o1176:regular:item:1 -->
# Claude Code "don't ask again" can save secrets into .claude/settings.local.json — check your repos

## Lookup

`⁨muse.db⁩` references:

| Table | Keys |
| --- | --- |
| `agent.context_items` | `agent_id=71d8533b-2c2b-43b6-b682-fd3997cc2040`; `agent_id=c79d32be-495d-4c85-b348-547db570d8f5` |
| `agent.message_mailbox` | `submission_id=8e4199ff-9f4f-b93c-36b7-6cba7bcee95d` |
Prepared: ⁨2026-11-26T14:21:59Z⁩.

## Why this matters

Why this matters now: Today's daily.dev digest to canonicle.ai@gmail.com (source:17, received 2026-11-26 14:00 UTC) flags "Claude Code's 'don't ask again' option saves secrets to a file that ends up on GitHub". This is directly on William's live work: on 2026-11-25 Muse suggested he update Claude Code and run /ship on his failing new-western PR, and he runs Claude Code across Mudfut, new-western, quantum-obelisk and other repos. A web check this run verified the mechanism and scale: when Claude Code asks to run a shell command and you pick "Yes, and don't ask again", it saves the full command as a rule in .claude/settings.local.json. If that command contained a password/token (psql, curl with a key, sshpass), the secret sits in plain text in the project file. Claude Code's protection is a global git-excludes entry on that one machine, which does not travel with the repo, a new machine, CI, or a folder that becomes a repo later. Apiiro found 104,185 public copies of the file on GitHub, 1,122 holding real secrets (1,379 distinct credentials); GitGuardian's Nov 9 analysis found 31,088 distinct secrets in 23,276 repos, 5,343 still valid when detected. Anthropic shipped a fix in v2.1.323 on Nov 12: a secret-looking "don't ask again" rule now lasts for the session only and isn't saved, and the global-ignore gap was fixed — but it does NOT remove anything already in the file or already pushed, and deleting the file later does not remove it from git history or forks (734 secrets existed only in history).

Selected for regular priority at ⁨2026-11-26T14:22:50.539475+00:00⁩. Record created ⁨2026-11-26T14:22:50.749125982+00:00⁩; delivery is not yet confirmed.


**Delivery outcome (⁨2026-11-26T14:24:40.188094+00:00⁩):** Sent. Queue state: `⁨delivered⁩`.
Reason: `⁨delivered⁩`.
`⁨agent.message_mailbox.submission_id=8e4199ff-9f4f-b93c-36b7-6cba7bcee95d⁩` resolves the delivery transcript.
<!-- proactive-outcome:proactive_notifier:run:proactive_notification:phase-498806-o1176:regular -->
