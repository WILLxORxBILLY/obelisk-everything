#!/bin/sh
# SessionStart / SubagentStart hook: put the working rules in front of every session and every agent.
# Prints hook JSON whose additionalContext is injected into the model's context.
# tracker #104 (step 0): the branch list names only branches holding commits whose content is
# not on main (git cherry "+" lines), with the count of such commits, and says
# "could not read branches" instead of "none" when git fails.
root="${CLAUDE_PROJECT_DIR:-$(pwd)}"
event=$(jq -r '.hook_event_name // "SessionStart"' 2>/dev/null)
[ -n "$event" ] || event=SessionStart

if branches=$(git -C "$root" branch --no-merged main --format='%(refname:short)' 2>/dev/null); then
  unmerged=$(printf '%s\n' "$branches" \
    | grep -v '^main$' \
    | while read -r b; do
        [ -n "$b" ] || continue
        if lines=$(git -C "$root" cherry main "$b" 2>/dev/null); then
          n=$(printf '%s\n' "$lines" | grep -c '^+')
          [ "${n:-0}" -gt 0 ] && printf '%s (%s not on main) ' "$b" "$n"
        else
          printf '%s (could not compare) ' "$b"
        fi
      done)
  unmerged="${unmerged% }"
  unmerged="${unmerged:-none}"
else
  unmerged="could not read branches"
fi

ctx="WORKING RULES (CLAUDE.md, in force since 2026-11-15). \
Will's latest word on what the model is governs, typed or pasted, wherever he said it; the approved text is its record and may lag: use his word and say the text is behind. \
Whatever he sends is his: never weigh it by whether he or an LLM wrote it; push back only on the merits. \
Small jobs: one pass, no tracker issue, no helper agents, no review, no run folder. \
Big jobs (anything that changes the theory text, a proof or a claim): one tracker issue (https://claude.ai/artifact/KFp4UZV8JZ3UPdazM7515U, collection issues) and one independent review. \
Branches with commits not on main now (count of such commits): ${unmerged}."

printf '{"hookSpecificOutput":{"hookEventName":"%s","additionalContext":%s}}\n' \
  "$event" "$(printf '%s' "$ctx" | jq -Rs .)"
