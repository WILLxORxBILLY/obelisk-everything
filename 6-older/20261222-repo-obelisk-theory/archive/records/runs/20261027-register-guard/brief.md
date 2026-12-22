# Brief: register builder guard, citation check, register lane (tracker #68 and tracker #63)

Owner: ratchet (second instance). Issued by the head, 2026-10-27. Recorded here as received, condensed.

- **#68 (a) builder guard.** `claims_register.py` must refuse to emit an approved row from any carrier line that
  carries a dated note marking it superseded, reopened, withdrawn or reversed (the markers TC-020/TC-022/TC-023
  wrote: "Superseded", "reopened", "WITHDRAWN", "reversed", "Formerly", and the `[W-...]` tags), and from any line
  whose committed register row was retired by hand. Refused lines are listed in a "refused" section of the build
  output with the reason. Prove it only on scratch copies: a scratch rebuild at HEAD lists the 20 + 2 + 4 + 1 lines
  as refused and mints none of them.
- **#68 (b) `check --citations`.** Every `tc_applied` / `tc_note` (and any other hand field) must cite TC ids that
  exist as `theory/changes/TC-<n>-*.md` and W- ids that exist in `theory/APPROVALS.jsonl`. A planted W-099 / TC-099
  must fail; the current register must pass; a real dangling citation is reported as a finding, not fixed.
- **#63 register lane.** `check_all.py`'s `register/check` lane passes on `check --statements` (exit 0 or the
  pinned known set) plus `check --citations`, and reports plain `check`'s "stale" as a labelled known state with
  its reason. Every other lane stays as #62 left it. check_all exits 0 at HEAD with `OBELISK_NODE_MODULES` set;
  fails on a planted statement edit, a planted forged citation and a planted stale pin (scratch clones).
  `LOCAL_CHECKS.md` updated.
- Mid-task (coordinator): #66 committed claim-map id `wedges`; pin the snapshot against the committed state at the
  end (57 differences expected), include `wedges` in the scratch-rebuild test's minted list, name the commit.
- Limits: write only the five `.github/scripts` files named and this folder. Never run `build` against the
  repository; never write `theory/CLAIMS.jsonl` (sha256 d587347a…, printed before and after). No commits, no
  tracker writes.
