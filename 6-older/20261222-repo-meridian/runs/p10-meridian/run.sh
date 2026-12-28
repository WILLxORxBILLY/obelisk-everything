#!/bin/bash
cd "/Users/founder/exports/ideate-batch-report-20261008/staged"
export CODEX_HOME="/Users/founder/.codex-readers"
/opt/homebrew/bin/codex  -a never exec --ignore-user-config --ignore-rules --skip-git-repo-check -s read-only -m gpt-6.1-sol -c 'model_reasoning_effort="high"' -c project_doc_max_bytes=0 -c agents.enabled=false --disable multi_agent --disable multi_agent_v2 --json --color never -o "/Users/founder/exports/ideate-batch-report-20261008/readers/r2/p10-meridian/report.md" - < "/Users/founder/exports/ideate-batch-report-20261008/readers/r2/p10-meridian/PROMPT.txt" > "/Users/founder/exports/ideate-batch-report-20261008/readers/r2/p10-meridian/events.jsonl" 2> "/Users/founder/exports/ideate-batch-report-20261008/readers/r2/p10-meridian/stderr.log"
