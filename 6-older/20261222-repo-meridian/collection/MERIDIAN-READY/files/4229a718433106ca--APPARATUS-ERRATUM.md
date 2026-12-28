# Pilot exclusion before six-run comparison

The first A1 attempt (`runs/a1-1`) stopped after its first starter turn with `usage-incomplete`: the host controller treated seven OpenClaw zstd-compressed transcript events as unreadable. This was a controller accounting failure, not a token-cap event or a parser error. The old raw events, original scorer output, project snapshot, summary and original freeze are retained unchanged. The displayed case score is a pilot result, **not** one of the three paired comparison runs; early stopping would not give the other arm the same opportunity.

Edition 2 changes only the host controller's transcript decoding and fresh run location/session keys. Task A, task prompt, roles, caps, scorer, impossible control, frozen corpus, sandbox image and plugin are unchanged. All six comparison runs must use the same new controller and freeze. No old output is fed to an agent.
