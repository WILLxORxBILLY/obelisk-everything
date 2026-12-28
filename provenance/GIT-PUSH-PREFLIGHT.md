# GitHub push identity preflight

GitHub rejected a push from the entropy session on Dec 28 because a private personal email was used in new commits. Changing the repo-local commit identity to the owner's GitHub no-reply address, and repairing only the five unpublished commits, allowed its publication at `81737d2d6cc64e7740ef708d11686f6f768f0ff5`. The earlier published `a633699f71fa0ee615bd8b0d62ae6daad56552aa` and `10eadc6301a637c9320960148ab4bb58145cbe21` use the same verified no-reply author and committer. No account privacy change is needed. See [GitHub's guidance](https://docs.github.com/en/account-and-profile/how-tos/email-preferences/setting-your-commit-email-address).

## Run on every new Obelisk cloud clone

```sh
sh provenance/git-identity-preflight.sh configure
# Before pushing, after committing the new work:
sh provenance/git-identity-preflight.sh check <verified-base-or-last-remote-tip>
```

The configure command checks origin, sets repository-local user.name, user.email, user.useConfigOnly, and validates effective author and committer (including environment overrides). The check command is read-only: it verifies the base is an ancestor, verifies effective identity and checks every author and committer email in the outgoing range. It expects newly authored agent commits in that range, not the user’s historical source commits. For a merge containing third-party history, inspect incoming and local author attribution separately; do not rewrite historic authors. A mismatch prompts inspection, not automatic history editing. Private email values are not printed on failure. No token, secret or account setting is altered. There is no new GitHub Action, hook installation or CI trigger.

If a previously created unpublished branch fails, keep a local safety ref, identify the exact unpublished commits, inspect original author/committer values in private and correct only the newly authored commits after verifying their tree/content hashes. Verify the resulting range and use a normal push. Never amend/rebase commits already published unless separately authorized; never force-push or change main. A change to git config alone only affects future commits.

Cloud environments are separate Git installations. This repo's instructions apply to new sessions using its updated handoff; existing checkouts should use the same local config and effective identity checks immediately (or fetch this small preflight file without changing their working files). This does not claim to modify existing remote machines or every unrelated repository.

## Fixture verification, Dec 28

Independent temporary-Git-repository checks: configure corrected an incorrect existing identity, a valid outgoing commit passed, an environment override was rejected, an incorrectly authored unpublished commit was rejected, and a different repository origin was refused. All controls passed, no live push or CI used in the fixture. Actual entropy publication was independently verified before creating this prevention layer.