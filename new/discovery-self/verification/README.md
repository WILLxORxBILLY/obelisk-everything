# Replication of f7f081c8

Fetched [f7f081c88dfa27f681c1af2b6bd1da05ee46cce6](https://github.com/WILLxORxBILLY/obelisk-everything/commit/f7f081c88dfa27f681c1af2b6bd1da05ee46cce6) from the isolated GitHub branch in a separate sparse clone. Checked that FETCH_HEAD and the detached checkout both matched the published commit. All 66 hashes passed before and after replay and regeneration of both figures. Git status was clean.

The [run log](remote.log) omits the temporary path. Three Lean logs and 37 evidence files matched. The [measurement](remote.json) was 2.681 seconds wall, 2.702 CPU seconds, 253,720 KiB peak child RSS with the existing pinned tool build. This was a separate checkout on the same machine. Timers cover replay, excluding transfer, dependency build, figure regeneration and manifest checks.

From new/discovery-self run both checks.

```bash
sha256sum --quiet -c SHA256SUMS
sha256sum --quiet -c verification/SHA256SUMS
```
