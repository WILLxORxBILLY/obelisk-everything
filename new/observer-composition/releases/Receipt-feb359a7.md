# Observer 43 · Publication receipt

[Source checkpoint feb359a747733a7ae29d3606f2c202ec207ea316](https://github.com/WILLxORxBILLY/obelisk-everything/commit/feb359a747733a7ae29d3606f2c202ec207ea316) · [Proof](../REPORT-43.md) · [Ledger](../continuity/ATLAS.md) · [Checkout run](../continuity/evidence/checkout.log) · [Offline run](offline-feb359a7.log) · [Complete ZIP](obelisk-continuity-feb359a7.zip)

The source checkpoint advances Observer 42 at `270b4326dda250fc033ce445262355b032202381` on `research/observer-composition-d92abba-86cfa9`. Identity preflight passed before and after commit. The remote branch head matched. GitHub returned the exact checkout bytes and Git blobs for the report (`2adee8381af884dbf4208d70c707bc4c5d25ad02`) and checkout log (`7c85eeb422901ad51fac68e5529713d876e4e4b7`). The committed continuity tree is `09b767d9c650c4299b47442e464e263fc13a0b20`.

The ZIP has 50,863,730 bytes. Its SHA-256 is `fdf6fe75d76a24d610daa14411bbb6d925352d3da2b5c988ed75153880124be3`. It contains the lane's source at the indicated commit, selected peer texts and checkers, interpreter sources and locked dependencies. Historical ZIP releases are excluded.

Unpack including hidden directories, then run `bash REPLAY.sh` from `obelisk-continuity`. The run needs the toolchains and Python packages listed in README.txt. The archive manifest covers all inputs. The replay copies the evidence tree into a new working directory and emits its path. Verify regenerated files against `new/observer-composition/continuity` with `diff -rq`. Exact rendering bytes can depend on the browser, fonts and PDF library.

The proof concerns a detached receiver under the explicit actor and delivery contracts in the report. The interpreter run does not certify a physical reference or turn.
